-- MySQL dump 10.13  Distrib 8.0.36, for Linux (x86_64)
--
-- Host: localhost    Database: smart_inventory
-- ------------------------------------------------------
-- Server version	8.0.42-0ubuntu0.22.04.2

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories` (
  `category_id` int NOT NULL AUTO_INCREMENT,
  `category_name` varchar(100) NOT NULL,
  PRIMARY KEY (`category_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES (1,'Electronics'),(2,'Computers'),(3,'Mobile Accessories'),(4,'Home Appliances'),(5,'Networking');
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inventory`
--

DROP TABLE IF EXISTS `inventory`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `inventory` (
  `inventory_id` int NOT NULL AUTO_INCREMENT,
  `product_id` int NOT NULL,
  `warehouse_id` int NOT NULL,
  `stock_on_hand` int NOT NULL DEFAULT '0',
  `reorder_level` int NOT NULL DEFAULT '10',
  `safety_stock` int NOT NULL DEFAULT '5',
  `last_updated` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`inventory_id`),
  UNIQUE KEY `product_id` (`product_id`,`warehouse_id`),
  KEY `warehouse_id` (`warehouse_id`),
  CONSTRAINT `inventory_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`),
  CONSTRAINT `inventory_ibfk_2` FOREIGN KEY (`warehouse_id`) REFERENCES `warehouses` (`warehouse_id`),
  CONSTRAINT `inventory_chk_1` CHECK ((`stock_on_hand` >= 0)),
  CONSTRAINT `inventory_chk_2` CHECK ((`reorder_level` >= 0)),
  CONSTRAINT `inventory_chk_3` CHECK ((`safety_stock` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inventory`
--

LOCK TABLES `inventory` WRITE;
/*!40000 ALTER TABLE `inventory` DISABLE KEYS */;
INSERT INTO `inventory` VALUES (1,1,1,70,15,5,'2026-12-09 12:01:51'),(2,2,1,17,10,5,'2026-12-08 05:23:54'),(3,3,1,13,12,5,'2026-12-08 05:23:54'),(4,4,2,30,15,5,'2026-12-08 05:23:54'),(5,5,2,23,20,8,'2026-12-08 05:23:54'),(6,6,2,40,15,5,'2026-12-08 05:23:54'),(7,7,3,18,10,5,'2026-12-08 05:23:54'),(8,8,3,50,20,10,'2026-12-08 05:23:54'),(9,9,3,35,15,5,'2026-12-08 05:23:54'),(10,10,1,12,10,5,'2026-12-08 05:23:54');
/*!40000 ALTER TABLE `inventory` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_prevent_negative_stock` BEFORE UPDATE ON `inventory` FOR EACH ROW BEGIN
    IF NEW.stock_on_hand < 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Stock cannot be negative';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_inventory_update` AFTER UPDATE ON `inventory` FOR EACH ROW BEGIN
    IF OLD.stock_on_hand <> NEW.stock_on_hand THEN
        INSERT INTO inventory_audit (
            product_id,
            warehouse_id,
            old_stock,
            new_stock
        )
        VALUES (
            NEW.product_id,
            NEW.warehouse_id,
            OLD.stock_on_hand,
            NEW.stock_on_hand
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `inventory_audit`
--

DROP TABLE IF EXISTS `inventory_audit`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `inventory_audit` (
  `audit_id` int NOT NULL AUTO_INCREMENT,
  `product_id` int NOT NULL,
  `warehouse_id` int NOT NULL,
  `old_stock` int NOT NULL,
  `new_stock` int NOT NULL,
  `change_date` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`audit_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inventory_audit`
--

LOCK TABLES `inventory_audit` WRITE;
/*!40000 ALTER TABLE `inventory_audit` DISABLE KEYS */;
INSERT INTO `inventory_audit` VALUES (1,1,1,53,58,'2026-12-08 11:50:20'),(2,1,1,58,60,'2026-12-08 11:52:38'),(3,1,1,60,70,'2026-12-09 12:01:51');
/*!40000 ALTER TABLE `inventory_audit` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `product_id` int NOT NULL AUTO_INCREMENT,
  `product_name` varchar(100) NOT NULL,
  `category_id` int DEFAULT NULL,
  `supplier_id` int DEFAULT NULL,
  `unit_price` decimal(10,2) DEFAULT NULL,
  `unit_cost` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`product_id`),
  KEY `category_id` (`category_id`),
  KEY `supplier_id` (`supplier_id`),
  KEY `idx_name` (`product_name`),
  CONSTRAINT `products_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`category_id`),
  CONSTRAINT `products_ibfk_2` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`supplier_id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (1,'Dell Laptop',2,1,65000.00,52000.00),(2,'HP Laptop',2,2,60000.00,48000.00),(3,'Samsung Mobile',1,3,30000.00,24000.00),(4,'iPhone',1,4,80000.00,68000.00),(5,'Wireless Mouse',3,1,800.00,400.00),(6,'Keyboard',3,2,1500.00,900.00),(7,'Smart TV',4,3,45000.00,35000.00),(8,'WiFi Router',5,4,2500.00,1600.00),(9,'Bluetooth Speaker',3,5,3000.00,1800.00),(10,'Washing Machine',4,5,28000.00,22000.00),(11,'Lenovo Laptop',2,1,55000.00,45000.00);
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `purchase_order_items`
--

DROP TABLE IF EXISTS `purchase_order_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `purchase_order_items` (
  `po_item_id` int NOT NULL AUTO_INCREMENT,
  `po_id` int NOT NULL,
  `product_id` int NOT NULL,
  `quantity_ordered` int NOT NULL,
  `quantity_received` int DEFAULT '0',
  `unit_cost` decimal(10,2) NOT NULL,
  PRIMARY KEY (`po_item_id`),
  UNIQUE KEY `po_id` (`po_id`,`product_id`),
  KEY `product_id` (`product_id`),
  CONSTRAINT `purchase_order_items_ibfk_1` FOREIGN KEY (`po_id`) REFERENCES `purchase_orders` (`po_id`),
  CONSTRAINT `purchase_order_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`),
  CONSTRAINT `purchase_order_items_chk_1` CHECK ((`quantity_ordered` > 0)),
  CONSTRAINT `purchase_order_items_chk_2` CHECK ((`quantity_received` >= 0)),
  CONSTRAINT `purchase_order_items_chk_3` CHECK ((`quantity_received` <= `quantity_ordered`))
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `purchase_order_items`
--

LOCK TABLES `purchase_order_items` WRITE;
/*!40000 ALTER TABLE `purchase_order_items` DISABLE KEYS */;
INSERT INTO `purchase_order_items` VALUES (1,1,4,20,20,68000.00),(2,2,5,15,15,400.00),(3,3,7,30,0,35000.00),(4,4,1,20,8,52000.00);
/*!40000 ALTER TABLE `purchase_order_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `purchase_orders`
--

DROP TABLE IF EXISTS `purchase_orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `purchase_orders` (
  `po_id` int NOT NULL AUTO_INCREMENT,
  `supplier_id` int NOT NULL,
  `warehouse_id` int NOT NULL,
  `order_date` date NOT NULL,
  `expected_date` date DEFAULT NULL,
  `actual_date` date DEFAULT NULL,
  `status` varchar(30) DEFAULT 'PENDING',
  PRIMARY KEY (`po_id`),
  KEY `supplier_id` (`supplier_id`),
  KEY `warehouse_id` (`warehouse_id`),
  CONSTRAINT `purchase_orders_ibfk_1` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`supplier_id`),
  CONSTRAINT `purchase_orders_ibfk_2` FOREIGN KEY (`warehouse_id`) REFERENCES `warehouses` (`warehouse_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `purchase_orders`
--

LOCK TABLES `purchase_orders` WRITE;
/*!40000 ALTER TABLE `purchase_orders` DISABLE KEYS */;
INSERT INTO `purchase_orders` VALUES (1,4,2,'2026-11-05','2026-11-13','2026-11-12','RECEIVED'),(2,1,2,'2026-11-08','2026-11-15','2026-11-15','RECEIVED'),(3,3,3,'2026-11-20','2026-11-25',NULL,'PENDING'),(4,1,1,'2026-12-08','2026-12-15',NULL,'PARTIALLY_RECEIVED');
/*!40000 ALTER TABLE `purchase_orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sales`
--

DROP TABLE IF EXISTS `sales`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sales` (
  `sale_id` int NOT NULL AUTO_INCREMENT,
  `customer_name` varchar(100) NOT NULL,
  `sale_date` datetime DEFAULT CURRENT_TIMESTAMP,
  `warehouse_id` int NOT NULL,
  `total_amount` decimal(12,2) DEFAULT '0.00',
  `status` varchar(20) DEFAULT 'PENDING',
  PRIMARY KEY (`sale_id`),
  KEY `warehouse_id` (`warehouse_id`),
  CONSTRAINT `sales_ibfk_1` FOREIGN KEY (`warehouse_id`) REFERENCES `warehouses` (`warehouse_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sales`
--

LOCK TABLES `sales` WRITE;
/*!40000 ALTER TABLE `sales` DISABLE KEYS */;
INSERT INTO `sales` VALUES (1,'Rahul','2026-11-10 10:30:00',1,505000.00,'COMPLETED'),(2,'Priya','2026-11-12 14:15:00',1,60000.00,'COMPLETED'),(3,'Arun','2026-11-15 11:00:00',2,0.00,'PENDING'),(4,'Rahul','2026-12-08 13:48:14',1,130000.00,'COMPLETED');
/*!40000 ALTER TABLE `sales` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sales_details`
--

DROP TABLE IF EXISTS `sales_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sales_details` (
  `sale_detail_id` int NOT NULL AUTO_INCREMENT,
  `sale_id` int NOT NULL,
  `product_id` int NOT NULL,
  `quantity` int NOT NULL,
  `unit_price` decimal(10,2) NOT NULL,
  PRIMARY KEY (`sale_detail_id`),
  KEY `sale_id` (`sale_id`),
  KEY `product_id` (`product_id`),
  CONSTRAINT `sales_details_ibfk_1` FOREIGN KEY (`sale_id`) REFERENCES `sales` (`sale_id`),
  CONSTRAINT `sales_details_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`),
  CONSTRAINT `sales_details_chk_1` CHECK ((`quantity` > 0)),
  CONSTRAINT `sales_details_chk_2` CHECK ((`unit_price` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sales_details`
--

LOCK TABLES `sales_details` WRITE;
/*!40000 ALTER TABLE `sales_details` DISABLE KEYS */;
INSERT INTO `sales_details` VALUES (1,1,1,5,65000.00),(2,1,2,3,60000.00),(3,2,3,2,30000.00),(4,4,1,2,65000.00);
/*!40000 ALTER TABLE `sales_details` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stock_transactions`
--

DROP TABLE IF EXISTS `stock_transactions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `stock_transactions` (
  `transaction_id` int NOT NULL AUTO_INCREMENT,
  `product_id` int NOT NULL,
  `warehouse_id` int NOT NULL,
  `movement_type` varchar(10) NOT NULL,
  `quantity` int NOT NULL,
  `reference_type` varchar(30) DEFAULT NULL,
  `reference_id` int DEFAULT NULL,
  `transaction_date` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`transaction_id`),
  KEY `product_id` (`product_id`),
  KEY `warehouse_id` (`warehouse_id`),
  CONSTRAINT `stock_transactions_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`),
  CONSTRAINT `stock_transactions_ibfk_2` FOREIGN KEY (`warehouse_id`) REFERENCES `warehouses` (`warehouse_id`),
  CONSTRAINT `stock_transactions_chk_1` CHECK ((`movement_type` in (_utf8mb4'IN',_utf8mb4'OUT'))),
  CONSTRAINT `stock_transactions_chk_2` CHECK ((`quantity` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stock_transactions`
--

LOCK TABLES `stock_transactions` WRITE;
/*!40000 ALTER TABLE `stock_transactions` DISABLE KEYS */;
INSERT INTO `stock_transactions` VALUES (1,1,1,'IN',30,'OPENING_BALANCE',NULL,'2026-12-08 05:27:33'),(2,2,1,'IN',20,'OPENING_BALANCE',NULL,'2026-12-08 05:27:33'),(3,3,1,'IN',15,'OPENING_BALANCE',NULL,'2026-12-08 05:27:33'),(4,4,2,'IN',10,'OPENING_BALANCE',NULL,'2026-12-08 05:27:33'),(5,5,2,'IN',8,'OPENING_BALANCE',NULL,'2026-12-08 05:27:33'),(6,6,2,'IN',40,'OPENING_BALANCE',NULL,'2026-12-08 05:27:33'),(7,7,3,'IN',18,'OPENING_BALANCE',NULL,'2026-12-08 05:27:33'),(8,8,3,'IN',50,'OPENING_BALANCE',NULL,'2026-12-08 05:27:33'),(9,9,3,'IN',35,'OPENING_BALANCE',NULL,'2026-12-08 05:27:33'),(10,10,1,'IN',12,'OPENING_BALANCE',NULL,'2026-12-08 05:27:33'),(11,1,1,'OUT',5,'SALE',1,'2026-12-08 05:28:07'),(12,2,1,'OUT',3,'SALE',1,'2026-12-08 05:28:07'),(13,3,1,'OUT',2,'SALE',2,'2026-12-08 05:28:07'),(14,4,2,'IN',20,'PURCHASE',1,'2026-12-08 05:28:23'),(15,5,2,'IN',15,'PURCHASE',2,'2026-12-08 05:28:23'),(16,1,1,'IN',15,'PURCHASE',NULL,'2026-12-08 07:50:49'),(17,1,1,'OUT',8,'SALE',NULL,'2026-12-08 08:00:04'),(18,1,1,'OUT',2,'SALE',4,'2026-12-08 08:18:14'),(19,1,1,'IN',8,'PURCHASE',4,'2026-12-08 08:37:05'),(20,1,1,'IN',22,'STOCK_RECONCILIATION',NULL,'2026-12-09 12:22:16'),(21,1,1,'IN',10,'STOCK_RECONCILIATION',NULL,'2026-12-09 12:28:04');
/*!40000 ALTER TABLE `stock_transactions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `suppliers`
--

DROP TABLE IF EXISTS `suppliers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `suppliers` (
  `supplier_id` int NOT NULL AUTO_INCREMENT,
  `supplier_name` varchar(100) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `city` varchar(50) DEFAULT NULL,
  `lead_time_days` int DEFAULT NULL,
  PRIMARY KEY (`supplier_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `suppliers`
--

LOCK TABLES `suppliers` WRITE;
/*!40000 ALTER TABLE `suppliers` DISABLE KEYS */;
INSERT INTO `suppliers` VALUES (1,'Tech Solutions','tech@gmail.com','9876500001','Hyderabad',4),(2,'Digital World','digital@gmail.com','9876500002','Chennai',6),(3,'Smart Electronics','smart@gmail.com','9876500003','Bangalore',5),(4,'Global Gadgets','global@gmail.com','9876500004','Mumbai',8),(5,'Prime Distributors','prime@gmail.com','9876500005','Delhi',7);
/*!40000 ALTER TABLE `suppliers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `vw_current_stock`
--

DROP TABLE IF EXISTS `vw_current_stock`;
/*!50001 DROP VIEW IF EXISTS `vw_current_stock`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_current_stock` AS SELECT 
 1 AS `product_id`,
 1 AS `product_name`,
 1 AS `warehouse_name`,
 1 AS `stock_on_hand`,
 1 AS `reorder_level`,
 1 AS `safety_stock`,
 1 AS `stock_status`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_low_stock_alert`
--

DROP TABLE IF EXISTS `vw_low_stock_alert`;
/*!50001 DROP VIEW IF EXISTS `vw_low_stock_alert`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_low_stock_alert` AS SELECT 
 1 AS `product_id`,
 1 AS `product_name`,
 1 AS `warehouse_name`,
 1 AS `stock_on_hand`,
 1 AS `reorder_level`,
 1 AS `safety_stock`,
 1 AS `shortage_quantity`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_product_details`
--

DROP TABLE IF EXISTS `vw_product_details`;
/*!50001 DROP VIEW IF EXISTS `vw_product_details`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_product_details` AS SELECT 
 1 AS `product_id`,
 1 AS `product_name`,
 1 AS `category_name`,
 1 AS `supplier_name`,
 1 AS `unit_price`,
 1 AS `unit_cost`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_purchase_order_report`
--

DROP TABLE IF EXISTS `vw_purchase_order_report`;
/*!50001 DROP VIEW IF EXISTS `vw_purchase_order_report`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_purchase_order_report` AS SELECT 
 1 AS `po_id`,
 1 AS `supplier_name`,
 1 AS `warehouse_name`,
 1 AS `order_date`,
 1 AS `expected_date`,
 1 AS `actual_date`,
 1 AS `product_name`,
 1 AS `quantity_ordered`,
 1 AS `quantity_received`,
 1 AS `pending_quantity`,
 1 AS `unit_cost`,
 1 AS `status`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_sales_report`
--

DROP TABLE IF EXISTS `vw_sales_report`;
/*!50001 DROP VIEW IF EXISTS `vw_sales_report`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_sales_report` AS SELECT 
 1 AS `sale_id`,
 1 AS `customer_name`,
 1 AS `sale_date`,
 1 AS `product_name`,
 1 AS `quantity`,
 1 AS `unit_price`,
 1 AS `item_total`,
 1 AS `status`,
 1 AS `warehouse_name`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `warehouses`
--

DROP TABLE IF EXISTS `warehouses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `warehouses` (
  `warehouse_id` int NOT NULL AUTO_INCREMENT,
  `warehouse_name` varchar(100) DEFAULT NULL,
  `city` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`warehouse_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `warehouses`
--

LOCK TABLES `warehouses` WRITE;
/*!40000 ALTER TABLE `warehouses` DISABLE KEYS */;
INSERT INTO `warehouses` VALUES (1,'Hyderabad Central Warehouse','Hyderabad'),(2,'Chennai Main Warehouse','Chennai'),(3,'Bangalore Distribution Center','Bangalore');
/*!40000 ALTER TABLE `warehouses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'smart_inventory'
--
/*!50003 DROP FUNCTION IF EXISTS `fn_calculate_profit` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `fn_calculate_profit`(
    p_product_id INT
) RETURNS decimal(10,2)
    READS SQL DATA
    DETERMINISTIC
BEGIN
    DECLARE v_profit DECIMAL(10,2);

    SELECT (unit_price - unit_cost)
    INTO v_profit
    FROM products
    WHERE product_id = p_product_id;

    RETURN v_profit;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP FUNCTION IF EXISTS `fn_inventory_value` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `fn_inventory_value`(
    p_product_id INT,
    p_warehouse_id INT
) RETURNS decimal(12,2)
    READS SQL DATA
    DETERMINISTIC
BEGIN
    DECLARE v_total_value DECIMAL(12,2);

    SELECT
        i.stock_on_hand * p.unit_cost
    INTO v_total_value
    FROM inventory i
    JOIN products p
        ON i.product_id = p.product_id
    WHERE i.product_id = p_product_id
      AND i.warehouse_id = p_warehouse_id;

    RETURN v_total_value;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_add_inventory_stock` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_add_inventory_stock`(
    IN p_product_id INT,
    IN p_warehouse_id INT,
    IN p_quantity INT
)
BEGIN

    DECLARE v_stock_exists INT DEFAULT 0;

    -- Handle SQL errors
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    -- Validate quantity
    IF p_quantity <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Quantity must be greater than zero';
    END IF;

    START TRANSACTION;

    -- Check inventory record
    SELECT COUNT(*)
    INTO v_stock_exists
    FROM inventory
    WHERE product_id = p_product_id
      AND warehouse_id = p_warehouse_id;

    IF v_stock_exists = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Product inventory not found in this warehouse';
    END IF;

    -- Add stock to existing quantity
    UPDATE inventory
    SET stock_on_hand = stock_on_hand + p_quantity
    WHERE product_id = p_product_id
      AND warehouse_id = p_warehouse_id;

    -- Record stock movement
    INSERT INTO stock_transactions (
        product_id,
        warehouse_id,
        movement_type,
        quantity,
        reference_type
    )
    VALUES (
        p_product_id,
        p_warehouse_id,
        'IN',
        p_quantity,
        'PURCHASE'
    );

    COMMIT;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_add_product` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_add_product`(
    IN p_product_name VARCHAR(100),
    IN p_category_id INT,
    IN p_supplier_id INT,
    IN p_unit_price DECIMAL(10,2),
    IN p_unit_cost DECIMAL(10,2)
)
BEGIN

    INSERT INTO products (
        product_name,
        category_id,
        supplier_id,
        unit_price,
        unit_cost
    )
    VALUES (
        p_product_name,
        p_category_id,
        p_supplier_id,
        p_unit_price,
        p_unit_cost
    );

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_create_purchase_order` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_create_purchase_order`(
    IN p_supplier_id INT,
    IN p_warehouse_id INT,
    IN p_product_id INT,
    IN p_quantity INT
)
BEGIN

    DECLARE v_unit_cost DECIMAL(10,2);
    DECLARE v_po_id INT;
    DECLARE v_supplier_count INT DEFAULT 0;
    DECLARE v_warehouse_count INT DEFAULT 0;
    DECLARE v_product_count INT DEFAULT 0;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    IF p_quantity <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Order quantity must be greater than zero';
    END IF;

    START TRANSACTION;

    -- Validate supplier
    SELECT COUNT(*)
    INTO v_supplier_count
    FROM suppliers
    WHERE supplier_id = p_supplier_id;

    IF v_supplier_count = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Supplier does not exist';
    END IF;

    -- Validate warehouse
    SELECT COUNT(*)
    INTO v_warehouse_count
    FROM warehouses
    WHERE warehouse_id = p_warehouse_id;

    IF v_warehouse_count = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Warehouse does not exist';
    END IF;

    -- Retrieve product cost
    SELECT COUNT(*)
    INTO v_product_count
    FROM products
    WHERE product_id = p_product_id
      AND supplier_id = p_supplier_id;

    IF v_product_count = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Product does not exist or does not belong to this supplier';
    END IF;

    SELECT unit_cost
    INTO v_unit_cost
    FROM products
    WHERE product_id = p_product_id;

    -- Create purchase order
    INSERT INTO purchase_orders (
        supplier_id,
        warehouse_id,
        order_date,
        expected_date,
        status
    )
    VALUES (
        p_supplier_id,
        p_warehouse_id,
        CURDATE(),
        DATE_ADD(CURDATE(), INTERVAL 7 DAY),
        'PENDING'
    );

    SET v_po_id = LAST_INSERT_ID();

    -- Insert purchase order item
    INSERT INTO purchase_order_items (
        po_id,
        product_id,
        quantity_ordered,
        quantity_received,
        unit_cost
    )
    VALUES (
        v_po_id,
        p_product_id,
        p_quantity,
        0,
        v_unit_cost
    );

    COMMIT;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_process_sale` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_process_sale`(
    IN p_customer_name VARCHAR(100),
    IN p_product_id INT,
    IN p_warehouse_id INT,
    IN p_quantity INT
)
BEGIN

    DECLARE v_stock INT DEFAULT 0;
    DECLARE v_unit_price DECIMAL(10,2);
    DECLARE v_total_amount DECIMAL(12,2);
    DECLARE v_sale_id INT;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    IF p_quantity <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Quantity must be greater than zero';
    END IF;

    START TRANSACTION;

    -- Retrieve and lock inventory
    SELECT stock_on_hand
    INTO v_stock
    FROM inventory
    WHERE product_id = p_product_id
      AND warehouse_id = p_warehouse_id
    FOR UPDATE;

    IF v_stock < p_quantity THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Insufficient stock available';
    END IF;

    -- Retrieve product selling price
    SELECT unit_price
    INTO v_unit_price
    FROM products
    WHERE product_id = p_product_id;

    SET v_total_amount = v_unit_price * p_quantity;

    -- Create sale
    INSERT INTO sales (
        customer_name,
        warehouse_id,
        total_amount,
        status
    )
    VALUES (
        p_customer_name,
        p_warehouse_id,
        v_total_amount,
        'COMPLETED'
    );

    SET v_sale_id = LAST_INSERT_ID();

    -- Insert sale details
    INSERT INTO sales_details (
        sale_id,
        product_id,
        quantity,
        unit_price
    )
    VALUES (
        v_sale_id,
        p_product_id,
        p_quantity,
        v_unit_price
    );

    -- Reduce inventory
    UPDATE inventory
    SET stock_on_hand = stock_on_hand - p_quantity
    WHERE product_id = p_product_id
      AND warehouse_id = p_warehouse_id;

    -- Record stock movement
    INSERT INTO stock_transactions (
        product_id,
        warehouse_id,
        movement_type,
        quantity,
        reference_type,
        reference_id
    )
    VALUES (
        p_product_id,
        p_warehouse_id,
        'OUT',
        p_quantity,
        'SALE',
        v_sale_id
    );

    COMMIT;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_receive_purchase` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_receive_purchase`(
    IN p_po_id INT,
    IN p_product_id INT,
    IN p_received_quantity INT
)
BEGIN

    DECLARE v_ordered_quantity INT DEFAULT 0;
    DECLARE v_received_quantity INT DEFAULT 0;
    DECLARE v_remaining_quantity INT DEFAULT 0;
    DECLARE v_warehouse_id INT;
    DECLARE v_supplier_id INT;
    DECLARE v_item_count INT DEFAULT 0;
    DECLARE v_stock_count INT DEFAULT 0;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    IF p_received_quantity <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Received quantity must be greater than zero';
    END IF;

    START TRANSACTION;

    -- Lock and retrieve purchase order
    SELECT warehouse_id, supplier_id
    INTO v_warehouse_id, v_supplier_id
    FROM purchase_orders
    WHERE po_id = p_po_id
    FOR UPDATE;

    -- Check purchase order item
    SELECT COUNT(*)
    INTO v_item_count
    FROM purchase_order_items
    WHERE po_id = p_po_id
      AND product_id = p_product_id;

    IF v_item_count = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Purchase order item not found';
    END IF;

    -- Lock and retrieve ordered and received quantities
    SELECT quantity_ordered, quantity_received
    INTO v_ordered_quantity, v_received_quantity
    FROM purchase_order_items
    WHERE po_id = p_po_id
      AND product_id = p_product_id
    FOR UPDATE;

    SET v_remaining_quantity =
        v_ordered_quantity - v_received_quantity;

    IF p_received_quantity > v_remaining_quantity THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Received quantity exceeds remaining order quantity';
    END IF;

    -- Check inventory record
    SELECT COUNT(*)
    INTO v_stock_count
    FROM inventory
    WHERE product_id = p_product_id
      AND warehouse_id = v_warehouse_id;

    IF v_stock_count = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Inventory record not found';
    END IF;

    -- Update received quantity
    UPDATE purchase_order_items
    SET quantity_received =
        quantity_received + p_received_quantity
    WHERE po_id = p_po_id
      AND product_id = p_product_id;

    -- Increase inventory
    UPDATE inventory
    SET stock_on_hand =
        stock_on_hand + p_received_quantity
    WHERE product_id = p_product_id
      AND warehouse_id = v_warehouse_id;

    -- Record stock movement
    INSERT INTO stock_transactions (
        product_id,
        warehouse_id,
        movement_type,
        quantity,
        reference_type,
        reference_id
    )
    VALUES (
        p_product_id,
        v_warehouse_id,
        'IN',
        p_received_quantity,
        'PURCHASE',
        p_po_id
    );

    -- Update purchase order status
    IF p_received_quantity = v_remaining_quantity THEN

        UPDATE purchase_orders
        SET status = 'RECEIVED',
            actual_date = CURDATE()
        WHERE po_id = p_po_id;

    ELSE

        UPDATE purchase_orders
        SET status = 'PARTIALLY_RECEIVED'
        WHERE po_id = p_po_id;

    END IF;

    COMMIT;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_reduce_inventory_stock` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_reduce_inventory_stock`(
    IN p_product_id INT,
    IN p_warehouse_id INT,
    IN p_quantity INT
)
BEGIN

    DECLARE v_stock INT DEFAULT 0;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    IF p_quantity <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Quantity must be greater than zero';
    END IF;

    START TRANSACTION;

    -- Lock and retrieve the inventory record
    SELECT stock_on_hand
    INTO v_stock
    FROM inventory
    WHERE product_id = p_product_id
      AND warehouse_id = p_warehouse_id
    FOR UPDATE;

    -- Check available stock
    IF v_stock < p_quantity THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Insufficient stock available';
    END IF;

    -- Reduce inventory
    UPDATE inventory
    SET stock_on_hand = stock_on_hand - p_quantity
    WHERE product_id = p_product_id
      AND warehouse_id = p_warehouse_id;

    -- Record stock movement
    INSERT INTO stock_transactions (
        product_id,
        warehouse_id,
        movement_type,
        quantity,
        reference_type
    )
    VALUES (
        p_product_id,
        p_warehouse_id,
        'OUT',
        p_quantity,
        'SALE'
    );

    COMMIT;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Final view structure for view `vw_current_stock`
--

/*!50001 DROP VIEW IF EXISTS `vw_current_stock`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_current_stock` AS select `p`.`product_id` AS `product_id`,`p`.`product_name` AS `product_name`,`w`.`warehouse_name` AS `warehouse_name`,`i`.`stock_on_hand` AS `stock_on_hand`,`i`.`reorder_level` AS `reorder_level`,`i`.`safety_stock` AS `safety_stock`,(case when (`i`.`stock_on_hand` <= `i`.`reorder_level`) then 'LOW STOCK' else 'AVAILABLE' end) AS `stock_status` from ((`inventory` `i` join `products` `p` on((`i`.`product_id` = `p`.`product_id`))) join `warehouses` `w` on((`i`.`warehouse_id` = `w`.`warehouse_id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_low_stock_alert`
--

/*!50001 DROP VIEW IF EXISTS `vw_low_stock_alert`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_low_stock_alert` AS select `p`.`product_id` AS `product_id`,`p`.`product_name` AS `product_name`,`w`.`warehouse_name` AS `warehouse_name`,`i`.`stock_on_hand` AS `stock_on_hand`,`i`.`reorder_level` AS `reorder_level`,`i`.`safety_stock` AS `safety_stock`,(`i`.`reorder_level` - `i`.`stock_on_hand`) AS `shortage_quantity` from ((`inventory` `i` join `products` `p` on((`i`.`product_id` = `p`.`product_id`))) join `warehouses` `w` on((`i`.`warehouse_id` = `w`.`warehouse_id`))) where (`i`.`stock_on_hand` <= `i`.`reorder_level`) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_product_details`
--

/*!50001 DROP VIEW IF EXISTS `vw_product_details`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_product_details` AS select `p`.`product_id` AS `product_id`,`p`.`product_name` AS `product_name`,`c`.`category_name` AS `category_name`,`s`.`supplier_name` AS `supplier_name`,`p`.`unit_price` AS `unit_price`,`p`.`unit_cost` AS `unit_cost` from ((`products` `p` left join `categories` `c` on((`p`.`category_id` = `c`.`category_id`))) left join `suppliers` `s` on((`p`.`supplier_id` = `s`.`supplier_id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_purchase_order_report`
--

/*!50001 DROP VIEW IF EXISTS `vw_purchase_order_report`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_purchase_order_report` AS select `po`.`po_id` AS `po_id`,`s`.`supplier_name` AS `supplier_name`,`w`.`warehouse_name` AS `warehouse_name`,`po`.`order_date` AS `order_date`,`po`.`expected_date` AS `expected_date`,`po`.`actual_date` AS `actual_date`,`p`.`product_name` AS `product_name`,`poi`.`quantity_ordered` AS `quantity_ordered`,`poi`.`quantity_received` AS `quantity_received`,(`poi`.`quantity_ordered` - `poi`.`quantity_received`) AS `pending_quantity`,`poi`.`unit_cost` AS `unit_cost`,`po`.`status` AS `status` from ((((`purchase_orders` `po` join `suppliers` `s` on((`po`.`supplier_id` = `s`.`supplier_id`))) join `warehouses` `w` on((`po`.`warehouse_id` = `w`.`warehouse_id`))) join `purchase_order_items` `poi` on((`po`.`po_id` = `poi`.`po_id`))) join `products` `p` on((`poi`.`product_id` = `p`.`product_id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_sales_report`
--

/*!50001 DROP VIEW IF EXISTS `vw_sales_report`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_sales_report` AS select `s`.`sale_id` AS `sale_id`,`s`.`customer_name` AS `customer_name`,`s`.`sale_date` AS `sale_date`,`p`.`product_name` AS `product_name`,`sd`.`quantity` AS `quantity`,`sd`.`unit_price` AS `unit_price`,(`sd`.`quantity` * `sd`.`unit_price`) AS `item_total`,`s`.`status` AS `status`,`w`.`warehouse_name` AS `warehouse_name` from (((`sales` `s` join `sales_details` `sd` on((`s`.`sale_id` = `sd`.`sale_id`))) join `products` `p` on((`sd`.`product_id` = `p`.`product_id`))) join `warehouses` `w` on((`s`.`warehouse_id` = `w`.`warehouse_id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-10  9:49:38
