-- MySQL dump 10.13  Distrib 8.4.13, for Win64 (x86_64)
--
-- Host: localhost    Database: food_app
-- ------------------------------------------------------
-- Server version	8.4.13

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
-- Table structure for table `cart_order_items`
--

DROP TABLE IF EXISTS `cart_order_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cart_order_items` (
  `id` int NOT NULL AUTO_INCREMENT,
  `order_id` int NOT NULL,
  `item_name` varchar(100) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `quantity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `order_id` (`order_id`),
  CONSTRAINT `cart_order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `cart_orders` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cart_order_items`
--

LOCK TABLES `cart_order_items` WRITE;
/*!40000 ALTER TABLE `cart_order_items` DISABLE KEYS */;

/*!40000 ALTER TABLE `cart_order_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cart_orders`
--

DROP TABLE IF EXISTS `cart_orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cart_orders` (
  `id` int NOT NULL AUTO_INCREMENT,
  `total` decimal(10,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `customer` varchar(100) DEFAULT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cart_orders`
--

LOCK TABLES `cart_orders` WRITE;
/*!40000 ALTER TABLE `cart_orders` DISABLE KEYS */;

/*!40000 ALTER TABLE `cart_orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `menu`
--

DROP TABLE IF EXISTS `menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `menu` (
  `menu_id` int NOT NULL AUTO_INCREMENT,
  `restaurant_id` int NOT NULL,
  `item_name` varchar(100) NOT NULL,
  `price` decimal(8,2) NOT NULL,
  PRIMARY KEY (`menu_id`),
  KEY `restaurant_id` (`restaurant_id`),
  CONSTRAINT `menu_ibfk_1` FOREIGN KEY (`restaurant_id`) REFERENCES `restaurant` (`restaurant_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menu`
--

LOCK TABLES `menu` WRITE;
/*!40000 ALTER TABLE `menu` DISABLE KEYS */;
INSERT INTO `menu` VALUES (1,1,'Masala Dosa',80.00),(2,1,'Idli',40.00),(3,2,'Margherita Pizza',199.00),(4,2,'Garlic Bread',99.00);
/*!40000 ALTER TABLE `menu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `menu_item`
--

DROP TABLE IF EXISTS `menu_item`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `menu_item` (
  `item_id` int NOT NULL AUTO_INCREMENT,
  `restaurant_id` int NOT NULL,
  `item_name` varchar(100) NOT NULL,
  `price` decimal(6,2) NOT NULL,
  PRIMARY KEY (`item_id`),
  KEY `restaurant_id` (`restaurant_id`),
  CONSTRAINT `menu_item_ibfk_1` FOREIGN KEY (`restaurant_id`) REFERENCES `restaurant` (`restaurant_id`)
) ENGINE=InnoDB AUTO_INCREMENT=61 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menu_item`
--

LOCK TABLES `menu_item` WRITE;
/*!40000 ALTER TABLE `menu_item` DISABLE KEYS */;
INSERT INTO `menu_item` VALUES (1,1,'Masala Dosa',80.00),(2,1,'Idli Vada',60.00),(3,2,'Margherita Pizza',199.00),(4,2,'Pasta Alfredo',220.00),(5,3,'Chicken Biryani',220.00),(6,3,'Veg Biryani',160.00),(7,4,'Hakka Noodles',140.00),(8,4,'Veg Manchurian',130.00),(9,5,'Gulab Jamun',70.00),(10,5,'Chocolate Brownie',120.00),(11,6,'Veg Burger',99.00),(12,6,'Chicken Burger',149.00),(13,7,'Veg Tacos',130.00),(14,7,'Nachos',110.00),(15,8,'Paneer Butter Masala',210.00),(16,8,'Butter Naan',45.00),(17,9,'Veg Sushi',250.00),(18,9,'Salmon Sushi',350.00),(19,10,'Mango Shake',90.00),(20,10,'Fresh Lime Soda',50.00),(21,1,'Rava Dosa',90.00),(22,1,'Pongal',70.00),(23,1,'Filter Coffee',30.00),(24,2,'Farmhouse Pizza',249.00),(25,2,'Garlic Bread',120.00),(26,2,'Tiramisu',180.00),(27,3,'Mutton Biryani',320.00),(28,3,'Paneer Biryani',190.00),(29,3,'Chicken 65',180.00),(30,4,'Veg Fried Rice',140.00),(31,4,'Spring Rolls',120.00),(32,4,'Manchow Soup',90.00),(33,5,'Rasmalai',90.00),(34,5,'Ice Cream Sundae',130.00),(35,5,'Cheesecake',160.00),(36,6,'Cheese Burger',129.00),(37,6,'Slider Burger',150.00),(38,6,'Double Cheese Burger',180.00),(39,7,'Chicken Tacos',160.00),(40,7,'Burrito',180.00),(41,7,'Quesadilla',170.00),(42,8,'Dal Makhani',170.00),(43,8,'Chole Bhature',130.00),(44,8,'Sweet Lassi',60.00),(45,9,'Tempura Roll',280.00),(46,9,'Miso Soup',120.00),(47,9,'Ramen',260.00),(48,10,'Orange Juice',70.00),(49,10,'Watermelon Juice',60.00),(50,10,'Strawberry Smoothie',110.00),(51,1,'Uttapam',80.00),(52,2,'Lasagne',240.00),(53,3,'Egg Biryani',180.00),(54,4,'Dumplings',150.00),(55,5,'Double Ka Meetha',100.00),(56,6,'Fish Burger',170.00),(57,7,'Churros',140.00),(58,8,'Samosa',40.00),(59,9,'Mochi',180.00),(60,10,'Mojito',120.00);
/*!40000 ALTER TABLE `menu_item` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `restaurant`
--

DROP TABLE IF EXISTS `restaurant`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `restaurant` (
  `restaurant_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `cuisine` varchar(50) DEFAULT NULL,
  `rating` decimal(2,1) DEFAULT NULL,
  PRIMARY KEY (`restaurant_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `restaurant`
--

LOCK TABLES `restaurant` WRITE;
/*!40000 ALTER TABLE `restaurant` DISABLE KEYS */;
INSERT INTO `restaurant` VALUES (1,'Spice Hub','South Indian',4.5),(2,'Pizza Point','Italian',4.2),(3,'Biryani House','Hyderabadi',4.6),(4,'Dragon Wok','Chinese',4.3),(5,'Sweet Tooth','Desserts',4.4),(6,'Burger Barn','American',4.1),(7,'Taco Town','Mexican',4.0),(8,'Punjabi Dhaba','North Indian',4.7),(9,'Sushi Story','Japanese',4.5),(10,'Juice Junction','Beverages',4.3);
/*!40000 ALTER TABLE `restaurant` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-27 18:23:57
