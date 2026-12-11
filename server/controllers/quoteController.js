const pool = require('../config/db');
const slugify = require('slugify');

// Get all packages (public)
exports.getQuotes = async (req, res, next) => {
  try {
    const {
      page = 1,
      limit = 12,
      status,
      search,
    } = req.query;

    const offset = (page - 1) * limit;
    let whereClause = 'WHERE status != "archived"';
    let params = [];

    if (status) {
      whereClause += ' AND status = ?';
      params.push(status);
    }
    if (search) {
      whereClause += ' AND (title LIKE ? OR client_name LIKE ? OR client_phone LIKE ?)';
      const searchTerm = `%${search}%`;
      params.push(searchTerm, searchTerm, searchTerm);
    }

    // Get total count
    const [countResult] = await pool.query(
      `SELECT COUNT(*) as total FROM quotes ${whereClause}`,
      params
    );

    // Get packages
    const [quotes] = await pool.query(
      `SELECT *
       FROM V_quote_summaries
       ${whereClause}
       ORDER BY created_at DESC
       LIMIT ? OFFSET ?`,
      [...params, parseInt(limit), parseInt(offset)]
    );

    res.json({
      success: true,
      data: quotes,
      pagination: {
        total: countResult[0].total,
        page: parseInt(page),
        limit: parseInt(limit),
        pages: Math.ceil(countResult[0].total / limit),
      },
    });
  } catch (error) {
    next(error);
  }
};


// Parse payload if it comes as JSON string
function parsePayload(payload) {
  return typeof payload === 'string'
    ? JSON.parse(payload)
    : payload;
}

// Insert multiple records
async function insertMany(connection, table, columns, rows) {
  if (!rows || rows.length === 0) return;

  const placeholders = rows.map(() =>
    `(${columns.map(() => '?').join(', ')})`
  ).join(', ');

  const values = rows.flat();

  await connection.query(
    `INSERT INTO ${table} (${columns.join(', ')})
     VALUES ${placeholders}`,
    values
  );
}

// Insert all quote child records
async function saveQuoteDetails(connection, quoteId, data) {

  // Hotels
  const hotels = (data.hotels || []).map(h => [
    quoteId,
    h.city,
    h.name,
    h.room,
    h.meal,
    h.nights
  ]);

  await insertMany(
    connection,
    'quote_hotels',
    ['quote_id', 'city', 'hotel_name', 'room_category', 'meal_plan', 'nights'],
    hotels
  );

  // Inclusions & Exclusions
  const inclusionsExclusions = [
    ...(data.inclusions || []).map(item => [
      quoteId,
      'inclusion',
      item
    ]),
    ...(data.exclusions || []).map(item => [
      quoteId,
      'exclusion',
      item
    ])
  ];

  await insertMany(
    connection,
    'quote_inclusions_exclusions',
    ['quote_id', 'item_type', 'description'],
    inclusionsExclusions
  );

  // Itineraries
  const itineraries = (data.itinerary || []).map(i => [
    quoteId,
    i.day,
    i.title,
    i.desc
  ]);

  await insertMany(
    connection,
    'quote_itinerary_days',
    ['quote_id', 'day_label', 'title', 'description'],
    itineraries
  );

  // Pricing Items
  const pricing = (data.pricing || []).map(p => [
    quoteId,
    p.label,
    p.qty,
    p.rate
  ]);

  await insertMany(
    connection,
    'quote_pricing_items',
    ['quote_id', 'label', 'quantity', 'unit_rate'],
    pricing
  );
}


exports.createQuote = async (req, res, next) => {
  const connection = await pool.getConnection();

  try {
    //console.log('REQ BODY:', req.body);
    //console.log('CONTENT TYPE:', req.headers['content-type']);
    const data = parsePayload(req.body.payload || req.body);
    //const data = req.body;

    //console.log(data);
    const year = new Date().getFullYear();
    const quoteRef = `WC-${year}-${Math.floor(700 + Math.random() * 299)}`;

    await connection.beginTransaction();

    // Insert main quote
    const [result] = await connection.query(
      `INSERT INTO quotes
        (
          ref_code,
          title,
          client_name,
          client_phone,
          travel_dates,
          adults,
          children,
          currency,
          discount,
          tax_rate
        )
       VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)`,
      [
        quoteRef,
        data.title,
        data.clientName,
        data.clientPhone,
        data.dates,
        data.adults,
        data.children,
        data.currency,
        data.discount || 0,
        data.taxRate
      ]
    );

    const quoteId = result.insertId;

    // Insert related records
    await saveQuoteDetails(connection, quoteId, data);
    const quote = await getQuoteData(connection, quoteId);

    await connection.commit();

    res.status(201).json({
      success: true,
      message: 'Quote created successfully',
      quote
    });

  } catch (error) {
    await connection.rollback();
    next(error);

  } finally {
    connection.release();
  }
};

async function getQuoteData(connection, quoteId) {

  // Main quote
  const [[quote]] = await connection.query(
    `SELECT *
     FROM quotes
     WHERE id = ?`,
    [quoteId]
  );

  if (!quote) return null;

  // Hotels
  const [hotels] = await connection.query(
    `SELECT *
     FROM quote_hotels
     WHERE quote_id = ?
     ORDER BY id ASC`,
    [quoteId]
  );

  // Inclusions & Exclusions
  const [items] = await connection.query(
    `SELECT *
     FROM quote_inclusions_exclusions
     WHERE quote_id = ?
     ORDER BY id ASC`,
    [quoteId]
  );

  // Itinerary
  const [itinerary] = await connection.query(
    `SELECT *
     FROM quote_itinerary_days
     WHERE quote_id = ?
     ORDER BY id ASC`,
    [quoteId]
  );

  // Pricing
  const [pricing] = await connection.query(
    `SELECT *
     FROM quote_pricing_items
     WHERE quote_id = ?
     ORDER BY id ASC`,
    [quoteId]
  );

  return {
    id: quote.id,
    ref: quote.ref_code,
    title: quote.title,
    clientName: quote.client_name,
    clientPhone: quote.client_phone,
    dates: quote.travel_dates,
    adults: quote.adults,
    children: quote.children,

    agencyInfo: 'WanderCraft Holidays • Chennai • quotes@wandercraft.in',

    currency: quote.currency,
    discount: Number(quote.discount || 0),

    taxRate: Number(pricing[0]?.tax_rate ?? 5),

    hotels: hotels.map(h => ({
      city: h.city,
      name: h.hotel_name,
      room: h.room_category,
      meal: h.meal_plan,
      nights: h.nights
    })),

    itinerary: itinerary.map(i => ({
      day: i.day_label,
      title: i.title,
      desc: i.description
    })),

    inclusions: items
      .filter(i => i.item_type === 'inclusion')
      .map(i => i.description),

    exclusions: items
      .filter(i => i.item_type === 'exclusion')
      .map(i => i.description),

    pricing: pricing.map(p => ({
      label: p.label,
      qty: p.quantity,
      rate: Number(p.unit_rate)
    }))
  };
}

exports.getQuoteById = async (req, res, next) => {
  const { id } = req.params;
  const connection = await pool.getConnection();
  try {
    const data = await getQuoteData(connection, id);
    res.json({
      success: true,
      data,
    });
  } catch (error) {
    next(error);
  }
};


exports.updateQuote = async (req, res, next) => {
  const connection = await pool.getConnection();

  try {
    const { id } = req.params;
    const data = parsePayload(req.body.payload || req.body);

    await connection.beginTransaction();

    // Check whether quote exists
    const [existing] = await connection.query(
      `SELECT id FROM quotes WHERE id = ?`,
      [id]
    );

    if (existing.length === 0) {
      await connection.rollback();

      return res.status(404).json({
        success: false,
        message: 'Quote not found'
      });
    }



    // Update main quote
    await connection.query(
      `UPDATE quotes SET
        title = ?,
        client_name = ?,
        client_phone = ?,
        travel_dates = ?,
        adults = ?,
        children = ?,
        currency = ?,
        discount = ?,
        tax_rate = ?
       WHERE id = ?`,
      [
        data.title,
        data.clientName,
        data.clientPhone,
        data.dates,
        data.adults,
        data.children,
        data.currency,
        data.discount || 0,
        data.taxRate,
        id
      ]
    );

    // Delete existing child records
    await connection.query(
      `DELETE FROM quote_hotels WHERE quote_id = ?`,
      [id]
    );

    await connection.query(
      `DELETE FROM quote_inclusions_exclusions WHERE quote_id = ?`,
      [id]
    );

    await connection.query(
      `DELETE FROM quote_itinerary_days WHERE quote_id = ?`,
      [id]
    );

    await connection.query(
      `DELETE FROM quote_pricing_items WHERE quote_id = ?`,
      [id]
    );

    // Insert updated child records
    await saveQuoteDetails(connection, id, data);
    const quote = await getQuoteData(connection, id);

    await connection.commit();

    res.json({
      success: true,
      message: 'Quote updated successfully',
      quote
    });

  } catch (error) {
    await connection.rollback();
    next(error);

  } finally {
    connection.release();
  }
};
