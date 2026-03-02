-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: 01 مارس 2026 الساعة 12:45
-- إصدار الخادم: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `my_project`
--

-- --------------------------------------------------------

--
-- بنية الجدول `cart`
--

CREATE TABLE `cart` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `quantity` int(11) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- بنية الجدول `contact_messages`
--

CREATE TABLE `contact_messages` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `phone` varchar(50) DEFAULT NULL,
  `message` text NOT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- بنية الجدول `designers`
--

CREATE TABLE `designers` (
  `id` int(11) NOT NULL,
  `product_name` varchar(255) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `sizes` varchar(255) NOT NULL,
  `image` varchar(255) NOT NULL,
  `designer_name` varchar(255) NOT NULL,
  `designer_email` varchar(150) NOT NULL,
  `designer_phone` varchar(50) NOT NULL,
  `category` varchar(50) DEFAULT 'men',
  `status` varchar(50) DEFAULT 'Pending',
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- إرجاع أو استيراد بيانات الجدول `designers`
--

INSERT INTO `designers` (`id`, `product_name`, `price`, `sizes`, `image`, `designer_name`, `designer_email`, `designer_phone`, `category`, `status`, `created_at`) VALUES
(1, 'shahd', 500.00, 'S,M,L,XL,XXL', 'uploads/1769867797_Screenshot 2026-01-31 155409.png', 'شهد', 'shahdsarhan12@gimel.com', '01551889244', 'women', 'Approved', '2026-01-31 15:56:37');

-- --------------------------------------------------------

--
-- بنية الجدول `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL,
  `shipping` decimal(10,2) NOT NULL,
  `total` decimal(10,2) NOT NULL,
  `full_name` varchar(255) NOT NULL,
  `phone` varchar(50) NOT NULL,
  `email` varchar(150) NOT NULL,
  `country` varchar(100) NOT NULL,
  `city` varchar(100) NOT NULL,
  `address` text NOT NULL,
  `payment_method` varchar(50) NOT NULL,
  `status` varchar(50) DEFAULT 'Pending',
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- بنية الجدول `order_items`
--

CREATE TABLE `order_items` (
  `id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `product_name` varchar(255) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `quantity` int(11) NOT NULL,
  `size` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- بنية الجدول `product`
--

CREATE TABLE `product` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `description` text DEFAULT NULL,
  `sizes` varchar(255) DEFAULT NULL,
  `image` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- إرجاع أو استيراد بيانات الجدول `product`
--

INSERT INTO `product` (`id`, `name`, `price`, `description`, `sizes`, `image`) VALUES
(1, 'shahd', 500.00, 'Designed by شهد. A generic description for this unique piece.', 'S,M,L,XL,XXL', 'uploads/1769867797_Screenshot 2026-01-31 155409.png');

-- --------------------------------------------------------

--
-- بنية الجدول `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `image` varchar(255) NOT NULL,
  `category` varchar(50) DEFAULT 'men',
  `sizes` varchar(255) DEFAULT NULL,
  `seller_name` varchar(255) DEFAULT NULL,
  `seller_phone` varchar(50) DEFAULT NULL,
  `available` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- إرجاع أو استيراد بيانات الجدول `products`
--

INSERT INTO `products` (`id`, `name`, `price`, `image`, `category`, `sizes`, `seller_name`, `seller_phone`, `available`) VALUES
(7, 'soiree', 3000.00, 'uploads/q.jpg', 'women', 'S,M,L,XL,XXL', 'zezenia', '01090039191', 1),
(8, 'soiree', 4000.00, 'uploads/s.jpg', 'women', 'S,M,L,XL,XXL', 'zezenia\r\n\r\n', '01090039191', 1),
(9, 'soiree', 2000.00, 'uploads/w.jpg', 'women', 'S,M,L,XL,XXL', 'zezenia\r\n', ' 01090039191', 1),
(10, 'soiree', 3000.00, 'uploads/e.jpg', 'women', 'S,M,L,XL,XXL', 'اولاد محفوظ', '5516571', 0),
(11, 'soiree', 2500.00, 'uploads/1769872852_download (5).jpg', 'women', 'S,M,L,XL,XXL', 'سامى-ترزي', '5448622', 1),
(12, 'soiree', 2500.00, 'uploads/1769872882_download (6).jpg', 'women', 'S,M,L,XL,XXL', 'الادهم للخياطه', '01221465160', 1),
(13, 'kajol', 750.00, 'uploads/1769873275_WhatsApp Image 2026-01-31 at 4.36.06 PM.jpeg', 'men', 'S,M,L,XL,XXL', 'الادهم للخياطه\r\n\r\n', '01221465160', 1),
(14, 'pantlon', 300.00, 'uploads/1769873414_WhatsApp Image 2026-01-31 at 4.41.00 PM.jpeg', 'men', 'S,M,L,XL,XXL', 'الادهم', '01221465160', 1),
(15, 'kajol', 750.00, 'uploads/1769873561_WhatsApp Image 2026-01-31 at 4.36.06 PM (1).jpeg', 'men', 'S,M,L,XL,XXL', 'الادهم', '01221465160', 1),
(16, 'kajol', 600.00, 'uploads/1769873610_WhatsApp Image 2026-01-31 at 4.36.06 PM (2).jpeg', 'men', 'S,M,L,XL,XXL', 'الادهم', '01221465160', 1),
(17, 'kajol', 800.00, 'uploads/1769873706_WhatsApp Image 2026-01-31 at 4.55.05 PM (2).jpeg', 'men', 'S,M,L,XL,XXL', 'الادهم', '01221465160', 1),
(18, 'kajol', 560.00, 'uploads/1769873738_WhatsApp Image 2026-01-31 at 4.55.06 PM (2).jpeg', 'men', 'S,M,L,XL,XXL', 'الادهم', '01221465160', 1),
(19, 'skirt&amp;tishrt', 600.00, 'uploads/1769873988_download (36).jpg', 'women', 'S,M,L,XL,XXL', 'الادهم', '01221465160', 0),
(20, 'wool cardigan', 600.00, 'uploads/1769874233_download (18).jpg', 'women', 'S,M,L,XL,XXL', 'الادهم', '01221465160', 1),
(21, 'Jeans pants', 500.00, 'uploads/1769874338_download (12).jpg', 'women', 'S,M,L,XL,XXL', 'الادهم', '01221465160', 1),
(22, 'Blazer', 550.00, 'uploads/1769874613_WhatsApp Image 2026-01-31 at 4.40.59 PM.jpeg', 'women', 'S,M,L,XL,XXL', 'الادهم', '01221465160', 1),
(23, 'Suit', 350.00, 'uploads/1769874809_WhatsApp Image 2026-01-31 at 4.45.26 PM.jpeg', 'women', 'S,M,L,XL,XXL', 'الادهم', '01221465160', 1),
(24, 'dress', 450.00, 'uploads/1769874975_download (14).jpg', 'women', 'S,M,L,XL,XXL', 'الادهم', '01221465160', 1),
(25, 'skirt&amp;tishrt', 350.00, 'uploads/t.jpg', 'women', 'S,M,L,XL,XXL', 'الادهم', '01221465160', 1),
(26, 'skirt', 200.00, 'uploads/1769875198_download (30).jpg', 'women', 'S,M,L,XL,XXL', 'سامى-ترزي\r\n', '5448622', 1),
(27, 'kajol', 350.00, 'uploads/1769875258_download (24).jpg', 'men', 'S,M,L,XL,XXL', 'سامى-ترزي\r\n', ' 5448622', 1),
(28, 'Suit', 400.00, 'uploads/1769875336_Plus Size Women Vintage Striped Print Deep Brown Casual Round Neck Long Sleeve Loose Top And Pants 2 Pieces Set.jpg', 'women', 'S,M,L,XL,XXL', 'سامى-ترزي\r\n', '5448622', 1),
(29, 'blouse', 300.00, 'uploads/1769875429_download (34).jpg', 'women', 'S,M,L,XL,XXL', 'سامى-ترزي\r\n', ' 5448622', 1),
(30, 'Suit', 250.00, 'uploads/1769875502_download (32).jpg', 'women', 'S,M,L,XL,XXL', 'سامى-ترزي\r\n', ' 5448622', 1),
(31, 'soiree', 600.00, 'uploads/1769875561_Welcome to SHEIN.jpg', 'women', 'S,M,L,XL,XXL', 'سامى-ترزي\r\n', '5448622', 1),
(32, 'Suit', 350.00, 'uploads/1769875636_order on whatsapp.jpg', 'women', 'S,M,L,XL,XXL', 'ابو اسامه \r\n\r\n', '01205591931', 1),
(33, 'blouse', 350.00, 'uploads/1769875931_Bainha de Ruffle Simples Boho Blusa de Tamanho Grande.jpg', 'women', 'S,M,L,XL,XXL', 'ابو اسامه \r\n', '01205591931', 1),
(34, 'skirt', 300.00, 'uploads/1769876014_download (27).jpg', 'women', 'S,M,L,XL,XXL', 'ابو اسامه \r\n\r\n', ' 01205591931', 1),
(35, 'dress', 350.00, 'uploads/y.jpg', 'women', 'S,M,L,XL,XXL', 'ابو اسامه \r\n', '01205591931', 1),
(36, 'Jeans pants', 500.00, 'uploads/1769876190_download (22).jpg', 'women', 'S,M,L,XL,XXL', 'ابو اسامه \r\n\r\n', '01205591931', 1),
(37, 'blouse', 250.00, 'uploads/1769876249_download (26).jpg', 'women', 'S,M,L,XL,XXL', 'ابو اسامه \r\n\r\n', '01205591931', 1),
(38, 'blouse', 350.00, 'uploads/1769876339_White Collar Gathered Waist Lantern Sleeve Shirt For Women, Lightweight Luxury Style, Slim Fit, Suitable For Early Autumn.jpg', 'women', 'S,M,L,XL,XXL', 'ابو اسامه \r\n\r\n', '01205591931', 1),
(39, 'Suit', 300.00, 'uploads/1769876415_download (23).jpg', 'women', 'S,M,L,XL,XXL', 'ابو اسامه \r\n\r\n\r\n', '01205591931', 1),
(40, 'dress', 600.00, 'uploads/1769876490_download (19).jpg', 'women', 'S,M,L,XL,XXL', 'ابو اسامه \r\n\r\n', '01205591931', 1),
(41, 'skirt', 400.00, 'uploads/1769876516_download (31).jpg', 'women', 'S,M,L,XL,XXL', 'ابو اسامه \r\n\r\n', '01205591931', 1),
(42, 'wool cardigan', 350.00, 'uploads/1769876554_download (28).jpg', 'women', 'S,M,L,XL,XXL', 'ابو اسامه \r\n\r\n', '01205591931', 1),
(43, 'Suit', 460.00, 'uploads/1769876653_download (21).jpg', 'women', 'S,M,L,XL,XXL', 'ابو اسامه \r\n', '01205591931', 1),
(44, 'skirt', 300.00, 'uploads/1769876689_download (20).jpg', 'women', 'S,M,L,XL,XXL', 'الملكه', '01066761880', 1),
(45, 'dress', 490.00, 'uploads/1769876713_download (29).jpg', 'women', 'M,L,XL', 'الملكه', '01066761880', 1),
(46, 'pantlon', 490.00, 'uploads/1769876745_download (16).jpg', 'women', 'S,M,L,XL,XXL', 'الملكه', '01066761880', 1),
(47, 'pantlon', 250.00, 'uploads/1769876775_download (15).jpg', 'women', 'M,L,XL', 'الملكه', '01066761880', 1),
(48, 'trang', 690.00, 'uploads/1769876812_download (25).jpg', 'women', 'S,M,L,XL,XXL', 'الملكه', '01066761880', 1),
(49, 'blouse', 340.00, 'uploads/1769876843_download (11).jpg', 'women', 'S,M,L,XL,XXL', 'الملكه', '01066761880', 1),
(50, 'kajol', 450.00, 'uploads/1769876915_WhatsApp Image 2026-01-31 at 4.55.06 PM (3).jpeg', 'men', 'M,L,XL,XXL', 'الملكه', '01066761880', 1),
(51, 'Suit', 400.00, 'uploads/1770834757_WhatsApp Image 2026-02-10 at 4.26.25 PM.jpeg', 'men', 'S,M,L,XL,XXL', 'jozef\r\n\r\n\r\n', '01273690417', 1),
(52, 'Suit', 300.00, 'uploads/1770834823_WhatsApp Image 2026-02-10 at 4.26.48 PM.jpeg', 'men', 'S,M,L,XL,XXL', 'jozef\r\n\r\n', ' 01273690417', 1),
(53, 'trang', 420.00, 'uploads/1770834922_WhatsApp Image 2026-02-10 at 4.26.31 PM (1).jpeg', 'men', 'S,M,L,XL,XXL', 'jozef\r\n\r\n\r\n', ' 01273690417', 1),
(54, 'kajol', 350.00, 'uploads/1770834982_WhatsApp Image 2026-02-10 at 4.26.31 PM.jpeg', 'men', 'S,M,L,XL,XXL', 'jozef\r\n\r\n', '01273690417', 1),
(55, 'trang', 420.00, 'uploads/1770835012_WhatsApp Image 2026-02-10 at 4.26.28 PM.jpeg', 'men', 'S,M,L,XL,XXL', 'jozef\r\n\r\n', '01273690417', 1),
(56, 'Suit', 500.00, 'uploads/1770835240_WhatsApp Image 2026-02-10 at 4.26.27 PM.jpeg', 'men', 'S,M,L,XL,XXL', 'adham', '01221465160', 1),
(57, 'Suit', 450.00, 'uploads/1770835296_WhatsApp Image 2026-02-10 at 4.26.26 PM.jpeg', 'men', 'S,M,L,XL,XXL', 'adham', '01221465160', 1),
(58, 'Suit', 500.00, 'uploads/1770835323_WhatsApp Image 2026-02-10 at 4.26.23 PM.jpeg', 'men', 'S,M,L,XL,XXL', 'adham', '01221465160', 1),
(59, 'dress', 680.00, 'uploads/1770835346_WhatsApp Image 2026-02-10 at 5.38.21 PM (1).jpeg', 'women', 'S,M,L,XL,XXL', 'adham', '01221465160', 1),
(60, 'dress', 850.00, 'uploads/1770835364_WhatsApp Image 2026-02-10 at 5.38.21 PM.jpeg', 'women', 'S,M,L,XL,XXL', 'adham', '01221465160', 1),
(61, 'dress', 780.00, 'uploads/1770835435_WhatsApp Image 2026-02-10 at 5.38.24 PM (1).jpeg', 'women', 'S,M,L,XL,XXL', 'jozef', '01273690417', 1),
(63, 'badlh', 750.00, 'uploads/1770835527_WhatsApp Image 2026-02-10 at 5.38.19 PM (1).jpeg', 'women', 'S,M,L,XL,XXL', 'jozef', '01273690417', 1),
(64, 'skirt_blouse', 450.00, 'uploads/1770835611_WhatsApp Image 2026-02-10 at 5.38.19 PM.jpeg', 'women', 'S,M,L,XL,XXL', 'jozef', '01273690417', 1),
(65, 'skirt_blouse', 500.00, 'uploads/1770835695_WhatsApp Image 2026-02-10 at 5.38.15 PM (1).jpeg', 'women', 'S,M,L,XL,XXL', 'jozef', '01273690417', 1),
(66, 'skirt_blouse', 520.00, 'uploads/1770835731_WhatsApp Image 2026-02-10 at 5.38.15 PM.jpeg', 'women', 'S,M,L,XL,XXL', 'jozef', '01273690417', 1),
(67, 'kajol', 420.00, 'uploads/1770835775_WhatsApp Image 2026-02-10 at 5.38.14 PM.jpeg', 'women', 'S,M,L,XL,XXL', 'jozef', '01273690417', 1),
(69, 'badlh', 1200.00, 'uploads/1770835898_WhatsApp Image 2026-02-10 at 4.26.50 PM.jpeg', 'women', 'S,M,L,XL,XXL', 'ابو اسامه ', '01205591931', 1),
(70, 'blouse', 200.00, 'uploads/1770836038_WhatsApp Image 2026-02-10 at 5.38.23 PM (1).jpeg', 'women', 'S,M,L,XL,XXL', 'ابو اسامه ', '01205591931', 1);

-- --------------------------------------------------------

--
-- بنية الجدول `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `userName` varchar(100) NOT NULL,
  `emaile` varchar(150) NOT NULL,
  `psaaword` varchar(255) NOT NULL,
  `role` varchar(50) DEFAULT 'user'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- إرجاع أو استيراد بيانات الجدول `users`
--

INSERT INTO `users` (`id`, `userName`, `emaile`, `psaaword`, `role`) VALUES
(1, 'Admin', 'admin@made4u.com', 'shahd sarhan', 'admin'),
(2, 'shahd', 'shahdsarhan12@gimel.com', '$2y$10$oFqCfjQO00nUfykUfFT4BO5XBvlXROJ5vd/kIcS/P6L31.5d9YImm', 'user');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cart`
--
ALTER TABLE `cart`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `contact_messages`
--
ALTER TABLE `contact_messages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `designers`
--
ALTER TABLE `designers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_id` (`order_id`);

--
-- Indexes for table `product`
--
ALTER TABLE `product`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `seller_name` (`id`,`name`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `emaile` (`emaile`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `cart`
--
ALTER TABLE `cart`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `contact_messages`
--
ALTER TABLE `contact_messages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `designers`
--
ALTER TABLE `designers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `product`
--
ALTER TABLE `product`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=71;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- قيود الجداول المُلقاة.
--

--
-- قيود الجداول `cart`
--
ALTER TABLE `cart`
  ADD CONSTRAINT `cart_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `cart_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- قيود الجداول `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
