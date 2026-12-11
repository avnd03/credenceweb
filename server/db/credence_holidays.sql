-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 11, 2026 at 05:08 AM
-- Server version: 5.7.24
-- PHP Version: 7.4.16

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `credence_holidays`
--

-- --------------------------------------------------------

--
-- Table structure for table `bookings`
--

CREATE TABLE `bookings` (
  `id` int(11) NOT NULL,
  `booking_ref` varchar(20) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `package_id` int(11) NOT NULL,
  `full_name` varchar(200) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `travel_date` date NOT NULL,
  `num_adults` int(11) NOT NULL DEFAULT '1',
  `num_children` int(11) DEFAULT '0',
  `special_requests` text,
  `total_price` decimal(10,2) NOT NULL,
  `status` enum('pending','confirmed','cancelled','completed') DEFAULT 'pending',
  `payment_status` enum('unpaid','partial','paid','refunded') DEFAULT 'unpaid',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `bookings`
--

INSERT INTO `bookings` (`id`, `booking_ref`, `user_id`, `package_id`, `full_name`, `email`, `phone`, `travel_date`, `num_adults`, `num_children`, `special_requests`, `total_price`, `status`, `payment_status`, `created_at`, `updated_at`) VALUES
(1, 'CHMX2YCHHOMMU', NULL, 2, 'Aravind', 'maravind089@gmail.com', '9092198970', '2026-12-12', 2, 0, 'test test', 37998.00, 'pending', 'unpaid', '2026-11-30 07:34:09', '2026-11-30 07:34:09');

-- --------------------------------------------------------

--
-- Table structure for table `contact_messages`
--

CREATE TABLE `contact_messages` (
  `id` int(11) NOT NULL,
  `name` varchar(200) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `subject` varchar(300) NOT NULL,
  `message` text NOT NULL,
  `is_read` tinyint(1) DEFAULT '0',
  `replied` tinyint(1) DEFAULT '0',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Table structure for table `destinations`
--

CREATE TABLE `destinations` (
  `id` int(11) NOT NULL,
  `name` varchar(200) NOT NULL,
  `slug` varchar(200) NOT NULL,
  `country` varchar(100) NOT NULL,
  `description` text,
  `image` varchar(500) DEFAULT NULL,
  `featured` tinyint(1) DEFAULT '0',
  `is_active` tinyint(1) DEFAULT '1',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `destinations`
--

INSERT INTO `destinations` (`id`, `name`, `slug`, `country`, `description`, `image`, `featured`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Goa', 'goa', 'India', 'Sun, sand, and spectacular beaches await you in Goa.', '/images/destinations/goa.jpg', 1, 1, '2026-10-27 09:35:14', '2026-10-27 09:35:14'),
(2, 'Kerala', 'kerala', 'India', 'Gods Own Country - lush greenery, backwaters and serene beauty.', '/images/destinations/kerala.jpg', 1, 1, '2026-10-27 09:35:14', '2026-10-27 09:35:14'),
(3, 'Rajasthan', 'rajasthan', 'India', 'The Land of Kings - majestic forts, palaces and desert landscapes.', '/images/destinations/rajasthan.jpg', 1, 1, '2026-10-27 09:35:14', '2026-10-27 09:35:14'),
(4, 'Maldives', 'maldives', 'Maldives', 'Crystal clear waters and luxury overwater villas.', '/images/destinations/maldives.jpg', 1, 1, '2026-10-27 09:35:14', '2026-10-27 09:35:14'),
(5, 'Bali', 'bali', 'Indonesia', 'Tropical paradise with stunning temples and rice terraces.', '/images/destinations/bali.jpg', 1, 1, '2026-10-27 09:35:14', '2026-10-27 09:35:14'),
(6, 'Dubai', 'dubai', 'UAE', 'A city of superlatives - tallest, biggest, and most luxurious.', '/images/destinations/dubai.jpg', 1, 1, '2026-10-27 09:35:14', '2026-10-27 09:35:14'),
(7, 'Thailand', 'thailand', 'Thailand', 'Exotic beaches, ornate temples, and incredible street food.', '/images/destinations/thailand.jpg', 0, 1, '2026-10-27 09:35:14', '2026-10-27 09:35:14'),
(8, 'Himachal Pradesh', 'himachal-pradesh', 'India', 'Snow-capped mountains, valleys and adventure sports.', '/images/destinations/himachal.jpg', 1, 1, '2026-10-27 09:35:14', '2026-10-27 09:35:14');

-- --------------------------------------------------------

--
-- Table structure for table `itineraries`
--

CREATE TABLE `itineraries` (
  `id` int(11) NOT NULL,
  `package_id` int(11) NOT NULL,
  `day_number` int(11) NOT NULL,
  `title` varchar(300) NOT NULL,
  `description` text NOT NULL,
  `meals` varchar(100) DEFAULT NULL,
  `accommodation` varchar(200) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `itineraries`
--

INSERT INTO `itineraries` (`id`, `package_id`, `day_number`, `title`, `description`, `meals`, `accommodation`, `created_at`) VALUES
(1, 1, 1, 'Arrival in Goa', 'Arrive at Goa airport and transfer to your beachside hotel. Evening free to explore Calangute beach.', 'Dinner', 'Beach Resort', '2026-10-27 09:35:14'),
(2, 1, 2, 'North Goa Exploration', 'Visit Fort Aguada, Vagator Beach, Anjuna Flea Market, and enjoy the vibrant nightlife.', 'Breakfast', 'Beach Resort', '2026-10-27 09:35:14'),
(3, 1, 3, 'Water Sports & Old Goa', 'Morning water sports at Baga Beach. Afternoon visit Basilica of Bom Jesus, Se Cathedral.', 'Breakfast', 'Beach Resort', '2026-10-27 09:35:14'),
(4, 1, 4, 'South Goa Tour', 'Visit Colva Beach, Palolem Beach, and enjoy a sunset boat cruise on Sal River.', 'Breakfast', 'Beach Resort', '2026-10-27 09:35:14'),
(5, 1, 5, 'Departure', 'Check out and transfer to Goa airport for your return flight.', 'Breakfast', 'N/A', '2026-10-27 09:35:14');

-- --------------------------------------------------------

--
-- Table structure for table `newsletter_subscribers`
--

CREATE TABLE `newsletter_subscribers` (
  `id` int(11) NOT NULL,
  `email` varchar(255) NOT NULL,
  `is_active` tinyint(1) DEFAULT '1',
  `subscribed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Table structure for table `packages`
--

CREATE TABLE `packages` (
  `id` int(11) NOT NULL,
  `title` varchar(300) NOT NULL,
  `slug` varchar(300) NOT NULL,
  `destination_id` int(11) NOT NULL,
  `description` text NOT NULL,
  `short_description` varchar(500) DEFAULT NULL,
  `duration_days` int(11) NOT NULL,
  `duration_nights` int(11) NOT NULL,
  `max_people` int(11) DEFAULT '20',
  `min_age` int(11) DEFAULT '0',
  `price` decimal(10,2) NOT NULL,
  `discount_price` decimal(10,2) DEFAULT NULL,
  `tour_type` enum('domestic','international','adventure','honeymoon','family','pilgrimage','cruise','wildlife') NOT NULL,
  `difficulty` enum('easy','moderate','challenging') DEFAULT 'easy',
  `featured` tinyint(1) DEFAULT '0',
  `best_season` varchar(100) DEFAULT NULL,
  `inclusions` text,
  `exclusions` text,
  `main_image` varchar(500) DEFAULT NULL,
  `rating` decimal(2,1) DEFAULT '0.0',
  `total_reviews` int(11) DEFAULT '0',
  `is_active` tinyint(1) DEFAULT '1',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `packages`
--

INSERT INTO `packages` (`id`, `title`, `slug`, `destination_id`, `description`, `short_description`, `duration_days`, `duration_nights`, `max_people`, `min_age`, `price`, `discount_price`, `tour_type`, `difficulty`, `featured`, `best_season`, `inclusions`, `exclusions`, `main_image`, `rating`, `total_reviews`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Magical Goa Beach Holiday New', 'magical-goa-beach-holiday-new', 1, 'Experience the vibrant culture, pristine beaches, and exciting nightlife of Goa...', 'Enjoy 4 nights of beach bliss in Goa with water sports and sightseeing.', 5, 4, 20, 0, 15999.00, 12999.00, 'domestic', 'easy', 1, 'October - March', 'Hotel accommodation, Breakfast, Airport transfers, Sightseeing, Water sports', 'Flights, Lunch & Dinner, Personal expenses', '/images/packages/goa-beach.jpg', 0.0, 0, 1, '2026-10-27 09:35:14', '2026-10-27 15:19:04'),
(2, 'Kerala Backwater Bliss', 'kerala-backwater-bliss', 2, 'Cruise through the serene backwaters of Kerala on a traditional houseboat...', 'Explore Kerala backwaters, tea gardens and beaches in 6 days.', 6, 5, 20, 0, 22999.00, 18999.00, 'domestic', 'easy', 1, 'September - March', 'Hotel & Houseboat stay, All meals on houseboat, Transfers, Sightseeing', 'Flights, Entry tickets, Personal expenses', '/images/packages/kerala-backwater.jpg', 0.0, 0, 1, '2026-10-27 09:35:14', '2026-10-27 09:35:14'),
(3, 'Royal Rajasthan Explorer', 'royal-rajasthan-explorer', 3, 'Journey through the royal land of Rajasthan visiting majestic forts and palaces...', 'Visit Jaipur, Udaipur, Jodhpur, and Jaisalmer in 8 days.', 8, 7, 20, 0, 32999.00, 27999.00, 'domestic', 'easy', 1, 'October - March', 'Heritage hotel stays, Breakfast, AC transport, Guide, Camel safari', 'Flights, Lunch & Dinner, Entry fees', '/images/packages/rajasthan.jpg', 0.0, 0, 1, '2026-10-27 09:35:14', '2026-10-27 09:35:14'),
(4, 'Maldives Luxury Escape', 'maldives-luxury-escape', 4, 'Indulge in the ultimate luxury experience in the Maldives...', 'All-inclusive luxury resort stay in Maldives for 4 nights.', 5, 4, 20, 0, 89999.00, 79999.00, 'international', 'easy', 1, 'November - April', 'Resort stay, All meals, Snorkeling, Spa session, Transfers', 'Flights, Visa, Travel insurance', '/images/packages/maldives-luxury.jpg', 0.0, 0, 1, '2026-10-27 09:35:14', '2026-10-27 09:35:14'),
(5, 'Enchanting Bali Adventure', 'enchanting-bali-adventure', 5, 'Discover the magic of Bali with its stunning temples, rice terraces...', 'Complete Bali experience with culture, adventure and beaches.', 7, 6, 20, 0, 45999.00, 39999.00, 'international', 'easy', 1, 'April - October', 'Hotel stay, Breakfast, Transfers, Sightseeing, Water sports', 'Flights, Visa on arrival, Lunch & Dinner', '/images/packages/bali-adventure.jpg', 0.0, 0, 1, '2026-10-27 09:35:14', '2026-10-27 09:35:14'),
(6, 'Dubai Dazzle Tour', 'dubai-dazzle-tour', 6, 'Experience the glitz and glamour of Dubai...', 'Explore Dubai with desert safari, city tour and shopping.', 6, 5, 20, 0, 55999.00, 49999.00, 'international', 'easy', 1, 'November - March', 'Hotel stay, Breakfast, Desert safari, Dhow cruise, City tour, Transfers', 'Flights, Visa, Lunch & Dinner', '/images/packages/dubai-tour.jpg', 0.0, 0, 1, '2026-10-27 09:35:14', '2026-10-27 09:35:14');

-- --------------------------------------------------------

--
-- Table structure for table `package_images`
--

CREATE TABLE `package_images` (
  `id` int(11) NOT NULL,
  `package_id` int(11) NOT NULL,
  `image_url` varchar(500) NOT NULL,
  `alt_text` varchar(200) DEFAULT NULL,
  `sort_order` int(11) DEFAULT '0',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Table structure for table `quotes`
--

CREATE TABLE `quotes` (
  `id` bigint(20) NOT NULL,
  `ref_code` varchar(32) DEFAULT NULL,
  `title` varchar(255) NOT NULL,
  `client_name` varchar(150) NOT NULL DEFAULT 'Valued Guest',
  `client_phone` varchar(50) NOT NULL DEFAULT '',
  `travel_dates` varchar(150) NOT NULL DEFAULT 'Flexible Travel Dates',
  `adults` int(11) NOT NULL DEFAULT '2',
  `children` int(11) NOT NULL DEFAULT '0',
  `currency` varchar(10) NOT NULL DEFAULT '₹',
  `discount` decimal(12,2) NOT NULL DEFAULT '0.00',
  `tax_rate` decimal(5,2) NOT NULL DEFAULT '5.00',
  `status` enum('draft','sent','approved','expired','archived') NOT NULL DEFAULT 'draft',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `quotes`
--

INSERT INTO `quotes` (`id`, `ref_code`, `title`, `client_name`, `client_phone`, `travel_dates`, `adults`, `children`, `currency`, `discount`, `tax_rate`, `status`, `created_at`, `updated_at`) VALUES
(2, 'CL2026-DFTG', 'Magical Goa Beach Holiday New', 'Aravind', '+91 9092198970', '12 Dec - 15 Dec', 2, 1, '₹', 500.00, 5.00, 'draft', '2026-11-30 14:54:32', '2026-12-11 04:42:10');

-- --------------------------------------------------------

--
-- Table structure for table `quote_hotels`
--

CREATE TABLE `quote_hotels` (
  `id` bigint(20) NOT NULL,
  `quote_id` bigint(20) NOT NULL,
  `city` varchar(120) NOT NULL,
  `hotel_name` varchar(200) NOT NULL,
  `room_category` varchar(200) NOT NULL DEFAULT '',
  `meal_plan` varchar(150) NOT NULL DEFAULT '',
  `nights` int(11) NOT NULL DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `quote_hotels`
--

INSERT INTO `quote_hotels` (`id`, `quote_id`, `city`, `hotel_name`, `room_category`, `meal_plan`, `nights`) VALUES
(7, 2, 'North Goa', '4-Star Hotel / Resort', '1 Deluxe Room', 'Breakfast Included', 1),
(8, 2, 'South Goa', '4-Star Hotel / Resort', '1 Deluxe Room', 'Breakfast Included', 1);

-- --------------------------------------------------------

--
-- Table structure for table `quote_inclusions_exclusions`
--

CREATE TABLE `quote_inclusions_exclusions` (
  `id` bigint(20) NOT NULL,
  `quote_id` bigint(20) NOT NULL,
  `item_type` varchar(16) NOT NULL,
  `description` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `quote_inclusions_exclusions`
--

INSERT INTO `quote_inclusions_exclusions` (`id`, `quote_id`, `item_type`, `description`) VALUES
(25, 2, 'inclusion', 'Hotel accommodation'),
(26, 2, 'inclusion', 'Breakfast'),
(27, 2, 'inclusion', 'Airport transfers'),
(28, 2, 'inclusion', 'Sightseeing'),
(29, 2, 'inclusion', 'Water sports'),
(30, 2, 'exclusion', 'Flights'),
(31, 2, 'exclusion', 'Lunch & Dinner'),
(32, 2, 'exclusion', 'Personal expenses');

-- --------------------------------------------------------

--
-- Table structure for table `quote_itinerary_days`
--

CREATE TABLE `quote_itinerary_days` (
  `id` bigint(20) NOT NULL,
  `quote_id` bigint(20) NOT NULL,
  `day_label` varchar(40) NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `quote_itinerary_days`
--

INSERT INTO `quote_itinerary_days` (`id`, `quote_id`, `day_label`, `title`, `description`) VALUES
(16, 2, 'Day 1', 'Arrival in Goa', 'Arrive at Goa airport and transfer to your beachside hotel. Evening free to explore Calangute beach.'),
(17, 2, 'Day 2', 'North Goa Exploration', 'Visit Fort Aguada, Vagator Beach, Anjuna Flea Market, and enjoy the vibrant nightlife.'),
(18, 2, 'Day 3', 'Water Sports & Old Goa', 'Morning water sports at Baga Beach. Afternoon visit Basilica of Bom Jesus, Se Cathedral.'),
(19, 2, 'Day 4', 'South Goa Tour', 'Visit Colva Beach, Palolem Beach, and enjoy a sunset boat cruise on Sal River.'),
(20, 2, 'Day 5', 'Departure', 'Check out and transfer to Goa airport for your return flight.');

-- --------------------------------------------------------

--
-- Table structure for table `quote_pricing_items`
--

CREATE TABLE `quote_pricing_items` (
  `id` bigint(20) NOT NULL,
  `quote_id` bigint(20) NOT NULL,
  `label` varchar(255) NOT NULL,
  `quantity` decimal(10,2) NOT NULL DEFAULT '1.00',
  `unit_rate` decimal(12,2) NOT NULL DEFAULT '0.00'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `quote_pricing_items`
--

INSERT INTO `quote_pricing_items` (`id`, `quote_id`, `label`, `quantity`, `unit_rate`) VALUES
(3, 2, 'Package & Accommodation Cost', 2.00, 12999.00);

-- --------------------------------------------------------

--
-- Table structure for table `testimonials`
--

CREATE TABLE `testimonials` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `name` varchar(200) NOT NULL,
  `location` varchar(200) DEFAULT NULL,
  `avatar` varchar(500) DEFAULT NULL,
  `rating` int(11) NOT NULL,
  `review` text NOT NULL,
  `package_id` int(11) DEFAULT NULL,
  `is_approved` tinyint(1) DEFAULT '0',
  `featured` tinyint(1) DEFAULT '0',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `first_name` varchar(100) NOT NULL,
  `last_name` varchar(100) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `avatar` varchar(500) DEFAULT NULL,
  `role` enum('user','admin') DEFAULT 'user',
  `is_active` tinyint(1) DEFAULT '1',
  `reset_token` varchar(255) DEFAULT NULL,
  `reset_token_expiry` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `first_name`, `last_name`, `email`, `password`, `phone`, `avatar`, `role`, `is_active`, `reset_token`, `reset_token_expiry`, `created_at`, `updated_at`) VALUES
(1, 'Admin', 'Credence', 'admin@credenceholidays.com', '$2b$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', NULL, NULL, 'admin', 1, NULL, NULL, '2026-10-27 09:35:14', '2026-10-27 14:56:52');

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_quote_summaries`
-- (See below for the actual view)
--
CREATE TABLE `v_quote_summaries` (
`id` bigint(20)
,`ref_code` varchar(32)
,`title` varchar(255)
,`client_name` varchar(150)
,`client_phone` varchar(50)
,`travel_dates` varchar(150)
,`adults` int(11)
,`children` int(11)
,`currency` varchar(10)
,`status` enum('draft','sent','approved','expired','archived')
,`total_nights` decimal(32,0)
,`total_stays` bigint(21)
,`subtotal` decimal(44,4)
,`discount_applied` decimal(44,4)
,`tax_amount` decimal(48,2)
,`grand_total` decimal(49,2)
,`per_adult_cost` decimal(49,2)
,`created_at` timestamp
,`updated_at` timestamp
);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `bookings`
--
ALTER TABLE `bookings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `booking_ref` (`booking_ref`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `package_id` (`package_id`);

--
-- Indexes for table `contact_messages`
--
ALTER TABLE `contact_messages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `destinations`
--
ALTER TABLE `destinations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Indexes for table `itineraries`
--
ALTER TABLE `itineraries`
  ADD PRIMARY KEY (`id`),
  ADD KEY `package_id` (`package_id`);

--
-- Indexes for table `newsletter_subscribers`
--
ALTER TABLE `newsletter_subscribers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `packages`
--
ALTER TABLE `packages`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`),
  ADD KEY `destination_id` (`destination_id`);

--
-- Indexes for table `package_images`
--
ALTER TABLE `package_images`
  ADD PRIMARY KEY (`id`),
  ADD KEY `package_id` (`package_id`);

--
-- Indexes for table `quotes`
--
ALTER TABLE `quotes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `ref_code` (`ref_code`);

--
-- Indexes for table `quote_hotels`
--
ALTER TABLE `quote_hotels`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `quote_inclusions_exclusions`
--
ALTER TABLE `quote_inclusions_exclusions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `quote_itinerary_days`
--
ALTER TABLE `quote_itinerary_days`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `quote_pricing_items`
--
ALTER TABLE `quote_pricing_items`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `testimonials`
--
ALTER TABLE `testimonials`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `package_id` (`package_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `bookings`
--
ALTER TABLE `bookings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `contact_messages`
--
ALTER TABLE `contact_messages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `destinations`
--
ALTER TABLE `destinations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `itineraries`
--
ALTER TABLE `itineraries`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `newsletter_subscribers`
--
ALTER TABLE `newsletter_subscribers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `packages`
--
ALTER TABLE `packages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `package_images`
--
ALTER TABLE `package_images`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `quotes`
--
ALTER TABLE `quotes`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `quote_hotels`
--
ALTER TABLE `quote_hotels`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `quote_inclusions_exclusions`
--
ALTER TABLE `quote_inclusions_exclusions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT for table `quote_itinerary_days`
--
ALTER TABLE `quote_itinerary_days`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `quote_pricing_items`
--
ALTER TABLE `quote_pricing_items`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `testimonials`
--
ALTER TABLE `testimonials`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

-- --------------------------------------------------------

--
-- Structure for view `v_quote_summaries`
--
DROP TABLE IF EXISTS `v_quote_summaries`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_quote_summaries`  AS SELECT `q`.`id` AS `id`, `q`.`ref_code` AS `ref_code`, `q`.`title` AS `title`, `q`.`client_name` AS `client_name`, `q`.`client_phone` AS `client_phone`, `q`.`travel_dates` AS `travel_dates`, `q`.`adults` AS `adults`, `q`.`children` AS `children`, `q`.`currency` AS `currency`, `q`.`status` AS `status`, coalesce(`n`.`total_nights`,0) AS `total_nights`, coalesce(`n`.`total_stays`,0) AS `total_stays`, coalesce(`p`.`subtotal`,0) AS `subtotal`, least(coalesce(`p`.`subtotal`,0),coalesce(`q`.`discount`,0)) AS `discount_applied`, round((greatest(0,(coalesce(`p`.`subtotal`,0) - least(coalesce(`p`.`subtotal`,0),coalesce(`q`.`discount`,0)))) * (coalesce(`q`.`tax_rate`,0) / 100.0)),2) AS `tax_amount`, round((greatest(0,(coalesce(`p`.`subtotal`,0) - least(coalesce(`p`.`subtotal`,0),coalesce(`q`.`discount`,0)))) * (1 + (coalesce(`q`.`tax_rate`,0) / 100.0))),2) AS `grand_total`, round(((greatest(0,(coalesce(`p`.`subtotal`,0) - least(coalesce(`p`.`subtotal`,0),coalesce(`q`.`discount`,0)))) * (1 + (coalesce(`q`.`tax_rate`,0) / 100.0))) / greatest(1,coalesce(`q`.`adults`,0))),2) AS `per_adult_cost`, `q`.`created_at` AS `created_at`, `q`.`updated_at` AS `updated_at` FROM ((`quotes` `q` left join (select `quote_pricing_items`.`quote_id` AS `quote_id`,coalesce(sum((`quote_pricing_items`.`quantity` * `quote_pricing_items`.`unit_rate`)),0) AS `subtotal` from `quote_pricing_items` group by `quote_pricing_items`.`quote_id`) `p` on((`p`.`quote_id` = `q`.`id`))) left join (select `quote_hotels`.`quote_id` AS `quote_id`,coalesce(sum(`quote_hotels`.`nights`),0) AS `total_nights`,count(0) AS `total_stays` from `quote_hotels` group by `quote_hotels`.`quote_id`) `n` on((`n`.`quote_id` = `q`.`id`))) ;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `bookings`
--
ALTER TABLE `bookings`
  ADD CONSTRAINT `bookings_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `bookings_ibfk_2` FOREIGN KEY (`package_id`) REFERENCES `packages` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `itineraries`
--
ALTER TABLE `itineraries`
  ADD CONSTRAINT `itineraries_ibfk_1` FOREIGN KEY (`package_id`) REFERENCES `packages` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `packages`
--
ALTER TABLE `packages`
  ADD CONSTRAINT `packages_ibfk_1` FOREIGN KEY (`destination_id`) REFERENCES `destinations` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `package_images`
--
ALTER TABLE `package_images`
  ADD CONSTRAINT `package_images_ibfk_1` FOREIGN KEY (`package_id`) REFERENCES `packages` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `testimonials`
--
ALTER TABLE `testimonials`
  ADD CONSTRAINT `testimonials_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `testimonials_ibfk_2` FOREIGN KEY (`package_id`) REFERENCES `packages` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
