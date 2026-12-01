-- MySQL dump 10.13  Distrib 8.4.3, for Win64 (x86_64)
--
-- Host: localhost    Database: control_emmafashion
-- ------------------------------------------------------
-- Server version	8.0.41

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
-- Table structure for table `cache`
--

DROP TABLE IF EXISTS `cache`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache` (
  `key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache`
--

LOCK TABLES `cache` WRITE;
/*!40000 ALTER TABLE `cache` DISABLE KEYS */;
INSERT INTO `cache` VALUES ('emma-fashion-cache-ea94b5cfe57d61f3340858fc50a70b7e','i:1;',1796090682),('emma-fashion-cache-ea94b5cfe57d61f3340858fc50a70b7e:timer','i:1796090682;',1796090682),('laravel-cache-0426d11dababe52a3c623e3297f41ed6','i:1;',1794517457),('laravel-cache-0426d11dababe52a3c623e3297f41ed6:timer','i:1794517457;',1794517457),('laravel-cache-06b46f333a7fb494b1927ebbe2f4ff64f1a24b9a','i:3;',1793296875),('laravel-cache-06b46f333a7fb494b1927ebbe2f4ff64f1a24b9a:timer','i:1793296875;',1793296875),('laravel-cache-0a57cb53ba59c46fc4b692527a38a87c78d84028','i:1;',1793830444),('laravel-cache-0a57cb53ba59c46fc4b692527a38a87c78d84028:timer','i:1793830444;',1793830444),('laravel-cache-2251ad9c9fe46e7858d48cf00745f090f3c47513','i:1;',1793285652),('laravel-cache-2251ad9c9fe46e7858d48cf00745f090f3c47513:timer','i:1793285652;',1793285652),('laravel-cache-45e785c2b55e38264b261007156a8b33','i:2;',1794015953),('laravel-cache-45e785c2b55e38264b261007156a8b33:timer','i:1794015953;',1794015953),('laravel-cache-4f1a48091792e28438a49da417769e48','i:1;',1793300407),('laravel-cache-4f1a48091792e28438a49da417769e48:timer','i:1793300407;',1793300407),('laravel-cache-5c785c036466adea360111aa28563bfd556b5fba','i:2;',1794535111),('laravel-cache-5c785c036466adea360111aa28563bfd556b5fba:timer','i:1794535111;',1794535111),('laravel-cache-70cf058b3e6f9d5e7b3653c04cd25d57','i:1;',1793925252),('laravel-cache-70cf058b3e6f9d5e7b3653c04cd25d57:timer','i:1793925252;',1793925252),('laravel-cache-907ed5c06e005460eea0952b8f37d959','i:1;',1793283537),('laravel-cache-907ed5c06e005460eea0952b8f37d959:timer','i:1793283537;',1793283537),('laravel-cache-97662f51b0dcadef53af944386b19581','i:1;',1794017614),('laravel-cache-97662f51b0dcadef53af944386b19581:timer','i:1794017614;',1794017614),('laravel-cache-9d75fea874993a72a43ee25efaaaf10d78ec16d4','i:2;',1793300326),('laravel-cache-9d75fea874993a72a43ee25efaaaf10d78ec16d4:timer','i:1793300326;',1793300326),('laravel-cache-a2214ecf520b2eaba3e785a6546590ec7c69981f','i:1;',1793289023),('laravel-cache-a2214ecf520b2eaba3e785a6546590ec7c69981f:timer','i:1793289023;',1793289023),('laravel-cache-b633a54d096c6a872a878883ba7d3a81','i:1;',1793297106),('laravel-cache-b633a54d096c6a872a878883ba7d3a81:timer','i:1793297106;',1793297106),('laravel-cache-b73a67c6d1d967f029d6f78e783cd69d','i:1;',1793286068),('laravel-cache-b73a67c6d1d967f029d6f78e783cd69d:timer','i:1793286068;',1793286068),('laravel-cache-boost:mcp:database-schema:mysql::1:0:0:0','a:2:{s:6:\"engine\";s:5:\"mysql\";s:6:\"tables\";a:30:{s:5:\"cache\";a:3:{s:3:\"key\";s:12:\"varchar(255)\";s:5:\"value\";s:10:\"mediumtext\";s:10:\"expiration\";s:6:\"bigint\";}s:11:\"cache_locks\";a:3:{s:3:\"key\";s:12:\"varchar(255)\";s:5:\"owner\";s:12:\"varchar(255)\";s:10:\"expiration\";s:6:\"bigint\";}s:10:\"categorias\";a:4:{s:2:\"id\";s:15:\"bigint unsigned\";s:6:\"nombre\";s:12:\"varchar(255)\";s:10:\"created_at\";s:9:\"timestamp\";s:10:\"updated_at\";s:9:\"timestamp\";}s:8:\"clientes\";a:12:{s:2:\"id\";s:15:\"bigint unsigned\";s:7:\"user_id\";s:15:\"bigint unsigned\";s:22:\"registrado_por_user_id\";s:15:\"bigint unsigned\";s:6:\"nombre\";s:12:\"varchar(255)\";s:8:\"apellido\";s:12:\"varchar(100)\";s:6:\"ci_nit\";s:11:\"varchar(20)\";s:6:\"estado\";s:11:\"varchar(20)\";s:5:\"email\";s:12:\"varchar(255)\";s:8:\"telefono\";s:12:\"varchar(255)\";s:9:\"direccion\";s:4:\"text\";s:10:\"created_at\";s:9:\"timestamp\";s:10:\"updated_at\";s:9:\"timestamp\";}s:7:\"colores\";a:5:{s:2:\"id\";s:15:\"bigint unsigned\";s:6:\"nombre\";s:12:\"varchar(255)\";s:10:\"codigo_hex\";s:10:\"varchar(7)\";s:10:\"created_at\";s:9:\"timestamp\";s:10:\"updated_at\";s:9:\"timestamp\";}s:15:\"compra_detalles\";a:12:{s:2:\"id\";s:15:\"bigint unsigned\";s:9:\"compra_id\";s:15:\"bigint unsigned\";s:8:\"producto\";s:12:\"varchar(255)\";s:5:\"talla\";s:12:\"varchar(255)\";s:5:\"color\";s:12:\"varchar(255)\";s:8:\"cantidad\";s:3:\"int\";s:15:\"precio_unitario\";s:13:\"decimal(10,2)\";s:8:\"subtotal\";s:13:\"decimal(10,2)\";s:10:\"created_at\";s:9:\"timestamp\";s:10:\"updated_at\";s:9:\"timestamp\";s:11:\"producto_id\";s:15:\"bigint unsigned\";s:20:\"producto_variante_id\";s:15:\"bigint unsigned\";}s:7:\"compras\";a:12:{s:2:\"id\";s:15:\"bigint unsigned\";s:12:\"proveedor_id\";s:15:\"bigint unsigned\";s:7:\"user_id\";s:15:\"bigint unsigned\";s:13:\"numero_compra\";s:12:\"varchar(255)\";s:5:\"total\";s:13:\"decimal(10,2)\";s:5:\"fecha\";s:4:\"date\";s:13:\"observaciones\";s:4:\"text\";s:6:\"estado\";s:11:\"varchar(20)\";s:10:\"anulada_en\";s:9:\"timestamp\";s:19:\"anulada_por_user_id\";s:15:\"bigint unsigned\";s:10:\"created_at\";s:9:\"timestamp\";s:10:\"updated_at\";s:9:\"timestamp\";}s:11:\"failed_jobs\";a:7:{s:2:\"id\";s:15:\"bigint unsigned\";s:4:\"uuid\";s:12:\"varchar(255)\";s:10:\"connection\";s:4:\"text\";s:5:\"queue\";s:4:\"text\";s:7:\"payload\";s:8:\"longtext\";s:9:\"exception\";s:8:\"longtext\";s:9:\"failed_at\";s:9:\"timestamp\";}s:10:\"inventario\";a:6:{s:2:\"id\";s:15:\"bigint unsigned\";s:11:\"producto_id\";s:15:\"bigint unsigned\";s:12:\"stock_actual\";s:3:\"int\";s:10:\"disponible\";s:10:\"tinyint(1)\";s:10:\"created_at\";s:9:\"timestamp\";s:10:\"updated_at\";s:9:\"timestamp\";}s:22:\"inventario_movimientos\";a:10:{s:2:\"id\";s:15:\"bigint unsigned\";s:13:\"inventario_id\";s:15:\"bigint unsigned\";s:4:\"tipo\";s:12:\"varchar(255)\";s:8:\"cantidad\";s:3:\"int\";s:6:\"motivo\";s:12:\"varchar(255)\";s:11:\"origen_tipo\";s:12:\"varchar(255)\";s:9:\"origen_id\";s:15:\"bigint unsigned\";s:7:\"user_id\";s:15:\"bigint unsigned\";s:10:\"created_at\";s:9:\"timestamp\";s:10:\"updated_at\";s:9:\"timestamp\";}s:11:\"job_batches\";a:10:{s:2:\"id\";s:12:\"varchar(255)\";s:4:\"name\";s:12:\"varchar(255)\";s:10:\"total_jobs\";s:3:\"int\";s:12:\"pending_jobs\";s:3:\"int\";s:11:\"failed_jobs\";s:3:\"int\";s:14:\"failed_job_ids\";s:8:\"longtext\";s:7:\"options\";s:10:\"mediumtext\";s:12:\"cancelled_at\";s:3:\"int\";s:10:\"created_at\";s:3:\"int\";s:11:\"finished_at\";s:3:\"int\";}s:4:\"jobs\";a:7:{s:2:\"id\";s:15:\"bigint unsigned\";s:5:\"queue\";s:12:\"varchar(255)\";s:7:\"payload\";s:8:\"longtext\";s:8:\"attempts\";s:17:\"smallint unsigned\";s:11:\"reserved_at\";s:12:\"int unsigned\";s:12:\"available_at\";s:12:\"int unsigned\";s:10:\"created_at\";s:12:\"int unsigned\";}s:6:\"marcas\";a:4:{s:2:\"id\";s:15:\"bigint unsigned\";s:6:\"nombre\";s:12:\"varchar(255)\";s:10:\"created_at\";s:9:\"timestamp\";s:10:\"updated_at\";s:9:\"timestamp\";}s:10:\"migrations\";a:3:{s:2:\"id\";s:12:\"int unsigned\";s:9:\"migration\";s:12:\"varchar(255)\";s:5:\"batch\";s:3:\"int\";}s:21:\"password_reset_tokens\";a:3:{s:5:\"email\";s:12:\"varchar(255)\";s:5:\"token\";s:12:\"varchar(255)\";s:10:\"created_at\";s:9:\"timestamp\";}s:15:\"pedido_detalles\";a:13:{s:2:\"id\";s:15:\"bigint unsigned\";s:9:\"pedido_id\";s:15:\"bigint unsigned\";s:11:\"producto_id\";s:15:\"bigint unsigned\";s:20:\"producto_variante_id\";s:15:\"bigint unsigned\";s:8:\"producto\";s:12:\"varchar(255)\";s:8:\"cantidad\";s:3:\"int\";s:6:\"precio\";s:13:\"decimal(10,2)\";s:8:\"subtotal\";s:13:\"decimal(10,2)\";s:5:\"color\";s:12:\"varchar(255)\";s:5:\"talla\";s:12:\"varchar(255)\";s:6:\"imagen\";s:12:\"varchar(255)\";s:10:\"created_at\";s:9:\"timestamp\";s:10:\"updated_at\";s:9:\"timestamp\";}s:7:\"pedidos\";a:9:{s:2:\"id\";s:15:\"bigint unsigned\";s:6:\"numero\";s:12:\"varchar(255)\";s:7:\"user_id\";s:15:\"bigint unsigned\";s:8:\"venta_id\";s:15:\"bigint unsigned\";s:5:\"total\";s:13:\"decimal(10,2)\";s:6:\"estado\";s:12:\"varchar(255)\";s:11:\"metodo_pago\";s:12:\"varchar(255)\";s:10:\"created_at\";s:9:\"timestamp\";s:10:\"updated_at\";s:9:\"timestamp\";}s:15:\"permission_role\";a:2:{s:13:\"permission_id\";s:15:\"bigint unsigned\";s:7:\"role_id\";s:15:\"bigint unsigned\";}s:11:\"permissions\";a:6:{s:2:\"id\";s:15:\"bigint unsigned\";s:6:\"nombre\";s:11:\"varchar(80)\";s:11:\"descripcion\";s:12:\"varchar(255)\";s:5:\"grupo\";s:12:\"varchar(255)\";s:10:\"created_at\";s:9:\"timestamp\";s:10:\"updated_at\";s:9:\"timestamp\";}s:17:\"producto_imagenes\";a:7:{s:2:\"id\";s:15:\"bigint unsigned\";s:11:\"producto_id\";s:15:\"bigint unsigned\";s:8:\"color_id\";s:15:\"bigint unsigned\";s:4:\"ruta\";s:12:\"varchar(255)\";s:5:\"orden\";s:17:\"smallint unsigned\";s:10:\"created_at\";s:9:\"timestamp\";s:10:\"updated_at\";s:9:\"timestamp\";}s:18:\"producto_variantes\";a:8:{s:2:\"id\";s:15:\"bigint unsigned\";s:11:\"producto_id\";s:15:\"bigint unsigned\";s:8:\"color_id\";s:15:\"bigint unsigned\";s:8:\"talla_id\";s:15:\"bigint unsigned\";s:5:\"stock\";s:3:\"int\";s:10:\"disponible\";s:10:\"tinyint(1)\";s:10:\"created_at\";s:9:\"timestamp\";s:10:\"updated_at\";s:9:\"timestamp\";}s:9:\"productos\";a:13:{s:2:\"id\";s:15:\"bigint unsigned\";s:12:\"categoria_id\";s:15:\"bigint unsigned\";s:8:\"marca_id\";s:15:\"bigint unsigned\";s:8:\"talla_id\";s:15:\"bigint unsigned\";s:8:\"color_id\";s:15:\"bigint unsigned\";s:6:\"nombre\";s:12:\"varchar(255)\";s:11:\"descripcion\";s:4:\"text\";s:12:\"precio_venta\";s:13:\"decimal(10,2)\";s:6:\"imagen\";s:12:\"varchar(255)\";s:6:\"estado\";s:11:\"varchar(20)\";s:6:\"genero\";s:11:\"varchar(20)\";s:10:\"created_at\";s:9:\"timestamp\";s:10:\"updated_at\";s:9:\"timestamp\";}s:11:\"proveedores\";a:9:{s:2:\"id\";s:15:\"bigint unsigned\";s:6:\"nombre\";s:12:\"varchar(255)\";s:6:\"ci_nit\";s:12:\"varchar(255)\";s:8:\"telefono\";s:12:\"varchar(255)\";s:9:\"direccion\";s:4:\"text\";s:5:\"email\";s:12:\"varchar(255)\";s:10:\"created_at\";s:9:\"timestamp\";s:10:\"updated_at\";s:9:\"timestamp\";s:10:\"deleted_at\";s:9:\"timestamp\";}s:9:\"role_user\";a:2:{s:7:\"role_id\";s:15:\"bigint unsigned\";s:7:\"user_id\";s:15:\"bigint unsigned\";}s:5:\"roles\";a:6:{s:2:\"id\";s:15:\"bigint unsigned\";s:6:\"nombre\";s:11:\"varchar(50)\";s:11:\"descripcion\";s:12:\"varchar(255)\";s:7:\"user_id\";s:15:\"bigint unsigned\";s:10:\"created_at\";s:9:\"timestamp\";s:10:\"updated_at\";s:9:\"timestamp\";}s:8:\"sessions\";a:6:{s:2:\"id\";s:12:\"varchar(255)\";s:7:\"user_id\";s:15:\"bigint unsigned\";s:10:\"ip_address\";s:11:\"varchar(45)\";s:10:\"user_agent\";s:4:\"text\";s:7:\"payload\";s:8:\"longtext\";s:13:\"last_activity\";s:3:\"int\";}s:6:\"tallas\";a:4:{s:2:\"id\";s:15:\"bigint unsigned\";s:6:\"nombre\";s:12:\"varchar(255)\";s:10:\"created_at\";s:9:\"timestamp\";s:10:\"updated_at\";s:9:\"timestamp\";}s:5:\"users\";a:20:{s:2:\"id\";s:15:\"bigint unsigned\";s:7:\"nombres\";s:12:\"varchar(255)\";s:16:\"apellido_paterno\";s:12:\"varchar(255)\";s:16:\"apellido_materno\";s:12:\"varchar(255)\";s:4:\"name\";s:12:\"varchar(255)\";s:5:\"email\";s:12:\"varchar(255)\";s:9:\"google_id\";s:12:\"varchar(255)\";s:8:\"telefono\";s:11:\"varchar(20)\";s:13:\"fecha_ingreso\";s:4:\"date\";s:9:\"fecha_fin\";s:4:\"date\";s:4:\"role\";s:11:\"varchar(50)\";s:17:\"email_verified_at\";s:9:\"timestamp\";s:8:\"password\";s:12:\"varchar(255)\";s:17:\"two_factor_secret\";s:4:\"text\";s:25:\"two_factor_recovery_codes\";s:4:\"text\";s:23:\"two_factor_confirmed_at\";s:9:\"timestamp\";s:14:\"remember_token\";s:12:\"varchar(100)\";s:6:\"status\";s:11:\"varchar(20)\";s:10:\"created_at\";s:9:\"timestamp\";s:10:\"updated_at\";s:9:\"timestamp\";}s:14:\"venta_detalles\";a:13:{s:2:\"id\";s:15:\"bigint unsigned\";s:8:\"venta_id\";s:15:\"bigint unsigned\";s:8:\"producto\";s:12:\"varchar(255)\";s:5:\"talla\";s:12:\"varchar(255)\";s:5:\"color\";s:12:\"varchar(255)\";s:8:\"cantidad\";s:3:\"int\";s:15:\"precio_unitario\";s:13:\"decimal(10,2)\";s:9:\"descuento\";s:13:\"decimal(10,2)\";s:8:\"subtotal\";s:13:\"decimal(10,2)\";s:10:\"created_at\";s:9:\"timestamp\";s:10:\"updated_at\";s:9:\"timestamp\";s:11:\"producto_id\";s:15:\"bigint unsigned\";s:20:\"producto_variante_id\";s:15:\"bigint unsigned\";}s:6:\"ventas\";a:12:{s:2:\"id\";s:15:\"bigint unsigned\";s:10:\"cliente_id\";s:15:\"bigint unsigned\";s:7:\"user_id\";s:15:\"bigint unsigned\";s:12:\"numero_venta\";s:12:\"varchar(255)\";s:5:\"total\";s:13:\"decimal(10,2)\";s:5:\"fecha\";s:4:\"date\";s:13:\"observaciones\";s:4:\"text\";s:6:\"estado\";s:11:\"varchar(20)\";s:10:\"anulada_en\";s:9:\"timestamp\";s:10:\"created_at\";s:9:\"timestamp\";s:10:\"updated_at\";s:9:\"timestamp\";s:19:\"anulada_por_user_id\";s:15:\"bigint unsigned\";}}}',1794017821),('laravel-cache-boost:mcp:database-schema:mysql:clientes:0:0:0:1','a:2:{s:6:\"engine\";s:5:\"mysql\";s:6:\"tables\";a:1:{s:8:\"clientes\";a:5:{s:7:\"columns\";a:12:{s:2:\"id\";a:4:{s:4:\"type\";s:15:\"bigint unsigned\";s:8:\"nullable\";b:0;s:7:\"default\";N;s:14:\"auto_increment\";b:1;}s:7:\"user_id\";a:4:{s:4:\"type\";s:15:\"bigint unsigned\";s:8:\"nullable\";b:1;s:7:\"default\";N;s:14:\"auto_increment\";b:0;}s:22:\"registrado_por_user_id\";a:4:{s:4:\"type\";s:15:\"bigint unsigned\";s:8:\"nullable\";b:1;s:7:\"default\";N;s:14:\"auto_increment\";b:0;}s:6:\"nombre\";a:4:{s:4:\"type\";s:12:\"varchar(255)\";s:8:\"nullable\";b:0;s:7:\"default\";N;s:14:\"auto_increment\";b:0;}s:8:\"apellido\";a:4:{s:4:\"type\";s:12:\"varchar(100)\";s:8:\"nullable\";b:1;s:7:\"default\";N;s:14:\"auto_increment\";b:0;}s:6:\"ci_nit\";a:4:{s:4:\"type\";s:11:\"varchar(20)\";s:8:\"nullable\";b:1;s:7:\"default\";N;s:14:\"auto_increment\";b:0;}s:6:\"estado\";a:4:{s:4:\"type\";s:11:\"varchar(20)\";s:8:\"nullable\";b:0;s:7:\"default\";s:6:\"activo\";s:14:\"auto_increment\";b:0;}s:5:\"email\";a:4:{s:4:\"type\";s:12:\"varchar(255)\";s:8:\"nullable\";b:1;s:7:\"default\";N;s:14:\"auto_increment\";b:0;}s:8:\"telefono\";a:4:{s:4:\"type\";s:12:\"varchar(255)\";s:8:\"nullable\";b:1;s:7:\"default\";N;s:14:\"auto_increment\";b:0;}s:9:\"direccion\";a:4:{s:4:\"type\";s:4:\"text\";s:8:\"nullable\";b:1;s:7:\"default\";N;s:14:\"auto_increment\";b:0;}s:10:\"created_at\";a:4:{s:4:\"type\";s:9:\"timestamp\";s:8:\"nullable\";b:1;s:7:\"default\";N;s:14:\"auto_increment\";b:0;}s:10:\"updated_at\";a:4:{s:4:\"type\";s:9:\"timestamp\";s:8:\"nullable\";b:1;s:7:\"default\";N;s:14:\"auto_increment\";b:0;}}s:7:\"indexes\";a:5:{s:22:\"clientes_ci_nit_unique\";a:4:{s:7:\"columns\";a:1:{i:0;s:6:\"ci_nit\";}s:4:\"type\";s:5:\"btree\";s:9:\"is_unique\";b:1;s:10:\"is_primary\";b:0;}s:21:\"clientes_email_unique\";a:4:{s:7:\"columns\";a:1:{i:0;s:5:\"email\";}s:4:\"type\";s:5:\"btree\";s:9:\"is_unique\";b:1;s:10:\"is_primary\";b:0;}s:39:\"clientes_registrado_por_user_id_foreign\";a:4:{s:7:\"columns\";a:1:{i:0;s:22:\"registrado_por_user_id\";}s:4:\"type\";s:5:\"btree\";s:9:\"is_unique\";b:0;s:10:\"is_primary\";b:0;}s:23:\"clientes_user_id_unique\";a:4:{s:7:\"columns\";a:1:{i:0;s:7:\"user_id\";}s:4:\"type\";s:5:\"btree\";s:9:\"is_unique\";b:1;s:10:\"is_primary\";b:0;}s:7:\"primary\";a:4:{s:7:\"columns\";a:1:{i:0;s:2:\"id\";}s:4:\"type\";s:5:\"btree\";s:9:\"is_unique\";b:1;s:10:\"is_primary\";b:1;}}s:12:\"foreign_keys\";a:2:{i:0;a:7:{s:4:\"name\";s:39:\"clientes_registrado_por_user_id_foreign\";s:7:\"columns\";a:1:{i:0;s:22:\"registrado_por_user_id\";}s:14:\"foreign_schema\";s:19:\"control_emmafashion\";s:13:\"foreign_table\";s:5:\"users\";s:15:\"foreign_columns\";a:1:{i:0;s:2:\"id\";}s:9:\"on_update\";s:9:\"no action\";s:9:\"on_delete\";s:8:\"set null\";}i:1;a:7:{s:4:\"name\";s:24:\"clientes_user_id_foreign\";s:7:\"columns\";a:1:{i:0;s:7:\"user_id\";}s:14:\"foreign_schema\";s:19:\"control_emmafashion\";s:13:\"foreign_table\";s:5:\"users\";s:15:\"foreign_columns\";a:1:{i:0;s:2:\"id\";}s:9:\"on_update\";s:9:\"no action\";s:9:\"on_delete\";s:8:\"set null\";}}s:8:\"triggers\";a:0:{}s:17:\"check_constraints\";a:0:{}}}}',1794320557),('laravel-cache-boost:mcp:database-schema:mysql:compra:0:0:0:1','a:2:{s:6:\"engine\";s:5:\"mysql\";s:6:\"tables\";a:2:{s:15:\"compra_detalles\";a:5:{s:7:\"columns\";a:12:{s:2:\"id\";a:4:{s:4:\"type\";s:15:\"bigint unsigned\";s:8:\"nullable\";b:0;s:7:\"default\";N;s:14:\"auto_increment\";b:1;}s:9:\"compra_id\";a:4:{s:4:\"type\";s:15:\"bigint unsigned\";s:8:\"nullable\";b:0;s:7:\"default\";N;s:14:\"auto_increment\";b:0;}s:8:\"producto\";a:4:{s:4:\"type\";s:12:\"varchar(255)\";s:8:\"nullable\";b:0;s:7:\"default\";N;s:14:\"auto_increment\";b:0;}s:5:\"talla\";a:4:{s:4:\"type\";s:12:\"varchar(255)\";s:8:\"nullable\";b:1;s:7:\"default\";N;s:14:\"auto_increment\";b:0;}s:5:\"color\";a:4:{s:4:\"type\";s:12:\"varchar(255)\";s:8:\"nullable\";b:1;s:7:\"default\";N;s:14:\"auto_increment\";b:0;}s:8:\"cantidad\";a:4:{s:4:\"type\";s:3:\"int\";s:8:\"nullable\";b:0;s:7:\"default\";s:1:\"1\";s:14:\"auto_increment\";b:0;}s:15:\"precio_unitario\";a:4:{s:4:\"type\";s:13:\"decimal(10,2)\";s:8:\"nullable\";b:0;s:7:\"default\";s:4:\"0.00\";s:14:\"auto_increment\";b:0;}s:8:\"subtotal\";a:4:{s:4:\"type\";s:13:\"decimal(10,2)\";s:8:\"nullable\";b:0;s:7:\"default\";s:4:\"0.00\";s:14:\"auto_increment\";b:0;}s:10:\"created_at\";a:4:{s:4:\"type\";s:9:\"timestamp\";s:8:\"nullable\";b:1;s:7:\"default\";N;s:14:\"auto_increment\";b:0;}s:10:\"updated_at\";a:4:{s:4:\"type\";s:9:\"timestamp\";s:8:\"nullable\";b:1;s:7:\"default\";N;s:14:\"auto_increment\";b:0;}s:11:\"producto_id\";a:4:{s:4:\"type\";s:15:\"bigint unsigned\";s:8:\"nullable\";b:1;s:7:\"default\";N;s:14:\"auto_increment\";b:0;}s:20:\"producto_variante_id\";a:4:{s:4:\"type\";s:15:\"bigint unsigned\";s:8:\"nullable\";b:1;s:7:\"default\";N;s:14:\"auto_increment\";b:0;}}s:7:\"indexes\";a:4:{s:33:\"compra_detalles_compra_id_foreign\";a:4:{s:7:\"columns\";a:1:{i:0;s:9:\"compra_id\";}s:4:\"type\";s:5:\"btree\";s:9:\"is_unique\";b:0;s:10:\"is_primary\";b:0;}s:35:\"compra_detalles_producto_id_foreign\";a:4:{s:7:\"columns\";a:1:{i:0;s:11:\"producto_id\";}s:4:\"type\";s:5:\"btree\";s:9:\"is_unique\";b:0;s:10:\"is_primary\";b:0;}s:44:\"compra_detalles_producto_variante_id_foreign\";a:4:{s:7:\"columns\";a:1:{i:0;s:20:\"producto_variante_id\";}s:4:\"type\";s:5:\"btree\";s:9:\"is_unique\";b:0;s:10:\"is_primary\";b:0;}s:7:\"primary\";a:4:{s:7:\"columns\";a:1:{i:0;s:2:\"id\";}s:4:\"type\";s:5:\"btree\";s:9:\"is_unique\";b:1;s:10:\"is_primary\";b:1;}}s:12:\"foreign_keys\";a:3:{i:0;a:7:{s:4:\"name\";s:33:\"compra_detalles_compra_id_foreign\";s:7:\"columns\";a:1:{i:0;s:9:\"compra_id\";}s:14:\"foreign_schema\";s:19:\"control_emmafashion\";s:13:\"foreign_table\";s:7:\"compras\";s:15:\"foreign_columns\";a:1:{i:0;s:2:\"id\";}s:9:\"on_update\";s:9:\"no action\";s:9:\"on_delete\";s:7:\"cascade\";}i:1;a:7:{s:4:\"name\";s:35:\"compra_detalles_producto_id_foreign\";s:7:\"columns\";a:1:{i:0;s:11:\"producto_id\";}s:14:\"foreign_schema\";s:19:\"control_emmafashion\";s:13:\"foreign_table\";s:9:\"productos\";s:15:\"foreign_columns\";a:1:{i:0;s:2:\"id\";}s:9:\"on_update\";s:9:\"no action\";s:9:\"on_delete\";s:8:\"set null\";}i:2;a:7:{s:4:\"name\";s:44:\"compra_detalles_producto_variante_id_foreign\";s:7:\"columns\";a:1:{i:0;s:20:\"producto_variante_id\";}s:14:\"foreign_schema\";s:19:\"control_emmafashion\";s:13:\"foreign_table\";s:18:\"producto_variantes\";s:15:\"foreign_columns\";a:1:{i:0;s:2:\"id\";}s:9:\"on_update\";s:9:\"no action\";s:9:\"on_delete\";s:8:\"set null\";}}s:8:\"triggers\";a:0:{}s:17:\"check_constraints\";a:0:{}}s:7:\"compras\";a:5:{s:7:\"columns\";a:12:{s:2:\"id\";a:4:{s:4:\"type\";s:15:\"bigint unsigned\";s:8:\"nullable\";b:0;s:7:\"default\";N;s:14:\"auto_increment\";b:1;}s:12:\"proveedor_id\";a:4:{s:4:\"type\";s:15:\"bigint unsigned\";s:8:\"nullable\";b:0;s:7:\"default\";N;s:14:\"auto_increment\";b:0;}s:7:\"user_id\";a:4:{s:4:\"type\";s:15:\"bigint unsigned\";s:8:\"nullable\";b:0;s:7:\"default\";N;s:14:\"auto_increment\";b:0;}s:13:\"numero_compra\";a:4:{s:4:\"type\";s:12:\"varchar(255)\";s:8:\"nullable\";b:0;s:7:\"default\";N;s:14:\"auto_increment\";b:0;}s:5:\"total\";a:4:{s:4:\"type\";s:13:\"decimal(10,2)\";s:8:\"nullable\";b:0;s:7:\"default\";s:4:\"0.00\";s:14:\"auto_increment\";b:0;}s:5:\"fecha\";a:4:{s:4:\"type\";s:4:\"date\";s:8:\"nullable\";b:0;s:7:\"default\";N;s:14:\"auto_increment\";b:0;}s:13:\"observaciones\";a:4:{s:4:\"type\";s:4:\"text\";s:8:\"nullable\";b:1;s:7:\"default\";N;s:14:\"auto_increment\";b:0;}s:6:\"estado\";a:4:{s:4:\"type\";s:11:\"varchar(20)\";s:8:\"nullable\";b:0;s:7:\"default\";s:10:\"completada\";s:14:\"auto_increment\";b:0;}s:10:\"anulada_en\";a:4:{s:4:\"type\";s:9:\"timestamp\";s:8:\"nullable\";b:1;s:7:\"default\";N;s:14:\"auto_increment\";b:0;}s:19:\"anulada_por_user_id\";a:4:{s:4:\"type\";s:15:\"bigint unsigned\";s:8:\"nullable\";b:1;s:7:\"default\";N;s:14:\"auto_increment\";b:0;}s:10:\"created_at\";a:4:{s:4:\"type\";s:9:\"timestamp\";s:8:\"nullable\";b:1;s:7:\"default\";N;s:14:\"auto_increment\";b:0;}s:10:\"updated_at\";a:4:{s:4:\"type\";s:9:\"timestamp\";s:8:\"nullable\";b:1;s:7:\"default\";N;s:14:\"auto_increment\";b:0;}}s:7:\"indexes\";a:5:{s:35:\"compras_anulada_por_user_id_foreign\";a:4:{s:7:\"columns\";a:1:{i:0;s:19:\"anulada_por_user_id\";}s:4:\"type\";s:5:\"btree\";s:9:\"is_unique\";b:0;s:10:\"is_primary\";b:0;}s:28:\"compras_numero_compra_unique\";a:4:{s:7:\"columns\";a:1:{i:0;s:13:\"numero_compra\";}s:4:\"type\";s:5:\"btree\";s:9:\"is_unique\";b:1;s:10:\"is_primary\";b:0;}s:28:\"compras_proveedor_id_foreign\";a:4:{s:7:\"columns\";a:1:{i:0;s:12:\"proveedor_id\";}s:4:\"type\";s:5:\"btree\";s:9:\"is_unique\";b:0;s:10:\"is_primary\";b:0;}s:23:\"compras_user_id_foreign\";a:4:{s:7:\"columns\";a:1:{i:0;s:7:\"user_id\";}s:4:\"type\";s:5:\"btree\";s:9:\"is_unique\";b:0;s:10:\"is_primary\";b:0;}s:7:\"primary\";a:4:{s:7:\"columns\";a:1:{i:0;s:2:\"id\";}s:4:\"type\";s:5:\"btree\";s:9:\"is_unique\";b:1;s:10:\"is_primary\";b:1;}}s:12:\"foreign_keys\";a:3:{i:0;a:7:{s:4:\"name\";s:35:\"compras_anulada_por_user_id_foreign\";s:7:\"columns\";a:1:{i:0;s:19:\"anulada_por_user_id\";}s:14:\"foreign_schema\";s:19:\"control_emmafashion\";s:13:\"foreign_table\";s:5:\"users\";s:15:\"foreign_columns\";a:1:{i:0;s:2:\"id\";}s:9:\"on_update\";s:9:\"no action\";s:9:\"on_delete\";s:8:\"set null\";}i:1;a:7:{s:4:\"name\";s:28:\"compras_proveedor_id_foreign\";s:7:\"columns\";a:1:{i:0;s:12:\"proveedor_id\";}s:14:\"foreign_schema\";s:19:\"control_emmafashion\";s:13:\"foreign_table\";s:11:\"proveedores\";s:15:\"foreign_columns\";a:1:{i:0;s:2:\"id\";}s:9:\"on_update\";s:9:\"no action\";s:9:\"on_delete\";s:7:\"cascade\";}i:2;a:7:{s:4:\"name\";s:23:\"compras_user_id_foreign\";s:7:\"columns\";a:1:{i:0;s:7:\"user_id\";}s:14:\"foreign_schema\";s:19:\"control_emmafashion\";s:13:\"foreign_table\";s:5:\"users\";s:15:\"foreign_columns\";a:1:{i:0;s:2:\"id\";}s:9:\"on_update\";s:9:\"no action\";s:9:\"on_delete\";s:7:\"cascade\";}}s:8:\"triggers\";a:0:{}s:17:\"check_constraints\";a:0:{}}}}',1793231406),('laravel-cache-boost:mcp:database-schema:mysql:pedido:0:0:0:1','a:2:{s:6:\"engine\";s:5:\"mysql\";s:6:\"tables\";a:2:{s:15:\"pedido_detalles\";a:5:{s:7:\"columns\";a:13:{s:2:\"id\";a:4:{s:4:\"type\";s:15:\"bigint unsigned\";s:8:\"nullable\";b:0;s:7:\"default\";N;s:14:\"auto_increment\";b:1;}s:9:\"pedido_id\";a:4:{s:4:\"type\";s:15:\"bigint unsigned\";s:8:\"nullable\";b:0;s:7:\"default\";N;s:14:\"auto_increment\";b:0;}s:11:\"producto_id\";a:4:{s:4:\"type\";s:15:\"bigint unsigned\";s:8:\"nullable\";b:1;s:7:\"default\";N;s:14:\"auto_increment\";b:0;}s:20:\"producto_variante_id\";a:4:{s:4:\"type\";s:15:\"bigint unsigned\";s:8:\"nullable\";b:1;s:7:\"default\";N;s:14:\"auto_increment\";b:0;}s:8:\"producto\";a:4:{s:4:\"type\";s:12:\"varchar(255)\";s:8:\"nullable\";b:0;s:7:\"default\";N;s:14:\"auto_increment\";b:0;}s:8:\"cantidad\";a:4:{s:4:\"type\";s:3:\"int\";s:8:\"nullable\";b:0;s:7:\"default\";s:1:\"1\";s:14:\"auto_increment\";b:0;}s:6:\"precio\";a:4:{s:4:\"type\";s:13:\"decimal(10,2)\";s:8:\"nullable\";b:0;s:7:\"default\";s:4:\"0.00\";s:14:\"auto_increment\";b:0;}s:8:\"subtotal\";a:4:{s:4:\"type\";s:13:\"decimal(10,2)\";s:8:\"nullable\";b:0;s:7:\"default\";s:4:\"0.00\";s:14:\"auto_increment\";b:0;}s:5:\"color\";a:4:{s:4:\"type\";s:12:\"varchar(255)\";s:8:\"nullable\";b:1;s:7:\"default\";N;s:14:\"auto_increment\";b:0;}s:5:\"talla\";a:4:{s:4:\"type\";s:12:\"varchar(255)\";s:8:\"nullable\";b:1;s:7:\"default\";N;s:14:\"auto_increment\";b:0;}s:6:\"imagen\";a:4:{s:4:\"type\";s:12:\"varchar(255)\";s:8:\"nullable\";b:1;s:7:\"default\";N;s:14:\"auto_increment\";b:0;}s:10:\"created_at\";a:4:{s:4:\"type\";s:9:\"timestamp\";s:8:\"nullable\";b:1;s:7:\"default\";N;s:14:\"auto_increment\";b:0;}s:10:\"updated_at\";a:4:{s:4:\"type\";s:9:\"timestamp\";s:8:\"nullable\";b:1;s:7:\"default\";N;s:14:\"auto_increment\";b:0;}}s:7:\"indexes\";a:4:{s:33:\"pedido_detalles_pedido_id_foreign\";a:4:{s:7:\"columns\";a:1:{i:0;s:9:\"pedido_id\";}s:4:\"type\";s:5:\"btree\";s:9:\"is_unique\";b:0;s:10:\"is_primary\";b:0;}s:35:\"pedido_detalles_producto_id_foreign\";a:4:{s:7:\"columns\";a:1:{i:0;s:11:\"producto_id\";}s:4:\"type\";s:5:\"btree\";s:9:\"is_unique\";b:0;s:10:\"is_primary\";b:0;}s:44:\"pedido_detalles_producto_variante_id_foreign\";a:4:{s:7:\"columns\";a:1:{i:0;s:20:\"producto_variante_id\";}s:4:\"type\";s:5:\"btree\";s:9:\"is_unique\";b:0;s:10:\"is_primary\";b:0;}s:7:\"primary\";a:4:{s:7:\"columns\";a:1:{i:0;s:2:\"id\";}s:4:\"type\";s:5:\"btree\";s:9:\"is_unique\";b:1;s:10:\"is_primary\";b:1;}}s:12:\"foreign_keys\";a:3:{i:0;a:7:{s:4:\"name\";s:33:\"pedido_detalles_pedido_id_foreign\";s:7:\"columns\";a:1:{i:0;s:9:\"pedido_id\";}s:14:\"foreign_schema\";s:19:\"control_emmafashion\";s:13:\"foreign_table\";s:7:\"pedidos\";s:15:\"foreign_columns\";a:1:{i:0;s:2:\"id\";}s:9:\"on_update\";s:9:\"no action\";s:9:\"on_delete\";s:7:\"cascade\";}i:1;a:7:{s:4:\"name\";s:35:\"pedido_detalles_producto_id_foreign\";s:7:\"columns\";a:1:{i:0;s:11:\"producto_id\";}s:14:\"foreign_schema\";s:19:\"control_emmafashion\";s:13:\"foreign_table\";s:9:\"productos\";s:15:\"foreign_columns\";a:1:{i:0;s:2:\"id\";}s:9:\"on_update\";s:9:\"no action\";s:9:\"on_delete\";s:8:\"set null\";}i:2;a:7:{s:4:\"name\";s:44:\"pedido_detalles_producto_variante_id_foreign\";s:7:\"columns\";a:1:{i:0;s:20:\"producto_variante_id\";}s:14:\"foreign_schema\";s:19:\"control_emmafashion\";s:13:\"foreign_table\";s:18:\"producto_variantes\";s:15:\"foreign_columns\";a:1:{i:0;s:2:\"id\";}s:9:\"on_update\";s:9:\"no action\";s:9:\"on_delete\";s:8:\"set null\";}}s:8:\"triggers\";a:0:{}s:17:\"check_constraints\";a:0:{}}s:7:\"pedidos\";a:5:{s:7:\"columns\";a:9:{s:2:\"id\";a:4:{s:4:\"type\";s:15:\"bigint unsigned\";s:8:\"nullable\";b:0;s:7:\"default\";N;s:14:\"auto_increment\";b:1;}s:6:\"numero\";a:4:{s:4:\"type\";s:12:\"varchar(255)\";s:8:\"nullable\";b:0;s:7:\"default\";N;s:14:\"auto_increment\";b:0;}s:7:\"user_id\";a:4:{s:4:\"type\";s:15:\"bigint unsigned\";s:8:\"nullable\";b:0;s:7:\"default\";N;s:14:\"auto_increment\";b:0;}s:8:\"venta_id\";a:4:{s:4:\"type\";s:15:\"bigint unsigned\";s:8:\"nullable\";b:1;s:7:\"default\";N;s:14:\"auto_increment\";b:0;}s:5:\"total\";a:4:{s:4:\"type\";s:13:\"decimal(10,2)\";s:8:\"nullable\";b:0;s:7:\"default\";s:4:\"0.00\";s:14:\"auto_increment\";b:0;}s:6:\"estado\";a:4:{s:4:\"type\";s:12:\"varchar(255)\";s:8:\"nullable\";b:0;s:7:\"default\";s:9:\"Pendiente\";s:14:\"auto_increment\";b:0;}s:11:\"metodo_pago\";a:4:{s:4:\"type\";s:12:\"varchar(255)\";s:8:\"nullable\";b:1;s:7:\"default\";N;s:14:\"auto_increment\";b:0;}s:10:\"created_at\";a:4:{s:4:\"type\";s:9:\"timestamp\";s:8:\"nullable\";b:1;s:7:\"default\";N;s:14:\"auto_increment\";b:0;}s:10:\"updated_at\";a:4:{s:4:\"type\";s:9:\"timestamp\";s:8:\"nullable\";b:1;s:7:\"default\";N;s:14:\"auto_increment\";b:0;}}s:7:\"indexes\";a:4:{s:21:\"pedidos_numero_unique\";a:4:{s:7:\"columns\";a:1:{i:0;s:6:\"numero\";}s:4:\"type\";s:5:\"btree\";s:9:\"is_unique\";b:1;s:10:\"is_primary\";b:0;}s:23:\"pedidos_user_id_foreign\";a:4:{s:7:\"columns\";a:1:{i:0;s:7:\"user_id\";}s:4:\"type\";s:5:\"btree\";s:9:\"is_unique\";b:0;s:10:\"is_primary\";b:0;}s:23:\"pedidos_venta_id_unique\";a:4:{s:7:\"columns\";a:1:{i:0;s:8:\"venta_id\";}s:4:\"type\";s:5:\"btree\";s:9:\"is_unique\";b:1;s:10:\"is_primary\";b:0;}s:7:\"primary\";a:4:{s:7:\"columns\";a:1:{i:0;s:2:\"id\";}s:4:\"type\";s:5:\"btree\";s:9:\"is_unique\";b:1;s:10:\"is_primary\";b:1;}}s:12:\"foreign_keys\";a:2:{i:0;a:7:{s:4:\"name\";s:23:\"pedidos_user_id_foreign\";s:7:\"columns\";a:1:{i:0;s:7:\"user_id\";}s:14:\"foreign_schema\";s:19:\"control_emmafashion\";s:13:\"foreign_table\";s:5:\"users\";s:15:\"foreign_columns\";a:1:{i:0;s:2:\"id\";}s:9:\"on_update\";s:9:\"no action\";s:9:\"on_delete\";s:7:\"cascade\";}i:1;a:7:{s:4:\"name\";s:24:\"pedidos_venta_id_foreign\";s:7:\"columns\";a:1:{i:0;s:8:\"venta_id\";}s:14:\"foreign_schema\";s:19:\"control_emmafashion\";s:13:\"foreign_table\";s:6:\"ventas\";s:15:\"foreign_columns\";a:1:{i:0;s:2:\"id\";}s:9:\"on_update\";s:9:\"no action\";s:9:\"on_delete\";s:8:\"set null\";}}s:8:\"triggers\";a:0:{}s:17:\"check_constraints\";a:0:{}}}}',1794018649),('laravel-cache-boost:mcp:database-schema:mysql:pedidos:0:0:0:0','a:2:{s:6:\"engine\";s:5:\"mysql\";s:6:\"tables\";a:1:{s:7:\"pedidos\";a:5:{s:7:\"columns\";a:9:{s:2:\"id\";a:1:{s:4:\"type\";s:15:\"bigint unsigned\";}s:6:\"numero\";a:1:{s:4:\"type\";s:12:\"varchar(255)\";}s:7:\"user_id\";a:1:{s:4:\"type\";s:15:\"bigint unsigned\";}s:8:\"venta_id\";a:1:{s:4:\"type\";s:15:\"bigint unsigned\";}s:5:\"total\";a:1:{s:4:\"type\";s:13:\"decimal(10,2)\";}s:6:\"estado\";a:1:{s:4:\"type\";s:12:\"varchar(255)\";}s:11:\"metodo_pago\";a:1:{s:4:\"type\";s:12:\"varchar(255)\";}s:10:\"created_at\";a:1:{s:4:\"type\";s:9:\"timestamp\";}s:10:\"updated_at\";a:1:{s:4:\"type\";s:9:\"timestamp\";}}s:7:\"indexes\";a:4:{s:21:\"pedidos_numero_unique\";a:4:{s:7:\"columns\";a:1:{i:0;s:6:\"numero\";}s:4:\"type\";s:5:\"btree\";s:9:\"is_unique\";b:1;s:10:\"is_primary\";b:0;}s:23:\"pedidos_user_id_foreign\";a:4:{s:7:\"columns\";a:1:{i:0;s:7:\"user_id\";}s:4:\"type\";s:5:\"btree\";s:9:\"is_unique\";b:0;s:10:\"is_primary\";b:0;}s:23:\"pedidos_venta_id_unique\";a:4:{s:7:\"columns\";a:1:{i:0;s:8:\"venta_id\";}s:4:\"type\";s:5:\"btree\";s:9:\"is_unique\";b:1;s:10:\"is_primary\";b:0;}s:7:\"primary\";a:4:{s:7:\"columns\";a:1:{i:0;s:2:\"id\";}s:4:\"type\";s:5:\"btree\";s:9:\"is_unique\";b:1;s:10:\"is_primary\";b:1;}}s:12:\"foreign_keys\";a:2:{i:0;a:7:{s:4:\"name\";s:23:\"pedidos_user_id_foreign\";s:7:\"columns\";a:1:{i:0;s:7:\"user_id\";}s:14:\"foreign_schema\";s:19:\"control_emmafashion\";s:13:\"foreign_table\";s:5:\"users\";s:15:\"foreign_columns\";a:1:{i:0;s:2:\"id\";}s:9:\"on_update\";s:9:\"no action\";s:9:\"on_delete\";s:7:\"cascade\";}i:1;a:7:{s:4:\"name\";s:24:\"pedidos_venta_id_foreign\";s:7:\"columns\";a:1:{i:0;s:8:\"venta_id\";}s:14:\"foreign_schema\";s:19:\"control_emmafashion\";s:13:\"foreign_table\";s:6:\"ventas\";s:15:\"foreign_columns\";a:1:{i:0;s:2:\"id\";}s:9:\"on_update\";s:9:\"no action\";s:9:\"on_delete\";s:8:\"set null\";}}s:8:\"triggers\";a:0:{}s:17:\"check_constraints\";a:0:{}}}}',1793919475),('laravel-cache-boost:mcp:database-schema:mysql:pedidos:0:0:0:1','a:2:{s:6:\"engine\";s:5:\"mysql\";s:6:\"tables\";a:1:{s:7:\"pedidos\";a:5:{s:7:\"columns\";a:9:{s:2:\"id\";a:4:{s:4:\"type\";s:15:\"bigint unsigned\";s:8:\"nullable\";b:0;s:7:\"default\";N;s:14:\"auto_increment\";b:1;}s:6:\"numero\";a:4:{s:4:\"type\";s:12:\"varchar(255)\";s:8:\"nullable\";b:0;s:7:\"default\";N;s:14:\"auto_increment\";b:0;}s:7:\"user_id\";a:4:{s:4:\"type\";s:15:\"bigint unsigned\";s:8:\"nullable\";b:0;s:7:\"default\";N;s:14:\"auto_increment\";b:0;}s:8:\"venta_id\";a:4:{s:4:\"type\";s:15:\"bigint unsigned\";s:8:\"nullable\";b:1;s:7:\"default\";N;s:14:\"auto_increment\";b:0;}s:5:\"total\";a:4:{s:4:\"type\";s:13:\"decimal(10,2)\";s:8:\"nullable\";b:0;s:7:\"default\";s:4:\"0.00\";s:14:\"auto_increment\";b:0;}s:6:\"estado\";a:4:{s:4:\"type\";s:12:\"varchar(255)\";s:8:\"nullable\";b:0;s:7:\"default\";s:9:\"Pendiente\";s:14:\"auto_increment\";b:0;}s:11:\"metodo_pago\";a:4:{s:4:\"type\";s:12:\"varchar(255)\";s:8:\"nullable\";b:1;s:7:\"default\";N;s:14:\"auto_increment\";b:0;}s:10:\"created_at\";a:4:{s:4:\"type\";s:9:\"timestamp\";s:8:\"nullable\";b:1;s:7:\"default\";N;s:14:\"auto_increment\";b:0;}s:10:\"updated_at\";a:4:{s:4:\"type\";s:9:\"timestamp\";s:8:\"nullable\";b:1;s:7:\"default\";N;s:14:\"auto_increment\";b:0;}}s:7:\"indexes\";a:4:{s:21:\"pedidos_numero_unique\";a:4:{s:7:\"columns\";a:1:{i:0;s:6:\"numero\";}s:4:\"type\";s:5:\"btree\";s:9:\"is_unique\";b:1;s:10:\"is_primary\";b:0;}s:23:\"pedidos_user_id_foreign\";a:4:{s:7:\"columns\";a:1:{i:0;s:7:\"user_id\";}s:4:\"type\";s:5:\"btree\";s:9:\"is_unique\";b:0;s:10:\"is_primary\";b:0;}s:23:\"pedidos_venta_id_unique\";a:4:{s:7:\"columns\";a:1:{i:0;s:8:\"venta_id\";}s:4:\"type\";s:5:\"btree\";s:9:\"is_unique\";b:1;s:10:\"is_primary\";b:0;}s:7:\"primary\";a:4:{s:7:\"columns\";a:1:{i:0;s:2:\"id\";}s:4:\"type\";s:5:\"btree\";s:9:\"is_unique\";b:1;s:10:\"is_primary\";b:1;}}s:12:\"foreign_keys\";a:2:{i:0;a:7:{s:4:\"name\";s:23:\"pedidos_user_id_foreign\";s:7:\"columns\";a:1:{i:0;s:7:\"user_id\";}s:14:\"foreign_schema\";s:19:\"control_emmafashion\";s:13:\"foreign_table\";s:5:\"users\";s:15:\"foreign_columns\";a:1:{i:0;s:2:\"id\";}s:9:\"on_update\";s:9:\"no action\";s:9:\"on_delete\";s:7:\"cascade\";}i:1;a:7:{s:4:\"name\";s:24:\"pedidos_venta_id_foreign\";s:7:\"columns\";a:1:{i:0;s:8:\"venta_id\";}s:14:\"foreign_schema\";s:19:\"control_emmafashion\";s:13:\"foreign_table\";s:6:\"ventas\";s:15:\"foreign_columns\";a:1:{i:0;s:2:\"id\";}s:9:\"on_update\";s:9:\"no action\";s:9:\"on_delete\";s:8:\"set null\";}}s:8:\"triggers\";a:0:{}s:17:\"check_constraints\";a:0:{}}}}',1794229857),('laravel-cache-boost:mcp:database-schema:mysql:permission:1:0:0:0','a:2:{s:6:\"engine\";s:5:\"mysql\";s:6:\"tables\";a:2:{s:15:\"permission_role\";a:2:{s:13:\"permission_id\";s:15:\"bigint unsigned\";s:7:\"role_id\";s:15:\"bigint unsigned\";}s:11:\"permissions\";a:6:{s:2:\"id\";s:15:\"bigint unsigned\";s:6:\"nombre\";s:11:\"varchar(80)\";s:11:\"descripcion\";s:12:\"varchar(255)\";s:5:\"grupo\";s:12:\"varchar(255)\";s:10:\"created_at\";s:9:\"timestamp\";s:10:\"updated_at\";s:9:\"timestamp\";}}}',1794019681),('laravel-cache-boost:mcp:database-schema:mysql:productos:0:0:0:1','a:2:{s:6:\"engine\";s:5:\"mysql\";s:6:\"tables\";a:1:{s:9:\"productos\";a:5:{s:7:\"columns\";a:13:{s:2:\"id\";a:4:{s:4:\"type\";s:15:\"bigint unsigned\";s:8:\"nullable\";b:0;s:7:\"default\";N;s:14:\"auto_increment\";b:1;}s:12:\"categoria_id\";a:4:{s:4:\"type\";s:15:\"bigint unsigned\";s:8:\"nullable\";b:0;s:7:\"default\";N;s:14:\"auto_increment\";b:0;}s:8:\"marca_id\";a:4:{s:4:\"type\";s:15:\"bigint unsigned\";s:8:\"nullable\";b:0;s:7:\"default\";N;s:14:\"auto_increment\";b:0;}s:8:\"talla_id\";a:4:{s:4:\"type\";s:15:\"bigint unsigned\";s:8:\"nullable\";b:0;s:7:\"default\";N;s:14:\"auto_increment\";b:0;}s:8:\"color_id\";a:4:{s:4:\"type\";s:15:\"bigint unsigned\";s:8:\"nullable\";b:0;s:7:\"default\";N;s:14:\"auto_increment\";b:0;}s:6:\"nombre\";a:4:{s:4:\"type\";s:12:\"varchar(255)\";s:8:\"nullable\";b:0;s:7:\"default\";N;s:14:\"auto_increment\";b:0;}s:11:\"descripcion\";a:4:{s:4:\"type\";s:4:\"text\";s:8:\"nullable\";b:1;s:7:\"default\";N;s:14:\"auto_increment\";b:0;}s:12:\"precio_venta\";a:4:{s:4:\"type\";s:13:\"decimal(10,2)\";s:8:\"nullable\";b:0;s:7:\"default\";N;s:14:\"auto_increment\";b:0;}s:6:\"imagen\";a:4:{s:4:\"type\";s:12:\"varchar(255)\";s:8:\"nullable\";b:1;s:7:\"default\";N;s:14:\"auto_increment\";b:0;}s:6:\"estado\";a:4:{s:4:\"type\";s:11:\"varchar(20)\";s:8:\"nullable\";b:0;s:7:\"default\";s:6:\"activo\";s:14:\"auto_increment\";b:0;}s:6:\"genero\";a:4:{s:4:\"type\";s:11:\"varchar(20)\";s:8:\"nullable\";b:0;s:7:\"default\";s:8:\"femenino\";s:14:\"auto_increment\";b:0;}s:10:\"created_at\";a:4:{s:4:\"type\";s:9:\"timestamp\";s:8:\"nullable\";b:1;s:7:\"default\";N;s:14:\"auto_increment\";b:0;}s:10:\"updated_at\";a:4:{s:4:\"type\";s:9:\"timestamp\";s:8:\"nullable\";b:1;s:7:\"default\";N;s:14:\"auto_increment\";b:0;}}s:7:\"indexes\";a:5:{s:7:\"primary\";a:4:{s:7:\"columns\";a:1:{i:0;s:2:\"id\";}s:4:\"type\";s:5:\"btree\";s:9:\"is_unique\";b:1;s:10:\"is_primary\";b:1;}s:30:\"productos_categoria_id_foreign\";a:4:{s:7:\"columns\";a:1:{i:0;s:12:\"categoria_id\";}s:4:\"type\";s:5:\"btree\";s:9:\"is_unique\";b:0;s:10:\"is_primary\";b:0;}s:26:\"productos_color_id_foreign\";a:4:{s:7:\"columns\";a:1:{i:0;s:8:\"color_id\";}s:4:\"type\";s:5:\"btree\";s:9:\"is_unique\";b:0;s:10:\"is_primary\";b:0;}s:26:\"productos_marca_id_foreign\";a:4:{s:7:\"columns\";a:1:{i:0;s:8:\"marca_id\";}s:4:\"type\";s:5:\"btree\";s:9:\"is_unique\";b:0;s:10:\"is_primary\";b:0;}s:26:\"productos_talla_id_foreign\";a:4:{s:7:\"columns\";a:1:{i:0;s:8:\"talla_id\";}s:4:\"type\";s:5:\"btree\";s:9:\"is_unique\";b:0;s:10:\"is_primary\";b:0;}}s:12:\"foreign_keys\";a:4:{i:0;a:7:{s:4:\"name\";s:30:\"productos_categoria_id_foreign\";s:7:\"columns\";a:1:{i:0;s:12:\"categoria_id\";}s:14:\"foreign_schema\";s:19:\"control_emmafashion\";s:13:\"foreign_table\";s:10:\"categorias\";s:15:\"foreign_columns\";a:1:{i:0;s:2:\"id\";}s:9:\"on_update\";s:9:\"no action\";s:9:\"on_delete\";s:7:\"cascade\";}i:1;a:7:{s:4:\"name\";s:26:\"productos_color_id_foreign\";s:7:\"columns\";a:1:{i:0;s:8:\"color_id\";}s:14:\"foreign_schema\";s:19:\"control_emmafashion\";s:13:\"foreign_table\";s:7:\"colores\";s:15:\"foreign_columns\";a:1:{i:0;s:2:\"id\";}s:9:\"on_update\";s:9:\"no action\";s:9:\"on_delete\";s:7:\"cascade\";}i:2;a:7:{s:4:\"name\";s:26:\"productos_marca_id_foreign\";s:7:\"columns\";a:1:{i:0;s:8:\"marca_id\";}s:14:\"foreign_schema\";s:19:\"control_emmafashion\";s:13:\"foreign_table\";s:6:\"marcas\";s:15:\"foreign_columns\";a:1:{i:0;s:2:\"id\";}s:9:\"on_update\";s:9:\"no action\";s:9:\"on_delete\";s:7:\"cascade\";}i:3;a:7:{s:4:\"name\";s:26:\"productos_talla_id_foreign\";s:7:\"columns\";a:1:{i:0;s:8:\"talla_id\";}s:14:\"foreign_schema\";s:19:\"control_emmafashion\";s:13:\"foreign_table\";s:6:\"tallas\";s:15:\"foreign_columns\";a:1:{i:0;s:2:\"id\";}s:9:\"on_update\";s:9:\"no action\";s:9:\"on_delete\";s:7:\"cascade\";}}s:8:\"triggers\";a:0:{}s:17:\"check_constraints\";a:0:{}}}}',1794320419),('laravel-cache-boost:mcp:database-schema:mysql:venta_detalles:0:0:0:1','a:2:{s:6:\"engine\";s:5:\"mysql\";s:6:\"tables\";a:1:{s:14:\"venta_detalles\";a:5:{s:7:\"columns\";a:13:{s:2:\"id\";a:4:{s:4:\"type\";s:15:\"bigint unsigned\";s:8:\"nullable\";b:0;s:7:\"default\";N;s:14:\"auto_increment\";b:1;}s:8:\"venta_id\";a:4:{s:4:\"type\";s:15:\"bigint unsigned\";s:8:\"nullable\";b:0;s:7:\"default\";N;s:14:\"auto_increment\";b:0;}s:8:\"producto\";a:4:{s:4:\"type\";s:12:\"varchar(255)\";s:8:\"nullable\";b:0;s:7:\"default\";N;s:14:\"auto_increment\";b:0;}s:5:\"talla\";a:4:{s:4:\"type\";s:12:\"varchar(255)\";s:8:\"nullable\";b:1;s:7:\"default\";N;s:14:\"auto_increment\";b:0;}s:5:\"color\";a:4:{s:4:\"type\";s:12:\"varchar(255)\";s:8:\"nullable\";b:1;s:7:\"default\";N;s:14:\"auto_increment\";b:0;}s:8:\"cantidad\";a:4:{s:4:\"type\";s:3:\"int\";s:8:\"nullable\";b:0;s:7:\"default\";s:1:\"1\";s:14:\"auto_increment\";b:0;}s:15:\"precio_unitario\";a:4:{s:4:\"type\";s:13:\"decimal(10,2)\";s:8:\"nullable\";b:0;s:7:\"default\";s:4:\"0.00\";s:14:\"auto_increment\";b:0;}s:9:\"descuento\";a:4:{s:4:\"type\";s:13:\"decimal(10,2)\";s:8:\"nullable\";b:0;s:7:\"default\";s:4:\"0.00\";s:14:\"auto_increment\";b:0;}s:8:\"subtotal\";a:4:{s:4:\"type\";s:13:\"decimal(10,2)\";s:8:\"nullable\";b:0;s:7:\"default\";s:4:\"0.00\";s:14:\"auto_increment\";b:0;}s:10:\"created_at\";a:4:{s:4:\"type\";s:9:\"timestamp\";s:8:\"nullable\";b:1;s:7:\"default\";N;s:14:\"auto_increment\";b:0;}s:10:\"updated_at\";a:4:{s:4:\"type\";s:9:\"timestamp\";s:8:\"nullable\";b:1;s:7:\"default\";N;s:14:\"auto_increment\";b:0;}s:11:\"producto_id\";a:4:{s:4:\"type\";s:15:\"bigint unsigned\";s:8:\"nullable\";b:1;s:7:\"default\";N;s:14:\"auto_increment\";b:0;}s:20:\"producto_variante_id\";a:4:{s:4:\"type\";s:15:\"bigint unsigned\";s:8:\"nullable\";b:1;s:7:\"default\";N;s:14:\"auto_increment\";b:0;}}s:7:\"indexes\";a:4:{s:7:\"primary\";a:4:{s:7:\"columns\";a:1:{i:0;s:2:\"id\";}s:4:\"type\";s:5:\"btree\";s:9:\"is_unique\";b:1;s:10:\"is_primary\";b:1;}s:34:\"venta_detalles_producto_id_foreign\";a:4:{s:7:\"columns\";a:1:{i:0;s:11:\"producto_id\";}s:4:\"type\";s:5:\"btree\";s:9:\"is_unique\";b:0;s:10:\"is_primary\";b:0;}s:43:\"venta_detalles_producto_variante_id_foreign\";a:4:{s:7:\"columns\";a:1:{i:0;s:20:\"producto_variante_id\";}s:4:\"type\";s:5:\"btree\";s:9:\"is_unique\";b:0;s:10:\"is_primary\";b:0;}s:31:\"venta_detalles_venta_id_foreign\";a:4:{s:7:\"columns\";a:1:{i:0;s:8:\"venta_id\";}s:4:\"type\";s:5:\"btree\";s:9:\"is_unique\";b:0;s:10:\"is_primary\";b:0;}}s:12:\"foreign_keys\";a:3:{i:0;a:7:{s:4:\"name\";s:34:\"venta_detalles_producto_id_foreign\";s:7:\"columns\";a:1:{i:0;s:11:\"producto_id\";}s:14:\"foreign_schema\";s:19:\"control_emmafashion\";s:13:\"foreign_table\";s:9:\"productos\";s:15:\"foreign_columns\";a:1:{i:0;s:2:\"id\";}s:9:\"on_update\";s:9:\"no action\";s:9:\"on_delete\";s:8:\"set null\";}i:1;a:7:{s:4:\"name\";s:43:\"venta_detalles_producto_variante_id_foreign\";s:7:\"columns\";a:1:{i:0;s:20:\"producto_variante_id\";}s:14:\"foreign_schema\";s:19:\"control_emmafashion\";s:13:\"foreign_table\";s:18:\"producto_variantes\";s:15:\"foreign_columns\";a:1:{i:0;s:2:\"id\";}s:9:\"on_update\";s:9:\"no action\";s:9:\"on_delete\";s:8:\"set null\";}i:2;a:7:{s:4:\"name\";s:31:\"venta_detalles_venta_id_foreign\";s:7:\"columns\";a:1:{i:0;s:8:\"venta_id\";}s:14:\"foreign_schema\";s:19:\"control_emmafashion\";s:13:\"foreign_table\";s:6:\"ventas\";s:15:\"foreign_columns\";a:1:{i:0;s:2:\"id\";}s:9:\"on_update\";s:9:\"no action\";s:9:\"on_delete\";s:7:\"cascade\";}}s:8:\"triggers\";a:0:{}s:17:\"check_constraints\";a:0:{}}}}',1793240409),('laravel-cache-dca2b4311b5e29a7fceefe7b5acf841d5f84a6ff','i:1;',1793296855),('laravel-cache-dca2b4311b5e29a7fceefe7b5acf841d5f84a6ff:timer','i:1793296855;',1793296855),('laravel-cache-df534a8524f52e65243aa776fa35f8c3','i:1;',1794517503),('laravel-cache-df534a8524f52e65243aa776fa35f8c3:timer','i:1794517503;',1794517503),('laravel-cache-ea94b5cfe57d61f3340858fc50a70b7e','i:1;',1795450231),('laravel-cache-ea94b5cfe57d61f3340858fc50a70b7e:timer','i:1795450231;',1795450231),('laravel-cache-ed47c4eeb520d33c46713302fd8157bd','i:1;',1794228673),('laravel-cache-ed47c4eeb520d33c46713302fd8157bd:timer','i:1794228673;',1794228673),('laravel-cache-gimenacolque4@gmail.com|127.0.0.1','i:2;',1794015954),('laravel-cache-gimenacolque4@gmail.com|127.0.0.1:timer','i:1794015954;',1794015954),('laravel-cache-grover.ramirez.z@gmail.com|127.0.0.1','i:1;',1793925252),('laravel-cache-grover.ramirez.z@gmail.com|127.0.0.1:timer','i:1793925252;',1793925252),('laravel-cache-kenia@gmail.com|127.0.0.1','i:1;',1794017614),('laravel-cache-kenia@gmail.com|127.0.0.1:timer','i:1794017614;',1794017614),('laravel-cache-macario@gmail.com|127.0.0.1','i:1;',1794517457),('laravel-cache-macario@gmail.com|127.0.0.1:timer','i:1794517457;',1794517457);
/*!40000 ALTER TABLE `cache` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cache_locks`
--

DROP TABLE IF EXISTS `cache_locks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache_locks` (
  `key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_locks_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache_locks`
--

LOCK TABLES `cache_locks` WRITE;
/*!40000 ALTER TABLE `cache_locks` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache_locks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categorias`
--

DROP TABLE IF EXISTS `categorias`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categorias` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `categorias_nombre_unique` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categorias`
--

LOCK TABLES `categorias` WRITE;
/*!40000 ALTER TABLE `categorias` DISABLE KEYS */;
INSERT INTO `categorias` VALUES (1,'Poleras','2026-06-30 19:53:42','2026-06-30 19:53:42'),(7,'Vestidos','2026-06-30 19:53:42','2026-06-30 19:53:42'),(10,'Chompas','2026-06-30 19:53:42','2026-08-27 00:47:41'),(11,'Sudaderas','2026-06-30 19:53:42','2026-06-30 19:53:42');
/*!40000 ALTER TABLE `categorias` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `clientes`
--

DROP TABLE IF EXISTS `clientes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `clientes` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned DEFAULT NULL,
  `registrado_por_user_id` bigint unsigned DEFAULT NULL,
  `nombre` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `apellido` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ci_nit` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `estado` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'activo',
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `telefono` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `direccion` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `clientes_email_unique` (`email`),
  UNIQUE KEY `clientes_ci_nit_unique` (`ci_nit`),
  UNIQUE KEY `clientes_user_id_unique` (`user_id`),
  KEY `clientes_registrado_por_user_id_foreign` (`registrado_por_user_id`),
  CONSTRAINT `clientes_registrado_por_user_id_foreign` FOREIGN KEY (`registrado_por_user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `clientes_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `clientes`
--

LOCK TABLES `clientes` WRITE;
/*!40000 ALTER TABLE `clientes` DISABLE KEYS */;
INSERT INTO `clientes` VALUES (12,24,NULL,'Gimena colque mnm',NULL,NULL,'activo','gimenaquinaya72@gmail.com','11520544',NULL,'2026-10-29 14:05:00','2026-11-12 21:34:06'),(13,NULL,NULL,'Juan alex peñaranda',NULL,'82822929','activo','juanalex@gamil.com','28292929','villa tunari','2026-10-29 14:29:59','2026-10-29 14:29:59'),(14,25,NULL,'Alexa','Colque',NULL,'activo','alexaquinaya234@gmail.com',NULL,NULL,'2026-10-29 14:54:58','2026-10-29 14:54:58'),(15,26,NULL,'Poll mercado huerta',NULL,'11728282','activo','poll91043@gmail.com','22727272','isinuta','2026-10-29 15:51:52','2026-10-29 17:53:14'),(16,27,NULL,'Lay','Kanon',NULL,'activo','laykanon138@gmail.com',NULL,NULL,'2026-10-29 15:53:42','2026-10-29 15:53:42'),(17,28,NULL,'Gimena','Colque',NULL,'activo','colquegimena0@gmail.com',NULL,NULL,'2026-10-29 18:00:40','2026-10-29 18:00:40'),(18,NULL,15,'Alex Janco',NULL,'828292','activo','jai@gmail.com','2892992','chipirir','2026-10-29 18:39:50','2026-10-29 18:39:50'),(19,29,NULL,'Dino','Perez',NULL,'activo','dinoperez216@gmail.com',NULL,NULL,'2026-10-29 18:57:57','2026-10-29 18:57:57');
/*!40000 ALTER TABLE `clientes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `colores`
--

DROP TABLE IF EXISTS `colores`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `colores` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `codigo_hex` varchar(7) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `colores_nombre_unique` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=106 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `colores`
--

LOCK TABLES `colores` WRITE;
/*!40000 ALTER TABLE `colores` DISABLE KEYS */;
INSERT INTO `colores` VALUES (67,'Azul','#0000FF','2026-06-30 19:53:42','2026-06-30 19:53:42'),(83,'Verde Botella','#006A4E','2026-08-25 16:19:19','2026-08-25 16:19:19'),(84,'Azul Marino','#172554','2026-08-25 16:21:16','2026-08-25 16:21:16'),(85,'Blanco','#FFFFFF','2026-08-25 16:23:29','2026-08-25 16:23:29'),(86,'Negro','#171717','2026-08-25 16:23:46','2026-08-25 16:23:46'),(87,'Crema','#FFFDD0','2026-08-25 16:25:45','2026-08-25 16:25:45'),(88,'Vinotinto','#722F37','2026-08-26 15:39:10','2026-08-26 15:39:10'),(89,'rojo','#EF4444','2026-08-27 01:05:21','2026-08-27 01:05:21'),(90,'Naranja','#F97316','2026-08-27 01:06:05','2026-08-27 01:06:05'),(91,'Azul Eléctrico','#0066FF','2026-08-27 01:06:44','2026-08-27 01:06:44'),(92,'Caqui','#BDB76B','2026-08-27 01:07:36','2026-08-27 01:07:36'),(93,'Bordó','#800020','2026-08-27 01:08:00','2026-08-27 01:08:00'),(94,'Lila','#C8A2C8','2026-08-27 01:08:09','2026-08-27 01:08:09'),(95,'Verde Esmeralda','#10B981','2026-08-27 01:08:20','2026-08-27 01:08:20'),(96,'Café','#6F4E37','2026-08-27 01:25:18','2026-08-27 01:25:18'),(97,'Verde Agua','#7FFFD4','2026-08-27 01:28:13','2026-08-27 01:28:13'),(98,'Café Claro','#B5651D','2026-09-16 15:15:25','2026-09-16 15:15:25'),(99,'rosa','#EC4899','2026-09-30 13:03:39','2026-09-30 13:03:39'),(100,'Rosa Bebé','#F4C2C2','2026-09-30 13:07:00','2026-09-30 13:07:00'),(101,'beige','#D6B89C','2026-10-28 13:11:07','2026-10-28 13:11:07'),(102,'Gris Oscuro','#404040','2026-10-28 14:02:22','2026-10-28 14:02:22'),(103,'gris','#737373','2026-10-28 21:00:26','2026-10-28 21:00:26'),(104,'beige claro','#D6B89C','2026-10-28 21:07:40','2026-10-28 21:07:40'),(105,'azul acero','#4682B4','2026-10-28 21:08:06','2026-10-28 21:08:06');
/*!40000 ALTER TABLE `colores` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `compra_detalles`
--

DROP TABLE IF EXISTS `compra_detalles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `compra_detalles` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `compra_id` bigint unsigned NOT NULL,
  `producto` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `talla` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `color` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cantidad` int NOT NULL DEFAULT '1',
  `precio_unitario` decimal(10,2) NOT NULL DEFAULT '0.00',
  `subtotal` decimal(10,2) NOT NULL DEFAULT '0.00',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `producto_id` bigint unsigned DEFAULT NULL,
  `producto_variante_id` bigint unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `compra_detalles_compra_id_foreign` (`compra_id`),
  KEY `compra_detalles_producto_id_foreign` (`producto_id`),
  KEY `compra_detalles_producto_variante_id_foreign` (`producto_variante_id`),
  CONSTRAINT `compra_detalles_compra_id_foreign` FOREIGN KEY (`compra_id`) REFERENCES `compras` (`id`) ON DELETE CASCADE,
  CONSTRAINT `compra_detalles_producto_id_foreign` FOREIGN KEY (`producto_id`) REFERENCES `productos` (`id`) ON DELETE SET NULL,
  CONSTRAINT `compra_detalles_producto_variante_id_foreign` FOREIGN KEY (`producto_variante_id`) REFERENCES `producto_variantes` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=167 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `compra_detalles`
--

LOCK TABLES `compra_detalles` WRITE;
/*!40000 ALTER TABLE `compra_detalles` DISABLE KEYS */;
INSERT INTO `compra_detalles` VALUES (70,45,'Vestido Corto con Lazo','M','Negro',2,100.00,200.00,'2026-10-19 21:51:46','2026-10-19 21:51:46',30,215),(71,45,'Vestido Corto con Lazo','S','Crema',2,100.00,200.00,'2026-10-19 21:51:46','2026-10-19 21:51:46',30,219),(72,45,'Vestido Corto con Lazo','L','Bordó',2,100.00,200.00,'2026-10-19 21:51:46','2026-10-19 21:51:46',30,211),(88,47,'Polera Blanca Mariposa','S','Blanco',2,60.00,120.00,'2026-10-19 22:20:01','2026-10-19 22:20:01',32,231),(89,47,'Polera Blanca Mariposa','L','Vinotinto',2,60.00,120.00,'2026-10-19 22:20:01','2026-10-19 22:20:01',32,227),(90,47,'Polera Blanca Mariposa','M','Café',2,60.00,120.00,'2026-10-19 22:20:01','2026-10-19 22:20:01',32,232),(91,44,'polera','S','Azul Marino',2,100.00,200.00,'2026-10-19 22:21:29','2026-10-19 22:21:29',NULL,NULL),(92,44,'polera','L','Bordó',2,100.00,200.00,'2026-10-19 22:21:29','2026-10-19 22:21:29',NULL,NULL),(93,44,'polera','M','Verde Esmeralda',2,100.00,200.00,'2026-10-19 22:21:29','2026-10-19 22:21:29',NULL,NULL),(94,44,'polera','XL','Azul Marino',2,100.00,200.00,'2026-10-19 22:21:29','2026-10-19 22:21:29',NULL,NULL),(110,43,'Vestido Manga Larga','XS','Azul',1,100.00,100.00,'2026-10-22 22:28:29','2026-10-22 22:28:29',34,341),(111,43,'Vestido Manga Larga','S','Negro',1,100.00,100.00,'2026-10-22 22:28:29','2026-10-22 22:28:29',34,322),(112,43,'Vestido Manga Larga','L','Vinotinto',1,100.00,100.00,'2026-10-22 22:28:29','2026-10-22 22:28:29',34,328),(113,43,'Vestido Manga Larga','M','Café',1,100.00,100.00,'2026-10-22 22:28:29','2026-10-22 22:28:29',34,334),(114,43,'Vestido Manga Larga','XL','Rosa Bebé',2,100.00,200.00,'2026-10-22 22:28:29','2026-10-22 22:28:29',34,340),(117,46,'polera','L','Café',3,100.00,300.00,'2026-10-27 22:47:08','2026-10-27 22:47:08',31,354),(118,46,'polera','M','Rosa Bebé',3,100.00,300.00,'2026-10-27 22:47:08','2026-10-27 22:47:08',31,353),(127,49,'Polera Calvin Klein','L','Azul Marino',3,60.00,180.00,'2026-10-28 23:14:31','2026-10-28 23:14:31',35,364),(128,49,'Polera Calvin Klein','M','Negro',3,60.00,180.00,'2026-10-28 23:14:31','2026-10-28 23:14:31',35,360),(133,48,'Polera Boston','S','Blanco',2,100.00,200.00,'2026-10-29 00:18:32','2026-10-29 00:18:32',36,378),(134,48,'Polera Boston','L','Azul Marino',1,100.00,100.00,'2026-10-29 00:18:32','2026-10-29 00:18:32',36,368),(135,48,'Polera Boston','M','Vinotinto',2,100.00,200.00,'2026-10-29 00:18:32','2026-10-29 00:18:32',36,371),(136,48,'Polera Boston','XL','beige',1,100.00,100.00,'2026-10-29 00:18:32','2026-10-29 00:18:32',36,413),(137,50,'sudaderas','S','Negro',1,100.00,100.00,'2026-10-29 14:12:57','2026-10-29 14:12:57',38,400),(138,50,'sudaderas','L','Crema',2,100.00,200.00,'2026-10-29 14:12:57','2026-10-29 14:12:57',38,394),(139,50,'sudaderas','M','Bordó',2,100.00,200.00,'2026-10-29 14:12:57','2026-10-29 14:12:57',38,395),(140,50,'sudaderas','XL','azul acero',1,100.00,100.00,'2026-10-29 14:12:57','2026-10-29 14:12:57',38,409),(155,53,'sudadres BrooKlyn New York','S','Negro',1,0.00,0.00,'2026-11-12 21:40:37','2026-11-12 21:40:37',37,386),(156,53,'sudadres BrooKlyn New York','S','Café',2,0.00,0.00,'2026-11-12 21:40:37','2026-11-12 21:40:37',37,387),(157,53,'sudadres BrooKlyn New York','L','Negro',2,0.00,0.00,'2026-11-12 21:40:37','2026-11-12 21:40:37',37,380),(164,51,'sudadres BrooKlyn New York','S','Negro',1,70.00,70.00,'2026-11-13 02:35:55','2026-11-13 02:35:55',37,386),(165,51,'sudadres BrooKlyn New York','L','Café',2,70.00,140.00,'2026-11-13 02:35:55','2026-11-13 02:35:55',37,381),(166,51,'sudadres BrooKlyn New York','M','gris',3,70.00,210.00,'2026-11-13 02:35:55','2026-11-13 02:35:55',37,390);
/*!40000 ALTER TABLE `compra_detalles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `compras`
--

DROP TABLE IF EXISTS `compras`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `compras` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `proveedor_id` bigint unsigned NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  `numero_compra` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `total` decimal(10,2) NOT NULL DEFAULT '0.00',
  `fecha` date NOT NULL,
  `observaciones` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `estado` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'completada',
  `anulada_en` timestamp NULL DEFAULT NULL,
  `anulada_por_user_id` bigint unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `compras_numero_compra_unique` (`numero_compra`),
  KEY `compras_proveedor_id_foreign` (`proveedor_id`),
  KEY `compras_user_id_foreign` (`user_id`),
  KEY `compras_anulada_por_user_id_foreign` (`anulada_por_user_id`),
  CONSTRAINT `compras_anulada_por_user_id_foreign` FOREIGN KEY (`anulada_por_user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `compras_proveedor_id_foreign` FOREIGN KEY (`proveedor_id`) REFERENCES `proveedores` (`id`) ON DELETE CASCADE,
  CONSTRAINT `compras_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=54 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `compras`
--

LOCK TABLES `compras` WRITE;
/*!40000 ALTER TABLE `compras` DISABLE KEYS */;
INSERT INTO `compras` VALUES (43,6,15,'CMP-20260930-0001',600.00,'2026-09-30',NULL,'completada',NULL,NULL,'2026-09-30 13:23:00','2026-10-19 22:24:53'),(44,6,15,'CMP-20261007-0044',800.00,'2026-10-07',NULL,'anulada','2026-10-22 22:14:13',15,'2026-10-07 15:05:53','2026-10-22 22:14:13'),(45,6,15,'CMP-20261007-0045',600.00,'2026-10-07',NULL,'completada',NULL,NULL,'2026-10-07 15:06:46','2026-10-27 23:06:51'),(46,6,15,'CMP-20261019-0046',600.00,'2026-10-19',NULL,'completada',NULL,NULL,'2026-10-19 16:20:16','2026-10-27 22:46:55'),(47,6,15,'CMP-20261019-0047',360.00,'2026-10-19',NULL,'completada',NULL,NULL,'2026-10-19 22:03:08','2026-10-19 22:03:08'),(48,8,15,'CMP-20261028-0048',600.00,'2026-10-28',NULL,'completada',NULL,NULL,'2026-10-28 23:12:33','2026-10-28 23:12:33'),(49,8,15,'CMP-20261028-0049',360.00,'2026-10-28',NULL,'completada',NULL,NULL,'2026-10-28 23:14:31','2026-10-28 23:14:31'),(50,8,15,'CMP-20261028-0050',600.00,'2026-10-28',NULL,'completada',NULL,NULL,'2026-10-29 00:17:51','2026-10-29 00:17:51'),(51,9,15,'CMP-20261029-0051',420.00,'2026-10-29',NULL,'completada',NULL,NULL,'2026-10-29 18:38:47','2026-10-29 18:38:47'),(53,10,15,'CMP-20261112-0053',0.00,'2029-10-12',NULL,'anulada','2026-11-12 21:43:15',15,'2026-11-12 21:22:43','2026-11-12 21:43:15');
/*!40000 ALTER TABLE `compras` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `failed_jobs`
--

LOCK TABLES `failed_jobs` WRITE;
/*!40000 ALTER TABLE `failed_jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `failed_jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inventario`
--

DROP TABLE IF EXISTS `inventario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `inventario` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `producto_id` bigint unsigned NOT NULL,
  `stock_actual` int NOT NULL DEFAULT '0',
  `disponible` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `inventario_producto_id_unique` (`producto_id`),
  CONSTRAINT `inventario_producto_id_foreign` FOREIGN KEY (`producto_id`) REFERENCES `productos` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=52 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inventario`
--

LOCK TABLES `inventario` WRITE;
/*!40000 ALTER TABLE `inventario` DISABLE KEYS */;
INSERT INTO `inventario` VALUES (41,30,5,1,'2026-10-06 15:08:17','2026-10-29 18:42:19'),(42,31,6,1,'2026-10-06 15:43:55','2026-10-28 09:47:17'),(43,32,6,1,'2026-10-07 14:50:43','2026-10-19 22:21:29'),(45,34,6,1,'2026-10-22 22:06:55','2026-10-22 22:28:02'),(46,35,6,1,'2026-10-28 13:07:49','2026-10-28 23:14:53'),(47,36,6,1,'2026-10-28 13:14:32','2026-10-28 23:14:58'),(48,37,3,1,'2026-10-28 21:00:00','2026-11-13 02:34:24'),(49,38,5,1,'2026-10-28 21:07:13','2026-10-29 14:29:59');
/*!40000 ALTER TABLE `inventario` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inventario_movimientos`
--

DROP TABLE IF EXISTS `inventario_movimientos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `inventario_movimientos` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `inventario_id` bigint unsigned NOT NULL,
  `tipo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `cantidad` int NOT NULL,
  `motivo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `origen_tipo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `origen_id` bigint unsigned DEFAULT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `inventario_movimientos_inventario_id_foreign` (`inventario_id`),
  KEY `inventario_movimientos_user_id_foreign` (`user_id`),
  KEY `inventario_movimientos_origen_tipo_origen_id_index` (`origen_tipo`,`origen_id`),
  CONSTRAINT `inventario_movimientos_inventario_id_foreign` FOREIGN KEY (`inventario_id`) REFERENCES `inventario` (`id`) ON DELETE CASCADE,
  CONSTRAINT `inventario_movimientos_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=116 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inventario_movimientos`
--

LOCK TABLES `inventario_movimientos` WRITE;
/*!40000 ALTER TABLE `inventario_movimientos` DISABLE KEYS */;
INSERT INTO `inventario_movimientos` VALUES (77,41,'entrada',6,'Compra #CMP-20261007-0045','compra',45,15,'2026-10-07 15:06:46','2026-10-07 15:06:46'),(80,42,'entrada',6,'Compra #CMP-20261019-0046','compra',46,15,'2026-10-19 16:20:16','2026-10-27 22:46:55'),(83,43,'entrada',6,'Compra #CMP-20261019-0047','compra',47,15,'2026-10-19 22:03:08','2026-10-19 22:07:56'),(86,45,'entrada',6,'Compra #CMP-20260930-0001','compra',43,15,'2026-10-22 22:28:02','2026-10-22 22:28:02'),(88,47,'entrada',6,'Compra #CMP-20261028-0048','compra',48,15,'2026-10-28 23:12:33','2026-10-28 23:12:53'),(92,46,'entrada',3,'Compra #CMP-20261028-0049','compra',49,15,'2026-10-28 23:14:31','2026-10-28 23:14:31'),(93,46,'entrada',3,'Compra #CMP-20261028-0049','compra',49,15,'2026-10-28 23:14:31','2026-10-28 23:14:31'),(94,49,'entrada',6,'Compra #CMP-20261028-0050','compra',50,15,'2026-10-29 00:17:51','2026-10-29 14:12:57'),(100,49,'salida',1,'Venta #VNT-20261029-0001','venta',21,15,'2026-10-29 14:29:59','2026-10-29 14:29:59'),(101,48,'entrada',6,'Compra #CMP-20261029-0051','compra',51,15,'2026-10-29 18:38:47','2026-11-12 21:41:57'),(104,41,'salida',1,'Venta #VNT-20261029-0022','venta',22,15,'2026-10-29 18:40:57','2026-10-29 18:40:57'),(105,48,'salida',1,'Venta automática #VNT-20261105-0023 del pedido #PED-20261105-0001','venta',33,24,'2026-11-05 22:17:11','2026-11-05 22:17:11'),(106,48,'salida',1,'Venta automática #VNT-20261105-0034 del pedido #PED-20261105-0021','venta',34,24,'2026-11-05 22:19:47','2026-11-05 22:19:47'),(107,48,'salida',1,'Venta automática #VNT-20261106-0035 del pedido #PED-20261106-0030','venta',35,24,'2026-11-06 18:57:25','2026-11-06 18:57:25'),(112,48,'entrada',5,'Compra #CMP-20261112-0053','compra',53,15,'2026-11-12 21:22:43','2026-11-12 21:40:37'),(113,48,'salida',1,'Anulación de compra #CMP-20261112-0053','anulacion_compra',53,15,'2026-11-12 21:43:15','2026-11-12 21:43:15'),(114,48,'salida',2,'Anulación de compra #CMP-20261112-0053','anulacion_compra',53,15,'2026-11-12 21:43:15','2026-11-12 21:43:15'),(115,48,'salida',2,'Anulación de compra #CMP-20261112-0053','anulacion_compra',53,15,'2026-11-12 21:43:15','2026-11-12 21:43:15');
/*!40000 ALTER TABLE `inventario_movimientos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `job_batches`
--

DROP TABLE IF EXISTS `job_batches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `job_batches` (
  `id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `job_batches`
--

LOCK TABLES `job_batches` WRITE;
/*!40000 ALTER TABLE `job_batches` DISABLE KEYS */;
/*!40000 ALTER TABLE `job_batches` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jobs`
--

DROP TABLE IF EXISTS `jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` smallint unsigned NOT NULL,
  `reserved_at` int unsigned DEFAULT NULL,
  `available_at` int unsigned NOT NULL,
  `created_at` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jobs`
--

LOCK TABLES `jobs` WRITE;
/*!40000 ALTER TABLE `jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `marcas`
--

DROP TABLE IF EXISTS `marcas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `marcas` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `marcas_nombre_unique` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `marcas`
--

LOCK TABLES `marcas` WRITE;
/*!40000 ALTER TABLE `marcas` DISABLE KEYS */;
INSERT INTO `marcas` VALUES (2,'Scraper','2026-06-30 19:53:42','2026-06-30 19:53:42'),(3,'Tatoo','2026-06-30 19:53:42','2026-10-26 18:04:43'),(4,'Galaxy','2026-06-30 19:53:42','2026-06-30 19:53:42'),(7,'Puma','2026-06-30 19:53:42','2026-06-30 19:53:42'),(8,'Zara','2026-06-30 19:53:42','2026-06-30 19:53:42'),(13,'Calvin Klein','2026-06-30 19:53:42','2026-06-30 19:53:42'),(18,'Shein','2026-06-30 19:53:42','2026-06-30 19:53:42');
/*!40000 ALTER TABLE `marcas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=65 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES (1,'0001_01_01_000000_create_users_table',1),(2,'0001_01_01_000001_create_cache_table',1),(3,'0001_01_01_000002_create_jobs_table',1),(4,'2025_08_14_170933_add_two_factor_columns_to_users_table',1),(7,'2026_05_12_144122_create_clientes_table',2),(8,'2026_05_19_143920_create_permissions_table',3),(9,'2026_05_19_143920_create_roles_table',3),(10,'2026_05_19_143921_create_permission_role_table',3),(11,'2026_05_19_143921_create_role_user_table',3),(12,'2026_05_19_143922_add_role_column_to_users_table',3),(13,'2026_05_26_155006_add_status_to_users_table',4),(15,'2026_06_02_165504_add_profile_fields_to_users_table',5),(16,'2026_06_02_165505_make_name_nullable_in_users_table',6),(17,'2026_06_29_162523_create_proveedores_table',7),(18,'2026_06_29_163653_create_compras_table',8),(19,'2026_06_29_164829_create_compra_detalles_table',9),(20,'2026_06_30_000001_create_categorias_table',10),(21,'2026_06_30_000002_create_marcas_table',10),(22,'2026_06_30_000003_create_modelos_table',10),(23,'2026_06_30_000004_create_productos_table',10),(24,'2026_06_30_000005_add_marca_id_to_modelos_table',11),(28,'2026_06_30_153621_create_colores_table',12),(29,'2026_06_30_153622_create_tallas_table',12),(30,'2026_06_30_153623_add_talla_color_to_productos_table',13),(31,'2026_06_30_180000_create_inventario_table',14),(32,'2026_06_30_181000_create_inventario_movimientos_table',14),(33,'2026_07_21_145748_add_estado_to_productos_table',15),(34,'2026_07_21_151659_alter_clientes_add_apellido_ci_nit_table',16),(35,'2026_07_21_151707_create_ventas_table',16),(36,'2026_07_21_151708_create_venta_detalles_table',16),(37,'2026_07_21_153018_alter_ventas_add_estado_and_venta_detalles_add_producto_id_table',17),(38,'2026_07_21_154537_add_producto_id_to_compra_detalles_table',18),(39,'2026_07_21_160628_add_producto_id_to_compra_detalles_table',19),(40,'2026_07_21_165003_create_producto_variantes_table',20),(41,'2026_08_04_154641_add_genero_to_productos_table',21),(42,'2026_08_04_154642_make_marca_id_nullable_on_modelos_table',21),(43,'2026_08_04_154644_seed_tallas_and_modelos_data',21),(44,'2026_08_06_205552_create_pedidos_table',22),(45,'2026_08_06_205554_create_pedido_detalles_table',22),(46,'2026_08_06_205555_add_pedidos_permissions',22),(47,'2026_08_11_152837_add_origin_to_inventario_movimientos_table',23),(48,'2026_08_12_134340_add_google_id_to_users_table',24),(49,'2026_08_12_154651_add_user_id_to_clientes_table',25),(50,'2026_08_31_111932_drop_modelos_and_remove_modelo_id_from_productos',26),(51,'2026_09_15_184726_add_deleted_at_to_proveedores_table',27),(52,'2026_09_28_123000_add_talla_y_color_to_compra_detalles_table',28),(53,'2026_09_29_123510_create_producto_imagens_table',29),(54,'2026_09_29_125835_repair_missing_producto_imagenes_table',30),(55,'2026_10_02_125212_add_estado_to_clientes_table',31),(56,'2026_10_06_111316_add_anulacion_fields_to_compras_table',32),(57,'2026_10_14_000001_add_producto_variante_id_to_compra_detalles_table',33),(58,'2026_10_14_191359_add_color_id_to_producto_imagenes_table',34),(59,'2026_10_19_120000_add_variant_snapshot_to_venta_detalles_table',35),(60,'2026_10_28_220821_add_registrado_por_user_id_to_clientes_table',36),(61,'2026_10_28_220822_sync_vendedor_compras_clientes_permissions',36),(62,'2026_10_29_093607_add_venta_id_to_pedidos_table',37),(63,'2026_10_29_100758_add_producto_variante_id_to_pedido_detalles_table',37),(64,'2026_11_09_091152_add_comprobante_pago_to_pedidos_table',38);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `password_reset_tokens`
--

DROP TABLE IF EXISTS `password_reset_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `password_reset_tokens`
--

LOCK TABLES `password_reset_tokens` WRITE;
/*!40000 ALTER TABLE `password_reset_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `password_reset_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pedido_detalles`
--

DROP TABLE IF EXISTS `pedido_detalles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pedido_detalles` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `pedido_id` bigint unsigned NOT NULL,
  `producto_id` bigint unsigned DEFAULT NULL,
  `producto_variante_id` bigint unsigned DEFAULT NULL,
  `producto` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `cantidad` int NOT NULL DEFAULT '1',
  `precio` decimal(10,2) NOT NULL DEFAULT '0.00',
  `subtotal` decimal(10,2) NOT NULL DEFAULT '0.00',
  `color` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `talla` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `imagen` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `pedido_detalles_pedido_id_foreign` (`pedido_id`),
  KEY `pedido_detalles_producto_id_foreign` (`producto_id`),
  KEY `pedido_detalles_producto_variante_id_foreign` (`producto_variante_id`),
  CONSTRAINT `pedido_detalles_pedido_id_foreign` FOREIGN KEY (`pedido_id`) REFERENCES `pedidos` (`id`) ON DELETE CASCADE,
  CONSTRAINT `pedido_detalles_producto_id_foreign` FOREIGN KEY (`producto_id`) REFERENCES `productos` (`id`) ON DELETE SET NULL,
  CONSTRAINT `pedido_detalles_producto_variante_id_foreign` FOREIGN KEY (`producto_variante_id`) REFERENCES `producto_variantes` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=43 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pedido_detalles`
--

LOCK TABLES `pedido_detalles` WRITE;
/*!40000 ALTER TABLE `pedido_detalles` DISABLE KEYS */;
INSERT INTO `pedido_detalles` VALUES (21,20,37,383,'sudadres BrooKlyn New York',1,150.00,150.00,'Negro','M','http://localhost:8000/storage/productos/aasOKX9PBXjifIKyeHm2pEcSzemfZ6e6Ro8Pk90d.jpg','2026-11-05 22:17:11','2026-11-05 22:17:11'),(22,21,37,383,'sudadres BrooKlyn New York',1,150.00,150.00,'Negro','M','http://localhost:8000/storage/productos/aasOKX9PBXjifIKyeHm2pEcSzemfZ6e6Ro8Pk90d.jpg','2026-11-05 22:19:46','2026-11-05 22:19:46'),(23,22,32,227,'Polera Blanca Mariposa',1,80.00,80.00,'Vinotinto','L','http://localhost:8000/storage/productos/0SqCFY1Cxr5TuE4NnSz0rcdxXocUnJm6lGbCxxjk.jpg','2026-11-05 23:15:58','2026-11-05 23:15:58'),(24,23,36,372,'Polera Boston',1,85.00,85.00,'Azul Marino','M','http://localhost:8000/storage/productos/eaKrSUXnfRwemup7m4RIdr9EXHvVrS2SQdrN7MlR.jpg','2026-11-06 00:35:46','2026-11-06 00:35:46'),(25,24,32,233,'Polera Blanca Mariposa',1,80.00,80.00,'Vinotinto','M','http://localhost:8000/storage/productos/0SqCFY1Cxr5TuE4NnSz0rcdxXocUnJm6lGbCxxjk.jpg','2026-11-06 00:38:19','2026-11-06 00:38:19'),(26,25,32,233,'Polera Blanca Mariposa',1,80.00,80.00,'Vinotinto','M','http://localhost:8000/storage/productos/0SqCFY1Cxr5TuE4NnSz0rcdxXocUnJm6lGbCxxjk.jpg','2026-11-06 00:48:45','2026-11-06 00:48:45'),(27,26,32,233,'Polera Blanca Mariposa',1,80.00,80.00,'Vinotinto','M','http://localhost:8000/storage/productos/0SqCFY1Cxr5TuE4NnSz0rcdxXocUnJm6lGbCxxjk.jpg','2026-11-06 00:52:48','2026-11-06 00:52:48'),(28,27,32,233,'Polera Blanca Mariposa',1,80.00,80.00,'Vinotinto','M','http://localhost:8000/storage/productos/0SqCFY1Cxr5TuE4NnSz0rcdxXocUnJm6lGbCxxjk.jpg','2026-11-06 00:54:03','2026-11-06 00:54:03'),(29,28,32,233,'Polera Blanca Mariposa',1,80.00,80.00,'Vinotinto','M','http://localhost:8000/storage/productos/0SqCFY1Cxr5TuE4NnSz0rcdxXocUnJm6lGbCxxjk.jpg','2026-11-06 12:03:12','2026-11-06 12:03:12'),(30,29,32,226,'Polera Blanca Mariposa',1,80.00,80.00,'Café','L','http://localhost:8000/storage/productos/0SqCFY1Cxr5TuE4NnSz0rcdxXocUnJm6lGbCxxjk.jpg','2026-11-06 18:54:28','2026-11-06 18:54:28'),(31,30,37,390,'sudadres BrooKlyn New York',1,150.00,150.00,'gris','M','http://localhost:8000/storage/productos/aasOKX9PBXjifIKyeHm2pEcSzemfZ6e6Ro8Pk90d.jpg','2026-11-06 18:57:13','2026-11-06 18:57:13'),(32,31,32,227,'Polera Blanca Mariposa',1,80.00,80.00,'Vinotinto','L','http://localhost:8000/storage/productos/0SqCFY1Cxr5TuE4NnSz0rcdxXocUnJm6lGbCxxjk.jpg','2026-11-07 01:11:29','2026-11-07 01:11:29'),(33,32,32,232,'Polera Blanca Mariposa',1,80.00,80.00,'Café','M','http://localhost:8000/storage/productos/0SqCFY1Cxr5TuE4NnSz0rcdxXocUnJm6lGbCxxjk.jpg','2026-11-07 01:43:16','2026-11-07 01:43:16'),(34,33,32,233,'Polera Blanca Mariposa',1,80.00,80.00,'Vinotinto','M','http://localhost:8000/storage/productos/0SqCFY1Cxr5TuE4NnSz0rcdxXocUnJm6lGbCxxjk.jpg','2026-11-07 02:14:32','2026-11-07 02:14:32'),(35,34,36,367,'Polera Boston',1,85.00,85.00,'Vinotinto','L','http://localhost:8000/storage/productos/eaKrSUXnfRwemup7m4RIdr9EXHvVrS2SQdrN7MlR.jpg','2026-11-07 02:39:21','2026-11-07 02:39:21'),(36,35,35,359,'Polera Calvin Klein',1,140.00,140.00,'Negro','L','http://localhost:8000/storage/productos/XjxVyKnXdK9Y1OQH4ii2eQDl0ntT7vSUmeD70pek.jpg','2026-11-07 02:47:48','2026-11-07 02:47:48'),(37,36,32,226,'Polera Blanca Mariposa',1,80.00,80.00,'Café','L','http://localhost:8000/storage/productos/0SqCFY1Cxr5TuE4NnSz0rcdxXocUnJm6lGbCxxjk.jpg','2026-11-07 03:08:39','2026-11-07 03:08:39'),(38,37,32,229,'Polera Blanca Mariposa',1,80.00,80.00,'Café','S','http://localhost:8000/storage/productos/0SqCFY1Cxr5TuE4NnSz0rcdxXocUnJm6lGbCxxjk.jpg','2026-11-09 13:01:42','2026-11-09 13:01:42'),(39,38,32,226,'Polera Blanca Mariposa',1,80.00,80.00,'Café','L','http://localhost:8000/storage/productos/0SqCFY1Cxr5TuE4NnSz0rcdxXocUnJm6lGbCxxjk.jpg','2026-11-09 13:06:55','2026-11-09 13:06:55'),(40,39,36,367,'Polera Boston',1,85.00,85.00,'Vinotinto','L','http://localhost:8000/storage/productos/eaKrSUXnfRwemup7m4RIdr9EXHvVrS2SQdrN7MlR.jpg','2026-11-09 13:39:40','2026-11-09 13:39:40'),(41,40,38,409,'sudaderas',4,150.00,600.00,'azul acero','XL','http://localhost:8000/storage/productos/k7dJw4wLcdCalwjPGJCwXt1Wp8viaXBG5FNgXu6v.jpg','2026-11-12 21:25:26','2026-11-12 21:25:26'),(42,41,32,232,'Polera Blanca Mariposa',1,80.00,80.00,'Café','M','http://localhost:8000/storage/productos/0SqCFY1Cxr5TuE4NnSz0rcdxXocUnJm6lGbCxxjk.jpg','2026-11-13 01:58:09','2026-11-13 01:58:09');
/*!40000 ALTER TABLE `pedido_detalles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pedidos`
--

DROP TABLE IF EXISTS `pedidos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pedidos` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `numero` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  `venta_id` bigint unsigned DEFAULT NULL,
  `total` decimal(10,2) NOT NULL DEFAULT '0.00',
  `estado` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Pendiente',
  `metodo_pago` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `comprobante_pago` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `pedidos_numero_unique` (`numero`),
  UNIQUE KEY `pedidos_venta_id_unique` (`venta_id`),
  KEY `pedidos_user_id_foreign` (`user_id`),
  CONSTRAINT `pedidos_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `pedidos_venta_id_foreign` FOREIGN KEY (`venta_id`) REFERENCES `ventas` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=42 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pedidos`
--

LOCK TABLES `pedidos` WRITE;
/*!40000 ALTER TABLE `pedidos` DISABLE KEYS */;
INSERT INTO `pedidos` VALUES (20,'PED-20261105-0001',24,33,150.00,'Confirmado','Pago por QR / WhatsApp',NULL,'2026-11-05 22:17:11','2026-11-05 22:17:11'),(21,'PED-20261105-0021',24,34,150.00,'Confirmado','Pago por QR / WhatsApp',NULL,'2026-11-05 22:19:46','2026-11-05 22:19:47'),(22,'PED-20261105-0022',24,NULL,80.00,'Cancelado','Solicitud de compra desde el carrito',NULL,'2026-11-05 23:15:58','2026-11-05 23:17:19'),(23,'PED-20261105-0023',24,NULL,85.00,'Cancelado','Solicitud de compra desde el carrito',NULL,'2026-11-06 00:35:46','2026-11-06 00:36:24'),(24,'PED-20261105-0024',24,NULL,80.00,'Cancelado','Solicitud de compra desde el carrito',NULL,'2026-11-06 00:38:19','2026-11-06 00:42:58'),(25,'PED-20261105-0025',24,NULL,80.00,'Cancelado','Solicitud de compra desde el carrito',NULL,'2026-11-06 00:48:45','2026-11-06 00:50:06'),(26,'PED-20261105-0026',24,NULL,80.00,'Cancelado','Solicitud de compra desde el carrito',NULL,'2026-11-06 00:52:48','2026-11-06 00:53:42'),(27,'PED-20261105-0027',24,NULL,80.00,'Cancelado','Solicitud de compra desde el carrito',NULL,'2026-11-06 00:54:03','2026-11-06 00:54:40'),(28,'PED-20261106-0028',24,NULL,80.00,'Cancelado','Solicitud de compra desde el carrito',NULL,'2026-11-06 12:03:12','2026-11-06 12:03:39'),(29,'PED-20261106-0029',24,NULL,80.00,'Cancelado','Solicitud de compra desde el carrito',NULL,'2026-11-06 18:54:28','2026-11-06 18:55:17'),(30,'PED-20261106-0030',24,35,150.00,'Confirmado','Solicitud de compra desde el carrito',NULL,'2026-11-06 18:57:13','2026-11-06 18:57:25'),(31,'PED-20261106-0031',24,NULL,80.00,'Cancelado','Solicitud de compra desde el carrito',NULL,'2026-11-07 01:11:28','2026-11-07 01:11:56'),(32,'PED-20261106-0032',24,NULL,80.00,'Cancelado','Solicitud de compra desde el carrito',NULL,'2026-11-07 01:43:16','2026-11-07 01:43:44'),(33,'PED-20261106-0033',24,NULL,80.00,'Cancelado','Solicitud de compra desde el carrito',NULL,'2026-11-07 02:14:32','2026-11-07 02:16:05'),(34,'PED-20261106-0034',24,NULL,85.00,'Cancelado','Solicitud de compra desde el carrito',NULL,'2026-11-07 02:39:20','2026-11-07 02:47:25'),(35,'PED-20261106-0035',24,NULL,140.00,'Cancelado','Solicitud de compra desde el carrito',NULL,'2026-11-07 02:47:48','2026-11-07 02:49:24'),(36,'PED-20261106-0036',24,NULL,80.00,'Cancelado','Solicitud de compra desde el carrito',NULL,'2026-11-07 03:08:39','2026-11-07 03:11:51'),(37,'PED-20261109-0037',24,NULL,80.00,'Cancelado','Solicitud de compra desde el carrito',NULL,'2026-11-09 13:01:42','2026-11-09 13:04:07'),(38,'PED-20261109-0038',24,NULL,80.00,'Cancelado','Solicitud de compra desde el carrito',NULL,'2026-11-09 13:06:55','2026-11-09 13:12:20'),(39,'PED-20261109-0039',24,NULL,85.00,'Cancelado','Solicitud de compra desde el carrito',NULL,'2026-11-09 13:39:40','2026-11-09 13:40:18'),(40,'PED-20261112-0040',24,NULL,600.00,'Cancelado','Solicitud de compra desde el carrito',NULL,'2026-11-12 21:25:26','2026-11-12 21:30:10'),(41,'PED-20261112-0041',24,NULL,80.00,'Cancelado','Solicitud de compra desde el carrito',NULL,'2026-11-13 01:58:09','2026-11-13 01:59:26');
/*!40000 ALTER TABLE `pedidos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `permission_role`
--

DROP TABLE IF EXISTS `permission_role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `permission_role` (
  `permission_id` bigint unsigned NOT NULL,
  `role_id` bigint unsigned NOT NULL,
  UNIQUE KEY `permission_role_permission_id_role_id_unique` (`permission_id`,`role_id`),
  KEY `permission_role_role_id_foreign` (`role_id`),
  CONSTRAINT `permission_role_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  CONSTRAINT `permission_role_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `permission_role`
--

LOCK TABLES `permission_role` WRITE;
/*!40000 ALTER TABLE `permission_role` DISABLE KEYS */;
INSERT INTO `permission_role` VALUES (1,1),(14,1),(15,1),(16,1),(17,1),(18,1),(19,1),(20,1),(21,1),(22,1),(23,1),(24,1),(25,1),(26,1),(27,1),(28,1),(29,1),(30,1),(31,1),(32,1),(33,1),(34,1),(35,1),(36,1),(1,4),(14,4),(18,4),(19,4),(20,4),(21,4),(24,4),(25,4),(28,4),(33,4),(34,4),(36,4),(1,8),(14,8),(15,8),(16,8),(17,8),(18,8),(19,8),(20,8),(21,8),(22,8),(23,8),(25,8),(26,8),(27,8),(28,8),(29,8),(30,8),(31,8),(32,8),(33,8),(34,8),(35,8),(36,8);
/*!40000 ALTER TABLE `permission_role` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `permissions`
--

DROP TABLE IF EXISTS `permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `permissions` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `grupo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `permissions_nombre_unique` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `permissions`
--

LOCK TABLES `permissions` WRITE;
/*!40000 ALTER TABLE `permissions` DISABLE KEYS */;
INSERT INTO `permissions` VALUES (1,'panel.ver','Ver panel principal','panel','2026-05-19 18:42:16','2026-05-19 18:42:16'),(14,'productos.ver','Listar productos','productos','2026-06-16 18:40:16','2026-06-16 18:40:16'),(15,'productos.crear','Crear productos','productos','2026-06-16 18:40:16','2026-06-16 18:40:16'),(16,'productos.editar','Editar productos','productos','2026-06-16 18:40:16','2026-06-16 18:40:16'),(17,'productos.eliminar','Eliminar productos','productos','2026-06-16 18:40:16','2026-06-16 18:40:16'),(18,'ventas.ver','Ver ventas','ventas','2026-06-16 18:40:16','2026-06-16 18:40:16'),(19,'ventas.crear','Registrar ventas','ventas','2026-06-16 18:40:16','2026-06-16 18:40:16'),(20,'compras.ver','Ver compras','compras','2026-06-16 18:40:16','2026-06-16 18:40:16'),(21,'compras.crear','Registrar compras','compras','2026-06-16 18:40:16','2026-06-16 18:40:16'),(22,'inventario.ver','Ver inventario','inventario','2026-06-16 18:40:16','2026-06-16 18:40:16'),(23,'inventario.gestion','Gestionar inventario','inventario','2026-06-16 18:40:16','2026-06-16 18:40:16'),(24,'clientes.ver','Listar clientes','clientes','2026-06-16 18:40:16','2026-06-16 18:40:16'),(25,'clientes.gestion','Crear/editar/eliminar clientes','clientes','2026-06-16 18:40:16','2026-06-16 18:40:16'),(26,'proveedores.ver','Listar proveedores','proveedores','2026-06-16 18:40:16','2026-06-16 18:40:16'),(27,'proveedores.gestion','Crear/editar/eliminar proveedores','proveedores','2026-06-16 18:40:16','2026-06-16 18:40:16'),(28,'facturas.ver','Ver facturas','facturas','2026-06-16 18:40:16','2026-06-16 18:40:16'),(29,'usuarios.gestion','Gestionar usuarios del sistema','usuarios','2026-06-16 18:40:16','2026-06-16 18:40:16'),(30,'configuraciones.gestion','Gestionar configuraciones','configuraciones','2026-06-16 18:40:16','2026-06-16 18:40:16'),(31,'compras.editar','Editar compras','compras','2026-06-29 20:40:32','2026-06-29 20:40:32'),(32,'compras.eliminar','Eliminar compras','compras','2026-06-29 20:40:38','2026-06-29 20:40:38'),(33,'pedidos.ver','Ver pedidos','pedidos','2026-08-07 01:09:01','2026-08-07 01:09:01'),(34,'pedidos.gestion','Gestionar pedidos','pedidos','2026-08-07 01:09:01','2026-08-07 01:09:01'),(35,'reportes.compras.ver','Ver reportes de compras','reportes','2026-08-11 16:31:08','2026-08-11 16:31:08'),(36,'reportes.ventas.ver','Ver reportes de ventas','reportes','2026-08-11 16:31:08','2026-08-11 16:31:08');
/*!40000 ALTER TABLE `permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `producto_imagenes`
--

DROP TABLE IF EXISTS `producto_imagenes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `producto_imagenes` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `producto_id` bigint unsigned NOT NULL,
  `color_id` bigint unsigned DEFAULT NULL,
  `ruta` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `orden` smallint unsigned NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `producto_imagenes_producto_id_orden_index` (`producto_id`,`orden`),
  KEY `producto_imagenes_color_id_foreign` (`color_id`),
  CONSTRAINT `producto_imagenes_color_id_foreign` FOREIGN KEY (`color_id`) REFERENCES `colores` (`id`) ON DELETE SET NULL,
  CONSTRAINT `producto_imagenes_producto_id_foreign` FOREIGN KEY (`producto_id`) REFERENCES `productos` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=59 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `producto_imagenes`
--

LOCK TABLES `producto_imagenes` WRITE;
/*!40000 ALTER TABLE `producto_imagenes` DISABLE KEYS */;
INSERT INTO `producto_imagenes` VALUES (19,30,93,'productos/phIFRQKbZwzMTsKkn33ebm9bIHKpmYzDkM6nUhCv.jpg',0,'2026-10-06 15:08:17','2026-10-14 23:22:00'),(20,30,86,'productos/tP0hcY2AH7cVaajg8rKzZotU5WQi2rUye6BUxWLA.jpg',1,'2026-10-06 15:08:17','2026-10-14 23:22:00'),(21,30,87,'productos/iUEuXFDxgeC3mDRUkvvKluqDG6tX9bfnRcio7IfY.jpg',2,'2026-10-06 15:08:17','2026-10-14 23:22:00'),(22,31,96,'productos/51GlwGlqX3Wje87biLKEpAmmxPfn2cKbBVWUoAcU.jpg',0,'2026-10-06 15:43:55','2026-10-14 23:22:00'),(23,31,100,'productos/RoFtGDfehKaGvI0iXnF6sdOkSQr29CJICq4W2ZS1.jpg',1,'2026-10-06 15:43:55','2026-10-14 23:22:00'),(24,32,96,'productos/0SqCFY1Cxr5TuE4NnSz0rcdxXocUnJm6lGbCxxjk.jpg',0,'2026-10-07 14:50:43','2026-10-14 23:15:45'),(25,32,88,'productos/Ycx2KxgMyNLIggBW5tx7BA97GMBKx1btFebZuR5g.jpg',1,'2026-10-07 14:50:43','2026-10-14 23:15:45'),(26,32,85,'productos/ujz47I3op50WCDi1qB2hpdslpafHtGA0DbZ2X2so.jpg',2,'2026-10-07 14:50:43','2026-10-14 23:15:45'),(35,34,NULL,'productos/jgt0OufKHz2o6Upk04JTugqvXZjt1oQS3RgbReFn.jpg',0,'2026-10-22 22:06:55','2026-10-22 22:06:55'),(36,34,NULL,'productos/D7NwaHNJHRkqv2sszSKVuHnL6POfghGLQPvpQN2X.jpg',1,'2026-10-22 22:06:55','2026-10-22 22:06:55'),(37,34,NULL,'productos/xnh0cAzrC8K2wcip1KUfHJ4tFgeWDOFoJJH3rpfg.jpg',2,'2026-10-22 22:06:55','2026-10-22 22:06:55'),(38,34,NULL,'productos/Jd9ZZYS2KgtFeUStpMxs0UjnClq9RZLErq6nmqJl.jpg',3,'2026-10-22 22:06:55','2026-10-22 22:06:55'),(39,34,NULL,'productos/vtbK7y5OQrw9arTqQe6Lcx0oLsX8skh8IZS1xB7I.jpg',4,'2026-10-22 22:06:55','2026-10-22 22:06:55'),(40,35,NULL,'productos/XjxVyKnXdK9Y1OQH4ii2eQDl0ntT7vSUmeD70pek.jpg',0,'2026-10-28 13:07:49','2026-10-28 13:07:49'),(41,35,NULL,'productos/JRenb7aBVphzHhyEotqWi4YNeXG3EGki2Hw6c4vG.jpg',1,'2026-10-28 13:07:49','2026-10-28 13:07:49'),(42,36,NULL,'productos/eaKrSUXnfRwemup7m4RIdr9EXHvVrS2SQdrN7MlR.jpg',0,'2026-10-28 13:14:32','2026-10-28 13:14:32'),(43,36,NULL,'productos/urocumOXcKe41jfRe8hyCRc0gWOx6y5HtIbWIYnn.jpg',1,'2026-10-28 13:14:32','2026-10-28 13:14:32'),(44,36,NULL,'productos/P0vbk124IyBCN96XIp6OBF3BRCTVx18hSpszlCCK.jpg',2,'2026-10-28 13:14:32','2026-10-28 13:14:32'),(45,36,NULL,'productos/AgIJc0dJ0b2YYJdfpKUoz76K1dY521cHtKvC1NqT.jpg',3,'2026-10-28 13:14:32','2026-10-28 13:14:32'),(46,37,NULL,'productos/aasOKX9PBXjifIKyeHm2pEcSzemfZ6e6Ro8Pk90d.jpg',0,'2026-10-28 21:00:00','2026-10-28 21:00:00'),(47,37,NULL,'productos/4pAnxBylxYUeQAvlS3gbIP9vVNid5bQJs21I6m1K.jpg',1,'2026-10-28 21:00:00','2026-10-28 21:00:00'),(48,37,NULL,'productos/1t1j05oi7MNI8kfJuv6kg9u17UR3W4UEmmj3aHGz.jpg',2,'2026-10-28 21:00:00','2026-10-28 21:00:00'),(49,38,NULL,'productos/k7dJw4wLcdCalwjPGJCwXt1Wp8viaXBG5FNgXu6v.jpg',0,'2026-10-28 21:07:12','2026-10-28 21:07:13'),(50,38,NULL,'productos/2HBT87XADz0qbvqD9bSgV3IrFlzPyQntfUs7kQAb.jpg',1,'2026-10-28 21:07:12','2026-10-28 21:07:13'),(51,38,NULL,'productos/Y6E4aXNu3T4Ukcio2CUiXkE6u1HaWSTY4ndq1fC6.jpg',2,'2026-10-28 21:07:13','2026-10-28 21:07:13'),(52,38,NULL,'productos/4ZZDUb6DHIX9XeLVEd29kNewLdsYsUsL2rwtog91.jpg',3,'2026-10-28 21:07:13','2026-10-28 21:07:13');
/*!40000 ALTER TABLE `producto_imagenes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `producto_variantes`
--

DROP TABLE IF EXISTS `producto_variantes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `producto_variantes` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `producto_id` bigint unsigned NOT NULL,
  `color_id` bigint unsigned NOT NULL,
  `talla_id` bigint unsigned NOT NULL,
  `stock` int NOT NULL DEFAULT '0',
  `disponible` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `producto_variantes_producto_id_color_id_talla_id_unique` (`producto_id`,`color_id`,`talla_id`),
  KEY `producto_variantes_color_id_foreign` (`color_id`),
  KEY `producto_variantes_talla_id_foreign` (`talla_id`),
  CONSTRAINT `producto_variantes_color_id_foreign` FOREIGN KEY (`color_id`) REFERENCES `colores` (`id`) ON DELETE CASCADE,
  CONSTRAINT `producto_variantes_producto_id_foreign` FOREIGN KEY (`producto_id`) REFERENCES `productos` (`id`) ON DELETE CASCADE,
  CONSTRAINT `producto_variantes_talla_id_foreign` FOREIGN KEY (`talla_id`) REFERENCES `tallas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=432 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `producto_variantes`
--

LOCK TABLES `producto_variantes` WRITE;
/*!40000 ALTER TABLE `producto_variantes` DISABLE KEYS */;
INSERT INTO `producto_variantes` VALUES (211,30,93,4,2,1,'2026-10-06 15:08:17','2026-10-19 21:51:46'),(212,30,86,4,0,0,'2026-10-06 15:08:17','2026-10-19 21:51:46'),(213,30,87,4,0,1,'2026-10-06 15:08:17','2026-10-06 15:08:17'),(214,30,93,9,0,1,'2026-10-06 15:08:17','2026-10-06 15:08:17'),(215,30,86,9,2,1,'2026-10-06 15:08:17','2026-10-19 21:51:25'),(216,30,87,9,0,1,'2026-10-06 15:08:17','2026-10-06 15:08:17'),(217,30,93,2,0,1,'2026-10-06 15:08:17','2026-10-06 15:08:17'),(218,30,86,2,0,0,'2026-10-06 15:08:17','2026-10-19 21:51:46'),(219,30,87,2,1,1,'2026-10-06 15:08:17','2026-10-29 18:40:57'),(226,32,96,4,0,1,'2026-10-07 14:50:43','2026-10-07 14:50:43'),(227,32,88,4,2,1,'2026-10-07 14:50:43','2026-10-19 22:03:08'),(228,32,85,4,0,1,'2026-10-07 14:50:43','2026-10-07 14:50:43'),(229,32,96,2,0,0,'2026-10-07 14:50:43','2026-10-19 22:07:56'),(230,32,88,2,0,1,'2026-10-07 14:50:43','2026-10-07 14:50:43'),(231,32,85,2,2,1,'2026-10-07 14:50:43','2026-10-19 22:03:08'),(232,32,96,9,2,1,'2026-10-07 14:50:43','2026-10-19 22:10:50'),(233,32,88,9,0,1,'2026-10-07 14:50:43','2026-10-07 14:50:43'),(234,32,85,9,0,0,'2026-10-07 14:50:43','2026-10-19 22:10:50'),(321,34,67,2,0,0,'2026-10-22 22:27:04','2026-10-22 22:28:29'),(322,34,86,2,1,1,'2026-10-22 22:27:04','2026-10-22 22:28:29'),(323,34,88,2,0,1,'2026-10-22 22:27:04','2026-10-22 22:27:04'),(324,34,96,2,0,1,'2026-10-22 22:27:04','2026-10-22 22:27:04'),(325,34,100,2,0,1,'2026-10-22 22:27:04','2026-10-22 22:27:04'),(326,34,67,4,0,0,'2026-10-22 22:27:04','2026-10-22 22:28:29'),(327,34,86,4,0,1,'2026-10-22 22:27:04','2026-10-22 22:27:04'),(328,34,88,4,1,1,'2026-10-22 22:27:04','2026-10-22 22:28:29'),(329,34,96,4,0,1,'2026-10-22 22:27:04','2026-10-22 22:27:04'),(330,34,100,4,0,1,'2026-10-22 22:27:04','2026-10-22 22:27:04'),(331,34,67,9,0,0,'2026-10-22 22:27:04','2026-10-22 22:28:29'),(332,34,86,9,0,1,'2026-10-22 22:27:04','2026-10-22 22:27:04'),(333,34,88,9,0,1,'2026-10-22 22:27:04','2026-10-22 22:27:04'),(334,34,96,9,1,1,'2026-10-22 22:27:04','2026-10-22 22:28:29'),(335,34,100,9,0,1,'2026-10-22 22:27:04','2026-10-22 22:27:04'),(336,34,67,11,0,0,'2026-10-22 22:27:04','2026-10-22 22:28:29'),(337,34,86,11,0,1,'2026-10-22 22:27:04','2026-10-22 22:27:04'),(338,34,88,11,0,1,'2026-10-22 22:27:04','2026-10-22 22:27:04'),(339,34,96,11,0,1,'2026-10-22 22:27:04','2026-10-22 22:27:04'),(340,34,100,11,2,1,'2026-10-22 22:27:04','2026-10-22 22:28:29'),(341,34,67,1,1,1,'2026-10-22 22:27:04','2026-10-22 22:28:02'),(342,34,86,1,0,1,'2026-10-22 22:27:04','2026-10-22 22:27:04'),(343,34,88,1,0,1,'2026-10-22 22:27:04','2026-10-22 22:27:04'),(344,34,96,1,0,1,'2026-10-22 22:27:04','2026-10-22 22:27:04'),(345,34,100,1,0,1,'2026-10-22 22:27:04','2026-10-22 22:27:04'),(352,31,96,9,0,0,'2026-10-27 20:56:56','2026-10-27 22:47:08'),(353,31,100,9,3,1,'2026-10-27 20:56:56','2026-10-27 22:47:08'),(354,31,96,4,3,1,'2026-10-27 20:56:56','2026-10-27 22:46:55'),(355,31,100,4,0,0,'2026-10-27 20:56:56','2026-10-27 23:00:14'),(359,35,86,4,0,0,'2026-10-28 13:07:49','2026-10-28 13:07:49'),(360,35,86,9,3,1,'2026-10-28 13:07:49','2026-10-28 23:14:31'),(364,35,84,4,3,1,'2026-10-28 13:08:46','2026-10-28 23:14:31'),(365,35,84,9,0,0,'2026-10-28 13:08:46','2026-10-28 13:08:46'),(367,36,88,4,0,0,'2026-10-28 13:14:32','2026-10-28 13:14:32'),(368,36,84,4,1,1,'2026-10-28 13:14:32','2026-10-29 00:18:32'),(369,36,101,4,0,0,'2026-10-28 13:14:32','2026-10-28 13:14:32'),(370,36,85,4,0,0,'2026-10-28 13:14:32','2026-10-29 00:18:32'),(371,36,88,9,2,1,'2026-10-28 13:14:32','2026-10-28 23:12:53'),(372,36,84,9,0,0,'2026-10-28 13:14:32','2026-10-28 23:12:53'),(373,36,101,9,0,0,'2026-10-28 13:14:32','2026-10-28 13:14:32'),(374,36,85,9,0,0,'2026-10-28 13:14:32','2026-10-28 13:14:32'),(375,36,88,2,0,0,'2026-10-28 13:14:32','2026-10-28 13:14:32'),(376,36,84,2,0,0,'2026-10-28 13:14:32','2026-10-29 00:18:32'),(377,36,101,2,0,0,'2026-10-28 13:14:32','2026-10-28 13:14:32'),(378,36,85,2,2,1,'2026-10-28 13:14:32','2026-10-29 00:18:32'),(380,37,86,4,0,0,'2026-10-28 21:00:00','2026-11-12 21:43:15'),(381,37,96,4,2,1,'2026-10-28 21:00:00','2026-10-29 18:38:47'),(383,37,86,9,0,0,'2026-10-28 21:00:00','2026-11-13 02:34:24'),(384,37,96,9,0,0,'2026-10-28 21:00:00','2026-11-13 02:34:24'),(386,37,86,2,1,1,'2026-10-28 21:00:00','2026-11-12 21:43:15'),(387,37,96,2,0,0,'2026-10-28 21:00:00','2026-11-12 21:43:15'),(388,37,103,2,0,0,'2026-10-28 21:01:00','2026-10-28 21:01:00'),(389,37,103,4,0,0,'2026-10-28 21:01:00','2026-10-28 21:01:00'),(390,37,103,9,0,0,'2026-10-28 21:01:00','2026-11-13 02:34:24'),(391,38,93,4,0,0,'2026-10-28 21:07:13','2026-10-28 21:07:13'),(392,38,86,4,0,0,'2026-10-28 21:07:13','2026-10-28 21:07:13'),(394,38,87,4,1,1,'2026-10-28 21:07:13','2026-10-29 14:29:59'),(395,38,93,9,2,1,'2026-10-28 21:07:13','2026-10-29 00:17:51'),(396,38,86,9,0,0,'2026-10-28 21:07:13','2026-10-28 21:07:13'),(398,38,87,9,0,0,'2026-10-28 21:07:13','2026-10-28 21:07:13'),(399,38,93,2,0,0,'2026-10-28 21:07:13','2026-10-28 21:07:13'),(400,38,86,2,1,1,'2026-10-28 21:07:13','2026-10-29 00:17:51'),(402,38,87,2,0,0,'2026-10-28 21:07:13','2026-10-28 21:07:13'),(403,38,105,2,0,0,'2026-10-28 21:08:26','2026-10-28 21:08:26'),(404,38,105,4,0,0,'2026-10-28 21:08:26','2026-10-28 21:08:26'),(405,38,105,9,0,0,'2026-10-28 21:08:26','2026-10-28 21:08:26'),(406,38,86,11,0,0,'2026-10-28 23:08:41','2026-10-28 23:08:41'),(407,38,87,11,0,0,'2026-10-28 23:08:41','2026-10-28 23:08:41'),(408,38,93,11,0,0,'2026-10-28 23:08:41','2026-10-28 23:08:41'),(409,38,105,11,1,1,'2026-10-28 23:08:41','2026-10-29 00:17:51'),(410,36,84,11,0,0,'2026-10-28 23:09:06','2026-10-28 23:12:53'),(411,36,85,11,0,0,'2026-10-28 23:09:06','2026-10-28 23:09:06'),(412,36,88,11,0,0,'2026-10-28 23:09:06','2026-10-28 23:09:06'),(413,36,101,11,1,1,'2026-10-28 23:09:06','2026-10-28 23:12:53');
/*!40000 ALTER TABLE `producto_variantes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `productos`
--

DROP TABLE IF EXISTS `productos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `productos` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `categoria_id` bigint unsigned NOT NULL,
  `marca_id` bigint unsigned NOT NULL,
  `talla_id` bigint unsigned NOT NULL,
  `color_id` bigint unsigned NOT NULL,
  `nombre` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `precio_venta` decimal(10,2) NOT NULL,
  `imagen` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `estado` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'activo',
  `genero` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'femenino',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `productos_categoria_id_foreign` (`categoria_id`),
  KEY `productos_marca_id_foreign` (`marca_id`),
  KEY `productos_talla_id_foreign` (`talla_id`),
  KEY `productos_color_id_foreign` (`color_id`),
  CONSTRAINT `productos_categoria_id_foreign` FOREIGN KEY (`categoria_id`) REFERENCES `categorias` (`id`) ON DELETE CASCADE,
  CONSTRAINT `productos_color_id_foreign` FOREIGN KEY (`color_id`) REFERENCES `colores` (`id`) ON DELETE CASCADE,
  CONSTRAINT `productos_marca_id_foreign` FOREIGN KEY (`marca_id`) REFERENCES `marcas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `productos_talla_id_foreign` FOREIGN KEY (`talla_id`) REFERENCES `tallas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `productos`
--

LOCK TABLES `productos` WRITE;
/*!40000 ALTER TABLE `productos` DISABLE KEYS */;
INSERT INTO `productos` VALUES (30,7,18,4,93,'Vestido Corto con Lazo','Vestido corto con lazo en el cuello, cintura fruncida y falda con volantes.',120.00,'productos/phIFRQKbZwzMTsKkn33ebm9bIHKpmYzDkM6nUhCv.jpg','activo','femenino','2026-10-06 15:08:16','2026-10-06 15:08:17'),(31,1,18,4,96,'polera','Polera oversize con estampado de Garfield.',150.00,'productos/51GlwGlqX3Wje87biLKEpAmmxPfn2cKbBVWUoAcU.jpg','activo','femenino','2026-10-06 15:43:55','2026-10-28 10:02:42'),(32,1,8,4,96,'Polera Blanca Mariposa','Polera básica de algodón de manga corta, cuello redondo y diseño de mariposa negra.',80.00,'productos/0SqCFY1Cxr5TuE4NnSz0rcdxXocUnJm6lGbCxxjk.jpg','activo','femenino','2026-10-07 14:50:42','2026-10-07 14:50:43'),(34,7,18,2,67,'Vestido Manga Larga','Vestido elegenate con mangas largas con escote cuadrado y falda amplia para fiesta',180.00,'productos/jgt0OufKHz2o6Upk04JTugqvXZjt1oQS3RgbReFn.jpg','activo','femenino','2026-10-22 22:06:55','2026-10-22 22:27:04'),(35,1,13,4,84,'Polera Calvin Klein','Polera de manga corta, cuello redondo y logotipo Calvin Klein Jeans en color blanco en la parte delantera.',140.00,'productos/XjxVyKnXdK9Y1OQH4ii2eQDl0ntT7vSUmeD70pek.jpg','activo','masculino','2026-10-28 13:07:47','2026-10-28 23:09:32'),(36,1,4,2,84,'Polera Boston','Polera de manga corta, cuello redondo y estampado frontal',85.00,'productos/eaKrSUXnfRwemup7m4RIdr9EXHvVrS2SQdrN7MlR.jpg','activo','masculino','2026-10-28 13:14:32','2026-10-28 23:09:06'),(37,11,8,2,86,'sudadres BrooKlyn New York','Sudaderas para mujer con estampado frontal brooklyn new york en la letra negras y blnacas cuello redondo mangas largas y diseño casual',150.00,'productos/aasOKX9PBXjifIKyeHm2pEcSzemfZ6e6Ro8Pk90d.jpg','activo','femenino','2026-10-28 21:00:00','2026-10-28 21:01:00'),(38,11,2,2,86,'sudaderas','sudadera para hombre diseño liso si estampado, cuello rendondo, mangas largas con puños, acalados y corte casual',150.00,'productos/k7dJw4wLcdCalwjPGJCwXt1Wp8viaXBG5FNgXu6v.jpg','activo','masculino','2026-10-28 21:07:12','2026-10-28 21:08:26');
/*!40000 ALTER TABLE `productos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `proveedores`
--

DROP TABLE IF EXISTS `proveedores`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `proveedores` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `ci_nit` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `telefono` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `direccion` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `proveedores_ci_nit_unique` (`ci_nit`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `proveedores`
--

LOCK TABLES `proveedores` WRITE;
/*!40000 ALTER TABLE `proveedores` DISABLE KEYS */;
INSERT INTO `proveedores` VALUES (6,'mehaline ayala zeballos','1727828','65272729','floresta','meha@gmail.com','2026-09-06 22:37:40','2026-10-28 23:19:01',NULL),(7,'mehaline','28282828','62524171','chipiririr','meha@gmail.com','2026-09-16 15:13:40','2026-10-27 23:06:51','2026-10-27 23:06:51'),(8,'javier mercado huerta','37383929','67538916','isinuta','javiermercado@gmail.com','2026-10-28 23:05:48','2026-10-28 23:05:48',NULL),(9,'isac llanos jaldin','89292828','736289291','villa tunari','isacllanos@gmail.com','2026-10-28 23:21:24','2026-10-28 23:21:24',NULL),(10,'Amilcar','78898887','7','eterazama','reyna@gmail.com','2026-11-12 21:15:54','2026-11-13 01:51:55','2026-11-13 01:51:55');
/*!40000 ALTER TABLE `proveedores` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `role_user`
--

DROP TABLE IF EXISTS `role_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `role_user` (
  `role_id` bigint unsigned NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  UNIQUE KEY `role_user_role_id_user_id_unique` (`role_id`,`user_id`),
  KEY `role_user_user_id_foreign` (`user_id`),
  CONSTRAINT `role_user_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE,
  CONSTRAINT `role_user_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `role_user`
--

LOCK TABLES `role_user` WRITE;
/*!40000 ALTER TABLE `role_user` DISABLE KEYS */;
INSERT INTO `role_user` VALUES (4,11),(1,15),(8,20),(4,22),(8,24),(8,25),(8,26),(8,27),(8,28),(8,29);
/*!40000 ALTER TABLE `role_user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `roles`
--

DROP TABLE IF EXISTS `roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `roles` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `roles_nombre_unique` (`nombre`),
  KEY `roles_user_id_foreign` (`user_id`),
  CONSTRAINT `roles_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `roles`
--

LOCK TABLES `roles` WRITE;
/*!40000 ALTER TABLE `roles` DISABLE KEYS */;
INSERT INTO `roles` VALUES (1,'admin','Administrador del sistema con acceso completo',NULL,'2026-05-19 18:42:16','2026-05-19 18:42:16'),(4,'vendedor','Vendedor con permisos de ventas y clientes',NULL,'2026-06-16 18:40:16','2026-06-16 18:40:16'),(8,'cliente','clientes',NULL,'2026-08-07 00:07:29','2026-08-27 01:46:36');
/*!40000 ALTER TABLE `roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sessions` (
  `id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `ip_address` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sessions`
--

LOCK TABLES `sessions` WRITE;
/*!40000 ALTER TABLE `sessions` DISABLE KEYS */;
INSERT INTO `sessions` VALUES ('4Bhx8f4MVeDWf1vULQ1GkER71wChFjwmT0aLAp6G',15,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','eyJfdG9rZW4iOiJUdFczWGVCek1wQmR3WGxYUVhXTVJCS0ZsT3d0Zm9OeldDMEdqRTFXIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cL2xvY2FsaG9zdDo4MDAwXC92ZW50YXNcL3NvbGljaXR1ZGVzXC9wZW5kaWVudGVzIiwicm91dGUiOiJ2ZW50YXMuc29saWNpdHVkZXMucGVuZGllbnRlcyJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX0sImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjoxNX0=',1796094409),('cUaV46nMjBVbomV1X101IYqhg2BAnS8CY7iu8tLg',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','eyJfdG9rZW4iOiJjVWdZYm1ZUG1Mc1FqYUxKcmVhQ0dHMDEya1ZtdGRPdHJhMlcxc0JnIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cL2xvY2FsaG9zdDo4MDAwIiwicm91dGUiOiJwcmluY2lwYWwifSwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119fQ==',1796133113),('eLWfwys5twlWTLV3UJHbzZ31JwONK4AiDaQXI8kB',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','eyJfdG9rZW4iOiJMN3R6cFkwWjZGQmYyVFU0aUpoZ2ZLZWRXaVNQTlQ2NndDNGxsUmV4IiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cL2xvY2FsaG9zdDo4MDAwIiwicm91dGUiOiJwcmluY2lwYWwifSwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119fQ==',1796157301);
/*!40000 ALTER TABLE `sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tallas`
--

DROP TABLE IF EXISTS `tallas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tallas` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tallas_nombre_unique` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tallas`
--

LOCK TABLES `tallas` WRITE;
/*!40000 ALTER TABLE `tallas` DISABLE KEYS */;
INSERT INTO `tallas` VALUES (1,'XS','2026-06-30 19:53:42','2026-06-30 19:53:42'),(2,'S','2026-06-30 19:53:42','2026-06-30 19:53:42'),(4,'L','2026-06-30 19:53:42','2026-06-30 19:53:42'),(6,'XXL','2026-06-30 19:53:42','2026-06-30 19:53:42'),(9,'M',NULL,NULL),(11,'XL','2026-08-13 01:57:04','2026-08-13 01:57:04');
/*!40000 ALTER TABLE `tallas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nombres` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `apellido_paterno` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `apellido_materno` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `google_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `telefono` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fecha_ingreso` date DEFAULT NULL,
  `fecha_fin` date DEFAULT NULL,
  `role` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `two_factor_secret` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `two_factor_recovery_codes` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `two_factor_confirmed_at` timestamp NULL DEFAULT NULL,
  `remember_token` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'activo',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`),
  UNIQUE KEY `users_google_id_unique` (`google_id`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (11,'kenia','pari','choque',NULL,'keniapari@gmail.com',NULL,'7262522',NULL,'2004-09-16','vendedor',NULL,'$2y$12$LDLVWOLv8BkpdPCXB.Ucm.rNFYyaOQqlwrHILsIFRWNSsiYvlvt5O',NULL,NULL,NULL,NULL,'activo','2026-06-16 18:50:08','2026-10-29 18:34:22'),(15,'Gimena','quinaya','colque',NULL,'gimenaquinaya4@gmail.com',NULL,'74828621','2026-08-12','2026-08-30','admin',NULL,'$2y$12$OmKZsP0rtmAXQ2Tny1KL5e9KvPhqBFLC0yGPLZS7lGJOVBKrAi0gy',NULL,NULL,NULL,NULL,'activo','2026-08-12 17:22:05','2026-08-12 17:30:43'),(20,'mehaline','ayala','zemballo',NULL,'mehaline@gmail.com',NULL,'1234455','2026-09-16','2026-09-17','cliente',NULL,'$2y$12$3tUMVllxe9Zs5U2gqAj4d.AMA7E8qFRfmWV1HZC5r57S6e9IAc8y6',NULL,NULL,NULL,NULL,'activo','2026-09-16 15:12:22','2026-09-16 15:12:48'),(22,'grover','ramirez','zelda',NULL,'grover.ramirez.2026@gmail.com',NULL,'638530001','2026-10-13','2026-10-13','vendedor',NULL,'$2y$12$3uNlkmlu1LkS8jB3g25xje748Q055V//arwELFKwqBjJkzrB7be0S',NULL,NULL,NULL,NULL,'activo','2026-10-13 15:08:54','2026-11-06 00:32:21'),(24,'Gimena','colque','mnm','Gimena Quinaya','gimenaquinaya72@gmail.com','114317366853539254168','11520544',NULL,NULL,'cliente','2026-10-29 14:05:00','$2y$12$kXNj.TsjEYvZOrdHccki2.WsUsGsmwEcTlCt5ta5qmVCiqgT9KtuW',NULL,NULL,NULL,'O9Lw5hz1vvVhkc5X4fFKiRdlp7xYbLqKp9RT8RimNwiU2wWd3tSjIHTM7F4j','activo','2026-10-29 14:04:59','2026-11-12 21:34:06'),(25,'Alexa','Colque',NULL,'Alexa Colque','alexaquinaya234@gmail.com','110031846952272654249',NULL,NULL,NULL,'cliente','2026-10-29 14:54:58','$2y$12$aaKUqC/v0nvrXIZf98G4quTaAemRM0eseyvPuilBb5W7Z5bayZrkS',NULL,NULL,NULL,'jNvbJ9qbumIq8y86CBTkcNmLhKSOcIXW27nVfei6RNZ1m72Irj6L7MIqTeCx','activo','2026-10-29 14:54:58','2026-10-29 14:54:58'),(26,'Poll','mercado','huerta','Poll','poll91043@gmail.com','105934219734926766706','22727272',NULL,NULL,'cliente','2026-10-29 15:51:52','$2y$12$G0XpQQJo3QHBToIR5XFwHeZKntADbXsN4Smr33BwDNnjRXzJ4o9hO',NULL,NULL,NULL,'xFTFoiQnWRnVtNmyBxktOgz45HWpAkC3IXhEk0ZTTl2hgptf4gb4ENEcPBon','activo','2026-10-29 15:51:52','2026-10-29 17:53:14'),(27,'Lay','Kanon',NULL,'Lay Kanon','laykanon138@gmail.com','115824633747286270277',NULL,NULL,NULL,'cliente','2026-10-29 15:53:42','$2y$12$Tm/G1qHnW0X26ULxk7WHjeLku.dRvanXuRFOhzajKVaFYIjHWohKa',NULL,NULL,NULL,'p8RQWagiJ2N8QOteNVLKDRKjafUwm0W3pIQSP49GpsSXHAdWA9y6sFxDXuYs','activo','2026-10-29 15:53:42','2026-10-29 15:53:42'),(28,'Gimena','Colque',NULL,'Gimena Colque','colquegimena0@gmail.com','118352158920879284827',NULL,NULL,NULL,'cliente','2026-10-29 18:00:40','$2y$12$arq3WupTL3vciwh.76JYke3Pume6YZUMUUeKzk7JyuVhlDV1O.cpe',NULL,NULL,NULL,'kms8IYJNdCcXU3kbNyQXvkfxrssiyu87wPMDV3lzat3XLJv29TRgECi8Espi','activo','2026-10-29 18:00:40','2026-10-29 18:00:40'),(29,'Dino','Perez',NULL,'Dino Perez','dinoperez216@gmail.com','107782784861144920922',NULL,NULL,NULL,'cliente','2026-10-29 18:57:57','$2y$12$qL8jDB5M6Qk3KZoY0cQ.suc83NCB3ixS2E7svlKskV9YyWSCpKSzi',NULL,NULL,NULL,'56rJxRqW6YhGaacpqQLHCacfgCTbL24uGyUPtT4qrpKEyuY3gd6X7EPNyEuO','activo','2026-10-29 18:57:57','2026-10-29 18:57:57');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `venta_detalles`
--

DROP TABLE IF EXISTS `venta_detalles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `venta_detalles` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `venta_id` bigint unsigned NOT NULL,
  `producto` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `talla` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `color` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cantidad` int NOT NULL DEFAULT '1',
  `precio_unitario` decimal(10,2) NOT NULL DEFAULT '0.00',
  `descuento` decimal(10,2) NOT NULL DEFAULT '0.00',
  `subtotal` decimal(10,2) NOT NULL DEFAULT '0.00',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `producto_id` bigint unsigned DEFAULT NULL,
  `producto_variante_id` bigint unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `venta_detalles_venta_id_foreign` (`venta_id`),
  KEY `venta_detalles_producto_id_foreign` (`producto_id`),
  KEY `venta_detalles_producto_variante_id_foreign` (`producto_variante_id`),
  CONSTRAINT `venta_detalles_producto_id_foreign` FOREIGN KEY (`producto_id`) REFERENCES `productos` (`id`) ON DELETE SET NULL,
  CONSTRAINT `venta_detalles_producto_variante_id_foreign` FOREIGN KEY (`producto_variante_id`) REFERENCES `producto_variantes` (`id`) ON DELETE SET NULL,
  CONSTRAINT `venta_detalles_venta_id_foreign` FOREIGN KEY (`venta_id`) REFERENCES `ventas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `venta_detalles`
--

LOCK TABLES `venta_detalles` WRITE;
/*!40000 ALTER TABLE `venta_detalles` DISABLE KEYS */;
INSERT INTO `venta_detalles` VALUES (16,21,'sudaderas','L','Crema',1,150.00,10.00,140.00,'2026-10-29 14:29:59','2026-10-29 14:29:59',38,394),(17,22,'Vestido Corto con Lazo','S','Crema',1,120.00,10.00,110.00,'2026-10-29 18:40:57','2026-10-29 18:40:57',30,219),(18,33,'sudadres BrooKlyn New York','M','Negro',1,150.00,0.00,150.00,'2026-11-05 22:17:11','2026-11-05 22:17:11',37,383),(19,34,'sudadres BrooKlyn New York','M','Negro',1,150.00,0.00,150.00,'2026-11-05 22:19:47','2026-11-05 22:19:47',37,383),(20,35,'sudadres BrooKlyn New York','M','gris',1,150.00,0.00,150.00,'2026-11-06 18:57:25','2026-11-06 18:57:25',37,390);
/*!40000 ALTER TABLE `venta_detalles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ventas`
--

DROP TABLE IF EXISTS `ventas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ventas` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `cliente_id` bigint unsigned NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  `numero_venta` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `total` decimal(10,2) NOT NULL DEFAULT '0.00',
  `fecha` date NOT NULL,
  `observaciones` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `estado` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'completada',
  `anulada_en` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `anulada_por_user_id` bigint unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `ventas_numero_venta_unique` (`numero_venta`),
  KEY `ventas_cliente_id_foreign` (`cliente_id`),
  KEY `ventas_user_id_foreign` (`user_id`),
  KEY `ventas_anulada_por_user_id_foreign` (`anulada_por_user_id`),
  CONSTRAINT `ventas_anulada_por_user_id_foreign` FOREIGN KEY (`anulada_por_user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `ventas_cliente_id_foreign` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`) ON DELETE CASCADE,
  CONSTRAINT `ventas_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=44 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ventas`
--

LOCK TABLES `ventas` WRITE;
/*!40000 ALTER TABLE `ventas` DISABLE KEYS */;
INSERT INTO `ventas` VALUES (21,13,15,'VNT-20261029-0001',140.00,'2026-10-29',NULL,'completada',NULL,'2026-10-29 14:29:59','2026-10-29 14:29:59',NULL),(22,18,15,'VNT-20261029-0022',110.00,'2026-10-29',NULL,'completada',NULL,'2026-10-29 18:40:57','2026-10-29 18:40:57',NULL),(33,12,24,'VNT-20261105-0023',150.00,'2026-11-05','Venta automática del pedido PED-20261105-0001 enviado por WhatsApp.','completada',NULL,'2026-11-05 22:17:11','2026-11-05 22:17:11',NULL),(34,12,24,'VNT-20261105-0034',150.00,'2026-11-05','Venta automática del pedido PED-20261105-0021 enviado por WhatsApp.','completada',NULL,'2026-11-05 22:19:46','2026-11-05 22:19:47',NULL),(35,12,24,'VNT-20261106-0035',150.00,'2026-11-06','Venta automática del pedido PED-20261106-0030 confirmada desde solicitud de compra.','completada',NULL,'2026-11-06 18:57:25','2026-11-06 18:57:25',NULL);
/*!40000 ALTER TABLE `ventas` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-01 16:50:13
