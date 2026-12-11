-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: genedata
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
-- Table structure for table `disease`
--

DROP TABLE IF EXISTS `disease`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `disease` (
  `disease_id` int NOT NULL,
  `disease_name` varchar(100) DEFAULT NULL,
  `description` varchar(300) DEFAULT NULL,
  PRIMARY KEY (`disease_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `disease`
--

LOCK TABLES `disease` WRITE;
/*!40000 ALTER TABLE `disease` DISABLE KEYS */;
INSERT INTO `disease` VALUES (1,'Breast Cancer','Cancer developing in breast tissue, sometimes associated with inherited genetic variants.'),(2,'Ovarian Cancer','Cancer affecting the ovaries, with some inherited genetic risk factors.'),(3,'Li-Fraumeni Syndrome','Inherited cancer predisposition syndrome associated with increased risk of several cancers.'),(4,'Cystic Fibrosis','Inherited disorder affecting mucus-producing organs, particularly the lungs and pancreas.'),(5,'Sickle Cell Disease','Inherited blood disorder causing abnormal haemoglobin and sickle-shaped red blood cells.'),(6,'Beta-Thalassemia','Inherited blood disorder characterised by reduced or absent beta-globin production.'),(7,'Alpha-Thalassemia','Inherited blood disorder caused by reduced production of alpha-globin chains.'),(8,'Lynch Syndrome','Inherited cancer predisposition syndrome associated with increased colorectal and other cancer risks.'),(9,'Familial Adenomatous Polyposis','Inherited disorder characterised by numerous colorectal polyps and increased colorectal cancer risk.'),(10,'Familial Hypercholesterolemia','Inherited condition causing abnormally high LDL cholesterol levels.'),(11,'Huntington Disease','Inherited neurodegenerative disorder affecting movement, cognition and behaviour.'),(12,'Duchenne Muscular Dystrophy','Genetic disorder causing progressive muscle weakness and degeneration.'),(13,'Becker Muscular Dystrophy','Inherited muscle disorder causing progressive muscle weakness.'),(14,'Spinal Muscular Atrophy','Genetic neurological disorder affecting motor neurons and muscle control.'),(15,'Marfan Syndrome','Inherited connective tissue disorder affecting the skeleton, eyes and cardiovascular system.'),(16,'Osteogenesis Imperfecta','Genetic disorder characterised by fragile bones and increased fracture risk.'),(17,'Phenylketonuria','Inherited metabolic disorder causing accumulation of phenylalanine.'),(18,'Tay-Sachs Disease','Inherited metabolic disorder involving progressive damage to nerve cells.'),(19,'Gaucher Disease','Inherited metabolic disorder caused by deficient glucocerebrosidase activity.'),(20,'Fabry Disease','Inherited metabolic disorder affecting multiple organs due to deficient alpha-galactosidase A.'),(21,'Pompe Disease','Inherited metabolic disorder causing glycogen accumulation in muscles and other tissues.'),(22,'Wilson Disease','Inherited disorder causing abnormal copper accumulation in the body.'),(23,'Hemophilia A','Inherited bleeding disorder caused by deficiency of clotting factor VIII.'),(24,'Hemophilia B','Inherited bleeding disorder caused by deficiency of clotting factor IX.'),(25,'Von Willebrand Disease','Inherited bleeding disorder involving deficiency or dysfunction of von Willebrand factor.'),(26,'Familial Breast and Ovarian Cancer Syndrome','Inherited cancer susceptibility associated with increased breast and ovarian cancer risks.'),(27,'Retinoblastoma','Rare eye cancer that can occur due to inherited or acquired genetic alterations.'),(28,'Von Hippel-Lindau Disease','Inherited disorder associated with tumours and cysts in multiple organs.'),(29,'Multiple Endocrine Neoplasia Type 1','Inherited condition associated with tumours in multiple endocrine glands.'),(30,'Neurofibromatosis Type 1','Genetic disorder causing nerve-associated tumours and characteristic skin findings.'),(31,'Neurofibromatosis Type 2','Inherited disorder associated with tumours involving nerves, particularly vestibular schwannomas.'),(32,'Tuberous Sclerosis Complex','Genetic disorder causing non-cancerous tumours in multiple organs.'),(33,'Familial Dilated Cardiomyopathy','Genetic heart muscle disorder characterised by enlargement and reduced pumping ability.'),(34,'Long QT Syndrome','Inherited heart rhythm disorder associated with prolonged cardiac electrical recovery.'),(35,'Polycystic Kidney Disease','Inherited kidney disorder characterised by fluid-filled cyst development.'),(36,'Alport Syndrome','Genetic disorder affecting kidney function, hearing and sometimes vision.'),(37,'Hereditary Hemochromatosis','Inherited disorder causing excessive iron absorption and accumulation.'),(38,'Glucose-6-Phosphate Dehydrogenase Deficiency','Inherited enzyme deficiency that can cause red blood cell breakdown.'),(39,'Galactosemia','Inherited metabolic disorder affecting the breakdown of galactose.'),(40,'Maple Syrup Urine Disease','Inherited metabolic disorder affecting branched-chain amino acid breakdown.'),(41,'Medium-Chain Acyl-CoA Dehydrogenase Deficiency','Inherited metabolic disorder affecting fatty acid oxidation.'),(42,'Congenital Adrenal Hyperplasia','Group of inherited disorders affecting adrenal hormone production.'),(43,'Fragile X Syndrome','Inherited genetic condition associated with intellectual and developmental difficulties.'),(44,'Rett Syndrome','Genetic neurological disorder affecting brain development, primarily in females.'),(45,'Angelman Syndrome','Genetic neurological disorder affecting development, movement and communication.'),(46,'Prader-Willi Syndrome','Genetic disorder associated with developmental difficulties, low muscle tone and altered appetite.'),(47,'Myotonic Dystrophy','Inherited disorder affecting muscles and multiple other body systems.'),(48,'Achondroplasia','Genetic skeletal disorder affecting bone growth and causing disproportionate short stature.'),(49,'Ehlers-Danlos Syndrome','Group of inherited connective tissue disorders affecting collagen and tissue strength.'),(50,'Alpha-1 Antitrypsin Deficiency','Inherited disorder that can cause lung and liver disease.');
/*!40000 ALTER TABLE `disease` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `gene_disease`
--

DROP TABLE IF EXISTS `gene_disease`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `gene_disease` (
  `gene_id` int NOT NULL,
  `disease_id` int NOT NULL,
  PRIMARY KEY (`gene_id`,`disease_id`),
  KEY `disease_id` (`disease_id`),
  CONSTRAINT `gene_disease_ibfk_1` FOREIGN KEY (`gene_id`) REFERENCES `genes` (`gene_id`),
  CONSTRAINT `gene_disease_ibfk_2` FOREIGN KEY (`disease_id`) REFERENCES `disease` (`disease_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gene_disease`
--

LOCK TABLES `gene_disease` WRITE;
/*!40000 ALTER TABLE `gene_disease` DISABLE KEYS */;
INSERT INTO `gene_disease` VALUES (348,1),(472,1),(672,1),(673,1),(675,1),(2064,1),(3845,1),(4609,1),(5290,1),(5728,1),(7157,1),(11200,1),(79728,1),(672,2),(675,2),(5889,2),(5892,2),(7157,3),(1080,4),(3043,5),(3043,6),(4292,8),(324,9),(3949,10),(3064,11),(1756,12),(1756,13),(6606,14),(2200,15),(1277,16),(1278,16),(5053,17),(2629,19),(2157,23),(672,26),(675,26),(5925,27),(7428,28),(4221,29),(4763,30),(4771,31),(7248,32),(7249,32),(5310,35),(5311,35),(3077,37),(2539,38),(1756,47),(1760,47),(1277,49),(1278,49),(2147,50),(2153,50),(5265,50);
/*!40000 ALTER TABLE `gene_disease` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `genes`
--

DROP TABLE IF EXISTS `genes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `genes` (
  `gene_id` int NOT NULL,
  `gene_name` varchar(20) DEFAULT NULL,
  `organism` varchar(100) DEFAULT NULL,
  `chromosome` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`gene_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `genes`
--

LOCK TABLES `genes` WRITE;
/*!40000 ALTER TABLE `genes` DISABLE KEYS */;
INSERT INTO `genes` VALUES (324,'APC','Homo sapiens','5'),(348,'APOE','Homo sapiens','19'),(472,'ATM','Homo sapiens','11'),(672,'BRCA1','Homo sapiens','17'),(673,'BRAF','Homo sapiens','7'),(675,'BRCA2','Homo sapiens','13'),(1080,'CFTR','Homo sapiens','7'),(1277,'COL1A1','Homo sapiens','17'),(1278,'COL1A2','Homo sapiens','7'),(1756,'DMD','Homo sapiens','X'),(1760,'DMPK','Homo sapiens','19'),(1956,'EGFR','Homo sapiens','7'),(2064,'ERBB2','Homo sapiens','17'),(2147,'F2','Homo sapiens','11'),(2153,'F5','Homo sapiens','1'),(2157,'F8','Homo sapiens','X'),(2200,'FBN1','Homo sapiens','15'),(2539,'G6PD','Homo sapiens','X'),(2629,'GBA1','Homo sapiens','1'),(2956,'MSH6','Homo sapiens','2'),(3043,'HBB','Homo sapiens','11'),(3064,'HTT','Homo sapiens','4'),(3077,'HFE','Homo sapiens','6'),(3845,'KRAS','Homo sapiens','12'),(3949,'LDLR','Homo sapiens','19'),(4221,'MEN1','Homo sapiens','11'),(4292,'MLH1','Homo sapiens','3'),(4436,'MSH2','Homo sapiens','2'),(4609,'MYC','Homo sapiens','8'),(4763,'NF1','Homo sapiens','17'),(4771,'NF2','Homo sapiens','22'),(5053,'PAH','Homo sapiens','12'),(5265,'SERPINA1','Homo sapiens','14'),(5290,'PIK3CA','Homo sapiens','3'),(5310,'PKD1','Homo sapiens','16'),(5311,'PKD2','Homo sapiens','4'),(5395,'PMS2','Homo sapiens','7'),(5728,'PTEN','Homo sapiens','10'),(5889,'RAD51C','Homo sapiens','17'),(5892,'RAD51D','Homo sapiens','17'),(5925,'RB1','Homo sapiens','13'),(5979,'RET','Homo sapiens','10'),(6606,'SMN1','Homo sapiens','5'),(7157,'TP53','Homo sapiens','17'),(7248,'TSC1','Homo sapiens','9'),(7249,'TSC2','Homo sapiens','16'),(7428,'VHL','Homo sapiens','3'),(11200,'CHEK2','Homo sapiens','22'),(31293,'N','Drosophila melanogaster','X'),(79728,'PALB2','Homo sapiens','16'),(945006,'lacZ','Escherichia coli str. K-12 substr. MG1655','Chromosome');
/*!40000 ALTER TABLE `genes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `mutations`
--

DROP TABLE IF EXISTS `mutations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mutations` (
  `mutation_id` int NOT NULL,
  `gene_id` int DEFAULT NULL,
  `mutation_type` varchar(50) DEFAULT NULL,
  `mutation_details` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`mutation_id`),
  KEY `gene_id` (`gene_id`),
  CONSTRAINT `mutations_ibfk_1` FOREIGN KEY (`gene_id`) REFERENCES `genes` (`gene_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mutations`
--

LOCK TABLES `mutations` WRITE;
/*!40000 ALTER TABLE `mutations` DISABLE KEYS */;
INSERT INTO `mutations` VALUES (1,672,'Deletion','BRCA1 c.68_69delAG'),(2,672,'Deletion','BRCA1 c.181T>G'),(3,672,'Substitution','BRCA1 c.5266dupC'),(4,672,'Substitution','BRCA1 c.181T>G'),(5,675,'Deletion','BRCA2 c.5946delT'),(6,675,'Substitution','BRCA2 c.1813G>T'),(7,675,'Substitution','BRCA2 c.7007G>A'),(8,7157,'Substitution','TP53 c.743G>A'),(9,7157,'Substitution','TP53 c.743G>T'),(10,7157,'Substitution','TP53 c.818G>A'),(11,7157,'Substitution','TP53 c.524G>A'),(12,1080,'Deletion','CFTR c.1521_1523delCTT'),(13,1080,'Substitution','CFTR c.350G>A'),(14,1080,'Substitution','CFTR c.1652G>A'),(15,3043,'Substitution','HBB c.20A>T'),(16,3043,'Substitution','HBB c.79G>A'),(17,3043,'Substitution','HBB c.92+1G>A'),(18,1956,'Deletion','EGFR exon 19 deletion'),(19,1956,'Substitution','EGFR c.2573T>G'),(20,1956,'Substitution','EGFR c.2369C>T'),(21,3845,'Substitution','KRAS c.35G>A'),(22,3845,'Substitution','KRAS c.35G>T'),(23,3845,'Substitution','KRAS c.38G>A'),(24,324,'Deletion','APC c.3927_3931delAAAGA'),(25,324,'Substitution','APC c.4348C>T'),(26,4292,'Substitution','MLH1 c.1852_1853del'),(27,4292,'Substitution','MLH1 c.676C>T'),(28,3949,'Substitution','LDLR p.Arg60Cys'),(29,3949,'Substitution','LDLR p.Arg612His'),(30,4436,'Deletion','MSH2 exon deletion'),(31,2956,'Substitution','MSH6 c.3959_3962del'),(32,5395,'Deletion','PMS2 exon deletion'),(33,5728,'Substitution','PTEN c.388C>T'),(34,5925,'Deletion','RB1 exon deletion'),(35,4609,'Substitution','MYC coding variant'),(36,2064,'Amplification','ERBB2 gene amplification'),(37,673,'Substitution','BRAF c.1799T>A'),(38,5290,'Substitution','PIK3CA c.3140A>G'),(39,472,'Substitution','ATM c.7271T>G'),(40,11200,'Substitution','CHEK2 c.1100delC'),(41,79728,'Deletion','PALB2 c.1592delT'),(42,5889,'Substitution','RAD51C c.706-2A>G'),(43,5892,'Substitution','RAD51D c.576+1G>A'),(44,7428,'Deletion','VHL c.463+1G>A'),(45,5979,'Substitution','RET c.1900T>C'),(46,4221,'Deletion','MEN1 c.1546_1547del'),(47,4763,'Deletion','NF1 exon deletion'),(48,4771,'Substitution','NF2 c.784C>T'),(49,7248,'Deletion','TSC1 c.2074_2075del'),(50,7249,'Substitution','TSC2 c.5238_5241del');
/*!40000 ALTER TABLE `mutations` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-02 17:13:17
