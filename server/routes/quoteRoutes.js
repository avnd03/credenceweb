const express = require('express');
const router = express.Router();
const { getQuotes, getQuoteById, createQuote, updateQuote } = require('../controllers/quoteController');
const { protect } = require('../middleware/auth');
const { admin } = require('../middleware/admin');
const upload = require('../middleware/upload');

router.get('/', getQuotes);
//router.get('/stats', protect, admin, getStats);
router.get('/:id', getQuoteById);
router.post('/', protect, admin, createQuote);
router.put('/:id', protect, admin, updateQuote);
//router.delete('/:id', protect, admin, deleteQuote);

module.exports = router;
