-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: sistemavendas
-- ------------------------------------------------------
-- Server version	8.0.46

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
-- Table structure for table `clientes`
--

DROP TABLE IF EXISTS `clientes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `clientes` (
  `CodigoDoCliente` varchar(5) NOT NULL,
  `NomeDaEmpresa` varchar(40) DEFAULT NULL,
  `NomeDoContato` varchar(30) DEFAULT NULL,
  `CargoDoContato` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`CodigoDoCliente`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `clientes`
--

LOCK TABLES `clientes` WRITE;
/*!40000 ALTER TABLE `clientes` DISABLE KEYS */;
INSERT INTO `clientes` VALUES ('CLI01','Tech Nordeste','Carlos','Comprador'),('CLI02','Mercado Ponto Certo','Ana','Diretora'),('CLI03','Padaria do Vini','Vinícius','Dono');
/*!40000 ALTER TABLE `clientes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `funcionarios`
--

DROP TABLE IF EXISTS `funcionarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `funcionarios` (
  `CodigoDoFuncionario` int NOT NULL,
  `Sobrenome` varchar(20) DEFAULT NULL,
  `Nome` varchar(10) DEFAULT NULL,
  `Cargo` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`CodigoDoFuncionario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `funcionarios`
--

LOCK TABLES `funcionarios` WRITE;
/*!40000 ALTER TABLE `funcionarios` DISABLE KEYS */;
INSERT INTO `funcionarios` VALUES (1,'Silva','João','Vendedor'),(2,'Barbosa','Maria','Gerente'),(3,'Pereira','José','Analista de Vendas');
/*!40000 ALTER TABLE `funcionarios` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pedidos`
--

DROP TABLE IF EXISTS `pedidos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pedidos` (
  `NumeroDoPedido` int NOT NULL,
  `CodigoDoCliente` varchar(5) DEFAULT NULL,
  `CodigoDoFuncionario` int DEFAULT NULL,
  `DataDoPedido` datetime DEFAULT NULL,
  PRIMARY KEY (`NumeroDoPedido`),
  KEY `CodigoDoCliente` (`CodigoDoCliente`),
  KEY `CodigoDoFuncionario` (`CodigoDoFuncionario`),
  KEY `idx_data_pedido` (`DataDoPedido`),
  CONSTRAINT `pedidos_ibfk_1` FOREIGN KEY (`CodigoDoCliente`) REFERENCES `clientes` (`CodigoDoCliente`),
  CONSTRAINT `pedidos_ibfk_2` FOREIGN KEY (`CodigoDoFuncionario`) REFERENCES `funcionarios` (`CodigoDoFuncionario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pedidos`
--

LOCK TABLES `pedidos` WRITE;
/*!40000 ALTER TABLE `pedidos` DISABLE KEYS */;
INSERT INTO `pedidos` VALUES (1001,'CLI01',1,'2026-05-26 14:00:00'),(1002,'CLI02',3,'2026-05-26 15:30:00'),(1003,'CLI03',2,'2026-05-26 15:55:00');
/*!40000 ALTER TABLE `pedidos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `relatoriovendas`
--

DROP TABLE IF EXISTS `relatoriovendas`;
/*!50001 DROP VIEW IF EXISTS `relatoriovendas`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `relatoriovendas` AS SELECT 
 1 AS `NumeroDoPedido`,
 1 AS `Vendedor`,
 1 AS `Cliente`*/;
SET character_set_client = @saved_cs_client;

--
-- Final view structure for view `relatoriovendas`
--

/*!50001 DROP VIEW IF EXISTS `relatoriovendas`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `relatoriovendas` AS select `p`.`NumeroDoPedido` AS `NumeroDoPedido`,`f`.`Nome` AS `Vendedor`,`c`.`NomeDaEmpresa` AS `Cliente` from ((`pedidos` `p` join `funcionarios` `f` on((`p`.`CodigoDoFuncionario` = `f`.`CodigoDoFuncionario`))) join `clientes` `c` on((`p`.`CodigoDoCliente` = `c`.`CodigoDoCliente`))) */;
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

-- Dump completed on 2026-05-29 15:17:14
