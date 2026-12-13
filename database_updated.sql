-- MySQL dump 10.13  Distrib 8.0.46, for Linux (x86_64)
--
-- Host: localhost    Database: rs_digital_hub
-- ------------------------------------------------------
-- Server version	8.0.46-0ubuntu0.24.04.6

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `about_us`
--

DROP TABLE IF EXISTS `about_us`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `about_us` (
  `id` int NOT NULL AUTO_INCREMENT,
  `product_type` varchar(50) DEFAULT 'general',
  `title` varchar(200) NOT NULL DEFAULT 'About Us',
  `subtitle` varchar(300) DEFAULT NULL,
  `content` text NOT NULL,
  `mission` text,
  `vision` text,
  `stats_json` json DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_product_type` (`product_type`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `about_us`
--

LOCK TABLES `about_us` WRITE;
/*!40000 ALTER TABLE `about_us` DISABLE KEYS */;
INSERT INTO `about_us` VALUES (1,'general','About RS Digital Hub','Your Trusted Digital Marketplace Since 2026','<p>RS Digital Hub is a premium digital products marketplace dedicated to providing high-quality templates, scripts, eBooks, design assets, and more to creators, developers, and businesses worldwide.</p>\n<p>Founded with a vision to make premium digital resources accessible to everyone, we carefully curate and verify every product on our platform to ensure the highest standards of quality and usability.</p>\n<p>Our team of experts works closely with creators to bring you products that are not only visually stunning but also technically robust and easy to use.</p>','Our mission is to empower creators, entrepreneurs, and businesses with premium digital tools and resources that help them build, grow, and succeed in the digital world.','To become the most trusted and comprehensive digital marketplace in India, known for quality, affordability, and exceptional customer experience.','{\"rating\": \"4.9/5\", \"products\": \"500+\", \"customers\": \"10,000+\", \"downloads\": \"50,000+\"}','2026-12-13 03:40:52');
/*!40000 ALTER TABLE `about_us` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `admin_assets`
--

DROP TABLE IF EXISTS `admin_assets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admin_assets` (
  `id` int NOT NULL AUTO_INCREMENT,
  `asset_type` varchar(50) NOT NULL,
  `file_path` varchar(500) NOT NULL,
  `status` tinyint(1) DEFAULT '1',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `asset_type` (`asset_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admin_assets`
--

LOCK TABLES `admin_assets` WRITE;
/*!40000 ALTER TABLE `admin_assets` DISABLE KEYS */;
/*!40000 ALTER TABLE `admin_assets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cart`
--

DROP TABLE IF EXISTS `cart`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cart` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `product_id` int NOT NULL,
  `quantity` int DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_cart_item` (`user_id`,`product_id`),
  KEY `product_id` (`product_id`),
  CONSTRAINT `cart_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `cart_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cart`
--

LOCK TABLES `cart` WRITE;
/*!40000 ALTER TABLE `cart` DISABLE KEYS */;
/*!40000 ALTER TABLE `cart` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `slug` varchar(100) NOT NULL,
  `description` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `slug` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=52 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES (1,'Full-Stack Web Applications','full-stack-web-applications','Complete web application source code','2026-12-13 03:40:51'),(2,'Frontend Templates','frontend-templates','React, Vue, Next.js, HTML/CSS templates','2026-12-13 03:40:51'),(3,'Backend Scripts & REST APIs','backend-scripts-rest-apis','Node.js, Python, PHP backend code','2026-12-13 03:40:51'),(4,'Mobile App Source Code','mobile-app-source-code','Flutter, React Native, Java/Swift apps','2026-12-13 03:40:51'),(5,'Database Schemas & Firebase','database-schemas-firebase','Database designs and Firebase configs','2026-12-13 03:40:51'),(6,'Automation & Web Scraping','automation-web-scraping','Python, Node.js automation scripts','2026-12-13 03:40:51'),(7,'Browser Extensions Code','browser-extensions','Chrome, Firefox extension source code','2026-12-13 03:40:51'),(8,'WordPress Themes & Plugins','wordpress-themes-plugins','WP themes and plugin source code','2026-12-13 03:40:51'),(9,'UI Component Libraries','ui-component-libraries','Tailwind CSS, Bootstrap component blocks','2026-12-13 03:40:51'),(10,'Game Development Scripts','game-development-scripts','Unity, Unreal, Godot game assets','2026-12-13 03:40:51'),(11,'Micro-SaaS Tools & Web Apps','micro-saas-tools','Ready-to-deploy SaaS applications','2026-12-13 03:40:51'),(12,'Desktop Applications','desktop-applications','Windows, macOS desktop software','2026-12-13 03:40:51'),(13,'IT Utilities & Recovery Tools','it-utilities-recovery','System recovery and IT tools','2026-12-13 03:40:51'),(14,'Command Line Interface Tools','cli-tools','Terminal and CLI utilities','2026-12-13 03:40:51'),(15,'Cybersecurity & Pentesting','cybersecurity-pentesting','Security testing and pentest scripts','2026-12-13 03:40:51'),(16,'UI/UX Kits & Figma Files','ui-ux-kits-figma','Design system kits and Figma files','2026-12-13 03:40:51'),(17,'Vector Graphics & Logos','vector-graphics-logos','SVG logos and vector designs','2026-12-13 03:40:51'),(18,'Social Media Kits & Canva','social-media-kits','Instagram, Facebook, Canva templates','2026-12-13 03:40:51'),(19,'Custom Fonts & Typography','custom-fonts-typography','Font families and typography sets','2026-12-13 03:40:51'),(20,'3D Models, Textures & Shaders','3d-models-textures','3D assets for games and renders','2026-12-13 03:40:51'),(21,'Presentation Slides','presentation-slides','PowerPoint, Google Slides templates','2026-12-13 03:40:51'),(22,'Branding & Mockups','branding-mockups','Brand identity and mockup templates','2026-12-13 03:40:51'),(23,'E-books & Tech Guides','ebooks-tech-guides','Digital books and technical documentation','2026-12-13 03:40:51'),(24,'Online Video Courses','online-video-courses','Video courses and bootcamp content','2026-12-13 03:40:51'),(25,'Interview Prep & DSA','interview-prep-dsa','Coding interview preparation materials','2026-12-13 03:40:51'),(26,'Cheatsheets & Reference','cheatsheets-reference','Quick reference guides and cheatsheets','2026-12-13 03:40:51'),(27,'Research Papers & Studies','research-papers','Technical research and case studies','2026-12-13 03:40:51'),(28,'Notion Dashboards','notion-dashboards','Notion workspace templates','2026-12-13 03:40:51'),(29,'Excel & Sheets Trackers','excel-sheets-trackers','Spreadsheet templates and trackers','2026-12-13 03:40:51'),(30,'Project Management','project-management','PM templates and frameworks','2026-12-13 03:40:51'),(31,'Resume & Cover Letters','resume-cover-letters','Professional resume templates','2026-12-13 03:40:51'),(32,'Digital Planners & Journals','digital-planners','Digital planning and journal layouts','2026-12-13 03:40:51'),(33,'Mobile & Desktop Wallpapers','wallpapers','Dark, Neon, Cyberpunk wallpapers','2026-12-13 03:40:51'),(34,'Custom App Icon Packs','app-icon-packs','iOS and Android icon sets','2026-12-13 03:40:51'),(35,'Print-on-Demand Arts','print-on-demand-arts','Poster and merchandise designs','2026-12-13 03:40:51'),(36,'Stream Overlays & Twitch','stream-overlays','Twitch and streaming overlays','2026-12-13 03:40:51'),(37,'Concept Art & Paintings','concept-art','Digital artwork and paintings','2026-12-13 03:40:51'),(38,'Royalty-Free Background Music','background-music','BGM for videos and projects','2026-12-13 03:40:51'),(39,'Sound Effects (SFX)','sound-effects','SFX for videos, games, and apps','2026-12-13 03:40:51'),(40,'Instrumental Beats & Tracks','instrumental-beats','Beats and backing tracks','2026-12-13 03:40:51'),(41,'Podcast Intros & Jingles','podcast-intros','Podcast audio assets','2026-12-13 03:40:51'),(42,'Vocal Samples & Synth Presets','vocal-samples-synth','Serum, Massive presets and samples','2026-12-13 03:40:51'),(43,'High-Resolution Stock Photos','stock-photos','Professional stock photography','2026-12-13 03:40:51'),(44,'4K/HD Video B-Roll','video-broll','Stock video footage','2026-12-13 03:40:51'),(45,'Video Transitions & LUTS','video-transitions-luts','Premiere, After Effects transitions','2026-12-13 03:40:51'),(46,'Motion Graphics Templates','motion-graphics','After Effects motion templates','2026-12-13 03:40:51'),(47,'Animated Backgrounds','animated-backgrounds','Looping animated backgrounds','2026-12-13 03:40:51'),(48,'Private Communities & Discord','private-communities','Discord server access','2026-12-13 03:40:51'),(49,'Subscription Asset Libraries','subscription-libraries','Recurring asset access','2026-12-13 03:40:51'),(50,'Mastermind Groups & Forums','mastermind-groups','Premium forum access','2026-12-13 03:40:51'),(51,'Exclusive Newsletters','exclusive-newsletters','Premium newsletter subscriptions','2026-12-13 03:40:51');
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contact_messages`
--

DROP TABLE IF EXISTS `contact_messages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `contact_messages` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `subject` varchar(200) NOT NULL,
  `message` text NOT NULL,
  `is_read` tinyint(1) DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_read` (`is_read`),
  KEY `idx_created` (`created_at`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contact_messages`
--

LOCK TABLES `contact_messages` WRITE;
/*!40000 ALTER TABLE `contact_messages` DISABLE KEYS */;
INSERT INTO `contact_messages` VALUES (1,'Super Admin','dellofficial795@gmail.com','red','d',0,'2026-12-13 04:45:25');
/*!40000 ALTER TABLE `contact_messages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `coupons`
--

DROP TABLE IF EXISTS `coupons`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `coupons` (
  `id` int NOT NULL AUTO_INCREMENT,
  `code` varchar(50) NOT NULL,
  `type` enum('percentage','flat') NOT NULL,
  `value` decimal(10,2) NOT NULL,
  `min_order_amount` decimal(10,2) DEFAULT '0.00',
  `max_discount` decimal(10,2) DEFAULT NULL,
  `usage_limit` int DEFAULT NULL,
  `used_count` int DEFAULT '0',
  `status` enum('active','expired','disabled') DEFAULT 'active',
  `expires_at` timestamp NULL DEFAULT NULL,
  `developer_id` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `code` (`code`),
  KEY `idx_coupon_developer` (`developer_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `coupons`
--

LOCK TABLES `coupons` WRITE;
/*!40000 ALTER TABLE `coupons` DISABLE KEYS */;
INSERT INTO `coupons` VALUES (1,'RS100','percentage',50.00,0.00,NULL,1,1,'active',NULL,NULL,'2026-12-13 04:08:23');
/*!40000 ALTER TABLE `coupons` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `developer_documents`
--

DROP TABLE IF EXISTS `developer_documents`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `developer_documents` (
  `id` int NOT NULL AUTO_INCREMENT,
  `developer_id` int NOT NULL,
  `document_type` varchar(50) NOT NULL,
  `file_path` varchar(500) DEFAULT NULL,
  `status` varchar(20) DEFAULT 'generated',
  `generated_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_dev_doc` (`developer_id`,`document_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `developer_documents`
--

LOCK TABLES `developer_documents` WRITE;
/*!40000 ALTER TABLE `developer_documents` DISABLE KEYS */;
/*!40000 ALTER TABLE `developer_documents` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `document_templates`
--

DROP TABLE IF EXISTS `document_templates`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `document_templates` (
  `id` int NOT NULL AUTO_INCREMENT,
  `type` varchar(50) NOT NULL,
  `title` varchar(255) NOT NULL,
  `body_content` text,
  `status` tinyint(1) DEFAULT '1',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `type` (`type`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `document_templates`
--

LOCK TABLES `document_templates` WRITE;
/*!40000 ALTER TABLE `document_templates` DISABLE KEYS */;
INSERT INTO `document_templates` VALUES (1,'agreement','Developer Agreement','<h3>DEVELOPER AGREEMENT</h3>\n<p>This Agreement is entered into on {{join_date}} by and between <strong>{{company_name}}</strong> (hereinafter referred to as \"Company\") and <strong>{{developer_name}}</strong> (hereinafter referred to as \"Developer\").</p>\n<h4>1. Engagement</h4>\n<p>The Developer agrees to list and sell digital products on the Company\'s platform under the <strong>{{plan_name}}</strong> plan.</p>\n<h4>2. Rights and Obligations</h4>\n<p>The Developer retains all intellectual property rights to their products. The Company is granted a non-exclusive right to list, promote, and sell the Developer\'s products on the platform.</p>\n<h4>3. Revenue Sharing</h4>\n<p>Revenue from sales shall be shared as per the terms of the selected plan. The Company shall process payments and disburse the Developer\'s share as per the payment schedule.</p>\n<h4>4. Term and Termination</h4>\n<p>This agreement shall remain in effect for the duration of the Developer\'s active subscription. Either party may terminate this agreement with 30 days written notice.</p>\n<h4>5. Confidentiality</h4>\n<p>The Developer agrees to keep all non-public information about the Company\'s operations and business practices confidential.</p>\n<p style=\"text-align:center;margin-top:15px\"><strong>IN WITNESS WHEREOF</strong>, the parties have executed this Agreement as of the date first written above.</p>',1,'2026-12-13 09:12:55','2026-12-13 09:12:55'),(2,'joining_letter','Joining Letter','<h3>JOINING LETTER</h3>\n<p>Date: {{join_date}}</p>\n<p>To,<br><strong>{{developer_name}}</strong><br>{{developer_email}}</p>\n<p>Dear <strong>{{developer_name}}</strong>,</p>\n<p>We are pleased to welcome you as a <strong>Developer</strong> on the <strong>{{company_name}}</strong> platform.</p>\n<p>Your developer account has been activated under the <strong>{{plan_name}}</strong> plan. You are now authorized to list, manage, and sell your digital products through our platform.</p>\n<h4>Key Details</h4>\n<ul>\n<li><strong>Developer Name:</strong> {{developer_name}}</li>\n<li><strong>Email:</strong> {{developer_email}}</li>\n<li><strong>Plan:</strong> {{plan_name}}</li>\n<li><strong>Joining Date:</strong> {{join_date}}</li>\n</ul>\n<p>Please review the developer guidelines and agreement for complete terms and conditions. We look forward to a successful partnership.</p>\n<p>Welcome aboard!</p>\n<p style=\"margin-top:20px\">Sincerely,<br><strong>{{company_name}}</strong></p>',1,'2026-12-13 09:12:55','2026-12-13 09:12:55');
/*!40000 ALTER TABLE `document_templates` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `downloads`
--

DROP TABLE IF EXISTS `downloads`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `downloads` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `product_id` int NOT NULL,
  `product_file_id` int DEFAULT NULL,
  `order_id` int NOT NULL,
  `download_token` varchar(100) NOT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `download_count` int DEFAULT '0',
  `ip_address` varchar(45) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `download_token` (`download_token`),
  KEY `user_id` (`user_id`),
  KEY `product_id` (`product_id`),
  KEY `order_id` (`order_id`),
  CONSTRAINT `downloads_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `downloads_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  CONSTRAINT `downloads_ibfk_3` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `downloads`
--

LOCK TABLES `downloads` WRITE;
/*!40000 ALTER TABLE `downloads` DISABLE KEYS */;
INSERT INTO `downloads` VALUES (1,1,2,NULL,4,'d23043432cda225642d726f77ebc3c0e84a81cdf','2026-12-16 05:14:31',5,NULL,'2026-12-13 05:14:31');
/*!40000 ALTER TABLE `downloads` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `faqs`
--

DROP TABLE IF EXISTS `faqs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `faqs` (
  `id` int NOT NULL AUTO_INCREMENT,
  `question` varchar(255) NOT NULL,
  `answer` text NOT NULL,
  `status` enum('active','hidden') DEFAULT 'active',
  `sort_order` int DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `faqs`
--

LOCK TABLES `faqs` WRITE;
/*!40000 ALTER TABLE `faqs` DISABLE KEYS */;
INSERT INTO `faqs` VALUES (1,'How do I download my purchased product?','After successful payment, you can download your product from the Orders page. You will also receive a download link via email.','active',1,'2026-12-13 03:40:52'),(2,'What payment methods do you accept?','We accept payments via Stripe, PayPal, and Razorpay. The available options will be shown at checkout.','active',2,'2026-12-13 03:40:52'),(3,'Can I get a refund?','Refund requests can be submitted through our support ticket system. Each request is reviewed on a case-by-case basis.','active',3,'2026-12-13 03:40:52'),(4,'How many times can I download a product?','You can download each purchased product up to 5 times within 48 hours of purchase.','active',4,'2026-12-13 03:40:52'),(5,'Do you offer technical support?','Yes, we provide technical support through our ticket system. Submit a ticket and our team will assist you.','active',5,'2026-12-13 03:40:52');
/*!40000 ALTER TABLE `faqs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `guidelines`
--

DROP TABLE IF EXISTS `guidelines`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `guidelines` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `content` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `guidelines`
--

LOCK TABLES `guidelines` WRITE;
/*!40000 ALTER TABLE `guidelines` DISABLE KEYS */;
/*!40000 ALTER TABLE `guidelines` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `messages`
--

DROP TABLE IF EXISTS `messages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `messages` (
  `id` int NOT NULL AUTO_INCREMENT,
  `sender_id` int NOT NULL,
  `receiver_id` int NOT NULL,
  `subject` varchar(255) NOT NULL,
  `body` text NOT NULL,
  `is_read` tinyint(1) DEFAULT '0',
  `is_archived` tinyint(1) DEFAULT '0',
  `attachment_path` varchar(500) DEFAULT NULL,
  `parent_message_id` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_sender` (`sender_id`),
  KEY `idx_receiver` (`receiver_id`),
  KEY `idx_read` (`is_read`),
  KEY `idx_archived` (`is_archived`),
  KEY `idx_parent` (`parent_message_id`),
  CONSTRAINT `messages_ibfk_1` FOREIGN KEY (`sender_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `messages_ibfk_2` FOREIGN KEY (`receiver_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `messages_ibfk_3` FOREIGN KEY (`parent_message_id`) REFERENCES `messages` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `messages`
--

LOCK TABLES `messages` WRITE;
/*!40000 ALTER TABLE `messages` DISABLE KEYS */;
/*!40000 ALTER TABLE `messages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notices`
--

DROP TABLE IF EXISTS `notices`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notices` (
  `id` int NOT NULL AUTO_INCREMENT,
  `product_type` varchar(50) DEFAULT 'general',
  `title` varchar(200) NOT NULL,
  `content` text NOT NULL,
  `priority` enum('info','warning','urgent','success') DEFAULT 'info',
  `status` enum('active','draft','expired') DEFAULT 'active',
  `display_from` datetime DEFAULT NULL,
  `display_to` datetime DEFAULT NULL,
  `pinned` tinyint(1) DEFAULT '0',
  `created_by` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_status` (`status`),
  KEY `idx_priority` (`priority`),
  KEY `idx_product_type` (`product_type`),
  KEY `idx_display_dates` (`display_from`,`display_to`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notices`
--

LOCK TABLES `notices` WRITE;
/*!40000 ALTER TABLE `notices` DISABLE KEYS */;
INSERT INTO `notices` VALUES (1,'general','Welcome to RS Digital Hub!','We are excited to launch our new digital marketplace. Explore our collection of premium products at affordable prices. Use code <strong>LAUNCH20</strong> for 20% off on your first purchase!','success','active',NULL,NULL,1,NULL,'2026-12-13 03:40:52','2026-12-13 03:40:52'),(2,'general','New Products Added Weekly','We add new products every week. Check back regularly or subscribe to our newsletter to stay updated on the latest additions.','info','active',NULL,NULL,0,NULL,'2026-12-13 03:40:52','2026-12-13 03:40:52'),(3,'general','Scheduled Maintenance on May 25','Our platform will undergo scheduled maintenance on May 25, 2026 from 2:00 AM to 4:00 AM IST. Services may be temporarily unavailable during this period.','warning','active',NULL,NULL,1,NULL,'2026-12-13 03:40:52','2026-12-13 03:40:52'),(4,'general','Report Any Issues Immediately','If you face any issues with downloads or payments, please raise a support ticket immediately. Our team responds within 24 hours.','urgent','active',NULL,NULL,0,NULL,'2026-12-13 03:40:52','2026-12-13 03:40:52');
/*!40000 ALTER TABLE `notices` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_items`
--

DROP TABLE IF EXISTS `order_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_items` (
  `id` int NOT NULL AUTO_INCREMENT,
  `order_id` int NOT NULL,
  `product_id` int NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `quantity` int NOT NULL DEFAULT '1',
  `payment_status` enum('pending','completed','failed','refunded') NOT NULL DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `order_id` (`order_id`),
  KEY `product_id` (`product_id`),
  CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_items`
--

LOCK TABLES `order_items` WRITE;
/*!40000 ALTER TABLE `order_items` DISABLE KEYS */;
INSERT INTO `order_items` VALUES (1,2,1,5.00,1,'pending','2026-12-13 04:37:03'),(2,3,1,5.00,1,'pending','2026-12-13 04:38:02'),(3,4,2,6.00,1,'completed','2026-12-13 05:13:50');
/*!40000 ALTER TABLE `order_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `id` int NOT NULL AUTO_INCREMENT,
  `order_number` varchar(50) NOT NULL,
  `user_id` int NOT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `discount_amount` decimal(10,2) DEFAULT '0.00',
  `tax_amount` decimal(10,2) DEFAULT '0.00',
  `final_amount` decimal(10,2) NOT NULL,
  `payment_method` varchar(50) DEFAULT NULL,
  `payment_status` enum('pending','completed','failed','refunded') DEFAULT 'pending',
  `transaction_id` varchar(100) DEFAULT NULL,
  `coupon_code` varchar(50) DEFAULT NULL,
  `status` enum('pending','completed','cancelled') DEFAULT 'pending',
  `invoice_template_version` varchar(32) DEFAULT 'current',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `order_number` (`order_number`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (2,'RS-20261213-9539EB5F',1,5.00,0.00,0.00,5.00,'razorpay','pending','plink_UBP4U9X5FKUxag','','pending','current','2026-12-13 04:37:03','2026-12-13 04:43:52'),(3,'RS-20261213-57292A2C',1,5.00,0.00,0.00,5.00,'razorpay','pending','plink_UBOyLqH4iDq982','','pending','current','2026-12-13 04:38:02','2026-12-13 04:38:04'),(4,'RS-20261213-B510C811',1,6.00,3.00,0.00,3.00,'razorpay','completed','plink_UBPaA8eQTKfCm9','RS100','completed','current','2026-12-13 05:13:50','2026-12-13 05:14:31');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `password_resets`
--

DROP TABLE IF EXISTS `password_resets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `password_resets` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `token` varchar(100) NOT NULL,
  `expires_at` timestamp NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `token` (`token`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `password_resets_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `password_resets`
--

LOCK TABLES `password_resets` WRITE;
/*!40000 ALTER TABLE `password_resets` DISABLE KEYS */;
/*!40000 ALTER TABLE `password_resets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `plan_features`
--

DROP TABLE IF EXISTS `plan_features`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `plan_features` (
  `id` int NOT NULL AUTO_INCREMENT,
  `plan_name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `feature_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_enabled` tinyint(1) NOT NULL DEFAULT '0',
  `feature_value` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_plan_feature` (`plan_name`,`feature_name`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `plan_features`
--

LOCK TABLES `plan_features` WRITE;
/*!40000 ALTER TABLE `plan_features` DISABLE KEYS */;
INSERT INTO `plan_features` VALUES (1,'starter','projects_limit',1,'1 Project'),(2,'starter','downloads_limit',1,'50 Downloads/Month'),(3,'starter','basic_support',1,NULL),(4,'starter','analytics',0,NULL),(5,'starter','api_access',0,NULL),(6,'starter','white_label',0,NULL),(7,'starter','priority_support',0,NULL),(8,'business','projects_limit',1,'5 Projects'),(9,'business','downloads_limit',1,'500 Downloads/Month'),(10,'business','basic_support',1,NULL),(11,'business','analytics',1,NULL),(12,'business','api_access',0,NULL),(13,'business','white_label',0,NULL),(14,'business','priority_support',1,NULL),(15,'professional','projects_limit',1,'Unlimited'),(16,'professional','downloads_limit',1,'Unlimited'),(17,'professional','basic_support',1,NULL),(18,'professional','analytics',1,NULL),(19,'professional','api_access',1,NULL),(20,'professional','white_label',1,NULL),(21,'professional','priority_support',1,NULL);
/*!40000 ALTER TABLE `plan_features` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `policies`
--

DROP TABLE IF EXISTS `policies`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `policies` (
  `id` int NOT NULL AUTO_INCREMENT,
  `product_type` varchar(50) DEFAULT 'general',
  `slug` varchar(100) NOT NULL,
  `title` varchar(200) NOT NULL,
  `content` text NOT NULL,
  `status` enum('active','draft') DEFAULT 'active',
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `slug` (`slug`),
  KEY `idx_product_type` (`product_type`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `policies`
--

LOCK TABLES `policies` WRITE;
/*!40000 ALTER TABLE `policies` DISABLE KEYS */;
INSERT INTO `policies` VALUES (1,'general','privacy-policy','Privacy Policy','<h2>Privacy Policy</h2><p>Last updated: May 21, 2026</p><h3>1. Information We Collect</h3><p>We collect information you provide directly to us, including name, email address, and payment information when you create an account or make a purchase.</p><h3>2. How We Use Your Information</h3><p>We use the information we collect to process transactions, send order confirmations, provide customer support, and improve our services.</p><h3>3. Information Sharing</h3><p>We do not sell, trade, or rent your personal information to third parties. We may share information with trusted service providers who assist us in operating our website.</p><h3>4. Data Security</h3><p>We implement appropriate security measures to protect your personal information against unauthorized access, alteration, or disclosure.</p><h3>5. Cookies</h3><p>We use cookies to enhance your browsing experience and analyze site traffic. You can control cookie settings through your browser preferences.</p><h3>6. Contact Us</h3><p>If you have questions about this Privacy Policy, please contact us at privacy@rsdigitalhub.com</p>','active','2026-12-13 03:40:52','2026-12-13 03:40:52'),(2,'general','terms-and-conditions','Terms and Conditions','<h2>Terms and Conditions</h2><p>Last updated: May 21, 2026</p><h3>1. Acceptance of Terms</h3><p>By accessing and using RS Digital Hub, you accept and agree to be bound by these Terms and Conditions.</p><h3>2. Digital Products</h3><p>All products sold on our platform are digital downloads. Upon successful payment, you will receive instant access to download your purchased products.</p><h3>3. License Agreement</h3><p>Purchased products are licensed for personal use only. You may not redistribute, resell, or share purchased products with others without explicit permission.</p><h3>4. User Accounts</h3><p>You are responsible for maintaining the confidentiality of your account credentials. You agree to accept responsibility for all activities that occur under your account.</p><h3>5. Prohibited Activities</h3><p>You may not use our platform for any illegal purposes, upload malicious content, or attempt to gain unauthorized access to our systems.</p><h3>6. Limitation of Liability</h3><p>RS Digital Hub shall not be liable for any indirect, incidental, or consequential damages arising from the use of our products or services.</p><h3>7. Changes to Terms</h3><p>We reserve the right to modify these terms at any time. Continued use of our platform constitutes acceptance of updated terms.</p>','active','2026-12-13 03:40:52','2026-12-13 03:40:52'),(3,'general','refund-cancellation-policy','Refund and Cancellation Policy','<h2>Refund and Cancellation Policy</h2><p>Last updated: May 21, 2026</p><h3>1. Refund Eligibility</h3><p>Due to the digital nature of our products, refunds are generally not provided once a download has been initiated. However, we evaluate refund requests on a case-by-case basis.</p><h3>2. Refund Requests</h3><p>To request a refund, please submit a support ticket within 7 days of purchase with a detailed explanation of your issue.</p><h3>3. Valid Refund Reasons</h3><ul><li>Product does not match its description</li><li>Technical issues preventing download or use</li><li>Duplicate purchase</li><li>Product is defective or corrupted</li></ul><h3>4. Non-Refundable Items</h3><p>Products that have been downloaded and used are generally non-refundable. Custom orders and personalized products are also non-refundable.</p><h3>5. Refund Processing</h3><p>Approved refunds will be processed within 5-7 business days to your original payment method.</p><h3>6. Cancellation</h3><p>You may cancel your order before the download link is accessed. Contact support immediately for cancellations.</p>','active','2026-12-13 03:40:52','2026-12-13 03:40:52'),(4,'general','shipping-delivery-policy','Shipping and Delivery Policy','<h2>Shipping and Delivery Policy</h2><p>Last updated: May 21, 2026</p><h3>1. Digital Delivery</h3><p>All products on RS Digital Hub are digital downloads. There is no physical shipping involved.</p><h3>2. Instant Access</h3><p>Upon successful payment, you will receive immediate access to download your purchased products from your account dashboard.</p><h3>3. Download Links</h3><p>Download links are valid for 48 hours from the time of purchase and can be used up to 5 times. After expiry, you can request a new link from your account.</p><h3>4. Email Delivery</h3><p>You will also receive download links via email. Please check your spam folder if you do not receive the email within 5 minutes.</p><h3>5. File Formats</h3><p>Products are delivered in standard digital formats (ZIP, PDF, etc.). Ensure you have appropriate software to open the files.</p><h3>6. Delivery Issues</h3><p>If you experience any issues with downloading your product, please contact our support team immediately for assistance.</p>','active','2026-12-13 03:40:52','2026-12-13 03:40:52'),(5,'general','copyright-dmca-policy','Copyright and DMCA Policy','<h2>Copyright and DMCA Policy</h2><p>Last updated: May 21, 2026</p><h3>1. Copyright Notice</h3><p>All content on RS Digital Hub, including text, graphics, logos, and digital products, is protected by copyright laws and is the property of RS Digital Hub or its content suppliers.</p><h3>2. User Content</h3><p>Users who upload content to our platform warrant that they own or have permission to distribute such content. Users retain ownership of their original content.</p><h3>3. DMCA Takedown</h3><p>If you believe that your copyrighted work has been copied in a way that constitutes copyright infringement, please submit a DMCA notice to our designated agent.</p><h3>4. DMCA Notice Requirements</h3><p>Your notice must include: identification of the copyrighted work, identification of the infringing material, your contact information, a statement of good faith belief, and a statement under penalty of perjury.</p><h3>5. Counter-Notice</h3><p>If you believe your content was wrongly removed, you may submit a counter-notice. We will restore the content within 10-14 business days unless the copyright owner files a court action.</p><h3>6. Repeat Infringers</h3><p>We reserve the right to terminate accounts of users who are found to be repeat infringers of copyright.</p><h3>7. Contact</h3><p>DMCA inquiries: dmca@rsdigitalhub.com</p>','active','2026-12-13 03:40:52','2026-12-13 03:40:52'),(6,'general','license','License','<h2>License</h2><p>Last updated: May 23, 2026</p><h3>1. General Terms</h3><p>By purchasing and downloading any product from RS Digital Hub, you agree to the terms of this license. Each product is protected by copyright and intellectual property laws.</p><h3>2. Regular License</h3><p>A Regular License grants you the right to use the purchased product for a single personal or commercial project. You may not resell, sublicense, or redistribute the product in its original form.</p><ul><li>Use in one end product for yourself or a client</li><li>End product cannot be sold or given away for free</li><li>You may not claim the product as your own work</li></ul><h3>3. Extended License</h3><p>An Extended License allows for multiple use cases, including use in products that are sold to end users. Contact us for extended licensing options.</p><h3>4. What You Cannot Do</h3><ul><li>Resell or redistribute the product as-is</li><li>Share your download link with others</li><li>Use the product in a way that violates applicable laws</li><li>Remove copyright or attribution notices</li></ul><h3>5. Developer License</h3><p>Developers who create and sell products on our platform retain full ownership of their work. By uploading products, you grant RS Digital Hub a license to distribute your products to customers.</p><h3>6. Termination</h3><p>This license terminates automatically if you violate any of its terms. Upon termination, you must destroy all copies of the product in your possession.</p><h3>7. Contact</h3><p>For licensing inquiries: license@rsdigitalhub.com</p>','active','2026-12-13 03:40:52','2026-12-13 03:40:52');
/*!40000 ALTER TABLE `policies` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_files`
--

DROP TABLE IF EXISTS `product_files`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_files` (
  `id` int NOT NULL AUTO_INCREMENT,
  `product_id` int NOT NULL,
  `title` varchar(255) NOT NULL,
  `file_path` varchar(255) NOT NULL DEFAULT '',
  `file_name` varchar(255) NOT NULL DEFAULT '',
  `file_size` varchar(50) NOT NULL DEFAULT '',
  `file_url` varchar(500) NOT NULL DEFAULT '',
  `version` varchar(100) NOT NULL DEFAULT '',
  `sort_order` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `download_count` int NOT NULL DEFAULT '0',
  `download_limit` int NOT NULL DEFAULT '0',
  `download_expiry_hours` int NOT NULL DEFAULT '0',
  `is_paid` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`id`),
  KEY `idx_product_id` (`product_id`),
  KEY `idx_sort` (`product_id`,`sort_order`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_files`
--

LOCK TABLES `product_files` WRITE;
/*!40000 ALTER TABLE `product_files` DISABLE KEYS */;
/*!40000 ALTER TABLE `product_files` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `id` int NOT NULL AUTO_INCREMENT,
  `developer_id` int DEFAULT NULL,
  `title` varchar(200) NOT NULL,
  `slug` varchar(200) NOT NULL,
  `description` text,
  `short_description` varchar(500) DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `sale_price` decimal(10,2) DEFAULT NULL,
  `is_free` tinyint(1) DEFAULT '0',
  `category_id` int DEFAULT NULL,
  `product_type` varchar(50) DEFAULT 'general',
  `file_path` varchar(255) NOT NULL,
  `file_name` varchar(255) DEFAULT NULL,
  `file_size` varchar(50) DEFAULT NULL,
  `file_url` varchar(500) DEFAULT NULL,
  `screenshots` json DEFAULT NULL,
  `image_url` varchar(500) DEFAULT NULL,
  `demo_url` varchar(255) DEFAULT NULL,
  `status` enum('pending','active','inactive','draft') NOT NULL DEFAULT 'pending',
  `download_limit` int DEFAULT '5',
  `download_expiry_hours` int DEFAULT '48',
  `views` int DEFAULT '0',
  `sales_count` int DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `slug` (`slug`),
  KEY `category_id` (`category_id`),
  KEY `idx_product_type` (`product_type`),
  KEY `idx_developer_id` (`developer_id`),
  CONSTRAINT `products_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL,
  CONSTRAINT `products_ibfk_2` FOREIGN KEY (`developer_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (1,NULL,'nbff','nbff','gfds','fg',5.00,NULL,0,NULL,'general','products/sample_product.zip','sample_product.zip','External',NULL,'[]','http://localhost:8000/admin/products.php?action=add','','active',5,48,1,0,'2026-12-13 04:09:46','2026-12-13 05:18:19'),(2,NULL,'dfdgvhb','dfdgvhb','vcvx','hvg',6.00,NULL,0,NULL,'general','products/sample_product.zip','sample_product.zip','External','https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR7qGpLc05r0IA2rz4wHuFZauTGFsrFyPMekL2rbtnbuw&s','[]','https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR7qGpLc05r0IA2rz4wHuFZauTGFsrFyPMekL2rbtnbuw&s','','active',5,48,0,0,'2026-12-13 04:10:11','2026-12-13 05:19:37');
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sessions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `session_token` varchar(128) NOT NULL,
  `ip` varchar(45) DEFAULT NULL,
  `user_agent` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `last_activity` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `is_active` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`id`),
  UNIQUE KEY `session_token` (`session_token`),
  KEY `idx_user_active` (`user_id`,`is_active`),
  KEY `idx_last_activity` (`last_activity`),
  CONSTRAINT `sessions_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sessions`
--

LOCK TABLES `sessions` WRITE;
/*!40000 ALTER TABLE `sessions` DISABLE KEYS */;
INSERT INTO `sessions` VALUES (1,1,'cd7be6dd86f2749db2f66ffb78a9d60aa46d37933fee2dc2cc15503689618f11','127.0.0.1','Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36','2026-12-13 03:49:06','2026-12-13 03:58:07',0),(2,3,'5841d0ca4da7b7d2e04d3b2977874b70cdeab02d6c1a6f7489ed89d2e038c69d','127.0.0.1','Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36','2026-12-13 03:59:25','2026-12-13 03:59:45',0),(3,4,'1e8425328140d925deeeefb95448c12e83e2ffba79d4e1d94d42db6e48651a3b','127.0.0.1','Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36','2026-12-13 04:00:34','2026-12-13 04:02:42',0),(4,1,'77c2acf43a0803946024e5105b3ceca54d141e9e257d4afa5a184f3f68971de7','127.0.0.1','Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36','2026-12-13 04:02:49','2026-12-13 04:03:52',0),(5,4,'c3ef270031a30dfc7f91d53b891e3a05047d926feaceb6eae0fd5b2e8fa5eac6','127.0.0.1','Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36','2026-12-13 04:04:01','2026-12-13 04:06:43',0),(6,1,'a939500f46b6186578951bb0415d1732856efdaeb59897a62fce2ee87303aa99','127.0.0.1','Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36','2026-12-13 04:06:49','2026-12-13 04:47:02',0),(7,1,'6214959837ea210478d925298173ef1989df060870ff9e54c4d8562439bc50df','127.0.0.1','Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36','2026-12-13 04:47:21','2026-12-13 05:20:10',1),(8,1,'dfe90c650ae5782e877988f4bbd263c05463cdb26de9d0ef601749e832a31ca6','127.0.0.1','','2026-12-13 05:24:25','2026-12-13 05:24:36',1),(9,4,'5dcdd111189db32f7b353437e4e8762a5372b86442662424d7f8daebf0ce43b3','127.0.0.1','','2026-12-13 05:24:37','2026-12-13 05:24:56',1);
/*!40000 ALTER TABLE `sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `settings`
--

DROP TABLE IF EXISTS `settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `settings` (
  `id` int NOT NULL AUTO_INCREMENT,
  `setting_key` varchar(100) NOT NULL,
  `setting_value` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `setting_key` (`setting_key`)
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `settings`
--

LOCK TABLES `settings` WRITE;
/*!40000 ALTER TABLE `settings` DISABLE KEYS */;
INSERT INTO `settings` VALUES (1,'site_name','RS Digital Hub','2026-12-13 03:40:51','2026-12-13 03:40:51'),(2,'site_logo','','2026-12-13 03:40:51','2026-12-13 03:40:51'),(3,'site_footer_text','© 2026 RS Digital Hub. All rights reserved.','2026-12-13 03:40:51','2026-12-13 03:40:51'),(4,'currency','INR','2026-12-13 03:40:51','2026-12-13 03:40:51'),(5,'currency_symbol','₹','2026-12-13 03:40:51','2026-12-13 03:40:51'),(6,'tax_percentage','0','2026-12-13 03:40:51','2026-12-13 03:40:51'),(7,'tax_type','GST','2026-12-13 03:40:51','2026-12-13 03:40:51'),(8,'payment_gateway','stripe','2026-12-13 03:40:51','2026-12-13 03:40:51'),(9,'stripe_publishable_key','','2026-12-13 03:40:51','2026-12-13 03:40:51'),(10,'stripe_secret_key','','2026-12-13 03:40:51','2026-12-13 03:40:51'),(11,'razorpay_key_id','rzp_test_Ssox5pF23f89kU','2026-12-13 03:40:51','2026-12-13 04:25:00'),(12,'razorpay_key_secret','okfL7im4djdDQmhZYwSJFnt8','2026-12-13 03:40:51','2026-12-13 04:25:00'),(13,'paypal_client_id','','2026-12-13 03:40:51','2026-12-13 03:40:51'),(14,'paypal_client_secret','','2026-12-13 03:40:51','2026-12-13 03:40:51'),(15,'email_from','noreply@rsdigitalhub.com','2026-12-13 03:40:51','2026-12-13 03:40:51'),(16,'email_from_name','RS Digital Hub','2026-12-13 03:40:51','2026-12-13 03:40:51'),(17,'download_expiry_hours','48','2026-12-13 03:40:51','2026-12-13 03:40:51'),(18,'download_limit','5','2026-12-13 03:40:51','2026-12-13 03:40:51'),(19,'contact_email','support@rsdigitalhub.com','2026-12-13 03:40:51','2026-12-13 03:40:51'),(20,'contact_phone','+91 9876543210','2026-12-13 03:40:51','2026-12-13 03:40:51'),(21,'contact_address','New Delhi, India','2026-12-13 03:40:51','2026-12-13 03:40:51'),(22,'contact_hours','Monday - Saturday: 10AM - 7PM IST','2026-12-13 03:40:51','2026-12-13 03:40:51'),(23,'contact_map_embed','','2026-12-13 03:40:51','2026-12-13 03:40:51'),(24,'default_invoice_template','current','2026-12-13 03:44:53','2026-12-13 03:44:53'),(25,'admin_signature_text','Rohit Kumar','2026-12-13 04:07:23','2026-12-13 04:07:23'),(30,'razorpay_mode','test','2026-12-13 04:25:00','2026-12-13 04:25:00');
/*!40000 ALTER TABLE `settings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `social_links`
--

DROP TABLE IF EXISTS `social_links`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `social_links` (
  `id` int NOT NULL AUTO_INCREMENT,
  `product_type` varchar(50) DEFAULT 'general',
  `platform` varchar(50) NOT NULL,
  `icon_svg` text,
  `url` varchar(500) NOT NULL DEFAULT '',
  `label` varchar(100) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT '1',
  `sort_order` int DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_platform_section` (`platform`,`product_type`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `social_links`
--

LOCK TABLES `social_links` WRITE;
/*!40000 ALTER TABLE `social_links` DISABLE KEYS */;
INSERT INTO `social_links` VALUES (1,'general','facebook',NULL,'https://facebook.com/','Facebook',1,1,'2026-12-13 03:40:52','2026-12-13 03:40:52'),(2,'general','instagram',NULL,'https://instagram.com/','Instagram',1,2,'2026-12-13 03:40:52','2026-12-13 03:40:52'),(3,'general','twitter',NULL,'https://twitter.com/','Twitter / X',1,3,'2026-12-13 03:40:52','2026-12-13 03:40:52'),(4,'general','youtube',NULL,'https://youtube.com/','YouTube',1,4,'2026-12-13 03:40:52','2026-12-13 03:40:52'),(5,'general','linkedin',NULL,'https://linkedin.com/','LinkedIn',1,5,'2026-12-13 03:40:52','2026-12-13 03:40:52'),(6,'general','telegram',NULL,'https://t.me/','Telegram',1,6,'2026-12-13 03:40:52','2026-12-13 03:40:52'),(7,'general','whatsapp',NULL,'https://wa.me/91','WhatsApp',1,7,'2026-12-13 03:40:52','2026-12-13 03:40:52'),(8,'general','github',NULL,'https://github.com/','GitHub',1,8,'2026-12-13 03:40:52','2026-12-13 03:40:52'),(9,'general','pinterest',NULL,'https://pinterest.com/','Pinterest',1,9,'2026-12-13 03:40:52','2026-12-13 03:40:52'),(10,'general','threads',NULL,'https://threads.net/','Threads',1,10,'2026-12-13 03:40:52','2026-12-13 03:40:52');
/*!40000 ALTER TABLE `social_links` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `subscription_invoices`
--

DROP TABLE IF EXISTS `subscription_invoices`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `subscription_invoices` (
  `id` int NOT NULL AUTO_INCREMENT,
  `subscription_id` int NOT NULL,
  `invoice_number` varchar(100) NOT NULL,
  `invoice_path` varchar(255) DEFAULT NULL,
  `invoice_template_version` varchar(32) DEFAULT 'current',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `subscription_id` (`subscription_id`),
  CONSTRAINT `subscription_invoices_ibfk_1` FOREIGN KEY (`subscription_id`) REFERENCES `subscriptions` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `subscription_invoices`
--

LOCK TABLES `subscription_invoices` WRITE;
/*!40000 ALTER TABLE `subscription_invoices` DISABLE KEYS */;
INSERT INTO `subscription_invoices` VALUES (1,1,'INV-PROFESSIONAL-00001','invoices/generate_invoice.php?id=1','current','2026-12-13 04:03:48');
/*!40000 ALTER TABLE `subscription_invoices` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `subscriptions`
--

DROP TABLE IF EXISTS `subscriptions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `subscriptions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `developer_id` int NOT NULL,
  `plan_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `amount` decimal(10,2) NOT NULL DEFAULT '0.00',
  `purchase_date` datetime DEFAULT NULL,
  `expiry_date` datetime DEFAULT NULL,
  `status` enum('pending','active','expired','cancelled') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `invoice_template_version` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT 'current',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_developer_id` (`developer_id`),
  KEY `idx_status_expiry` (`status`,`expiry_date`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `subscriptions`
--

LOCK TABLES `subscriptions` WRITE;
/*!40000 ALTER TABLE `subscriptions` DISABLE KEYS */;
INSERT INTO `subscriptions` VALUES (1,4,'professional',0.00,'2026-12-13 09:33:48','2027-01-12 09:33:48','active','current','2026-12-13 04:02:22');
/*!40000 ALTER TABLE `subscriptions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `testimonials`
--

DROP TABLE IF EXISTS `testimonials`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `testimonials` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `email` varchar(150) DEFAULT NULL,
  `message` text NOT NULL,
  `rating` int DEFAULT '5',
  `sort_order` int DEFAULT '0',
  `status` enum('active','pending','hidden') DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `testimonials`
--

LOCK TABLES `testimonials` WRITE;
/*!40000 ALTER TABLE `testimonials` DISABLE KEYS */;
INSERT INTO `testimonials` VALUES (1,'John Doe','john@example.com','Amazing products! The templates saved me hours of work.',5,0,'active','2026-12-13 03:40:53'),(2,'Jane Smith','jane@example.com','Great quality digital products. Highly recommended!',5,0,'active','2026-12-13 03:40:53'),(3,'Mike Johnson','mike@example.com','Excellent customer support and fast downloads.',4,0,'active','2026-12-13 03:40:53');
/*!40000 ALTER TABLE `testimonials` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ticket_replies`
--

DROP TABLE IF EXISTS `ticket_replies`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ticket_replies` (
  `id` int NOT NULL AUTO_INCREMENT,
  `ticket_id` int NOT NULL,
  `user_id` int NOT NULL,
  `message` text NOT NULL,
  `is_admin` tinyint(1) DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `ticket_id` (`ticket_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `ticket_replies_ibfk_1` FOREIGN KEY (`ticket_id`) REFERENCES `tickets` (`id`) ON DELETE CASCADE,
  CONSTRAINT `ticket_replies_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ticket_replies`
--

LOCK TABLES `ticket_replies` WRITE;
/*!40000 ALTER TABLE `ticket_replies` DISABLE KEYS */;
/*!40000 ALTER TABLE `ticket_replies` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tickets`
--

DROP TABLE IF EXISTS `tickets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tickets` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `subject` varchar(200) NOT NULL,
  `message` text NOT NULL,
  `status` enum('open','in_progress','closed') DEFAULT 'open',
  `priority` enum('low','medium','high') DEFAULT 'medium',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `tickets_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tickets`
--

LOCK TABLES `tickets` WRITE;
/*!40000 ALTER TABLE `tickets` DISABLE KEYS */;
INSERT INTO `tickets` VALUES (1,1,'Contact: red','From: Super Admin (dellofficial795@gmail.com)\n\nd','open','medium','2026-12-13 04:45:25','2026-12-13 04:45:25');
/*!40000 ALTER TABLE `tickets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('user','admin','super_admin','developer') DEFAULT 'user',
  `status` enum('active','blocked') DEFAULT 'active',
  `avatar` varchar(255) DEFAULT NULL,
  `store_name` varchar(200) DEFAULT NULL,
  `store_slug` varchar(200) DEFAULT NULL,
  `store_description` text,
  `payout_method` varchar(50) DEFAULT NULL,
  `account_holder` varchar(200) DEFAULT NULL,
  `bank_name` varchar(200) DEFAULT NULL,
  `account_number` varchar(100) DEFAULT NULL,
  `ifsc_code` varchar(50) DEFAULT NULL,
  `upi_id` varchar(200) DEFAULT NULL,
  `payout_paypal_email` varchar(200) DEFAULT NULL,
  `payout_razorpay_id` varchar(200) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `profile_status` varchar(20) DEFAULT 'incomplete',
  `father_name` varchar(255) DEFAULT NULL,
  `mobile` varchar(20) DEFAULT NULL,
  `address` text,
  `dob` date DEFAULT NULL,
  `gender` varchar(10) DEFAULT NULL,
  `nationality` varchar(100) DEFAULT NULL,
  `occupation` varchar(255) DEFAULT NULL,
  `id_proof_file` varchar(255) DEFAULT NULL,
  `registration_no` varchar(50) DEFAULT NULL,
  `profile_completed_at` datetime DEFAULT NULL,
  `razorpay_key_id` varchar(100) DEFAULT NULL,
  `razorpay_key_secret` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`),
  KEY `idx_role` (`role`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Super Admin','dellofficial795@gmail.com','$2y$10$AuQ7mmei8Z/pHTGsIBzOCusQDPSJt8eQbnfOAMlDLHU5a3lrXMepy','super_admin','active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-12-13 03:40:51','2026-12-13 03:47:17','incomplete',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),(3,'Rohit Kumar','rk77368@gmail.com','$2y$10$QOAXhHCJpWmd3w2vTAN6x.7ejAaonuAgv1IutUJKDRuUzfrQiVXHa','user','active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-12-13 03:59:25','2026-12-13 03:59:25','incomplete',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),(4,'Rahul','rk7736806@gmail.com','$2y$10$Uy.of3VwzASQJdvg.2HtbeUslMD9egGpbquNzukFUrPo9G0ojftma','developer','active',NULL,'RS','rs-6b1e1862aadde',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-12-13 04:00:34','2026-12-13 04:47:39','incomplete',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL);
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-13 10:55:40
