mysqldump: [Warning] Using a password on the command line interface can be insecure.
-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: localhost    Database: mes
-- ------------------------------------------------------
-- Server version	8.0.43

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
-- Current Database: `mes`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `mes` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `mes`;

--
-- Table structure for table `cal_holiday`
--

DROP TABLE IF EXISTS `cal_holiday`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cal_holiday` (
  `holiday_id` bigint NOT NULL AUTO_INCREMENT COMMENT '流水号',
  `the_day` datetime DEFAULT NULL COMMENT '日期',
  `holiday_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '日期类型',
  `start_time` datetime DEFAULT NULL COMMENT '开始时间',
  `end_time` datetime DEFAULT NULL COMMENT '结束时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`holiday_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=206 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='节假日设置';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cal_holiday`
--

LOCK TABLES `cal_holiday` WRITE;
/*!40000 ALTER TABLE `cal_holiday` DISABLE KEYS */;
INSERT INTO `cal_holiday` VALUES (200,'2024-11-17 00:00:00','HOLIDAY','2024-11-08 00:28:13','2024-11-08 23:28:13','',NULL,NULL,0,0,'','2024-11-08 17:28:17','',NULL),(201,'2024-11-10 00:00:00','HOLIDAY','2024-11-08 00:28:19','2024-11-08 23:28:19','',NULL,NULL,0,0,'','2024-11-08 17:28:21','',NULL),(202,'2025-12-16 00:00:00','WORKDAY','2025-12-16 00:00:00','2025-12-16 23:59:59','',NULL,NULL,0,0,'admin','2025-12-02 00:19:16','',NULL),(203,'2025-12-03 00:00:00','HOLIDAY','2025-12-03 00:00:00','2025-12-03 23:59:59','',NULL,NULL,0,0,'admin','2025-12-02 00:19:20','admin','2025-12-02 00:42:07'),(204,'2025-12-09 00:00:00','WORKDAY','2025-12-09 00:00:00','2025-12-09 23:59:59','',NULL,NULL,0,0,'admin','2025-12-02 00:19:24','admin','2025-12-02 00:42:14'),(205,'2025-12-02 00:00:00','WORKDAY','2025-12-02 00:00:00','2025-12-02 23:59:59','',NULL,NULL,0,0,'admin','2025-12-02 00:42:10','',NULL);
/*!40000 ALTER TABLE `cal_holiday` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cal_plan`
--

DROP TABLE IF EXISTS `cal_plan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cal_plan` (
  `plan_id` bigint NOT NULL AUTO_INCREMENT COMMENT '计划ID',
  `plan_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '计划编号',
  `plan_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '计划名称',
  `calendar_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '班组类型',
  `start_date` datetime NOT NULL COMMENT '开始日期',
  `end_date` datetime NOT NULL COMMENT '结束日期',
  `shift_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '轮班方式',
  `shift_method` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '倒班方式',
  `shift_count` int DEFAULT NULL COMMENT '数',
  `status` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT 'PREPARE' COMMENT '状态',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`plan_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=210 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='排班计划表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cal_plan`
--

LOCK TABLES `cal_plan` WRITE;
/*!40000 ALTER TABLE `cal_plan` DISABLE KEYS */;
INSERT INTO `cal_plan` VALUES (201,'PLAN2024002','测试1','ZS','2024-11-17 00:00:00','2024-11-30 00:00:00','SHIFT_TWO','WEEK',1,'PREPARE','',NULL,NULL,0,0,'','2024-11-13 11:26:46','',NULL),(202,'PLAN2025002','test','INJECTION','2025-12-01 00:00:00','2025-12-17 00:00:00','DAY_SHIFT',NULL,NULL,'PREPARE','',NULL,NULL,0,0,'admin','2025-12-01 20:34:09','admin','2025-12-01 20:34:16'),(207,'PLAN2025005','test-2','MACHINING','2025-12-01 00:00:00','2025-12-14 00:00:00','TWO_SHIFT','WEEKLY',NULL,'PREPARE','',NULL,NULL,0,0,'admin','2025-12-01 20:56:32','admin','2025-12-02 00:56:09'),(208,'PLAN2025006','123','INJECTION','2025-12-03 00:00:00','2025-12-08 00:00:00','TWO_SHIFT','WEEKLY',NULL,'PREPARE','',NULL,NULL,0,0,'admin','2025-12-01 22:04:44','',NULL),(209,'PLAN2025007','12313','MACHINING','2025-11-30 00:00:00','2025-12-18 00:00:00','THREE_SHIFT','WEEKLY',NULL,'PREPARE','',NULL,NULL,0,0,'admin','2025-12-01 22:06:39','admin','2025-12-02 00:08:02');
/*!40000 ALTER TABLE `cal_plan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cal_plan_team`
--

DROP TABLE IF EXISTS `cal_plan_team`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cal_plan_team` (
  `record_id` bigint NOT NULL AUTO_INCREMENT COMMENT '流水号',
  `plan_id` bigint NOT NULL COMMENT '计划ID',
  `team_id` bigint NOT NULL COMMENT '班组ID',
  `team_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '班组编号',
  `team_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '班组名称',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`record_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=239 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='计划班组表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cal_plan_team`
--

LOCK TABLES `cal_plan_team` WRITE;
/*!40000 ALTER TABLE `cal_plan_team` DISABLE KEYS */;
INSERT INTO `cal_plan_team` VALUES (200,200,200,'T118','班组1','',NULL,NULL,0,0,'','2024-11-08 17:25:25','',NULL),(201,200,201,'T119','班组2','',NULL,NULL,0,0,'','2024-11-08 17:25:41','',NULL),(202,201,200,'T118','班组1','',NULL,NULL,0,0,'','2024-11-13 11:27:20','',NULL),(203,201,201,'T119','班组2','',NULL,NULL,0,0,'','2024-11-13 11:27:20','',NULL),(223,209,201,'T119','班组2','',NULL,NULL,0,0,'',NULL,'',NULL),(224,209,200,'T118','班组1','',NULL,NULL,0,0,'',NULL,'',NULL),(225,209,202,'12','12','',NULL,NULL,0,0,'',NULL,'',NULL),(233,207,202,'12','12','',NULL,NULL,0,0,'',NULL,'',NULL),(234,207,206,'T138','阿瓦达','',NULL,NULL,0,0,'',NULL,'',NULL),(235,207,205,'T137','123','',NULL,NULL,0,0,'',NULL,'',NULL),(236,207,204,'T136','123','',NULL,NULL,0,0,'',NULL,'',NULL),(237,207,201,'T119','班组2','',NULL,NULL,0,0,'',NULL,'',NULL),(238,207,200,'T118','班组1','',NULL,NULL,0,0,'',NULL,'',NULL);
/*!40000 ALTER TABLE `cal_plan_team` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cal_shift`
--

DROP TABLE IF EXISTS `cal_shift`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cal_shift` (
  `shift_id` bigint NOT NULL AUTO_INCREMENT COMMENT '班次ID',
  `plan_id` bigint NOT NULL COMMENT '计划ID',
  `order_num` int NOT NULL COMMENT '序号',
  `shift_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '班次名称',
  `start_time` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '开始时间',
  `end_time` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '结束时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`shift_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=215 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='计划班次表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cal_shift`
--

LOCK TABLES `cal_shift` WRITE;
/*!40000 ALTER TABLE `cal_shift` DISABLE KEYS */;
INSERT INTO `cal_shift` VALUES (200,200,1,'白班','8:00','20:00','',NULL,NULL,0,0,'',NULL,'',NULL),(201,200,2,'夜班','20:00','8:00','',NULL,NULL,0,0,'',NULL,'',NULL),(202,201,1,'白班','8:00','20:00','',NULL,NULL,0,0,'',NULL,'',NULL),(203,201,2,'夜班','20:00','8:00','',NULL,NULL,0,0,'',NULL,'',NULL),(211,209,1,'123','','','',NULL,NULL,0,0,'',NULL,'',NULL),(214,207,1,'test','06:55:01','15:55:09','',NULL,NULL,0,0,'',NULL,'',NULL);
/*!40000 ALTER TABLE `cal_shift` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cal_team`
--

DROP TABLE IF EXISTS `cal_team`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cal_team` (
  `team_id` bigint NOT NULL AUTO_INCREMENT COMMENT '班组ID',
  `team_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '班组编号',
  `team_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '班组名称',
  `calendar_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '班组类型',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`team_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=207 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='班组表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cal_team`
--

LOCK TABLES `cal_team` WRITE;
/*!40000 ALTER TABLE `cal_team` DISABLE KEYS */;
INSERT INTO `cal_team` VALUES (200,'T118','班组1','ZS','',NULL,NULL,0,0,'','2024-11-08 17:22:39','','2024-11-08 17:22:53'),(201,'T119','班组2','ZZ','',NULL,NULL,0,0,'','2024-11-08 17:23:09','','2024-11-08 17:23:18'),(202,'12','12','TWO_SHIFT','',NULL,NULL,0,0,'admin','2025-12-01 19:23:06','',NULL),(204,'T136','123','INJECTION','',NULL,NULL,0,0,'admin','2025-12-02 00:54:25','',NULL),(205,'T137','123','MACHINING','',NULL,NULL,0,0,'admin','2025-12-02 00:54:31','',NULL),(206,'T138','阿瓦达','MACHINING','',NULL,NULL,0,0,'admin','2025-12-02 00:54:37','',NULL);
/*!40000 ALTER TABLE `cal_team` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cal_team_member`
--

DROP TABLE IF EXISTS `cal_team_member`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cal_team_member` (
  `member_id` bigint NOT NULL AUTO_INCREMENT COMMENT '班组成员ID',
  `team_id` bigint NOT NULL COMMENT '班组ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `user_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '用户名',
  `nick_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '用户昵称',
  `tel` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '电话',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`member_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=206 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='班组成员表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cal_team_member`
--

LOCK TABLES `cal_team_member` WRITE;
/*!40000 ALTER TABLE `cal_team_member` DISABLE KEYS */;
INSERT INTO `cal_team_member` VALUES (200,200,2,'xt','系统管理员','15666666666','',NULL,NULL,0,0,'','2024-11-08 17:22:50','',NULL),(201,201,1,'admin','超级管理员','15888888888','',NULL,NULL,0,0,'','2024-11-08 17:23:16','',NULL),(202,202,1,'admin','超级管理员','15888888888','',NULL,NULL,0,0,'',NULL,'',NULL),(204,203,1,'admin','超级管理员','15888888888','',NULL,NULL,0,0,'',NULL,'',NULL),(205,203,2,'xt','系统管理员','15666666666','',NULL,NULL,0,0,'',NULL,'',NULL);
/*!40000 ALTER TABLE `cal_team_member` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cal_teamshift`
--

DROP TABLE IF EXISTS `cal_teamshift`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cal_teamshift` (
  `record_id` bigint NOT NULL AUTO_INCREMENT COMMENT '流水号',
  `the_day` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '日期',
  `team_id` bigint NOT NULL COMMENT '班组ID',
  `team_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '班组名称',
  `shift_id` bigint NOT NULL COMMENT '班次ID',
  `shift_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '班次名称',
  `order_num` int DEFAULT NULL COMMENT '序号',
  `plan_id` bigint DEFAULT NULL COMMENT '计划ID',
  `calendar_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '班组类型',
  `shift_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '轮班方式',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`record_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=214 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='班组排班表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cal_teamshift`
--

LOCK TABLES `cal_teamshift` WRITE;
/*!40000 ALTER TABLE `cal_teamshift` DISABLE KEYS */;
INSERT INTO `cal_teamshift` VALUES (200,'2024-11-09',200,'班组1',200,'白班',1,200,'ZS','SHIFT_TWO','',NULL,NULL,0,0,'',NULL,'',NULL),(201,'2024-11-09',201,'班组2',201,'夜班',2,200,'ZS','SHIFT_TWO','',NULL,NULL,0,0,'',NULL,'',NULL),(202,'2024-11-10',200,'班组1',200,'白班',1,200,'ZS','SHIFT_TWO','',NULL,NULL,0,0,'',NULL,'',NULL),(203,'2024-11-10',201,'班组2',201,'夜班',2,200,'ZS','SHIFT_TWO','',NULL,NULL,0,0,'',NULL,'',NULL),(204,'2024-11-11',200,'班组1',201,'夜班',2,200,'ZS','SHIFT_TWO','',NULL,NULL,0,0,'',NULL,'',NULL),(205,'2024-11-11',201,'班组2',200,'白班',1,200,'ZS','SHIFT_TWO','',NULL,NULL,0,0,'',NULL,'',NULL),(206,'2024-11-12',200,'班组1',201,'夜班',2,200,'ZS','SHIFT_TWO','',NULL,NULL,0,0,'',NULL,'',NULL),(207,'2024-11-12',201,'班组2',200,'白班',1,200,'ZS','SHIFT_TWO','',NULL,NULL,0,0,'',NULL,'',NULL),(208,'2024-11-13',200,'班组1',201,'夜班',2,200,'ZS','SHIFT_TWO','',NULL,NULL,0,0,'',NULL,'',NULL),(209,'2024-11-13',201,'班组2',200,'白班',1,200,'ZS','SHIFT_TWO','',NULL,NULL,0,0,'',NULL,'',NULL),(210,'2024-11-14',200,'班组1',201,'夜班',2,200,'ZS','SHIFT_TWO','',NULL,NULL,0,0,'',NULL,'',NULL),(211,'2024-11-14',201,'班组2',200,'白班',1,200,'ZS','SHIFT_TWO','',NULL,NULL,0,0,'',NULL,'',NULL),(212,'2024-11-15',200,'班组1',201,'夜班',2,200,'ZS','SHIFT_TWO','',NULL,NULL,0,0,'',NULL,'',NULL),(213,'2024-11-15',201,'班组2',200,'白班',1,200,'ZS','SHIFT_TWO','',NULL,NULL,0,0,'',NULL,'',NULL);
/*!40000 ALTER TABLE `cal_teamshift` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dv_check_machinery`
--

DROP TABLE IF EXISTS `dv_check_machinery`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dv_check_machinery` (
  `record_id` bigint NOT NULL AUTO_INCREMENT COMMENT '流水号',
  `plan_id` bigint NOT NULL COMMENT '计划ID',
  `machinery_id` bigint NOT NULL COMMENT '设备ID',
  `machinery_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '设备编码',
  `machinery_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '设备名称',
  `machinery_brand` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '品牌',
  `machinery_spec` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '规格型号',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`record_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=201 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='点检设备表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dv_check_machinery`
--

LOCK TABLES `dv_check_machinery` WRITE;
/*!40000 ALTER TABLE `dv_check_machinery` DISABLE KEYS */;
INSERT INTO `dv_check_machinery` VALUES (200,200,200,'M0056','设备11','华为','111','',NULL,NULL,0,0,'','2024-11-08 17:01:33','',NULL);
/*!40000 ALTER TABLE `dv_check_machinery` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dv_check_plan`
--

DROP TABLE IF EXISTS `dv_check_plan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dv_check_plan` (
  `plan_id` bigint NOT NULL AUTO_INCREMENT COMMENT '计划ID',
  `plan_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '计划编码',
  `plan_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '计划名称',
  `plan_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '计划类型',
  `start_date` datetime DEFAULT NULL COMMENT '开始日期',
  `end_date` datetime DEFAULT NULL COMMENT '结束日期',
  `cycle_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '频率',
  `cycle_count` int DEFAULT NULL COMMENT '次数',
  `status` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '状态',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`plan_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=204 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='设备点检保养计划头表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dv_check_plan`
--

LOCK TABLES `dv_check_plan` WRITE;
/*!40000 ALTER TABLE `dv_check_plan` DISABLE KEYS */;
INSERT INTO `dv_check_plan` VALUES (200,'PLAN2024001','计划1','MAINTEN','2024-11-08 00:00:00','2024-11-16 00:00:00','DAY',1,'FINISHED','',NULL,NULL,0,0,'','2024-11-08 17:01:25','','2024-11-08 17:01:46'),(202,'PLAN2025002','test','CHECK','2025-11-11 00:00:00','2025-11-13 00:00:00','WEEK',1,'PREPARE','',NULL,NULL,0,0,'','2025-11-29 17:28:36','',NULL),(203,'PLAN2025003','123','CHECK',NULL,NULL,'DAY',2,'PREPARE','',NULL,NULL,0,0,'','2025-11-29 17:28:47','',NULL);
/*!40000 ALTER TABLE `dv_check_plan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dv_check_record`
--

DROP TABLE IF EXISTS `dv_check_record`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dv_check_record` (
  `record_id` bigint NOT NULL AUTO_INCREMENT COMMENT '计划ID',
  `plan_id` bigint DEFAULT NULL COMMENT '计划ID',
  `plan_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '计划编码',
  `plan_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '计划名称',
  `plan_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '计划类型',
  `machinery_id` bigint NOT NULL COMMENT '设备ID',
  `machinery_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '设备编码',
  `machinery_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '设备名称',
  `machinery_brand` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '品牌',
  `machinery_spec` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '规格型号',
  `check_time` datetime NOT NULL COMMENT '点检时间',
  `status` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT 'PREPARE' COMMENT '状态',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`record_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=200 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='设备点检记录表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dv_check_record`
--

LOCK TABLES `dv_check_record` WRITE;
/*!40000 ALTER TABLE `dv_check_record` DISABLE KEYS */;
/*!40000 ALTER TABLE `dv_check_record` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dv_check_record_line`
--

DROP TABLE IF EXISTS `dv_check_record_line`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dv_check_record_line` (
  `line_id` bigint NOT NULL AUTO_INCREMENT COMMENT '计划ID',
  `record_id` bigint NOT NULL COMMENT '计划ID',
  `subject_id` bigint NOT NULL COMMENT '项目ID',
  `subject_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '项目编码',
  `subject_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '项目名称',
  `subject_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '项目类型',
  `subject_content` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '项目内容',
  `subject_standard` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '标准',
  `check_status` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '点检结果',
  `check_result` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '异常描述',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`line_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=200 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='设备点检记录行表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dv_check_record_line`
--

LOCK TABLES `dv_check_record_line` WRITE;
/*!40000 ALTER TABLE `dv_check_record_line` DISABLE KEYS */;
/*!40000 ALTER TABLE `dv_check_record_line` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dv_check_subject`
--

DROP TABLE IF EXISTS `dv_check_subject`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dv_check_subject` (
  `record_id` bigint NOT NULL AUTO_INCREMENT COMMENT '流水号',
  `plan_id` bigint NOT NULL COMMENT '计划ID',
  `subject_id` bigint NOT NULL COMMENT '项目ID',
  `subject_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '项目编码',
  `subject_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '项目名称',
  `subject_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '项目类型',
  `subject_content` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '项目内容',
  `subject_standard` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '标准',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`record_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=202 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='点检项目表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dv_check_subject`
--

LOCK TABLES `dv_check_subject` WRITE;
/*!40000 ALTER TABLE `dv_check_subject` DISABLE KEYS */;
INSERT INTO `dv_check_subject` VALUES (200,200,200,'SUB049','保养1','CHECK','检查电路',NULL,'',NULL,NULL,0,0,'','2024-11-08 17:01:38','',NULL);
/*!40000 ALTER TABLE `dv_check_subject` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dv_dss_record`
--

DROP TABLE IF EXISTS `dv_dss_record`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dv_dss_record` (
  `record_id` bigint NOT NULL AUTO_INCREMENT COMMENT '记录ID',
  `plan_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '记录编号',
  `record_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT 'STOP' COMMENT '记录类型',
  `machinery_id` bigint NOT NULL COMMENT '设备ID',
  `machinery_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '设备编码',
  `machinery_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '设备名称',
  `machinery_brand` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '品牌',
  `machinery_spec` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '规格型号',
  `record_time` datetime NOT NULL COMMENT '记录时间',
  `status` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT 'PREPARE' COMMENT '状态',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`record_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=200 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='设备保养记录表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dv_dss_record`
--

LOCK TABLES `dv_dss_record` WRITE;
/*!40000 ALTER TABLE `dv_dss_record` DISABLE KEYS */;
/*!40000 ALTER TABLE `dv_dss_record` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dv_machinery`
--

DROP TABLE IF EXISTS `dv_machinery`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dv_machinery` (
  `machinery_id` bigint NOT NULL AUTO_INCREMENT COMMENT '设备类型ID',
  `machinery_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '设备类型编码',
  `machinery_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '设备类型名称',
  `machinery_brand` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '品牌',
  `machinery_spec` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '规格型号',
  `machinery_type_id` bigint NOT NULL COMMENT '设备类型ID',
  `machinery_type_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '设备类型编码',
  `machinery_type_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '设备类型名称',
  `workshop_id` bigint NOT NULL COMMENT '所属车间ID',
  `workshop_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '所属车间编码',
  `workshop_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '所属车间名称',
  `status` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'STOP' COMMENT '设备状态',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`machinery_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=203 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='设备表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dv_machinery`
--

LOCK TABLES `dv_machinery` WRITE;
/*!40000 ALTER TABLE `dv_machinery` DISABLE KEYS */;
INSERT INTO `dv_machinery` VALUES (200,'M0056','设备11','华为','111',202,NULL,NULL,200,NULL,NULL,'STOP','',NULL,NULL,0,0,'','2024-11-08 16:59:22','','2025-11-29 19:23:54'),(202,'M0061','213',NULL,NULL,201,NULL,NULL,200,NULL,NULL,'STOP','',NULL,NULL,0,0,'','2025-11-29 19:23:48','',NULL);
/*!40000 ALTER TABLE `dv_machinery` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dv_machinery_type`
--

DROP TABLE IF EXISTS `dv_machinery_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dv_machinery_type` (
  `machinery_type_id` bigint NOT NULL AUTO_INCREMENT COMMENT '设备类型ID',
  `machinery_type_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '设备类型编码',
  `machinery_type_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '设备类型名称',
  `parent_type_id` bigint DEFAULT '0' COMMENT '父类型ID',
  `ancestors` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '所有父节点ID',
  `enable_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'Y' COMMENT '是否启用',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`machinery_type_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=205 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='设备类型表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dv_machinery_type`
--

LOCK TABLES `dv_machinery_type` WRITE;
/*!40000 ALTER TABLE `dv_machinery_type` DISABLE KEYS */;
INSERT INTO `dv_machinery_type` VALUES (200,'M_TYPE_000','设备分类',0,'0','Y','',NULL,NULL,0,0,'',NULL,'',NULL),(201,'M_TYPE_025','设备1',200,'0,200','Y','',NULL,NULL,0,0,'','2024-11-07 22:38:57','',NULL),(202,'M_TYPE_026','设备2',200,'0,200','Y','',NULL,NULL,0,0,'','2024-11-07 22:39:11','',NULL),(203,'M_TYPE_000','设备分类',0,'0','Y','',NULL,NULL,0,0,'',NULL,'',NULL),(204,'M_TYPE_000','设备分类',0,'0','Y','',NULL,NULL,0,0,'',NULL,'',NULL);
/*!40000 ALTER TABLE `dv_machinery_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dv_mainten_record`
--

DROP TABLE IF EXISTS `dv_mainten_record`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dv_mainten_record` (
  `record_id` bigint NOT NULL AUTO_INCREMENT COMMENT '计划ID',
  `plan_id` bigint DEFAULT NULL COMMENT '计划ID',
  `plan_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '计划编码',
  `plan_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '计划名称',
  `plan_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '计划类型',
  `machinery_id` bigint NOT NULL COMMENT '设备ID',
  `machinery_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '设备编码',
  `machinery_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '设备名称',
  `machinery_brand` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '品牌',
  `machinery_spec` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '规格型号',
  `mainten_time` datetime NOT NULL COMMENT '保养时间',
  `status` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT 'PREPARE' COMMENT '状态',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`record_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=200 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='设备保养记录表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dv_mainten_record`
--

LOCK TABLES `dv_mainten_record` WRITE;
/*!40000 ALTER TABLE `dv_mainten_record` DISABLE KEYS */;
/*!40000 ALTER TABLE `dv_mainten_record` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dv_mainten_record_line`
--

DROP TABLE IF EXISTS `dv_mainten_record_line`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dv_mainten_record_line` (
  `line_id` bigint NOT NULL AUTO_INCREMENT COMMENT '计划ID',
  `record_id` bigint NOT NULL COMMENT '计划ID',
  `subject_id` bigint NOT NULL COMMENT '项目ID',
  `subject_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '项目编码',
  `subject_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '项目名称',
  `subject_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '项目类型',
  `subject_content` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '项目内容',
  `subject_standard` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '标准',
  `mainten_status` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '保养结果',
  `mainten_result` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '异常描述',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`line_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=200 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='设备保养记录行表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dv_mainten_record_line`
--

LOCK TABLES `dv_mainten_record_line` WRITE;
/*!40000 ALTER TABLE `dv_mainten_record_line` DISABLE KEYS */;
/*!40000 ALTER TABLE `dv_mainten_record_line` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dv_repair`
--

DROP TABLE IF EXISTS `dv_repair`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dv_repair` (
  `repair_id` bigint NOT NULL AUTO_INCREMENT COMMENT '维修单ID',
  `repair_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '维修单编号',
  `repair_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '维修单名称',
  `machinery_id` bigint NOT NULL COMMENT '设备ID',
  `machinery_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '设备编码',
  `machinery_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '设备名称',
  `machinery_brand` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '品牌',
  `machinery_spec` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '规格型号',
  `machinery_type_id` bigint NOT NULL COMMENT '设备类型ID',
  `require_date` datetime DEFAULT NULL COMMENT '报修日期',
  `finish_date` datetime DEFAULT NULL COMMENT '维修完成日期',
  `confirm_date` datetime DEFAULT NULL COMMENT '验收日期',
  `repair_result` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '维修结果',
  `accepted_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '维修人员',
  `confirm_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '验收人员',
  `status` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT 'PREPARE' COMMENT '单据状态',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`repair_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=203 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='设备维修单';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dv_repair`
--

LOCK TABLES `dv_repair` WRITE;
/*!40000 ALTER TABLE `dv_repair` DISABLE KEYS */;
INSERT INTO `dv_repair` VALUES (200,'REP2024001','维修1',200,'M0056','设备11','华为',NULL,201,'2024-11-09 00:00:00',NULL,NULL,'',NULL,NULL,'PREPARE','',NULL,NULL,0,0,'','2024-11-08 17:07:42','','2024-11-08 17:10:24'),(202,'REP2025002',NULL,200,'M0056','设备11','华为',NULL,201,'2025-11-03 00:00:00',NULL,NULL,'',NULL,NULL,'PREPARE','',NULL,NULL,0,0,'','2025-11-29 17:27:40','',NULL);
/*!40000 ALTER TABLE `dv_repair` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dv_repair_line`
--

DROP TABLE IF EXISTS `dv_repair_line`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dv_repair_line` (
  `line_id` bigint NOT NULL AUTO_INCREMENT COMMENT '行ID',
  `repair_id` bigint NOT NULL COMMENT '维修单ID',
  `subject_id` bigint DEFAULT NULL COMMENT '项目ID',
  `subject_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '项目编码',
  `subject_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '项目名称',
  `subject_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '项目类型',
  `subject_content` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '项目内容',
  `subject_standard` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '标准',
  `malfunction` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '故障描述',
  `malfunction_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '故障描述资源',
  `repair_des` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '维修情况',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`line_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=202 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='设备维修单行';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dv_repair_line`
--

LOCK TABLES `dv_repair_line` WRITE;
/*!40000 ALTER TABLE `dv_repair_line` DISABLE KEYS */;
INSERT INTO `dv_repair_line` VALUES (200,200,NULL,NULL,'维系设备',NULL,NULL,NULL,'线路有问题','线路有问题','已解决','',NULL,NULL,0,0,'','2024-11-08 17:08:07','','2024-11-08 17:08:39'),(201,200,NULL,NULL,'维修2',NULL,NULL,NULL,'机器故障',NULL,'维修完毕','',NULL,NULL,0,0,'','2024-11-08 17:10:17','',NULL);
/*!40000 ALTER TABLE `dv_repair_line` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dv_subject`
--

DROP TABLE IF EXISTS `dv_subject`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dv_subject` (
  `subject_id` bigint NOT NULL AUTO_INCREMENT COMMENT '项目ID',
  `subject_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '项目编码',
  `subject_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '项目名称',
  `subject_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '0' COMMENT '项目类型',
  `subject_content` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '项目内容',
  `subject_standard` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '标准',
  `enable_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'Y' COMMENT '是否启用',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`subject_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=204 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='设备点检保养项目表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dv_subject`
--

LOCK TABLES `dv_subject` WRITE;
/*!40000 ALTER TABLE `dv_subject` DISABLE KEYS */;
INSERT INTO `dv_subject` VALUES (200,'SUB049','保养1','CHECK','检查电路',NULL,'Y','',NULL,NULL,0,0,'','2024-11-08 17:00:50','',NULL),(201,'SUB051','123123','CHECK','12312312312323131','12313','Y','',NULL,NULL,0,0,'','2025-11-29 15:06:22','','2025-11-29 15:06:35'),(202,'qwe','qeq123','CHECK','132123213',NULL,'Y','',NULL,NULL,0,0,'','2025-11-29 15:32:37','','2025-11-29 15:36:05'),(203,'SUB052',NULL,'CHECK','123123',NULL,'Y','',NULL,NULL,0,0,'','2025-11-29 17:27:29','',NULL);
/*!40000 ALTER TABLE `dv_subject` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `gen_table`
--

DROP TABLE IF EXISTS `gen_table`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `gen_table` (
  `table_id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `table_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '表名称',
  `table_comment` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '表描述',
  `sub_table_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '关联子表的表名',
  `sub_table_fk_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '子表关联的外键名',
  `class_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '实体类名称',
  `tpl_category` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT 'crud' COMMENT '使用的模板（crud单表操作 tree树表操作）',
  `package_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '生成包路径',
  `module_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '生成模块名',
  `business_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '生成业务名',
  `function_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '生成功能名',
  `function_author` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '生成功能作者',
  `gen_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '0' COMMENT '生成代码方式（0zip压缩包 1自定义路径）',
  `gen_path` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '/' COMMENT '生成路径（不填默认项目路径）',
  `options` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '其它生成选项',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`table_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='代码生成业务表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gen_table`
--

LOCK TABLES `gen_table` WRITE;
/*!40000 ALTER TABLE `gen_table` DISABLE KEYS */;
/*!40000 ALTER TABLE `gen_table` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `gen_table_column`
--

DROP TABLE IF EXISTS `gen_table_column`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `gen_table_column` (
  `column_id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `table_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '归属表编号',
  `column_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '列名称',
  `column_comment` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '列描述',
  `column_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '列类型',
  `java_type` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT 'JAVA类型',
  `java_field` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT 'JAVA字段名',
  `is_pk` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '是否主键（1是）',
  `is_increment` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '是否自增（1是）',
  `is_required` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '是否必填（1是）',
  `is_insert` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '是否为插入字段（1是）',
  `is_edit` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '是否编辑字段（1是）',
  `is_list` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '是否列表字段（1是）',
  `is_query` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '是否查询字段（1是）',
  `query_type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT 'EQ' COMMENT '查询方式（等于、不等于、大于、小于、范围）',
  `html_type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '显示类型（文本框、文本域、下拉框、复选框、单选框、日期控件）',
  `dict_type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '字典类型',
  `sort` int DEFAULT NULL COMMENT '排序',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`column_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='代码生成业务表字段';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gen_table_column`
--

LOCK TABLES `gen_table_column` WRITE;
/*!40000 ALTER TABLE `gen_table_column` DISABLE KEYS */;
/*!40000 ALTER TABLE `gen_table_column` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `md_client`
--

DROP TABLE IF EXISTS `md_client`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `md_client` (
  `client_id` bigint NOT NULL AUTO_INCREMENT COMMENT '客户ID',
  `client_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '客户编码',
  `client_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '客户名称',
  `client_nick` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '客户简称',
  `client_en` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '客户英文名称',
  `client_des` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '客户简介',
  `client_logo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '客户LOGO地址',
  `client_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT 'ENTERPRISE' COMMENT '客户类型',
  `address` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '客户地址',
  `website` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '客户官网地址',
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '客户邮箱地址',
  `tel` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '客户电话',
  `contact1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '联系人1',
  `contact1_tel` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '联系人1-电话',
  `contact1_email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '联系人1-邮箱',
  `contact2` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '联系人2',
  `contact2_tel` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '联系人2-电话',
  `contact2_email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '联系人2-邮箱',
  `credit_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '统一社会信用代码',
  `enable_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'Y' COMMENT '是否启用',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`client_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=203 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='客户表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `md_client`
--

LOCK TABLES `md_client` WRITE;
/*!40000 ALTER TABLE `md_client` DISABLE KEYS */;
INSERT INTO `md_client` VALUES (200,'C00200','张三','zs','zs',NULL,NULL,'ENTERPRISE',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'Y','',NULL,NULL,0,0,'','2024-11-07 21:52:42','',NULL),(202,'C00202','李四',NULL,NULL,NULL,NULL,'ENTERPRISE',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'Y','',NULL,NULL,0,0,'','2025-11-29 17:12:37','',NULL);
/*!40000 ALTER TABLE `md_client` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `md_item`
--

DROP TABLE IF EXISTS `md_item`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `md_item` (
  `item_id` bigint NOT NULL AUTO_INCREMENT COMMENT '产品物料ID',
  `item_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '产品物料编码',
  `item_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '产品物料名称',
  `specification` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '规格型号',
  `unit_of_measure` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '单位编码',
  `unit_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '单位名称',
  `item_or_product` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '产品物料标识',
  `item_type_id` bigint DEFAULT '0' COMMENT '物料类型ID',
  `item_type_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '物料类型编码',
  `item_type_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '物料类型名称',
  `enable_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'Y' COMMENT '是否启用',
  `safe_stock_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'N' COMMENT '是否设置安全库存',
  `min_stock` double(12,4) DEFAULT '0.0000' COMMENT '最低库存量',
  `max_stock` double(12,4) DEFAULT '0.0000' COMMENT '最大库存量',
  `high_value` char(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'N' COMMENT '高价值物资',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`item_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=208 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='物料产品表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `md_item`
--

LOCK TABLES `md_item` WRITE;
/*!40000 ALTER TABLE `md_item` DISABLE KEYS */;
INSERT INTO `md_item` VALUES (200,'1001','测试物料','200','PCS','个','ITEM',202,'ITEM_TYPE_0097','五金类','Y','N',0.0000,0.0000,'N','',NULL,NULL,0,0,'admin','2024-11-01 21:00:33','admin','2024-11-12 10:27:42'),(201,'IF2024110635','铁板','100','mm','毫米','ITEM',202,'ITEM_TYPE_0097','五金类','Y','N',0.0000,0.0000,'true','',NULL,NULL,0,0,'admin','2024-11-06 22:21:42','admin','2024-11-08 16:26:56'),(202,'IF2024110625','螺丝刀刀柄','10','PCS','个','PRODUCT',207,'ITEM_TYPE_0102','半成品','Y','N',0.0000,0.0000,'N','',NULL,NULL,0,0,'admin','2024-11-06 22:25:11','admin','2024-11-08 16:28:48'),(203,'IF2024110838','测试物料2','100','PCS','个','ITEM',203,'ITEM_TYPE_0098','包装类','Y','N',0.0000,0.0000,'N','',NULL,NULL,0,0,'admin','2024-11-08 16:31:00','admin','2024-11-08 16:31:20'),(205,'IF2025112916','123',NULL,'g','克','ITEM',202,'ITEM_TYPE_0097','五金类','Y','N',0.0000,0.0000,'N','',NULL,NULL,0,0,'','2025-11-29 14:42:16','',NULL),(206,'IF2025112916','test',NULL,'g','克','ITEM',202,'ITEM_TYPE_0097','五金类','Y','N',0.0000,0.0000,'N','',NULL,NULL,0,0,'','2025-11-29 14:42:16','',NULL),(207,'IF2025112916161','test',NULL,'m','米','PRODUCT',207,'ITEM_TYPE_0102','半成品','Y','N',0.0000,0.0000,'N','',NULL,NULL,0,0,'admin','2025-11-29 17:11:29','admin','2025-11-29 17:11:46');
/*!40000 ALTER TABLE `md_item` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `md_item_type`
--

DROP TABLE IF EXISTS `md_item_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `md_item_type` (
  `item_type_id` bigint NOT NULL AUTO_INCREMENT COMMENT '产品物料类型ID',
  `item_type_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '产品物料类型编码',
  `item_type_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '产品物料类型名称',
  `parent_type_id` bigint NOT NULL DEFAULT '0' COMMENT '父类型ID',
  `ancestors` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '所有层级父节点',
  `item_or_product` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '产品物料标识',
  `order_num` int DEFAULT '1' COMMENT '排列顺序',
  `enable_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'Y' COMMENT '是否启用',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`item_type_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=211 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='物料产品分类表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `md_item_type`
--

LOCK TABLES `md_item_type` WRITE;
/*!40000 ALTER TABLE `md_item_type` DISABLE KEYS */;
INSERT INTO `md_item_type` VALUES (200,'ITEM_TYPE_0000','物料产品分类',0,'0','PRODUCT',1,'Y','',NULL,NULL,0,0,'',NULL,'',NULL),(201,'ITEM_TYPE_0096','原材料',200,'0,200','ITEM',1,'Y','',NULL,NULL,0,0,'admin','2024-11-06 22:10:03','',NULL),(202,'ITEM_TYPE_0097','五金类',201,'0,200,201','ITEM',1,'Y','',NULL,NULL,0,0,'admin','2024-11-06 22:10:22','',NULL),(203,'ITEM_TYPE_0098','包装类',201,'0,200,201','ITEM',1,'Y','',NULL,NULL,0,0,'admin','2024-11-06 22:10:44','',NULL),(204,'ITEM_TYPE_0099','原料药',201,'0,200,201','ITEM',1,'Y','',NULL,NULL,0,0,'admin','2024-11-06 22:11:10','',NULL),(205,'ITEM_TYPE_0100','医药辅料',201,'0,200,201','ITEM',1,'Y','',NULL,NULL,0,0,'admin','2024-11-06 22:11:27','',NULL),(206,'ITEM_TYPE_0101','产品',200,'0,200','PRODUCT',2,'Y','',NULL,NULL,0,0,'admin','2024-11-06 22:11:52','',NULL),(207,'ITEM_TYPE_0102','半成品',206,'0,200,206','PRODUCT',1,'Y','',NULL,NULL,0,0,'admin','2024-11-06 22:12:11','',NULL),(208,'ITEM_TYPE_0103','产成品',206,'0,200,206','PRODUCT',2,'Y','',NULL,NULL,0,0,'admin','2024-11-06 22:12:23','',NULL),(209,'ITEM_TYPE_0000','物料产品分类',0,'0','PRODUCT',1,'Y','',NULL,NULL,0,0,'',NULL,'',NULL),(210,'ITEM_TYPE_0000','物料产品分类',0,'0','PRODUCT',1,'Y','',NULL,NULL,0,0,'',NULL,'',NULL);
/*!40000 ALTER TABLE `md_item_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `md_product_bom`
--

DROP TABLE IF EXISTS `md_product_bom`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `md_product_bom` (
  `bom_id` bigint NOT NULL AUTO_INCREMENT COMMENT '流水号',
  `item_id` bigint NOT NULL COMMENT '物料产品ID',
  `bom_item_id` bigint NOT NULL COMMENT 'BOM物料ID',
  `bom_item_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'BOM物料编码',
  `bom_item_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'BOM物料名称',
  `bom_item_spec` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT 'BOM物料规格',
  `unit_of_measure` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'BOM物料单位',
  `item_or_product` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '产品物料标识',
  `quantity` double(12,4) NOT NULL DEFAULT '0.0000' COMMENT '物料使用比例',
  `enable_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'Y' COMMENT '是否启用',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`bom_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=204 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='产品BOM关系表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `md_product_bom`
--

LOCK TABLES `md_product_bom` WRITE;
/*!40000 ALTER TABLE `md_product_bom` DISABLE KEYS */;
INSERT INTO `md_product_bom` VALUES (200,202,202,'IF2024110625','螺丝刀刀柄','10','PCS','PRODUCT',1.0000,'Y','',NULL,NULL,0,0,'','2024-11-06 22:33:38','',NULL),(201,201,201,'IF2024110635','铁板','100','mm','ITEM',1.0000,'Y','',NULL,NULL,0,0,'','2024-11-08 16:26:51','',NULL),(202,200,200,'1001','测试物料',NULL,'PCS','ITEM',1.0000,'Y','',NULL,NULL,0,0,'','2024-11-08 16:28:16','',NULL),(203,203,203,'IF2024110838','测试物料2','100','PCS','ITEM',1.0000,'Y','',NULL,NULL,0,0,'','2024-11-08 16:31:18','',NULL);
/*!40000 ALTER TABLE `md_product_bom` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `md_product_sip`
--

DROP TABLE IF EXISTS `md_product_sip`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `md_product_sip` (
  `sip_id` bigint NOT NULL AUTO_INCREMENT COMMENT '记录ID',
  `item_id` bigint NOT NULL COMMENT '物料产品ID',
  `order_num` int DEFAULT NULL COMMENT '排列顺序',
  `process_id` bigint DEFAULT NULL COMMENT '对应的工序',
  `process_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '工序编号',
  `process_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '工序名称',
  `sip_title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '标题',
  `sip_description` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '详细描述',
  `sip_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '图片地址',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`sip_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=200 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='产品SIP表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `md_product_sip`
--

LOCK TABLES `md_product_sip` WRITE;
/*!40000 ALTER TABLE `md_product_sip` DISABLE KEYS */;
/*!40000 ALTER TABLE `md_product_sip` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `md_product_sop`
--

DROP TABLE IF EXISTS `md_product_sop`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `md_product_sop` (
  `sop_id` bigint NOT NULL AUTO_INCREMENT COMMENT '记录ID',
  `item_id` bigint NOT NULL COMMENT '物料产品ID',
  `order_num` int DEFAULT NULL COMMENT '排列顺序',
  `process_id` bigint DEFAULT NULL COMMENT '对应的工序',
  `process_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '工序编号',
  `process_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '工序名称',
  `sop_title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '标题',
  `sop_description` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '详细描述',
  `sop_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '图片地址',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`sop_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=202 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='产品SOP表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `md_product_sop`
--

LOCK TABLES `md_product_sop` WRITE;
/*!40000 ALTER TABLE `md_product_sop` DISABLE KEYS */;
INSERT INTO `md_product_sop` VALUES (201,202,1,NULL,NULL,NULL,'测试sop1',NULL,'http://127.0.0.1:9000/public-bucket-mes/2024/11/06/d1_20241106225546A003.jpg','',NULL,NULL,0,0,'','2024-11-06 22:55:53','',NULL);
/*!40000 ALTER TABLE `md_product_sop` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `md_unit_measure`
--

DROP TABLE IF EXISTS `md_unit_measure`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `md_unit_measure` (
  `measure_id` bigint NOT NULL AUTO_INCREMENT COMMENT '单位ID',
  `measure_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '单位编码',
  `measure_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '单位名称',
  `primary_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'Y' COMMENT '是否是主单位',
  `primary_id` bigint DEFAULT NULL COMMENT '主单位ID',
  `change_rate` double(12,4) DEFAULT NULL COMMENT '与主单位换算比例',
  `enable_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'Y' COMMENT '是否启用',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`measure_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=208 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='单位表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `md_unit_measure`
--

LOCK TABLES `md_unit_measure` WRITE;
/*!40000 ALTER TABLE `md_unit_measure` DISABLE KEYS */;
INSERT INTO `md_unit_measure` VALUES (200,'kg','公斤','Y',NULL,NULL,'Y','',NULL,NULL,0,0,'','2024-11-01 21:00:15','','2024-11-06 22:09:04'),(201,'g','克','N',200,1000.0000,'Y','',NULL,NULL,0,0,'','2024-11-06 22:05:12','','2024-11-06 22:06:44'),(202,'m','米','Y',NULL,NULL,'Y','',NULL,NULL,0,0,'','2024-11-06 22:07:04','',NULL),(203,'cm','厘米','N',202,100.0000,'Y','',NULL,NULL,0,0,'','2024-11-06 22:07:27','',NULL),(204,'mm','毫米','N',202,1000.0000,'Y','',NULL,NULL,0,0,'','2024-11-06 22:07:49','',NULL),(205,'T','顿','Y',NULL,NULL,'Y','',NULL,NULL,0,0,'','2024-11-06 22:08:14','',NULL),(206,'PCS','个','Y',NULL,NULL,'Y','',NULL,NULL,0,0,'','2024-11-06 22:24:15','',NULL);
/*!40000 ALTER TABLE `md_unit_measure` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `md_vendor`
--

DROP TABLE IF EXISTS `md_vendor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `md_vendor` (
  `vendor_id` bigint NOT NULL AUTO_INCREMENT COMMENT '供应商ID',
  `vendor_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '供应商编码',
  `vendor_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '供应商名称',
  `vendor_nick` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '供应商简称',
  `vendor_en` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '供应商英文名称',
  `vendor_des` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '供应商简介',
  `vendor_logo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '供应商LOGO地址',
  `vendor_level` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '供应商等级',
  `vendor_score` int DEFAULT NULL COMMENT '供应商评分',
  `address` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '供应商地址',
  `website` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '供应商官网地址',
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '供应商邮箱地址',
  `tel` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '供应商电话',
  `contact1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '联系人1',
  `contact1_tel` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '联系人1-电话',
  `contact1_email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '联系人1-邮箱',
  `contact2` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '联系人2',
  `contact2_tel` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '联系人2-电话',
  `contact2_email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '联系人2-邮箱',
  `credit_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '统一社会信用代码',
  `enable_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'Y' COMMENT '是否启用',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`vendor_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=203 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='供应商表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `md_vendor`
--

LOCK TABLES `md_vendor` WRITE;
/*!40000 ALTER TABLE `md_vendor` DISABLE KEYS */;
INSERT INTO `md_vendor` VALUES (200,'V00059','比亚迪','BYD','BYD',NULL,NULL,'B',0,NULL,NULL,NULL,NULL,'15866667777',NULL,NULL,NULL,NULL,NULL,NULL,'Y','',NULL,NULL,0,0,'','2024-11-07 21:54:15','',NULL),(202,'V00070','test',NULL,NULL,NULL,NULL,'B',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'Y','',NULL,NULL,0,0,'','2025-11-29 17:12:49','',NULL);
/*!40000 ALTER TABLE `md_vendor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `md_workshop`
--

DROP TABLE IF EXISTS `md_workshop`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `md_workshop` (
  `workshop_id` bigint NOT NULL AUTO_INCREMENT COMMENT '车间ID',
  `workshop_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '车间编码',
  `workshop_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '车间名称',
  `area` double(12,2) DEFAULT NULL COMMENT '面积',
  `charge` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '负责人',
  `enable_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'Y' COMMENT '是否启用',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`workshop_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=203 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='车间表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `md_workshop`
--

LOCK TABLES `md_workshop` WRITE;
/*!40000 ALTER TABLE `md_workshop` DISABLE KEYS */;
INSERT INTO `md_workshop` VALUES (200,'WS081','五金车间',50.00,'李四','Y','',NULL,NULL,0,0,'','2024-11-07 21:55:02','',NULL),(202,'WS085','mjj',0.00,NULL,'Y','',NULL,NULL,0,0,'','2025-11-29 17:13:28','',NULL);
/*!40000 ALTER TABLE `md_workshop` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `md_workstation`
--

DROP TABLE IF EXISTS `md_workstation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `md_workstation` (
  `workstation_id` bigint NOT NULL AUTO_INCREMENT COMMENT '工作站ID',
  `workstation_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '工作站编码',
  `workstation_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '工作站名称',
  `workstation_address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '工作站地点',
  `workshop_id` bigint DEFAULT NULL COMMENT '所在车间ID',
  `workshop_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '所在车间编码',
  `workshop_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '所在车间名称',
  `process_id` bigint DEFAULT NULL COMMENT '工序ID',
  `process_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '工序编码',
  `process_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '工序名称',
  `warehouse_id` bigint NOT NULL COMMENT '线边库ID',
  `warehouse_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '线边库编码',
  `warehouse_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '线边库名称',
  `location_id` bigint NOT NULL COMMENT '库区ID',
  `location_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库区编码',
  `location_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库区名称',
  `area_id` bigint NOT NULL COMMENT '库位ID',
  `area_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库位编码',
  `area_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库位名称',
  `enable_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'Y' COMMENT '是否启用',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`workstation_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=203 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='工作站表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `md_workstation`
--

LOCK TABLES `md_workstation` WRITE;
/*!40000 ALTER TABLE `md_workstation` DISABLE KEYS */;
INSERT INTO `md_workstation` VALUES (200,'WS0120','测试工作站',NULL,202,'WS085','mjj',200,'PROCESS195','注塑',200,'XBK_VIRTUAL','线边库-虚拟',200,'XBKKQ_VIRTUAL','线边库库区-虚拟',200,'XBKKW_VIRTUAL','线边库库位-虚拟','Y','',NULL,NULL,0,0,'','2024-11-07 22:13:26','','2025-11-29 17:14:01'),(202,'WS0122','132123','123',200,'WS081','五金车间',201,NULL,NULL,200,'XBK_VIRTUAL','线边库-虚拟',200,'XBKKQ_VIRTUAL','线边库库区-虚拟',200,'XBKKW_VIRTUAL','线边库库位-虚拟','Y','',NULL,NULL,0,0,'','2025-11-29 17:13:57','',NULL);
/*!40000 ALTER TABLE `md_workstation` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `md_workstation_machine`
--

DROP TABLE IF EXISTS `md_workstation_machine`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `md_workstation_machine` (
  `record_id` bigint NOT NULL AUTO_INCREMENT COMMENT '记录ID',
  `workstation_id` bigint NOT NULL COMMENT '工作站ID',
  `machinery_id` bigint NOT NULL COMMENT '设备ID',
  `machinery_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '设备编码',
  `machinery_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '设备名称',
  `quantity` int DEFAULT '1' COMMENT '数量',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`record_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=200 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='设备资源表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `md_workstation_machine`
--

LOCK TABLES `md_workstation_machine` WRITE;
/*!40000 ALTER TABLE `md_workstation_machine` DISABLE KEYS */;
/*!40000 ALTER TABLE `md_workstation_machine` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `md_workstation_tool`
--

DROP TABLE IF EXISTS `md_workstation_tool`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `md_workstation_tool` (
  `record_id` bigint NOT NULL AUTO_INCREMENT COMMENT '记录ID',
  `workstation_id` bigint NOT NULL COMMENT '工作站ID',
  `tool_type_id` bigint NOT NULL COMMENT '工装夹具类型ID',
  `tool_type_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '类型编码',
  `tool_type_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '类型名称',
  `quantity` int NOT NULL DEFAULT '1' COMMENT '数量',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`record_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=200 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='工装夹具资源表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `md_workstation_tool`
--

LOCK TABLES `md_workstation_tool` WRITE;
/*!40000 ALTER TABLE `md_workstation_tool` DISABLE KEYS */;
/*!40000 ALTER TABLE `md_workstation_tool` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `md_workstation_worker`
--

DROP TABLE IF EXISTS `md_workstation_worker`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `md_workstation_worker` (
  `record_id` bigint NOT NULL AUTO_INCREMENT COMMENT '记录ID',
  `workstation_id` bigint NOT NULL COMMENT '工作站ID',
  `post_id` bigint NOT NULL COMMENT '岗位ID',
  `post_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '岗位编码',
  `post_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '岗位名称',
  `quantity` int NOT NULL DEFAULT '1' COMMENT '数量',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`record_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=200 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='人力资源表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `md_workstation_worker`
--

LOCK TABLES `md_workstation_worker` WRITE;
/*!40000 ALTER TABLE `md_workstation_worker` DISABLE KEYS */;
/*!40000 ALTER TABLE `md_workstation_worker` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pro_andon_record`
--

DROP TABLE IF EXISTS `pro_andon_record`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pro_andon_record` (
  `record_id` bigint NOT NULL AUTO_INCREMENT COMMENT '记录ID',
  `workstation_id` bigint NOT NULL COMMENT '工作站ID',
  `workstation_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '工作站编号',
  `workstation_name` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '工作站名称',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `user_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '用户名',
  `nick_name` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '名称',
  `workorder_id` bigint DEFAULT NULL COMMENT '生产工单ID',
  `workorder_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '生产工单编号',
  `workorder_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '生产工单名称',
  `process_id` bigint DEFAULT NULL COMMENT '工序ID',
  `process_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '工序编号',
  `process_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '工序名称',
  `andon_reason` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '呼叫原因',
  `andon_level` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT 'LEVEL3' COMMENT '级别',
  `operation_time` datetime DEFAULT NULL COMMENT '操作时间',
  `status` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT 'ACTIVE' COMMENT '激活中',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`record_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=200 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='安灯呼叫记录';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pro_andon_record`
--

LOCK TABLES `pro_andon_record` WRITE;
/*!40000 ALTER TABLE `pro_andon_record` DISABLE KEYS */;
/*!40000 ALTER TABLE `pro_andon_record` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pro_feedback`
--

DROP TABLE IF EXISTS `pro_feedback`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pro_feedback` (
  `record_id` bigint NOT NULL AUTO_INCREMENT COMMENT '记录ID',
  `feedback_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '报工类型',
  `feedback_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '报工单编号',
  `workstation_id` bigint NOT NULL COMMENT '工作站ID',
  `workstation_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '工作站编号',
  `workstation_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '工作站名称',
  `workorder_id` bigint NOT NULL COMMENT '生产工单ID',
  `workorder_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '生产工单编号',
  `workorder_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '生产工单名称',
  `route_id` bigint NOT NULL COMMENT '工艺流程ID',
  `route_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '工艺流程编号',
  `process_id` bigint NOT NULL COMMENT '工序ID',
  `process_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '工序编码',
  `process_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '工序名称',
  `task_id` bigint DEFAULT NULL COMMENT '生产任务ID',
  `task_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '生产任务编号',
  `item_id` bigint NOT NULL COMMENT '产品物料ID',
  `item_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '产品物料编码',
  `item_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '产品物料名称',
  `unit_of_measure` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '单位',
  `specification` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '规格型号',
  `quantity` double(14,2) DEFAULT NULL COMMENT '排产数量',
  `quantity_feedback` double(14,2) DEFAULT NULL COMMENT '本次报工数量',
  `quantity_qualified` double(14,2) DEFAULT NULL COMMENT '合格品数量',
  `quantity_unquanlified` double(14,2) DEFAULT NULL COMMENT '不良品数量',
  `quantity_uncheck` double(14,2) DEFAULT NULL COMMENT '待检测数量',
  `user_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '报工用户名',
  `nick_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '昵称',
  `feedback_channel` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '报工途径',
  `feedback_time` datetime DEFAULT NULL COMMENT '报工时间',
  `record_user` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '记录人',
  `record_nick` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '记录人名称',
  `status` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT 'PREPARE' COMMENT '状态',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`record_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=202 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='生产报工记录表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pro_feedback`
--

LOCK TABLES `pro_feedback` WRITE;
/*!40000 ALTER TABLE `pro_feedback` DISABLE KEYS */;
INSERT INTO `pro_feedback` VALUES (200,'STORAGE','54b12f21-9023-468a-a17e-e0254cd20f9f',200,'WS0120','测试工作站',201,'MO202411080001','工单2',200,'R1123',200,'PROCESS195','注塑',200,'TASK20240001',201,'IF2024110635','铁板','毫米','100',0.00,10.00,10.00,0.00,0.00,'xt','系统管理员',NULL,'2024-11-15 00:00:00',NULL,NULL,'CONFIRMED','',NULL,NULL,0,0,'admin','2024-11-15 16:15:35','admin','2025-11-30 23:01:08');
/*!40000 ALTER TABLE `pro_feedback` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pro_process`
--

DROP TABLE IF EXISTS `pro_process`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pro_process` (
  `process_id` bigint NOT NULL AUTO_INCREMENT COMMENT '工序ID',
  `process_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '工序编码',
  `process_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '工序名称',
  `attention` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '工艺要求',
  `enable_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'Y' COMMENT '是否启用',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`process_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=204 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='生产工序表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pro_process`
--

LOCK TABLES `pro_process` WRITE;
/*!40000 ALTER TABLE `pro_process` DISABLE KEYS */;
INSERT INTO `pro_process` VALUES (200,'PROCESS195','注塑',NULL,'Y','',NULL,NULL,0,0,'','2024-11-07 21:57:25','','2024-11-08 17:13:38'),(201,'PROCESS196','半成品',NULL,'Y','',NULL,NULL,0,0,'','2024-11-08 17:19:45','','2024-11-08 17:20:03'),(202,'PROCESS198','test','123','Y','',NULL,NULL,0,0,'admin','2025-11-30 13:35:50','admin','2025-11-30 13:44:07'),(203,'PROCESS199','test-1','test工序','Y','测试工序',NULL,NULL,0,0,'admin','2025-11-30 15:10:35','admin','2025-11-30 15:11:28');
/*!40000 ALTER TABLE `pro_process` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pro_process_content`
--

DROP TABLE IF EXISTS `pro_process_content`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pro_process_content` (
  `content_id` bigint NOT NULL AUTO_INCREMENT COMMENT '内容ID',
  `process_id` bigint NOT NULL COMMENT '工序ID',
  `order_num` int DEFAULT '0' COMMENT '顺序编号',
  `content_text` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '内容说明',
  `device` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '辅助设备',
  `material` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '辅助材料',
  `doc_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '材料URL',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`content_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=204 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='生产工序内容表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pro_process_content`
--

LOCK TABLES `pro_process_content` WRITE;
/*!40000 ALTER TABLE `pro_process_content` DISABLE KEYS */;
INSERT INTO `pro_process_content` VALUES (200,200,1,NULL,'设备1',NULL,'材料','',NULL,NULL,0,0,'','2024-11-08 17:13:30','',NULL),(201,201,1,NULL,'2','2','2','',NULL,NULL,0,0,'','2024-11-08 17:19:58','',NULL),(203,203,5,'这是一个测试步骤',NULL,NULL,NULL,'',NULL,NULL,0,0,'admin','2025-11-30 15:11:25','',NULL);
/*!40000 ALTER TABLE `pro_process_content` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pro_route`
--

DROP TABLE IF EXISTS `pro_route`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pro_route` (
  `route_id` bigint NOT NULL AUTO_INCREMENT COMMENT '工艺路线ID',
  `route_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '工艺路线编号',
  `route_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '工艺路线名称',
  `route_desc` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '工艺路线说明',
  `enable_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'Y' COMMENT '是否启用',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`route_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=203 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='工艺路线表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pro_route`
--

LOCK TABLES `pro_route` WRITE;
/*!40000 ALTER TABLE `pro_route` DISABLE KEYS */;
INSERT INTO `pro_route` VALUES (200,'R1123','工艺1','工艺','Y','',NULL,NULL,0,0,'','2024-11-08 17:14:11','','2024-11-08 17:21:15'),(201,'R1124','工艺2',NULL,'Y','',NULL,NULL,0,0,'','2024-11-08 17:21:08','','2024-11-08 17:21:39'),(202,'R1125','test-1','测试路线1','Y','测试路线1',NULL,NULL,0,0,'admin','2025-11-30 16:03:42','admin','2025-11-30 16:50:04');
/*!40000 ALTER TABLE `pro_route` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pro_route_process`
--

DROP TABLE IF EXISTS `pro_route_process`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pro_route_process` (
  `record_id` bigint NOT NULL AUTO_INCREMENT COMMENT '记录ID',
  `route_id` bigint NOT NULL COMMENT '工艺路线ID',
  `process_id` bigint NOT NULL COMMENT '工序ID',
  `process_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '工序编码',
  `process_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '工序名称',
  `order_num` int DEFAULT '1' COMMENT '序号',
  `next_process_id` bigint DEFAULT NULL COMMENT '下一工序ID',
  `next_process_code` varchar(64) DEFAULT NULL COMMENT '下一工序编码',
  `next_process_name` varchar(255) DEFAULT NULL COMMENT '下一工序名称',
  `link_type` varchar(64) DEFAULT NULL COMMENT '与下道工序关系',
  `default_pre_time` int DEFAULT '0' COMMENT '准备时间',
  `default_suf_time` int DEFAULT '0' COMMENT '等待时间',
  `color_code` char(7) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '#00AEF3' COMMENT '甘特图显示颜色',
  `key_flag` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT 'N' COMMENT '关键工序',
  `is_check` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT 'N' COMMENT '是否检验',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`record_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=205 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='工艺组成表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pro_route_process`
--

LOCK TABLES `pro_route_process` WRITE;
/*!40000 ALTER TABLE `pro_route_process` DISABLE KEYS */;
INSERT INTO `pro_route_process` VALUES (200,200,200,'PROCESS195','注塑',1,201,'PROCESS196','半成品','SS',1,1,'#00AEF3','Y','N','',NULL,NULL,0,0,'','2024-11-08 17:14:32','','2024-11-08 17:20:30'),(201,200,201,'PROCESS196','半成品',2,0,NULL,'无','FF',0,0,'#00AEF3','N','N','',NULL,NULL,0,0,'','2024-11-08 17:20:30','',NULL),(202,201,201,'PROCESS196','半成品',2,0,NULL,'无','SF',4,1,'#00AEF3','Y','N','',NULL,NULL,0,0,'','2024-11-08 17:21:36','admin','2025-11-30 15:57:30'),(203,202,203,'PROCESS199','test-1',1,203,'PROCESS199','test-1','SS',2,0,'#40FF50','N','N','',NULL,NULL,0,0,'admin','2025-11-30 16:24:15','admin','2025-11-30 16:28:53'),(204,202,202,'PROCESS198','test',2,NULL,NULL,NULL,NULL,0,0,'#4EC527','N','N','',NULL,NULL,0,0,'admin','2025-11-30 16:50:02','',NULL);
/*!40000 ALTER TABLE `pro_route_process` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pro_route_product`
--

DROP TABLE IF EXISTS `pro_route_product`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pro_route_product` (
  `record_id` bigint NOT NULL AUTO_INCREMENT COMMENT '记录ID',
  `route_id` bigint NOT NULL COMMENT '工艺路线ID',
  `item_id` bigint NOT NULL COMMENT '产品物料ID',
  `item_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '产品物料编码',
  `item_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '产品物料名称',
  `specification` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '规格型号',
  `unit_of_measure` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '单位',
  `quantity` int DEFAULT '1' COMMENT '生产数量',
  `production_time` double(12,2) DEFAULT '1.00' COMMENT '生产用时',
  `time_unit_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT 'MINUTE' COMMENT '时间单位',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`record_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=202 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='产品制程';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pro_route_product`
--

LOCK TABLES `pro_route_product` WRITE;
/*!40000 ALTER TABLE `pro_route_product` DISABLE KEYS */;
INSERT INTO `pro_route_product` VALUES (200,200,203,'IF2024110838','测试物料2','100','PCS',1,1.00,'MINUTE','',NULL,NULL,0,0,'','2024-11-08 17:14:43','',NULL),(201,200,201,'IF2024110635','铁板','100','mm',1,1.00,'MINUTE','',NULL,NULL,0,0,'','2024-11-08 17:17:49','',NULL);
/*!40000 ALTER TABLE `pro_route_product` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pro_route_product_bom`
--

DROP TABLE IF EXISTS `pro_route_product_bom`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pro_route_product_bom` (
  `record_id` bigint NOT NULL AUTO_INCREMENT COMMENT '记录ID',
  `route_id` bigint NOT NULL COMMENT '工艺路线ID',
  `process_id` bigint NOT NULL COMMENT '工序ID',
  `product_id` bigint NOT NULL COMMENT '产品BOM中的唯一ID',
  `item_id` bigint NOT NULL COMMENT '产品物料ID',
  `item_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '产品物料编码',
  `item_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '产品物料名称',
  `specification` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '规格型号',
  `unit_of_measure` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '单位',
  `quantity` double(12,2) DEFAULT '1.00' COMMENT '用料比例',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`record_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=200 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='产品制程物料BOM表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pro_route_product_bom`
--

LOCK TABLES `pro_route_product_bom` WRITE;
/*!40000 ALTER TABLE `pro_route_product_bom` DISABLE KEYS */;
/*!40000 ALTER TABLE `pro_route_product_bom` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pro_shutdown_record`
--

DROP TABLE IF EXISTS `pro_shutdown_record`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pro_shutdown_record` (
  `record_id` bigint NOT NULL AUTO_INCREMENT COMMENT '记录ID',
  `workstation_id` bigint NOT NULL COMMENT '工作站ID',
  `workstation_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '工作站编号',
  `workstation_name` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '工作站名称',
  `machinery_id` bigint DEFAULT NULL COMMENT '设备ID',
  `machinery_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '设备编号',
  `machinery_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '设备名称',
  `shutdown_reason` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '停机原因',
  `operation_time` datetime DEFAULT NULL COMMENT '操作时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`record_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=200 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='停机记录记录';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pro_shutdown_record`
--

LOCK TABLES `pro_shutdown_record` WRITE;
/*!40000 ALTER TABLE `pro_shutdown_record` DISABLE KEYS */;
/*!40000 ALTER TABLE `pro_shutdown_record` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pro_task`
--

DROP TABLE IF EXISTS `pro_task`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pro_task` (
  `task_id` bigint NOT NULL AUTO_INCREMENT COMMENT '任务ID',
  `task_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '任务编号',
  `task_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '任务名称',
  `workorder_id` bigint NOT NULL COMMENT '生产工单ID',
  `workorder_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '生产工单编号',
  `workorder_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '工单名称',
  `workstation_id` bigint NOT NULL COMMENT '工作站ID',
  `workstation_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '工作站编号',
  `workstation_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '工作站名称',
  `route_id` bigint NOT NULL COMMENT '工艺ID',
  `route_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '工艺编号',
  `process_id` bigint NOT NULL COMMENT '工序ID',
  `process_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '工序编码',
  `process_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '工序名称',
  `item_id` bigint NOT NULL COMMENT '产品物料ID',
  `item_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '产品物料编码',
  `item_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '产品物料名称',
  `specification` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '规格型号',
  `unit_of_measure` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '单位',
  `quantity` double(14,2) NOT NULL DEFAULT '1.00' COMMENT '排产数量',
  `quantity_produced` double(14,2) DEFAULT '0.00' COMMENT '已生产数量',
  `quantity_quanlify` double(14,2) DEFAULT '0.00' COMMENT '合格品数量',
  `quantity_unquanlify` double(14,2) DEFAULT '0.00' COMMENT '不良品数量',
  `quantity_changed` double(14,2) DEFAULT '0.00' COMMENT '调整数量',
  `client_id` bigint DEFAULT NULL COMMENT '客户ID',
  `client_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '客户编码',
  `client_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '客户名称',
  `client_nick` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '客户简称',
  `start_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '开始生产时间',
  `duration` int DEFAULT '1' COMMENT '生产时长',
  `end_time` datetime DEFAULT NULL COMMENT '完成生产时间',
  `color_code` char(7) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '#00AEF3' COMMENT '甘特图显示颜色',
  `request_date` datetime DEFAULT NULL COMMENT '需求日期',
  `status` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT 'NORMARL' COMMENT '生产状态',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`task_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=204 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='生产任务表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pro_task`
--

LOCK TABLES `pro_task` WRITE;
/*!40000 ALTER TABLE `pro_task` DISABLE KEYS */;
INSERT INTO `pro_task` VALUES (200,'TASK20240001','铁板【5】毫米',201,'MO202411080001','工单2',200,'WS0120','测试工作站',200,'R1123',200,'PROCESS195','注塑',201,'IF2024110635','铁板','100','毫米',5.00,10.00,10.00,0.00,0.00,NULL,NULL,NULL,NULL,'2025-11-30 17:22:01',4,'2025-12-01 01:22:01','#00AEF3',NULL,'NORMARL','',NULL,NULL,0,0,'','2024-11-15 15:10:41','','2024-11-15 16:17:26'),(202,'TASK20250009','注塑-任务',209,'MO202511300013','215',200,'WS0120','测试工作站',200,NULL,200,'PROCESS195','注塑',201,'IF2024110635','铁板',NULL,'mm',2.00,0.00,0.00,0.00,0.00,NULL,NULL,NULL,NULL,'2025-11-30 21:07:16',11,NULL,'#00AEF3',NULL,'NORMARL','',NULL,NULL,0,0,'admin','2025-11-30 21:07:16','',NULL),(203,'TASK20250010','注塑-任务',217,'MO202511300021','第3层',200,'WS0120','测试工作站',200,NULL,200,'PROCESS195','注塑',201,'IF2024110635','铁板',NULL,'mm',1.00,0.00,0.00,0.00,0.00,NULL,NULL,NULL,NULL,'2025-11-30 22:05:30',5,NULL,'#00AEF3',NULL,'NORMARL','',NULL,NULL,0,0,'admin','2025-11-30 22:05:31','',NULL);
/*!40000 ALTER TABLE `pro_task` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pro_task_issue`
--

DROP TABLE IF EXISTS `pro_task_issue`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pro_task_issue` (
  `record_id` bigint NOT NULL AUTO_INCREMENT COMMENT '记录ID',
  `task_id` bigint NOT NULL COMMENT '生产任务ID',
  `workorder_id` bigint DEFAULT NULL COMMENT '生产工单ID',
  `workstation_id` bigint DEFAULT NULL COMMENT '工作站ID',
  `source_doc_id` bigint NOT NULL COMMENT '单据ID',
  `source_doc_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '单据编号',
  `batch_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '投料批次',
  `source_line_id` bigint DEFAULT NULL COMMENT '行ID',
  `item_id` bigint DEFAULT NULL COMMENT '产品物料ID',
  `item_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '产品物料编码',
  `item_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '产品物料名称',
  `specification` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '规格型号',
  `unit_of_measure` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '单位',
  `quantity_issued` double(12,2) DEFAULT NULL COMMENT '总的投料数量',
  `quantity_available` double(12,2) DEFAULT NULL COMMENT '当前可用数量',
  `quantity_used` double(12,2) DEFAULT NULL COMMENT '当前使用数量',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`record_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=200 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='生产任务投料表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pro_task_issue`
--

LOCK TABLES `pro_task_issue` WRITE;
/*!40000 ALTER TABLE `pro_task_issue` DISABLE KEYS */;
/*!40000 ALTER TABLE `pro_task_issue` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pro_trans_consume`
--

DROP TABLE IF EXISTS `pro_trans_consume`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pro_trans_consume` (
  `record_id` bigint NOT NULL AUTO_INCREMENT COMMENT '记录ID',
  `trans_order_id` bigint DEFAULT NULL COMMENT '流转单ID',
  `trans_order_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '流转单编号',
  `task_id` bigint NOT NULL COMMENT '生产任务ID',
  `workstation_id` bigint NOT NULL COMMENT '工作站ID',
  `process_id` bigint DEFAULT NULL COMMENT '工序ID',
  `workorder_id` bigint DEFAULT NULL COMMENT '生产工单ID',
  `batch_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '批次号',
  `source_doc_id` bigint DEFAULT NULL COMMENT '被消耗单据ID',
  `source_doc_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '被消耗单据编号',
  `source_doc_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '被消耗单据类型',
  `source_line_id` bigint DEFAULT NULL COMMENT '被消耗单据行ID',
  `source_batch_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '被消耗物料批次号',
  `item_id` bigint DEFAULT NULL COMMENT '被消耗产品物料ID',
  `item_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '被消耗产品物料编码',
  `item_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '被消耗产品物料名称',
  `specification` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '规格型号',
  `unit_of_measure` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '单位',
  `quantity_consumed` double(12,2) DEFAULT NULL COMMENT '消耗数量',
  `consume_date` datetime DEFAULT NULL COMMENT '消耗时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`record_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=200 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='物料消耗记录表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pro_trans_consume`
--

LOCK TABLES `pro_trans_consume` WRITE;
/*!40000 ALTER TABLE `pro_trans_consume` DISABLE KEYS */;
/*!40000 ALTER TABLE `pro_trans_consume` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pro_trans_order`
--

DROP TABLE IF EXISTS `pro_trans_order`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pro_trans_order` (
  `trans_order_id` bigint NOT NULL AUTO_INCREMENT COMMENT '流转单ID',
  `trans_order_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '流转单编号',
  `task_id` bigint NOT NULL COMMENT '生产任务ID',
  `task_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '生产任务编号',
  `workstation_id` bigint NOT NULL COMMENT '工作站ID',
  `workstation_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '工作站编号',
  `workstation_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '工作站名称',
  `process_id` bigint DEFAULT NULL COMMENT '工序ID',
  `process_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '工序编号',
  `process_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '工序名称',
  `workorder_id` bigint DEFAULT NULL COMMENT '生产工单ID',
  `workorder_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '生产工单编号',
  `workorder_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '生产工单名称',
  `batch_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '批次号',
  `item_id` bigint DEFAULT NULL COMMENT '产品物料ID',
  `item_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '产品物料编码',
  `item_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '产品物料名称',
  `specification` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '规格型号',
  `unit_of_measure` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '单位',
  `barcode_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '赋码地址',
  `quantity_transfered` double(12,2) DEFAULT NULL COMMENT '流转数量',
  `produce_date` datetime DEFAULT NULL COMMENT '生产日期',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`trans_order_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=200 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='流转单表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pro_trans_order`
--

LOCK TABLES `pro_trans_order` WRITE;
/*!40000 ALTER TABLE `pro_trans_order` DISABLE KEYS */;
/*!40000 ALTER TABLE `pro_trans_order` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pro_user_workstation`
--

DROP TABLE IF EXISTS `pro_user_workstation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pro_user_workstation` (
  `record_id` bigint NOT NULL AUTO_INCREMENT COMMENT '记录ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `user_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '用户名',
  `nick_name` bigint DEFAULT NULL COMMENT '名称',
  `workstation_id` bigint NOT NULL COMMENT '工作站ID',
  `workstation_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '工作站编号',
  `workstation_name` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '工作站名称',
  `operation_time` datetime DEFAULT NULL COMMENT '操作时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`record_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=200 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='用户工作站绑定关系';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pro_user_workstation`
--

LOCK TABLES `pro_user_workstation` WRITE;
/*!40000 ALTER TABLE `pro_user_workstation` DISABLE KEYS */;
/*!40000 ALTER TABLE `pro_user_workstation` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pro_workorder`
--

DROP TABLE IF EXISTS `pro_workorder`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pro_workorder` (
  `workorder_id` bigint NOT NULL AUTO_INCREMENT COMMENT '工单ID',
  `workorder_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '工单编码',
  `workorder_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '工单名称',
  `workorder_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT 'SELF' COMMENT '工单类型',
  `order_source` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '来源类型',
  `source_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '来源单据',
  `product_id` bigint NOT NULL COMMENT '产品ID',
  `product_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '产品编号',
  `product_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '产品名称',
  `product_spc` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '规格型号',
  `unit_of_measure` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '单位',
  `quantity` double(14,2) NOT NULL DEFAULT '0.00' COMMENT '生产数量',
  `quantity_produced` double(14,2) DEFAULT '0.00' COMMENT '已生产数量',
  `quantity_changed` double(14,2) DEFAULT '0.00' COMMENT '调整数量',
  `quantity_scheduled` double(14,2) DEFAULT '0.00' COMMENT '已排产数量',
  `client_id` bigint DEFAULT NULL COMMENT '客户ID',
  `client_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '客户编码',
  `client_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '客户名称',
  `vendor_id` bigint DEFAULT NULL COMMENT '供应商ID',
  `vendor_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '供应商编号',
  `vendor_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '供应商名称',
  `batch_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '批次号',
  `request_date` datetime NOT NULL COMMENT '需求日期',
  `parent_id` bigint NOT NULL DEFAULT '0' COMMENT '父工单',
  `ancestors` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '所有父节点ID',
  `finish_date` datetime DEFAULT NULL COMMENT '完成时间',
  `status` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT 'PREPARE' COMMENT '单据状态',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`workorder_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=219 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='生产工单表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pro_workorder`
--

LOCK TABLES `pro_workorder` WRITE;
/*!40000 ALTER TABLE `pro_workorder` DISABLE KEYS */;
INSERT INTO `pro_workorder` VALUES (200,'MO202411070001','生产PVC','SELF','ORDER','1001',200,'1001','测试物料',NULL,'千克',1.00,0.00,0.00,0.00,NULL,NULL,NULL,NULL,NULL,NULL,'1','2024-11-08 00:00:00',0,'0',NULL,'FINISHED','',NULL,NULL,0,0,'','2024-11-07 22:42:53','','2025-11-30 11:44:22'),(201,'MO202411080001','工单2','SELF','ORDER','1001',201,'IF2024110635','铁板','100','毫米',1.00,10.00,0.00,0.00,NULL,NULL,NULL,NULL,NULL,NULL,'2','2024-11-22 00:00:00',200,'0,0',NULL,'FINISHED','',NULL,NULL,0,0,'','2024-11-08 17:19:03','','2025-11-30 11:30:25'),(203,'MO202511300005','21312','SELF','客户订单',NULL,202,'IF2024110625','螺丝刀刀柄','10','PCS',1.00,0.00,0.00,0.00,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2025-11-04 00:00:00',0,'0',NULL,'CONFIRMED','',NULL,NULL,0,0,'admin','2025-11-30 11:44:14','','2025-11-30 11:52:39'),(204,'MO202511300008','23123','SELF','客户订单',NULL,202,'IF2024110625','螺丝刀刀柄','10','PCS',1.00,0.00,0.00,0.00,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2025-11-28 00:00:00',0,'0',NULL,'CONFIRMED','',NULL,NULL,0,0,'admin','2025-11-30 11:54:06','','2025-11-30 11:59:38'),(205,'MO202511300009','test工单','SELF','客户订单','1',200,'1001','测试物料','200','PCS',1.00,0.00,0.00,0.00,200,'C00200','张三',NULL,NULL,NULL,'1','2025-12-04 00:00:00',0,'0',NULL,'CONFIRMED','',NULL,NULL,0,0,'admin','2025-11-30 15:13:32','','2025-11-30 15:13:44'),(209,'MO202511300013','215','SELF','客户订单',NULL,201,'IF2024110635','铁板','100','mm',1.00,0.00,0.00,0.00,200,'C00200','张三',NULL,NULL,NULL,NULL,'2025-11-05 00:00:00',0,'0',NULL,'CONFIRMED','',NULL,NULL,0,0,'admin','2025-11-30 19:05:13','','2025-11-30 20:29:56'),(210,'MO202511300014','第2层','SELF','客户订单',NULL,201,'IF2024110635','铁板','100','mm',1.00,0.00,0.00,0.00,200,'C00200','张三',NULL,NULL,NULL,NULL,'2025-11-04 00:00:00',209,'0',NULL,'CONFIRMED','',NULL,NULL,0,0,'admin','2025-11-30 19:06:27','','2025-11-30 20:29:58'),(214,'MO202511300018','841','SELF','客户订单',NULL,201,'IF2024110635','铁板','100','mm',1.00,0.00,0.00,0.00,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2025-11-05 00:00:00',0,'0',NULL,'PREPARE','',NULL,NULL,0,0,'admin','2025-11-30 19:12:19','',NULL),(215,'MO202511300019','481','SELF','客户订单',NULL,201,'IF2024110635','铁板','100','mm',1.00,0.00,0.00,0.00,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2025-11-14 00:00:00',0,'0',NULL,'PREPARE','',NULL,NULL,0,0,'admin','2025-11-30 19:12:31','',NULL),(216,'MO202511300020','741','SELF','客户订单',NULL,201,'IF2024110635','铁板','100','mm',1.00,0.00,0.00,0.00,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2025-11-04 00:00:00',0,'0',NULL,'PREPARE','',NULL,NULL,0,0,'admin','2025-11-30 19:12:43','',NULL),(217,'MO202511300021','第3层','SELF','客户订单',NULL,201,'IF2024110635','铁板','100','mm',1.00,0.00,0.00,0.00,200,'C00200','张三',NULL,NULL,NULL,NULL,'2025-11-13 00:00:00',210,'0',NULL,'CONFIRMED','',NULL,NULL,0,0,'admin','2025-11-30 19:13:36','','2025-11-30 20:30:00');
/*!40000 ALTER TABLE `pro_workorder` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pro_workorder_bom`
--

DROP TABLE IF EXISTS `pro_workorder_bom`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pro_workorder_bom` (
  `line_id` bigint NOT NULL AUTO_INCREMENT COMMENT '行ID',
  `workorder_id` bigint NOT NULL COMMENT '生产工单ID',
  `item_id` bigint NOT NULL COMMENT 'BOM物料ID',
  `item_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'BOM物料编号',
  `item_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'BOM物料名称',
  `item_spc` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '规格型号',
  `unit_of_measure` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '单位',
  `item_or_product` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '物料产品标识',
  `quantity` double(14,2) NOT NULL DEFAULT '0.00' COMMENT '预计使用量',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`line_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=202 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='生产工单BOM组成表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pro_workorder_bom`
--

LOCK TABLES `pro_workorder_bom` WRITE;
/*!40000 ALTER TABLE `pro_workorder_bom` DISABLE KEYS */;
INSERT INTO `pro_workorder_bom` VALUES (200,201,201,'IF2024110635','铁板','100','mm','ITEM',1.00,'',NULL,NULL,0,0,'','2024-11-08 17:19:03','',NULL),(201,202,200,'1001','测试物料',NULL,'PCS','ITEM',1.00,'',NULL,NULL,0,0,'','2024-11-15 14:59:31','',NULL);
/*!40000 ALTER TABLE `pro_workorder_bom` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pro_workrecord`
--

DROP TABLE IF EXISTS `pro_workrecord`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pro_workrecord` (
  `record_id` bigint NOT NULL AUTO_INCREMENT COMMENT '记录ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `user_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '用户名',
  `nick_name` bigint DEFAULT NULL COMMENT '名称',
  `workstation_id` bigint NOT NULL COMMENT '工作站ID',
  `workstation_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '工作站编号',
  `workstation_name` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '工作站名称',
  `operation_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '操作类型',
  `operation_time` datetime DEFAULT NULL COMMENT '操作时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`record_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=200 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='上下工记录表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pro_workrecord`
--

LOCK TABLES `pro_workrecord` WRITE;
/*!40000 ALTER TABLE `pro_workrecord` DISABLE KEYS */;
/*!40000 ALTER TABLE `pro_workrecord` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `qc_defect`
--

DROP TABLE IF EXISTS `qc_defect`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `qc_defect` (
  `defect_id` bigint NOT NULL AUTO_INCREMENT COMMENT '缺陷ID',
  `defect_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '缺陷编码',
  `defect_name` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '缺陷描述',
  `index_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '检测项类型',
  `defect_level` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '缺陷等级',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`defect_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=206 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='常见缺陷表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `qc_defect`
--

LOCK TABLES `qc_defect` WRITE;
/*!40000 ALTER TABLE `qc_defect` DISABLE KEYS */;
INSERT INTO `qc_defect` VALUES (205,'QD20251201002','test-1','尺寸','致命缺陷','',NULL,NULL,0,0,'admin','2025-12-01 00:09:51','',NULL);
/*!40000 ALTER TABLE `qc_defect` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `qc_defect_record`
--

DROP TABLE IF EXISTS `qc_defect_record`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `qc_defect_record` (
  `record_id` bigint NOT NULL AUTO_INCREMENT COMMENT '缺陷ID',
  `qc_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '检验单类型',
  `qc_id` bigint NOT NULL COMMENT '检验单ID',
  `line_id` bigint NOT NULL COMMENT '检验单行ID',
  `defect_name` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '缺陷描述',
  `defect_level` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '缺陷等级',
  `defect_quantity` int DEFAULT '1' COMMENT '缺陷数量',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`record_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=200 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='检验单缺陷记录表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `qc_defect_record`
--

LOCK TABLES `qc_defect_record` WRITE;
/*!40000 ALTER TABLE `qc_defect_record` DISABLE KEYS */;
/*!40000 ALTER TABLE `qc_defect_record` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `qc_index`
--

DROP TABLE IF EXISTS `qc_index`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `qc_index` (
  `index_id` bigint NOT NULL AUTO_INCREMENT COMMENT '检测项ID',
  `index_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '检测项编码',
  `index_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '检测项名称',
  `index_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '检测项类型',
  `qc_tool` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '检测工具',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`index_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=203 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='检测项表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `qc_index`
--

LOCK TABLES `qc_index` WRITE;
/*!40000 ALTER TABLE `qc_index` DISABLE KEYS */;
INSERT INTO `qc_index` VALUES (200,'I0036','弹性怎样','PERFORMANCE','测试','',NULL,NULL,0,0,'','2024-11-15 16:22:44','admin','2025-12-01 08:23:37'),(201,'I0039','test','尺寸','测试','测试',NULL,NULL,0,0,'admin','2025-12-01 08:23:59','admin','2025-12-01 08:24:15');
/*!40000 ALTER TABLE `qc_index` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `qc_ipqc`
--

DROP TABLE IF EXISTS `qc_ipqc`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `qc_ipqc` (
  `ipqc_id` bigint NOT NULL AUTO_INCREMENT COMMENT '检验单ID',
  `ipqc_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '检验单编号',
  `ipqc_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '检验单名称',
  `ipqc_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '检验类型',
  `template_id` bigint NOT NULL COMMENT '检验模板ID',
  `source_doc_id` bigint DEFAULT NULL COMMENT '来源单据ID',
  `source_doc_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '来源单据类型',
  `source_doc_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '来源单据编号',
  `source_line_id` bigint DEFAULT NULL COMMENT '来源单据行ID',
  `workorder_id` bigint NOT NULL COMMENT '工单ID',
  `workorder_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '工单编码',
  `workorder_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '工单名称',
  `task_id` bigint DEFAULT NULL COMMENT '任务ID',
  `task_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '任务编号',
  `task_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '任务名称',
  `workstation_id` bigint NOT NULL COMMENT '工作站ID',
  `workstation_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '工作站编号',
  `workstation_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '工作站名称',
  `process_id` bigint DEFAULT NULL COMMENT '工序ID',
  `process_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '工序编码',
  `process_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '工序名称',
  `item_id` bigint NOT NULL COMMENT '产品物料ID',
  `item_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '产品物料编码',
  `item_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '产品物料名称',
  `specification` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '规格型号',
  `unit_of_measure` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '单位',
  `quantity_check` double(12,4) DEFAULT '1.0000' COMMENT '检测数量',
  `quantity_unqualified` double(12,4) DEFAULT '0.0000' COMMENT '不合格数',
  `quantity_qualified` double(12,4) DEFAULT NULL COMMENT '合格品数量',
  `cr_rate` double(12,2) DEFAULT '0.00' COMMENT '致命缺陷率',
  `maj_rate` double(12,2) DEFAULT '0.00' COMMENT '严重缺陷率',
  `min_rate` double(12,2) DEFAULT '0.00' COMMENT '轻微缺陷率',
  `cr_quantity` double(12,4) DEFAULT '0.0000' COMMENT '致命缺陷数量',
  `maj_quantity` double(12,4) DEFAULT '0.0000' COMMENT '严重缺陷数量',
  `min_quantity` double(12,4) DEFAULT '0.0000' COMMENT '轻微缺陷数量',
  `check_result` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '检测结果',
  `inspect_date` datetime DEFAULT NULL COMMENT '检测日期',
  `inspector` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '检测人员',
  `status` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '单据状态',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`ipqc_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=202 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='过程检验单表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `qc_ipqc`
--

LOCK TABLES `qc_ipqc` WRITE;
/*!40000 ALTER TABLE `qc_ipqc` DISABLE KEYS */;
INSERT INTO `qc_ipqc` VALUES (200,'IPQC202411150001','过程检验','PATROL',200,NULL,NULL,NULL,NULL,202,'MO202411150001','测试工单',NULL,NULL,NULL,200,'WS0120','测试工作站',NULL,NULL,NULL,200,'1001','测试物料','200','个',10.0000,1.0000,9.0000,0.00,0.00,0.00,0.0000,0.0000,0.0000,'REJECT','2024-11-15 00:00:00',NULL,'CONFIRMED','',NULL,NULL,0,0,'','2024-11-15 16:31:46','','2025-11-29 15:15:03'),(201,'IPQC202511290005',NULL,'FINAL',200,NULL,NULL,NULL,NULL,202,'MO202411150001','测试工单',NULL,NULL,NULL,200,'WS0120','测试工作站',NULL,NULL,NULL,200,'1001','测试物料','200','个',123.0000,0.0000,NULL,0.00,0.00,0.00,0.0000,0.0000,0.0000,'ACCEPT','2025-11-29 00:00:00',NULL,'CONFIRMED','',NULL,NULL,0,0,'','2025-11-29 17:30:40','','2025-11-29 17:30:51');
/*!40000 ALTER TABLE `qc_ipqc` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `qc_ipqc_line`
--

DROP TABLE IF EXISTS `qc_ipqc_line`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `qc_ipqc_line` (
  `line_id` bigint NOT NULL AUTO_INCREMENT COMMENT '记录ID',
  `ipqc_id` bigint NOT NULL COMMENT '检验单ID',
  `index_id` bigint NOT NULL COMMENT '检测项ID',
  `index_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '检测项编码',
  `index_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '检测项名称',
  `index_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '检测项类型',
  `qc_tool` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '检测工具',
  `check_method` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '检测要求',
  `stander_val` double(12,4) DEFAULT NULL COMMENT '标准值',
  `unit_of_measure` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '单位',
  `threshold_max` double(12,4) DEFAULT NULL COMMENT '误差上限',
  `threshold_min` double(12,4) DEFAULT NULL COMMENT '误差下限',
  `cr_quantity` double(12,4) DEFAULT '0.0000' COMMENT '致命缺陷数量',
  `maj_quantity` double(12,4) DEFAULT '0.0000' COMMENT '严重缺陷数量',
  `min_quantity` double(12,4) DEFAULT '0.0000' COMMENT '轻微缺陷数量',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`line_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=202 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='过程检验单行表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `qc_ipqc_line`
--

LOCK TABLES `qc_ipqc_line` WRITE;
/*!40000 ALTER TABLE `qc_ipqc_line` DISABLE KEYS */;
INSERT INTO `qc_ipqc_line` VALUES (200,200,200,'I0035','弹性怎样','PERFORMANCE','测试',NULL,NULL,NULL,1.0000,-1.0000,0.0000,0.0000,0.0000,'',NULL,NULL,0,0,'','2024-11-15 16:31:46','',NULL),(201,201,200,'I0035','弹性怎样','PERFORMANCE','测试',NULL,NULL,NULL,1.0000,-1.0000,0.0000,0.0000,0.0000,'',NULL,NULL,0,0,'','2025-11-29 17:30:40','',NULL);
/*!40000 ALTER TABLE `qc_ipqc_line` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `qc_iqc`
--

DROP TABLE IF EXISTS `qc_iqc`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `qc_iqc` (
  `iqc_id` bigint NOT NULL AUTO_INCREMENT COMMENT '来料检验单ID',
  `iqc_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '来料检验单编号',
  `iqc_name` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '来料检验单名称',
  `template_id` bigint NOT NULL COMMENT '检验模板ID',
  `source_doc_id` bigint DEFAULT NULL COMMENT '来源单据ID',
  `source_doc_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '来源单据类型',
  `source_doc_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '来源单据编号',
  `source_line_id` bigint DEFAULT NULL COMMENT '来源单据行ID',
  `vendor_id` bigint NOT NULL COMMENT '供应商ID',
  `vendor_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '供应商编码',
  `vendor_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '供应商名称',
  `vendor_nick` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '供应商简称',
  `vendor_batch` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '供应商批次号',
  `item_id` bigint NOT NULL COMMENT '产品物料ID',
  `item_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '产品物料编码',
  `item_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '产品物料名称',
  `specification` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '规格型号',
  `unit_of_measure` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '单位',
  `quantity_min_check` int DEFAULT '1' COMMENT '最低检测数',
  `quantity_max_unqualified` int DEFAULT '0' COMMENT '最大不合格数',
  `quantity_recived` double(12,2) NOT NULL COMMENT '本次接收数量',
  `quantity_check` int NOT NULL COMMENT '本次检测数量',
  `quantity_unqualified` int DEFAULT '0' COMMENT '不合格数',
  `cr_rate` double(12,2) DEFAULT '0.00' COMMENT '致命缺陷率',
  `maj_rate` double(12,2) DEFAULT '0.00' COMMENT '严重缺陷率',
  `min_rate` double(12,2) DEFAULT '0.00' COMMENT '轻微缺陷率',
  `cr_quantity` int DEFAULT '0' COMMENT '致命缺陷数量',
  `maj_quantity` int DEFAULT '0' COMMENT '严重缺陷数量',
  `min_quantity` int DEFAULT '0' COMMENT '轻微缺陷数量',
  `check_result` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '检测结果',
  `recive_date` datetime DEFAULT NULL COMMENT '来料日期',
  `inspect_date` datetime DEFAULT NULL COMMENT '检测日期',
  `inspector` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '检测人员',
  `status` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '单据状态',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`iqc_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=202 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='来料检验单表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `qc_iqc`
--

LOCK TABLES `qc_iqc` WRITE;
/*!40000 ALTER TABLE `qc_iqc` DISABLE KEYS */;
INSERT INTO `qc_iqc` VALUES (200,'IQC20241115002','测试检验单',200,NULL,NULL,NULL,NULL,200,'V00059','比亚迪','BYD',NULL,200,'1001','测试物料','200','PCS',1,0,6.00,2,0,0.00,0.00,0.00,0,0,0,'ACCEPT','2024-11-12 00:00:00','2024-11-15 00:00:00','admin','PREPARE','',NULL,NULL,0,0,'','2024-11-15 16:28:38','','2024-11-15 16:28:49'),(201,'IQC20251129001','123123',200,NULL,NULL,NULL,NULL,200,'V00059','比亚迪','BYD',NULL,200,'1001','测试物料','200','PCS',1,0,1.00,123123,0,0.00,0.00,0.00,0,0,0,'REJECT','2025-11-26 00:00:00','2025-11-29 00:00:00','admin','CONFIRMED','',NULL,NULL,0,0,'','2025-11-29 15:12:51','','2025-11-29 15:13:00');
/*!40000 ALTER TABLE `qc_iqc` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `qc_iqc_line`
--

DROP TABLE IF EXISTS `qc_iqc_line`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `qc_iqc_line` (
  `line_id` bigint NOT NULL AUTO_INCREMENT COMMENT '记录ID',
  `iqc_id` bigint NOT NULL COMMENT '检验单ID',
  `index_id` bigint NOT NULL COMMENT '检测项ID',
  `index_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '检测项编码',
  `index_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '检测项名称',
  `index_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '检测项类型',
  `qc_tool` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '检测工具',
  `check_method` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '检测要求',
  `stander_val` double(12,4) DEFAULT NULL COMMENT '标准值',
  `unit_of_measure` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '单位',
  `threshold_max` double(12,4) DEFAULT NULL COMMENT '误差上限',
  `threshold_min` double(12,4) DEFAULT NULL COMMENT '误差下限',
  `cr_quantity` int DEFAULT '0' COMMENT '致命缺陷数量',
  `maj_quantity` int DEFAULT '0' COMMENT '严重缺陷数量',
  `min_quantity` int DEFAULT '0' COMMENT '轻微缺陷数量',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`line_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=202 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='来料检验单行表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `qc_iqc_line`
--

LOCK TABLES `qc_iqc_line` WRITE;
/*!40000 ALTER TABLE `qc_iqc_line` DISABLE KEYS */;
INSERT INTO `qc_iqc_line` VALUES (200,200,200,'I0035','弹性怎样','PERFORMANCE','测试',NULL,NULL,NULL,1.0000,-1.0000,0,0,0,'',NULL,NULL,0,0,'','2024-11-15 16:28:38','',NULL),(201,201,200,'I0035','弹性怎样','PERFORMANCE','测试',NULL,NULL,NULL,1.0000,-1.0000,0,0,0,'',NULL,NULL,0,0,'','2025-11-29 15:12:51','',NULL);
/*!40000 ALTER TABLE `qc_iqc_line` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `qc_oqc`
--

DROP TABLE IF EXISTS `qc_oqc`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `qc_oqc` (
  `oqc_id` bigint NOT NULL AUTO_INCREMENT COMMENT '出货检验单ID',
  `oqc_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '出货检验单编号',
  `oqc_name` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '出货检验单名称',
  `template_id` bigint NOT NULL COMMENT '检验模板ID',
  `source_doc_id` bigint DEFAULT NULL COMMENT '来源单据ID',
  `source_doc_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '来源单据类型',
  `source_doc_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '来源单据编号',
  `source_line_id` bigint DEFAULT NULL COMMENT '来源单据行ID',
  `client_id` bigint NOT NULL COMMENT '客户ID',
  `client_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '客户编码',
  `client_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '客户名称',
  `batch_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '批次号',
  `item_id` bigint NOT NULL COMMENT '产品物料ID',
  `item_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '产品物料编码',
  `item_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '产品物料名称',
  `specification` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '规格型号',
  `unit_of_measure` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '单位',
  `quantity_min_check` double(12,4) DEFAULT '1.0000' COMMENT '最低检测数',
  `quantity_max_unqualified` double(12,4) DEFAULT '0.0000' COMMENT '最大不合格数',
  `quantity_out` double(12,4) NOT NULL COMMENT '发货数量',
  `quantity_check` double(12,4) NOT NULL COMMENT '本次检测数量',
  `quantity_unqualified` double(12,4) DEFAULT '0.0000' COMMENT '不合格数',
  `quantity_quanlified` double(12,4) DEFAULT '0.0000' COMMENT '合格数量',
  `cr_rate` double(12,4) DEFAULT '0.0000' COMMENT '致命缺陷率',
  `maj_rate` double(12,4) DEFAULT '0.0000' COMMENT '严重缺陷率',
  `min_rate` double(12,4) DEFAULT '0.0000' COMMENT '轻微缺陷率',
  `cr_quantity` double(12,4) DEFAULT '0.0000' COMMENT '致命缺陷数量',
  `maj_quantity` double(12,4) DEFAULT '0.0000' COMMENT '严重缺陷数量',
  `min_quantity` double(12,4) DEFAULT '0.0000' COMMENT '轻微缺陷数量',
  `check_result` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '检测结果',
  `out_date` datetime DEFAULT NULL COMMENT '出货日期',
  `inspect_date` datetime DEFAULT NULL COMMENT '检测日期',
  `inspector` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '检测人员',
  `status` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '单据状态',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`oqc_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=202 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='出货检验单表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `qc_oqc`
--

LOCK TABLES `qc_oqc` WRITE;
/*!40000 ALTER TABLE `qc_oqc` DISABLE KEYS */;
INSERT INTO `qc_oqc` VALUES (200,'OQC20241115001','出货1',200,NULL,NULL,NULL,NULL,200,'C00200','张三',NULL,200,'1001','测试物料','200','PCS',1.0000,0.0000,10.0000,2.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,'ACCEPT','2024-11-15 00:00:00','2024-11-15 00:00:00','admin','PREPARE','',NULL,NULL,0,0,'','2024-11-15 16:33:44','',NULL),(201,'OQC20251129001',NULL,200,NULL,NULL,NULL,NULL,200,'C00200','张三',NULL,200,'1001','测试物料','200','PCS',1.0000,0.0000,3.0000,1.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,NULL,'2025-11-09 00:00:00','2025-11-24 00:00:00','admin','PREPARE','',NULL,NULL,0,0,'','2025-11-29 15:15:25','',NULL);
/*!40000 ALTER TABLE `qc_oqc` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `qc_oqc_line`
--

DROP TABLE IF EXISTS `qc_oqc_line`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `qc_oqc_line` (
  `line_id` bigint NOT NULL AUTO_INCREMENT COMMENT '记录ID',
  `oqc_id` bigint NOT NULL COMMENT '检验单ID',
  `index_id` bigint NOT NULL COMMENT '检测项ID',
  `index_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '检测项编码',
  `index_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '检测项名称',
  `index_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '检测项类型',
  `qc_tool` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '检测工具',
  `check_method` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '检测要求',
  `stander_val` double(12,4) DEFAULT NULL COMMENT '标准值',
  `unit_of_measure` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '单位',
  `threshold_max` double(12,4) DEFAULT NULL COMMENT '误差上限',
  `threshold_min` double(12,4) DEFAULT NULL COMMENT '误差下限',
  `cr_quantity` double(12,4) DEFAULT '0.0000' COMMENT '致命缺陷数量',
  `maj_quantity` double(12,4) DEFAULT '0.0000' COMMENT '严重缺陷数量',
  `min_quantity` double(12,4) DEFAULT '0.0000' COMMENT '轻微缺陷数量',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`line_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=202 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='出货检验单行表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `qc_oqc_line`
--

LOCK TABLES `qc_oqc_line` WRITE;
/*!40000 ALTER TABLE `qc_oqc_line` DISABLE KEYS */;
INSERT INTO `qc_oqc_line` VALUES (200,200,200,'I0035','弹性怎样','PERFORMANCE','测试',NULL,NULL,NULL,1.0000,-1.0000,0.0000,0.0000,0.0000,'',NULL,NULL,0,0,'','2024-11-15 16:33:44','',NULL),(201,201,200,'I0035','弹性怎样','PERFORMANCE','测试',NULL,NULL,NULL,1.0000,-1.0000,0.0000,0.0000,0.0000,'',NULL,NULL,0,0,'','2025-11-29 15:15:25','',NULL);
/*!40000 ALTER TABLE `qc_oqc_line` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `qc_template`
--

DROP TABLE IF EXISTS `qc_template`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `qc_template` (
  `template_id` bigint NOT NULL AUTO_INCREMENT COMMENT '检测模板ID',
  `template_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '检测模板编号',
  `template_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '检测模板名称',
  `qc_types` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '检测种类',
  `enable_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT 'Y' COMMENT '是否启用',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`template_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=202 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='检测模板表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `qc_template`
--

LOCK TABLES `qc_template` WRITE;
/*!40000 ALTER TABLE `qc_template` DISABLE KEYS */;
INSERT INTO `qc_template` VALUES (200,'QCT2024001','模板1','FIRST,FINAL,PATROL,FQC,OQC','Y','',NULL,NULL,0,0,'','2024-11-15 16:23:45','admin','2025-12-01 14:58:41'),(201,'QCT2025008','213','','Y','',NULL,NULL,0,0,'admin','2025-12-01 15:20:50','admin','2025-12-01 15:21:06');
/*!40000 ALTER TABLE `qc_template` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `qc_template_index`
--

DROP TABLE IF EXISTS `qc_template_index`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `qc_template_index` (
  `record_id` bigint NOT NULL AUTO_INCREMENT COMMENT '记录ID',
  `template_id` bigint NOT NULL COMMENT '检测模板ID',
  `index_id` bigint NOT NULL COMMENT '检测项ID',
  `index_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '检测项编码',
  `index_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '检测项名称',
  `index_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '检测项类型',
  `qc_tool` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '检测工具',
  `check_method` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '检测要求',
  `stander_val` double(12,4) DEFAULT NULL COMMENT '标准值',
  `unit_of_measure` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '单位',
  `threshold_max` double(12,4) DEFAULT NULL COMMENT '误差上限',
  `threshold_min` double(12,4) DEFAULT NULL COMMENT '误差下限',
  `doc_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '说明图',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`record_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=203 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='检测模板-检测项表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `qc_template_index`
--

LOCK TABLES `qc_template_index` WRITE;
/*!40000 ALTER TABLE `qc_template_index` DISABLE KEYS */;
INSERT INTO `qc_template_index` VALUES (201,200,201,'I0039','test','尺寸',NULL,NULL,NULL,'cm',NULL,NULL,NULL,'',NULL,NULL,0,0,'',NULL,'',NULL),(202,201,200,'I0036','弹性怎样','PERFORMANCE','测试',NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,0,0,'',NULL,'',NULL);
/*!40000 ALTER TABLE `qc_template_index` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `qc_template_product`
--

DROP TABLE IF EXISTS `qc_template_product`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `qc_template_product` (
  `record_id` bigint NOT NULL AUTO_INCREMENT COMMENT '记录ID',
  `template_id` bigint NOT NULL COMMENT '检测模板ID',
  `item_id` bigint NOT NULL COMMENT '产品物料ID',
  `item_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '产品物料编码',
  `item_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '产品物料名称',
  `specification` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '规格型号',
  `unit_of_measure` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '单位',
  `quantity_check` int DEFAULT '1' COMMENT '最低检测数',
  `quantity_unqualified` int DEFAULT '0' COMMENT '最大不合格数',
  `cr_rate` double(12,2) DEFAULT '0.00' COMMENT '最大致命缺陷率',
  `maj_rate` double(12,2) DEFAULT '0.00' COMMENT '最大严重缺陷率',
  `min_rate` double(12,2) DEFAULT '100.00' COMMENT '最大轻微缺陷率',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`record_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=205 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='检测模板-产品表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `qc_template_product`
--

LOCK TABLES `qc_template_product` WRITE;
/*!40000 ALTER TABLE `qc_template_product` DISABLE KEYS */;
INSERT INTO `qc_template_product` VALUES (202,200,200,'1001','测试物料','200','PCS',6,1,2.00,2.00,100.00,'',NULL,NULL,0,0,'','2024-11-15 16:27:55','',NULL),(203,200,201,'IF2024110635','铁板','100','mm',1,0,0.00,0.00,0.00,'',NULL,NULL,0,0,'',NULL,'',NULL),(204,201,201,'IF2024110635','铁板','100','mm',1,0,0.00,0.00,0.00,'',NULL,NULL,0,0,'',NULL,'',NULL);
/*!40000 ALTER TABLE `qc_template_product` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `qrtz_blob_triggers`
--

DROP TABLE IF EXISTS `qrtz_blob_triggers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `qrtz_blob_triggers` (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `blob_data` blob COMMENT '存放持久化Trigger对象',
  PRIMARY KEY (`sched_name`,`trigger_name`,`trigger_group`) USING BTREE,
  CONSTRAINT `qrtz_blob_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `qrtz_triggers` (`sched_name`, `trigger_name`, `trigger_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='Blob类型的触发器表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `qrtz_blob_triggers`
--

LOCK TABLES `qrtz_blob_triggers` WRITE;
/*!40000 ALTER TABLE `qrtz_blob_triggers` DISABLE KEYS */;
/*!40000 ALTER TABLE `qrtz_blob_triggers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `qrtz_calendars`
--

DROP TABLE IF EXISTS `qrtz_calendars`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `qrtz_calendars` (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
  `calendar_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '日历名称',
  `calendar` blob NOT NULL COMMENT '存放持久化calendar对象',
  PRIMARY KEY (`sched_name`,`calendar_name`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='日历信息表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `qrtz_calendars`
--

LOCK TABLES `qrtz_calendars` WRITE;
/*!40000 ALTER TABLE `qrtz_calendars` DISABLE KEYS */;
/*!40000 ALTER TABLE `qrtz_calendars` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `qrtz_cron_triggers`
--

DROP TABLE IF EXISTS `qrtz_cron_triggers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `qrtz_cron_triggers` (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `cron_expression` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'cron表达式',
  `time_zone_id` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '时区',
  PRIMARY KEY (`sched_name`,`trigger_name`,`trigger_group`) USING BTREE,
  CONSTRAINT `qrtz_cron_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `qrtz_triggers` (`sched_name`, `trigger_name`, `trigger_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='Cron类型的触发器表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `qrtz_cron_triggers`
--

LOCK TABLES `qrtz_cron_triggers` WRITE;
/*!40000 ALTER TABLE `qrtz_cron_triggers` DISABLE KEYS */;
/*!40000 ALTER TABLE `qrtz_cron_triggers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `qrtz_fired_triggers`
--

DROP TABLE IF EXISTS `qrtz_fired_triggers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `qrtz_fired_triggers` (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
  `entry_id` varchar(95) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度器实例id',
  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `instance_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度器实例名',
  `fired_time` bigint NOT NULL COMMENT '触发的时间',
  `sched_time` bigint NOT NULL COMMENT '定时器制定的时间',
  `priority` int NOT NULL COMMENT '优先级',
  `state` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '状态',
  `job_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '任务名称',
  `job_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '任务组名',
  `is_nonconcurrent` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '是否并发',
  `requests_recovery` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '是否接受恢复执行',
  PRIMARY KEY (`sched_name`,`entry_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='已触发的触发器表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `qrtz_fired_triggers`
--

LOCK TABLES `qrtz_fired_triggers` WRITE;
/*!40000 ALTER TABLE `qrtz_fired_triggers` DISABLE KEYS */;
/*!40000 ALTER TABLE `qrtz_fired_triggers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `qrtz_job_details`
--

DROP TABLE IF EXISTS `qrtz_job_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `qrtz_job_details` (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
  `job_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '任务名称',
  `job_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '任务组名',
  `description` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '相关介绍',
  `job_class_name` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '执行任务类名称',
  `is_durable` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '是否持久化',
  `is_nonconcurrent` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '是否并发',
  `is_update_data` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '是否更新数据',
  `requests_recovery` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '是否接受恢复执行',
  `job_data` blob COMMENT '存放持久化job对象',
  PRIMARY KEY (`sched_name`,`job_name`,`job_group`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='任务详细信息表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `qrtz_job_details`
--

LOCK TABLES `qrtz_job_details` WRITE;
/*!40000 ALTER TABLE `qrtz_job_details` DISABLE KEYS */;
/*!40000 ALTER TABLE `qrtz_job_details` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `qrtz_locks`
--

DROP TABLE IF EXISTS `qrtz_locks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `qrtz_locks` (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
  `lock_name` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '悲观锁名称',
  PRIMARY KEY (`sched_name`,`lock_name`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='存储的悲观锁信息表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `qrtz_locks`
--

LOCK TABLES `qrtz_locks` WRITE;
/*!40000 ALTER TABLE `qrtz_locks` DISABLE KEYS */;
/*!40000 ALTER TABLE `qrtz_locks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `qrtz_paused_trigger_grps`
--

DROP TABLE IF EXISTS `qrtz_paused_trigger_grps`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `qrtz_paused_trigger_grps` (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  PRIMARY KEY (`sched_name`,`trigger_group`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='暂停的触发器表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `qrtz_paused_trigger_grps`
--

LOCK TABLES `qrtz_paused_trigger_grps` WRITE;
/*!40000 ALTER TABLE `qrtz_paused_trigger_grps` DISABLE KEYS */;
/*!40000 ALTER TABLE `qrtz_paused_trigger_grps` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `qrtz_scheduler_state`
--

DROP TABLE IF EXISTS `qrtz_scheduler_state`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `qrtz_scheduler_state` (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
  `instance_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '实例名称',
  `last_checkin_time` bigint NOT NULL COMMENT '上次检查时间',
  `checkin_interval` bigint NOT NULL COMMENT '检查间隔时间',
  PRIMARY KEY (`sched_name`,`instance_name`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='调度器状态表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `qrtz_scheduler_state`
--

LOCK TABLES `qrtz_scheduler_state` WRITE;
/*!40000 ALTER TABLE `qrtz_scheduler_state` DISABLE KEYS */;
/*!40000 ALTER TABLE `qrtz_scheduler_state` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `qrtz_simple_triggers`
--

DROP TABLE IF EXISTS `qrtz_simple_triggers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `qrtz_simple_triggers` (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `repeat_count` bigint NOT NULL COMMENT '重复的次数统计',
  `repeat_interval` bigint NOT NULL COMMENT '重复的间隔时间',
  `times_triggered` bigint NOT NULL COMMENT '已经触发的次数',
  PRIMARY KEY (`sched_name`,`trigger_name`,`trigger_group`) USING BTREE,
  CONSTRAINT `qrtz_simple_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `qrtz_triggers` (`sched_name`, `trigger_name`, `trigger_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='简单触发器的信息表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `qrtz_simple_triggers`
--

LOCK TABLES `qrtz_simple_triggers` WRITE;
/*!40000 ALTER TABLE `qrtz_simple_triggers` DISABLE KEYS */;
/*!40000 ALTER TABLE `qrtz_simple_triggers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `qrtz_simprop_triggers`
--

DROP TABLE IF EXISTS `qrtz_simprop_triggers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `qrtz_simprop_triggers` (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `str_prop_1` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT 'String类型的trigger的第一个参数',
  `str_prop_2` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT 'String类型的trigger的第二个参数',
  `str_prop_3` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT 'String类型的trigger的第三个参数',
  `int_prop_1` int DEFAULT NULL COMMENT 'int类型的trigger的第一个参数',
  `int_prop_2` int DEFAULT NULL COMMENT 'int类型的trigger的第二个参数',
  `long_prop_1` bigint DEFAULT NULL COMMENT 'long类型的trigger的第一个参数',
  `long_prop_2` bigint DEFAULT NULL COMMENT 'long类型的trigger的第二个参数',
  `dec_prop_1` decimal(13,4) DEFAULT NULL COMMENT 'decimal类型的trigger的第一个参数',
  `dec_prop_2` decimal(13,4) DEFAULT NULL COMMENT 'decimal类型的trigger的第二个参数',
  `bool_prop_1` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT 'Boolean类型的trigger的第一个参数',
  `bool_prop_2` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT 'Boolean类型的trigger的第二个参数',
  PRIMARY KEY (`sched_name`,`trigger_name`,`trigger_group`) USING BTREE,
  CONSTRAINT `qrtz_simprop_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `qrtz_triggers` (`sched_name`, `trigger_name`, `trigger_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='同步机制的行锁表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `qrtz_simprop_triggers`
--

LOCK TABLES `qrtz_simprop_triggers` WRITE;
/*!40000 ALTER TABLE `qrtz_simprop_triggers` DISABLE KEYS */;
/*!40000 ALTER TABLE `qrtz_simprop_triggers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `qrtz_triggers`
--

DROP TABLE IF EXISTS `qrtz_triggers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `qrtz_triggers` (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '触发器的名字',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '触发器所属组的名字',
  `job_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_job_details表job_name的外键',
  `job_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_job_details表job_group的外键',
  `description` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '相关介绍',
  `next_fire_time` bigint DEFAULT NULL COMMENT '上一次触发时间（毫秒）',
  `prev_fire_time` bigint DEFAULT NULL COMMENT '下一次触发时间（默认为-1表示不触发）',
  `priority` int DEFAULT NULL COMMENT '优先级',
  `trigger_state` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '触发器状态',
  `trigger_type` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '触发器的类型',
  `start_time` bigint NOT NULL COMMENT '开始时间',
  `end_time` bigint DEFAULT NULL COMMENT '结束时间',
  `calendar_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '日程表名称',
  `misfire_instr` smallint DEFAULT NULL COMMENT '补偿执行的策略',
  `job_data` blob COMMENT '存放持久化job对象',
  PRIMARY KEY (`sched_name`,`trigger_name`,`trigger_group`) USING BTREE,
  KEY `sched_name` (`sched_name`,`job_name`,`job_group`) USING BTREE,
  CONSTRAINT `qrtz_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `job_name`, `job_group`) REFERENCES `qrtz_job_details` (`sched_name`, `job_name`, `job_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='触发器详细信息表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `qrtz_triggers`
--

LOCK TABLES `qrtz_triggers` WRITE;
/*!40000 ALTER TABLE `qrtz_triggers` DISABLE KEYS */;
/*!40000 ALTER TABLE `qrtz_triggers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_attachment`
--

DROP TABLE IF EXISTS `sys_attachment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_attachment` (
  `attachment_id` bigint NOT NULL AUTO_INCREMENT COMMENT '附件ID',
  `source_doc_id` bigint DEFAULT NULL COMMENT '关联的业务单据ID',
  `source_doc_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '业务单据类型',
  `file_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '访问URL',
  `base_path` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '域名',
  `file_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '文件名',
  `orignal_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '原来的文件名',
  `file_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '文件类型',
  `file_size` double(12,2) DEFAULT NULL COMMENT '文件大小',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`attachment_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=200 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='附件表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_attachment`
--

LOCK TABLES `sys_attachment` WRITE;
/*!40000 ALTER TABLE `sys_attachment` DISABLE KEYS */;
/*!40000 ALTER TABLE `sys_attachment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_auto_code_part`
--

DROP TABLE IF EXISTS `sys_auto_code_part`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_auto_code_part` (
  `part_id` bigint NOT NULL AUTO_INCREMENT COMMENT '分段ID',
  `rule_id` bigint NOT NULL COMMENT '规则ID',
  `part_index` int NOT NULL COMMENT '分段序号',
  `part_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '分段类型，INPUTCHAR：输入字符，NOWDATE：当前日期时间，FIXCHAR：固定字符，SERIALNO：流水号',
  `part_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '分段编号',
  `part_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '分段名称',
  `part_length` int NOT NULL COMMENT '分段长度',
  `date_format` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `input_character` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '输入字符',
  `fix_character` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '固定字符',
  `seria_start_no` int DEFAULT NULL COMMENT '流水号起始值',
  `seria_step` int DEFAULT NULL COMMENT '流水号步长',
  `seria_now_no` int DEFAULT NULL COMMENT '流水号当前值',
  `cycle_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '流水号是否循环',
  `cycle_method` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '循环方式，YEAR：按年，MONTH：按月，DAY：按天，HOUR：按小时，MINITE：按分钟，OTHER：按传入字符变',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`part_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=336 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='编码生成规则组成表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_auto_code_part`
--

LOCK TABLES `sys_auto_code_part` WRITE;
/*!40000 ALTER TABLE `sys_auto_code_part` DISABLE KEYS */;
INSERT INTO `sys_auto_code_part` VALUES (200,205,2,'SERIALNO','P1','流水号',8,NULL,NULL,NULL,1,1,NULL,'N',NULL,NULL,NULL,NULL,0,0,'admin','2022-04-26 21:13:17','admin','2022-04-26 22:47:49'),(201,205,1,'FIXCHAR','P0','前缀',4,NULL,NULL,'ITEM',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,'admin','2022-04-26 22:44:03','admin','2022-08-15 15:59:19'),(202,206,1,'FIXCHAR','P1','前缀',10,NULL,NULL,'ITEM_TYPE_',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,'admin','2022-04-26 23:02:12','',NULL),(203,206,2,'SERIALNO','P2','流水号',4,NULL,NULL,NULL,1,1,NULL,'N',NULL,NULL,NULL,NULL,0,0,'admin','2022-04-26 23:02:42','',NULL),(204,207,1,'FIXCHAR','PREFIX','前缀',1,NULL,NULL,'C',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,'admin','2022-05-06 21:21:04','',NULL),(205,207,2,'SERIALNO','SERIAL','流水号部分',5,NULL,NULL,NULL,1,1,NULL,'N',NULL,NULL,NULL,NULL,0,0,'admin','2022-05-06 21:21:44','',NULL),(206,208,1,'FIXCHAR','PREFIX','前缀',1,NULL,NULL,'V',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,'admin','2022-05-06 22:50:38','',NULL),(207,208,2,'SERIALNO','SERIAL','流水号',5,NULL,NULL,NULL,1,1,NULL,'N',NULL,NULL,NULL,NULL,0,0,'admin','2022-05-06 22:51:02','',NULL),(208,209,1,'FIXCHAR','PREFIX','前缀',2,NULL,NULL,'WS',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,'admin','2022-05-07 17:49:16','',NULL),(209,209,2,'SERIALNO','SERIAL','流水号',3,NULL,NULL,NULL,1,1,NULL,'N',NULL,NULL,NULL,NULL,0,0,'admin','2022-05-07 17:49:40','',NULL),(210,210,1,'FIXCHAR','PREFIX','前缀',2,NULL,NULL,'WH',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,'admin','2022-05-07 22:00:17','admin','2022-08-16 18:58:36'),(211,210,2,'SERIALNO','SERIAL','流水号',3,NULL,NULL,NULL,1,1,NULL,'N',NULL,NULL,NULL,NULL,0,0,'admin','2022-05-07 22:00:40','admin','2022-07-30 11:26:14'),(212,211,1,'FIXCHAR','PREFIX','前缀',1,NULL,NULL,'L',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,'admin','2022-05-08 14:50:29','',NULL),(213,211,2,'SERIALNO','SERIAL','流水号',3,NULL,NULL,NULL,1,1,NULL,'N',NULL,NULL,NULL,NULL,0,0,'admin','2022-05-08 14:52:12','',NULL),(214,212,1,'FIXCHAR','PREFIX','前缀',1,NULL,NULL,'A',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,'admin','2022-05-08 18:38:29','',NULL),(215,212,2,'SERIALNO','SERIAL','流水号',4,NULL,NULL,NULL,1,1,NULL,'N',NULL,NULL,NULL,NULL,0,0,'admin','2022-05-08 18:38:51','',NULL),(216,213,1,'FIXCHAR','PREFIX','前缀',7,NULL,NULL,'M_TYPE_',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,'admin','2022-05-08 19:46:42','',NULL),(217,213,2,'SERIALNO','SERIAL','流水号',3,NULL,NULL,NULL,1,1,NULL,'N',NULL,NULL,NULL,NULL,0,0,'admin','2022-05-08 19:47:03','',NULL),(218,214,1,'FIXCHAR','PREFIX','前缀',1,NULL,NULL,'M',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,'admin','2022-05-08 21:26:59','',NULL),(219,214,2,'SERIALNO','SERIAL','流水号',4,NULL,NULL,NULL,1,1,NULL,'N',NULL,NULL,NULL,NULL,0,0,'admin','2022-05-08 21:27:18','',NULL),(220,215,1,'FIXCHAR','PREFIX','前缀',2,NULL,NULL,'MO',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,'admin','2022-05-09 11:40:23','',NULL),(222,215,2,'NOWDATE','DATEPART','年月日部分',8,'yyyyMMdd',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,'admin','2022-05-09 11:58:57','admin','2022-05-09 12:46:34'),(223,215,3,'SERIALNO','SERIAL','流水号部分',4,NULL,NULL,NULL,1,1,NULL,'Y','DAY',NULL,NULL,NULL,0,0,'admin','2022-05-09 11:59:31','',NULL),(224,216,1,'FIXCHAR','PREFIX','前缀',2,NULL,NULL,'WS',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,'admin','2022-05-10 21:55:51','',NULL),(225,216,2,'SERIALNO','SERIAL','流水号',4,NULL,NULL,NULL,1,1,NULL,'N',NULL,NULL,NULL,NULL,0,0,'admin','2022-05-10 21:56:19','',NULL),(226,217,1,'FIXCHAR','PREFIX','前缀',2,NULL,NULL,'TT',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,'admin','2022-05-11 00:22:02','',NULL),(227,217,2,'SERIALNO','SERIAL','流水号',3,NULL,NULL,NULL,1,1,NULL,'N',NULL,NULL,NULL,NULL,0,0,'admin','2022-05-11 00:22:25','',NULL),(228,218,1,'FIXCHAR','PREFIX','前缀',1,NULL,NULL,'T',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,'admin','2022-05-11 22:07:44','',NULL),(229,218,2,'SERIALNO','SERIAL','流水号',5,NULL,NULL,NULL,1,1,NULL,'N',NULL,NULL,NULL,NULL,0,0,'admin','2022-05-11 22:08:17','',NULL),(230,219,1,'FIXCHAR','PREFIX','前缀',7,NULL,NULL,'PROCESS',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,'admin','2022-05-12 00:10:13','',NULL),(231,219,2,'SERIALNO','SERIAL','流水号',3,NULL,NULL,NULL,1,1,NULL,'N',NULL,NULL,NULL,NULL,0,0,'admin','2022-05-12 00:10:33','',NULL),(232,220,1,'FIXCHAR','PREFIX','前缀',1,NULL,NULL,'R',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,'admin','2022-05-12 23:07:01','',NULL),(233,220,2,'SERIALNO','SERIAL','流水号',4,NULL,NULL,NULL,1000,1,NULL,'N',NULL,NULL,NULL,NULL,0,0,'admin','2022-05-12 23:07:23','',NULL),(234,221,1,'FIXCHAR','PREFIX','固定前缀',4,NULL,NULL,'TASK',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,'admin','2022-05-15 18:22:53','',NULL),(235,221,2,'NOWDATE','YEAR','年份',4,'yyyy',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,'admin','2022-05-15 18:23:39','',NULL),(236,221,3,'SERIALNO','SERIAL','流水号',4,NULL,NULL,NULL,1,1,NULL,'Y','YEAR',NULL,NULL,NULL,0,0,'admin','2022-05-15 18:24:03','',NULL),(239,223,1,'FIXCHAR','PREFIX','前缀',3,NULL,NULL,'QCT',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,'admin','2022-05-17 22:43:31','',NULL),(240,223,2,'NOWDATE','YEAR','年份',4,'yyyy',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,'admin','2022-05-17 22:44:04','',NULL),(241,223,3,'SERIALNO','SERIAL','流水号',3,NULL,NULL,NULL,1,1,NULL,'Y','YEAR',NULL,NULL,NULL,0,0,'admin','2022-05-17 22:44:25','',NULL),(242,224,1,'FIXCHAR','PREFIX','前缀',2,NULL,NULL,'DF',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,'admin','2022-05-19 11:33:52','',NULL),(243,224,2,'SERIALNO','SERIAL','流水号',3,NULL,NULL,NULL,1,1,NULL,'N',NULL,NULL,NULL,NULL,0,0,'admin','2022-05-19 11:34:11','',NULL),(244,225,1,'FIXCHAR','PREFIX','前缀',3,NULL,NULL,'IQC',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,'admin','2022-05-19 16:29:59','',NULL),(245,225,2,'NOWDATE','DATE','年月日',8,'yyyyMMdd',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,'admin','2022-05-19 16:30:28','',NULL),(246,225,3,'SERIALNO','SERIAL','流水号',3,NULL,NULL,NULL,1,1,NULL,'Y','DAY',NULL,NULL,NULL,0,0,'admin','2022-05-19 16:31:00','',NULL),(247,226,1,'FIXCHAR','PREFIX','前缀',1,NULL,NULL,'R',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,'admin','2022-05-22 20:51:47','',NULL),(248,226,2,'NOWDATE','DATE','日期',8,'yyyyMMdd',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,'admin','2022-05-22 20:52:10','',NULL),(249,226,3,'SERIALNO','SERIAL','流水号',3,NULL,NULL,NULL,1,1,NULL,'Y','DAY',NULL,NULL,NULL,0,0,'admin','2022-05-22 20:52:58','',NULL),(250,227,1,'FIXCHAR','PREFIX','固定前缀',1,NULL,NULL,'T',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,'admin','2022-06-06 19:54:45','',NULL),(251,227,2,'SERIALNO','SERIAL','流水号',3,NULL,NULL,NULL,1,1,NULL,'N',NULL,NULL,NULL,NULL,0,0,'admin','2022-06-06 19:55:06','',NULL),(252,228,1,'FIXCHAR','PREFIX','前缀',4,NULL,NULL,'PLAN',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,'admin','2022-06-06 22:08:39','admin','2022-07-31 16:42:59'),(253,228,2,'NOWDATE','YEAR','年',4,'yyyy',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,'admin','2022-06-06 22:08:59','',NULL),(254,228,3,'SERIALNO','SERIAL','流水号',3,NULL,NULL,NULL,1,1,NULL,'Y','YEAR',NULL,NULL,NULL,0,0,'admin','2022-06-06 22:09:24','',NULL),(255,229,1,'FIXCHAR','PREFIX','前缀',3,NULL,NULL,'RTV',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,'admin','2022-06-13 16:06:14','',NULL),(256,229,2,'NOWDATE','DATE','日期',8,'yyyyMMdd',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,'admin','2022-06-13 16:06:42','',NULL),(257,229,3,'SERIALNO','SERIAL','流水号',3,NULL,NULL,NULL,1,1,NULL,'Y','DAY',NULL,NULL,NULL,0,0,'admin','2022-06-13 16:07:10','',NULL),(258,230,1,'FIXCHAR','PREFIX','固定前缀',3,NULL,NULL,'SUB',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,'admin','2022-06-16 20:28:22','',NULL),(259,230,2,'SERIALNO','SERIAL','流水号',3,NULL,NULL,NULL,1,1,NULL,'N',NULL,NULL,NULL,NULL,0,0,'admin','2022-06-16 20:28:44','',NULL),(260,231,1,'FIXCHAR','PREFIX','前缀',4,NULL,NULL,'PLAN',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,'admin','2022-06-16 21:50:22','',NULL),(261,231,2,'NOWDATE','YEAR','年份',4,'yyyy',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,'admin','2022-06-16 21:50:43','',NULL),(262,231,3,'SERIALNO','SERIAL','流水号',3,NULL,NULL,NULL,1,1,NULL,'Y','YEAR',NULL,NULL,NULL,0,0,'admin','2022-06-16 21:51:07','',NULL),(263,232,1,'FIXCHAR','1','1',3,NULL,NULL,'BAT',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,'admin','2022-07-14 12:02:54','',NULL),(264,232,2,'NOWDATE','2','2',8,'yyyyMMdd',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,'admin','2022-07-14 12:03:16','',NULL),(265,233,1,'FIXCHAR','PREFIX','前缀',5,NULL,NULL,'ISSUE',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,'admin','2022-07-17 19:32:46','admin','2022-07-17 19:35:44'),(266,233,2,'NOWDATE','DATE','年月日',8,'yyyyMMdd',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,'admin','2022-07-17 19:33:22','admin','2022-07-17 19:35:57'),(267,233,3,'SERIALNO','SERIAL','流水号',3,NULL,NULL,NULL,1,1,NULL,'Y','DAY',NULL,NULL,NULL,0,0,'admin','2022-07-17 19:33:45','admin','2022-07-17 19:36:05'),(271,234,1,'INPUTCHAR','PREFIX','1',3,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,'admin','2022-07-30 14:20:49','',NULL),(275,236,1,'FIXCHAR','前缀','固定字符',2,NULL,NULL,'IF',NULL,2,NULL,NULL,NULL,NULL,NULL,NULL,0,0,'admin','2022-08-19 10:48:20','admin','2022-08-19 14:13:30'),(276,236,2,'NOWDATE','后缀','固定字段',4,'yyyyMMddss',NULL,NULL,1,1,NULL,'N',NULL,NULL,NULL,NULL,0,0,'admin','2022-08-19 14:12:19','admin','2022-08-19 14:19:39'),(277,237,1,'FIXCHAR','PREFIX','前缀',4,NULL,NULL,'IPQC',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,'admin','2022-08-29 22:07:43','',NULL),(278,237,2,'NOWDATE','DATE','年月日',8,'yyyyMMdd',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,'admin','2022-08-29 22:08:18','',NULL),(279,237,3,'SERIALNO','SERIAL','流水号',4,NULL,NULL,NULL,1,1,NULL,'Y','DAY',NULL,NULL,NULL,0,0,'admin','2022-08-29 22:08:46','',NULL),(280,238,1,'FIXCHAR','PREFIX','前缀',3,NULL,NULL,'OQC',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,'admin','2022-09-01 20:30:53','',NULL),(281,238,2,'NOWDATE','DATE','日期',8,'yyyyMMdd',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,'admin','2022-09-01 20:32:11','',NULL),(282,238,3,'SERIALNO','SERIAL','流水号',3,NULL,NULL,NULL,1,1,NULL,'Y','DAY',NULL,NULL,NULL,0,0,'admin','2022-09-01 20:32:38','',NULL),(283,239,1,'FIXCHAR','001','前缀',5,NULL,NULL,'PBACK',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,'admin','2022-09-03 23:49:07','',NULL),(284,239,2,'NOWDATE','002','日期',8,'yyyyMMdd',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,'admin','2022-09-03 23:49:31','admin','2022-09-03 23:49:44'),(285,239,3,'SERIALNO','003','流水号',3,NULL,NULL,NULL,1,1,NULL,'N',NULL,NULL,NULL,NULL,0,0,'admin','2022-09-03 23:50:10','',NULL),(286,240,1,'FIXCHAR','PREFIX','前缀',2,NULL,NULL,'RT',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,'admin','2022-09-15 23:19:25','',NULL),(287,240,2,'NOWDATE','DATE','日期',8,'yyyyMMdd',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,'admin','2022-09-15 23:19:47','',NULL),(288,240,3,'SERIALNO','SERIAL','流水号',4,NULL,NULL,NULL,1,1,NULL,'Y','DAY',NULL,NULL,NULL,0,0,'admin','2022-09-15 23:20:09','',NULL),(289,241,1,'FIXCHAR','PREFIX','前缀',2,NULL,NULL,'PR',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,'admin','2022-09-23 10:58:17','',NULL),(290,241,2,'NOWDATE','DATE','年月日',8,'yyyyMMdd',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,'admin','2022-09-23 10:58:44','',NULL),(291,241,3,'SERIALNO','SERIAL','流水号',3,NULL,NULL,NULL,1,1,NULL,'Y','DAY',NULL,NULL,NULL,0,0,'admin','2022-09-23 10:59:06','',NULL),(292,242,1,'FIXCHAR','PREFIX','前缀',3,NULL,NULL,'REP',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,'admin','2022-09-28 22:01:19','',NULL),(293,242,2,'NOWDATE','DATE','日期',4,'yyyy',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,'admin','2022-09-28 22:01:39','',NULL),(294,242,3,'SERIALNO','SERIAL','流水号',3,NULL,NULL,NULL,1,1,NULL,'Y','YEAR',NULL,NULL,NULL,0,0,'admin','2022-09-28 22:02:00','',NULL),(295,243,1,'FIXCHAR','PERFIX','前缀',2,NULL,NULL,'PS',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,'admin','2022-10-05 19:46:02','',NULL),(296,243,2,'NOWDATE','DATA','日期',8,'yyyyMMdd',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,'admin','2022-10-05 19:46:24','',NULL),(297,243,3,'SERIALNO','SERIAL','流水号',3,NULL,NULL,NULL,1,1,NULL,'Y','DAY',NULL,NULL,NULL,0,0,'admin','2022-10-05 19:46:48','',NULL),(298,244,1,'FIXCHAR','PREFIX','前缀',2,NULL,NULL,'RS',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,'admin','2022-10-06 21:40:42','',NULL),(299,244,2,'NOWDATE','DATE','日期',8,'yyyyMMdd',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,'admin','2022-10-06 21:41:03','',NULL),(300,244,3,'SERIALNO','SERIAL','流水号',3,NULL,NULL,NULL,1,1,NULL,'Y','DAY',NULL,NULL,NULL,0,0,'admin','2022-10-06 21:41:22','',NULL),(301,245,1,'FIXCHAR','PREFIX','前缀',4,NULL,NULL,'PACK',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,'admin','2022-10-11 01:22:38','',NULL),(302,245,2,'NOWDATE','DATE','日期',8,'yyyyMMdd',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,'admin','2022-10-11 01:23:09','',NULL),(303,245,3,'SERIALNO','SERIAL','流水号',4,NULL,NULL,NULL,1,1,NULL,'Y','DAY',NULL,NULL,NULL,0,0,'admin','2022-10-11 01:23:35','',NULL),(304,246,1,'FIXCHAR','PREFIX','前缀',3,NULL,NULL,'FED',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,'admin','2024-11-15 18:07:38','',NULL),(305,246,2,'NOWDATE','DATE','日期',4,'yyyy',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,'admin','2024-11-15 18:09:22','',NULL),(306,246,3,'SERIALNO','SERIAL','流水号',3,NULL,NULL,NULL,1,1,NULL,'Y','YEAR',NULL,NULL,NULL,0,0,'admin','2024-11-15 18:11:03','',NULL),(307,247,1,'FIXCHAR','PREFIX','Prefix',2,NULL,NULL,'IR',NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,0,0,'admin','2025-11-29 16:56:27','',NULL),(308,247,2,'NOWDATE','DATE','Date',8,'yyyyMMdd',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,0,0,'admin','2025-11-29 16:56:27','',NULL),(309,247,3,'SERIALNO','SERIAL','Serial',3,NULL,NULL,NULL,1,1,NULL,'Y','DAY','',NULL,NULL,0,0,'admin','2025-11-29 16:56:27','',NULL),(310,248,1,'FIXCHAR','PREFIX','Prefix',2,NULL,NULL,'PR',NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,0,0,'admin','2025-11-29 16:56:27','',NULL),(311,248,2,'NOWDATE','DATE','Date',8,'yyyyMMdd',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,0,0,'admin','2025-11-29 16:56:27','',NULL),(312,248,3,'SERIALNO','SERIAL','Serial',3,NULL,NULL,NULL,1,1,NULL,'Y','DAY','',NULL,NULL,0,0,'admin','2025-11-29 16:56:27','',NULL),(313,249,1,'FIXCHAR','PREFIX','Prefix',2,NULL,NULL,'RV',NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,0,0,'admin','2025-11-29 16:56:27','',NULL),(314,249,2,'NOWDATE','DATE','Date',8,'yyyyMMdd',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,0,0,'admin','2025-11-29 16:56:27','',NULL),(315,249,3,'SERIALNO','SERIAL','Serial',3,NULL,NULL,NULL,1,1,NULL,'Y','DAY','',NULL,NULL,0,0,'admin','2025-11-29 16:56:27','',NULL),(316,250,1,'FIXCHAR','PREFIX','Prefix',2,NULL,NULL,'RI',NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,0,0,'admin','2025-11-29 16:56:27','',NULL),(317,250,2,'NOWDATE','DATE','Date',8,'yyyyMMdd',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,0,0,'admin','2025-11-29 16:56:27','',NULL),(318,250,3,'SERIALNO','SERIAL','Serial',3,NULL,NULL,NULL,1,1,NULL,'Y','DAY','',NULL,NULL,0,0,'admin','2025-11-29 16:56:27','',NULL),(319,251,1,'FIXCHAR','PREFIX','Prefix',2,NULL,NULL,'PS',NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,0,0,'admin','2025-11-29 16:56:27','',NULL),(320,251,2,'NOWDATE','DATE','Date',8,'yyyyMMdd',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,0,0,'admin','2025-11-29 16:56:27','',NULL),(321,251,3,'SERIALNO','SERIAL','Serial',3,NULL,NULL,NULL,1,1,NULL,'Y','DAY','',NULL,NULL,0,0,'admin','2025-11-29 16:56:27','',NULL),(322,252,1,'FIXCHAR','PREFIX','Prefix',2,NULL,NULL,'RS',NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,0,0,'admin','2025-11-29 16:56:27','',NULL),(323,252,2,'NOWDATE','DATE','Date',8,'yyyyMMdd',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,0,0,'admin','2025-11-29 16:56:27','',NULL),(324,252,3,'SERIALNO','SERIAL','Serial',3,NULL,NULL,NULL,1,1,NULL,'Y','DAY','',NULL,NULL,0,0,'admin','2025-11-29 16:56:27','',NULL),(325,236,3,'SERIALNO','SERIAL','Serial',3,NULL,NULL,NULL,1,1,NULL,'Y','DAY','',NULL,NULL,0,0,'admin','2025-11-29 17:06:29','',NULL),(326,232,3,'SERIALNO','SERIAL','Serial',3,NULL,NULL,NULL,1,1,NULL,'Y','DAY','',NULL,NULL,0,0,'admin','2025-11-29 17:07:51','',NULL),(330,254,1,'FIXCHAR','PREFIX','PREFIX',2,NULL,NULL,'QD',NULL,NULL,NULL,NULL,NULL,'Prefix: QD',NULL,NULL,0,0,'',NULL,'',NULL),(331,254,2,'NOWDATE','DATE','DATE',8,'yyyyMMdd',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'Date Format: YYYYMMDD',NULL,NULL,0,0,'',NULL,'',NULL),(332,254,3,'SERIALNO','SERIAL_NO','SERIAL_NO',3,NULL,NULL,NULL,1,1,NULL,NULL,'YEAR','3-digit serial number, reset yearly',NULL,NULL,0,0,'',NULL,'',NULL),(333,222,1,'FIXCHAR','PREFIX','PREFIX',2,NULL,NULL,'QI',NULL,NULL,NULL,NULL,NULL,'Prefix: QI',NULL,NULL,0,0,'',NULL,'',NULL),(334,222,2,'NOWDATE','DATE','DATE',8,'yyyyMMdd',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'Date Format: YYYYMMDD',NULL,NULL,0,0,'',NULL,'',NULL),(335,222,3,'SERIALNO','SERIAL_NO','SERIAL_NO',3,NULL,NULL,NULL,1,1,NULL,NULL,'YEAR','3-digit serial number',NULL,NULL,0,0,'',NULL,'',NULL);
/*!40000 ALTER TABLE `sys_auto_code_part` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_auto_code_result`
--

DROP TABLE IF EXISTS `sys_auto_code_result`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_auto_code_result` (
  `code_id` bigint NOT NULL AUTO_INCREMENT COMMENT '记录ID',
  `rule_id` bigint NOT NULL COMMENT '规则ID',
  `gen_date` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '生成日期时间',
  `gen_index` int DEFAULT NULL COMMENT '最后产生的序号',
  `last_result` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '最后产生的值',
  `last_serial_no` int DEFAULT NULL COMMENT '最后产生的流水号',
  `last_input_char` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '最后传入的参数',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`code_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=470 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='编码生成记录表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_auto_code_result`
--

LOCK TABLES `sys_auto_code_result` WRITE;
/*!40000 ALTER TABLE `sys_auto_code_result` DISABLE KEYS */;
INSERT INTO `sys_auto_code_result` VALUES (200,205,'20220808095803',76,'ITEM00000076',76,NULL,'',NULL,NULL,0,0,'','2022-04-26 22:28:52','',NULL),(201,206,'20220813231829',62,'ITEM_TYPE_0062',62,NULL,'',NULL,NULL,0,0,'','2022-04-27 10:17:19','',NULL),(202,207,'20220802144206',10,'C00010',10,NULL,'',NULL,NULL,0,0,'','2022-05-06 21:22:23','',NULL),(203,208,'20220805160743',10,'V00010',10,NULL,'',NULL,NULL,0,0,'','2022-05-06 22:52:14','',NULL),(204,209,'20220805111938',12,'WS012',12,NULL,'',NULL,NULL,0,0,'','2022-05-07 17:54:01','',NULL),(205,210,'20220729090506',2,'WH002',2,NULL,'',NULL,NULL,0,0,'','2022-05-07 22:01:31','',NULL),(206,211,'20220729085518',10,'L010',10,NULL,'',NULL,NULL,0,0,'','2022-05-08 14:52:34','',NULL),(207,212,'20220810082205',11,'A0011',11,NULL,'',NULL,NULL,0,0,'','2022-05-08 18:39:15','',NULL),(208,213,'20241107223910',26,'M_TYPE_026',26,NULL,'',NULL,NULL,0,0,'','2022-05-08 19:47:31','',NULL),(209,214,'20220819091251',26,'M0026',26,NULL,'',NULL,NULL,0,0,'','2022-05-08 21:38:26','',NULL),(210,215,'20220509234547',21,'MO202205090021',21,NULL,'',NULL,NULL,0,0,'','2022-05-09 12:46:53','',NULL),(212,216,'20220818103207',34,'WS0034',34,NULL,'',NULL,NULL,0,0,'','2022-05-10 21:59:44','',NULL),(213,217,'20220816195823',25,'TT025',25,NULL,'',NULL,NULL,0,0,'','2022-05-11 00:22:40','',NULL),(214,218,'20220804162652',10,'T00010',10,NULL,'',NULL,NULL,0,0,'','2022-05-11 22:35:05','',NULL),(215,219,'20220729122036',46,'PROCESS046',46,NULL,'',NULL,NULL,0,0,'','2022-05-12 00:10:54','',NULL),(217,220,'20220809171633',29,'R1028',1028,NULL,'',NULL,NULL,0,0,'','2022-05-12 23:11:24','',NULL),(219,215,'20220514155158',26,'MO202205140026',26,NULL,'',NULL,NULL,0,0,'','2022-05-14 15:24:54','',NULL),(220,215,'20220515134342',5,'MO202205150005',5,NULL,'',NULL,NULL,0,0,'','2022-05-15 13:41:34','',NULL),(221,221,'20220927111039',87,'TASK20220087',87,NULL,'',NULL,NULL,0,0,'','2022-05-15 18:29:41','',NULL),(222,222,'20220812142031',13,'I0013',13,NULL,'',NULL,NULL,0,0,'','2022-05-17 21:58:16','',NULL),(223,223,'20220901212456',42,'QCT2022042',42,NULL,'',NULL,NULL,0,0,'','2022-05-17 22:44:37','',NULL),(224,224,'20241115162054',9,'DF009',9,NULL,'',NULL,NULL,0,0,'','2022-05-19 11:37:14','',NULL),(225,225,'20220519230422',21,'IQC20220519021',21,NULL,'',NULL,NULL,0,0,'','2022-05-19 16:49:49','',NULL),(226,226,'20220522220740',8,'R20220522008',8,NULL,'',NULL,NULL,0,0,'','2022-05-22 20:53:25','',NULL),(227,227,'20220814214249',25,'T025',25,NULL,'',NULL,NULL,0,0,'','2022-06-06 19:55:18','',NULL),(228,228,'20220823150049',121,'PLAN2022121',121,NULL,'',NULL,NULL,0,0,'','2022-06-06 22:09:41','',NULL),(229,229,'20220613162434',2,'RTV20220613002',2,NULL,'',NULL,NULL,0,0,'','2022-06-13 16:19:52','',NULL),(230,226,'20220613164021',1,'R20220613001',1,NULL,'',NULL,NULL,0,0,'','2022-06-13 16:40:22','',NULL),(231,229,'20220614161107',3,'RTV20220614003',3,NULL,'',NULL,NULL,0,0,'','2022-06-14 11:11:21','',NULL),(232,226,'20220614122043',3,'R20220614003',3,NULL,'',NULL,NULL,0,0,'','2022-06-14 11:34:53','',NULL),(233,230,'20220812221323',4,'SUB004',4,NULL,'',NULL,NULL,0,0,'','2022-06-16 20:29:01','',NULL),(234,231,'20220901230257',50,'PLAN2022050',50,NULL,'',NULL,NULL,0,0,'','2022-06-16 21:51:19','',NULL),(235,226,'20220717124046',2,'R20220717002',2,NULL,'',NULL,NULL,0,0,'','2022-07-17 12:40:42','',NULL),(236,233,'20220717194751',2,'ISSUE20220717002',2,NULL,'',NULL,NULL,0,0,'','2022-07-17 19:36:18','',NULL),(237,233,'20220725150745',8,'ISSUE20220725008',8,NULL,'',NULL,NULL,0,0,'','2022-07-25 11:16:26','',NULL),(238,215,'20220727133912',3,'MO202207270003',3,NULL,'',NULL,NULL,0,0,'','2022-07-27 13:39:10','',NULL),(239,229,'20220727135402',3,'RTV20220727003',3,NULL,'',NULL,NULL,0,0,'','2022-07-27 13:53:57','',NULL),(240,215,'20220728231952',1,'MO202207280001',1,NULL,'',NULL,NULL,0,0,'','2022-07-28 23:19:52','',NULL),(241,211,'20220729085519',1,'L011',11,NULL,'',NULL,NULL,0,0,'','2022-07-29 08:55:19','',NULL),(242,211,'20220801170339',6,'L017',17,NULL,'',NULL,NULL,0,0,'','2022-07-29 08:55:20','',NULL),(243,229,'20220729091253',4,'RTV20220729004',4,NULL,'',NULL,NULL,0,0,'','2022-07-29 08:56:52','',NULL),(244,210,'20220729090520',3,'WH005',5,NULL,'',NULL,NULL,0,0,'','2022-07-29 09:05:11','',NULL),(245,210,'20220801161858',52,'WH060',60,NULL,'',NULL,NULL,0,0,'','2022-07-29 09:05:39','',NULL),(246,215,'20220729111608',3,'MO202207290003',3,NULL,'',NULL,NULL,0,0,'','2022-07-29 09:30:33','',NULL),(247,219,'20220729122132',3,'PROCESS049',49,NULL,'',NULL,NULL,0,0,'','2022-07-29 12:21:02','',NULL),(248,215,'20220730170708',6,'MO202207300006',6,NULL,'',NULL,NULL,0,0,'','2022-07-30 14:41:08','',NULL),(249,226,'20220730164005',3,'R20220730003',3,NULL,'',NULL,NULL,0,0,'','2022-07-30 16:30:37','',NULL),(250,219,'20220730170439',3,'PROCESS052',52,NULL,'',NULL,NULL,0,0,'','2022-07-30 17:02:43','',NULL),(251,215,'20220731161554',1,'MO202207310001',1,NULL,'',NULL,NULL,0,0,'','2022-07-31 16:15:54','',NULL),(252,226,'20220801162854',33,'R20220801033',33,NULL,'',NULL,NULL,0,0,'','2022-08-01 11:11:28','',NULL),(253,215,'20220801154407',1,'MO202208010001',1,NULL,'',NULL,NULL,0,0,'','2022-08-01 15:44:07','',NULL),(254,210,'20220801161857',1,'WH060',60,NULL,'',NULL,NULL,0,0,'','2022-08-01 16:18:57','',NULL),(255,210,'20220801161857',1,'WH060',60,NULL,'',NULL,NULL,0,0,'','2022-08-01 16:18:57','',NULL),(256,210,'20220809140656',13,'WH073',73,NULL,'',NULL,NULL,0,0,'','2022-08-01 16:26:43','',NULL),(257,219,'20220801172652',3,'PROCESS055',55,NULL,'',NULL,NULL,0,0,'','2022-08-01 17:14:02','',NULL),(258,215,'20220802174313',13,'MO202208020013',13,NULL,'',NULL,NULL,0,0,'','2022-08-02 09:27:31','',NULL),(259,225,'20220802180956',2,'IQC20220802002',2,NULL,'',NULL,NULL,0,0,'','2022-08-02 17:54:11','',NULL),(260,229,'20220802180930',2,'RTV20220802002',2,NULL,'',NULL,NULL,0,0,'','2022-08-02 18:01:18','',NULL),(261,215,'20220803152758',3,'MO202208030003',3,NULL,'',NULL,NULL,0,0,'','2022-08-03 15:19:17','',NULL),(262,218,'20220810105807',7,'T00017',17,NULL,'',NULL,NULL,0,0,'','2022-08-04 16:34:19','',NULL),(263,209,'20220813133944',14,'WS026',26,NULL,'',NULL,NULL,0,0,'','2022-08-05 11:19:39','',NULL),(264,226,'20220805131441',4,'R20220805004',4,NULL,'',NULL,NULL,0,0,'','2022-08-05 13:09:41','',NULL),(265,208,'20220808161115',4,'V00014',14,NULL,'',NULL,NULL,0,0,'','2022-08-05 16:27:10','',NULL),(266,205,'20220812160022',12,'ITEM00000088',88,NULL,'',NULL,NULL,0,0,'','2022-08-08 10:01:12','',NULL),(267,229,'20220808105742',2,'RTV20220808002',2,NULL,'',NULL,NULL,0,0,'','2022-08-08 10:44:56','',NULL),(268,207,'20220813112402',14,'C00024',24,NULL,'',NULL,NULL,0,0,'','2022-08-08 15:52:04','',NULL),(269,208,'20220814231644',10,'V00024',24,NULL,'',NULL,NULL,0,0,'','2022-08-08 16:11:16','',NULL),(270,219,'20220809091746',2,'PROCESS057',57,NULL,'',NULL,NULL,0,0,'','2022-08-09 09:17:40','',NULL),(271,219,'20220813232649',11,'PROCESS068',68,NULL,'',NULL,NULL,0,0,'','2022-08-09 09:22:42','',NULL),(272,215,'20220809173457',7,'MO202208090007',7,NULL,'',NULL,NULL,0,0,'','2022-08-09 12:27:34','',NULL),(273,210,'20220809140657',1,'WH074',74,NULL,'',NULL,NULL,0,0,'','2022-08-09 14:06:57','',NULL),(274,210,'20220814231315',5,'WH079',79,NULL,'',NULL,NULL,0,0,'','2022-08-09 14:06:58','',NULL),(275,220,'20220813113700',12,'R1040',1040,NULL,'',NULL,NULL,0,0,'','2022-08-09 17:16:34','',NULL),(276,226,'20220809174609',2,'R20220809002',2,NULL,'',NULL,NULL,0,0,'','2022-08-09 17:36:22','',NULL),(277,211,'20220810082146',5,'L022',22,NULL,'',NULL,NULL,0,0,'','2022-08-10 08:21:39','',NULL),(278,211,'20251129172357',28,'L050',50,NULL,'',NULL,NULL,0,0,'','2022-08-10 08:21:48','',NULL),(279,212,'20220810082207',2,'A0013',13,NULL,'',NULL,NULL,0,0,'','2022-08-10 08:22:06','',NULL),(280,212,'20220810083445',4,'A0017',17,NULL,'',NULL,NULL,0,0,'','2022-08-10 08:22:08','',NULL),(281,218,'20220814194551',6,'T00023',23,NULL,'',NULL,NULL,0,0,'','2022-08-10 10:58:10','',NULL),(282,215,'20220810141929',7,'MO202208100007',7,NULL,'',NULL,NULL,0,0,'','2022-08-10 12:30:21','',NULL),(283,215,'20220811155054',2,'MO202208110002',2,NULL,'',NULL,NULL,0,0,'','2022-08-11 15:50:52','',NULL),(284,215,'20220812163345',36,'MO202208120036',36,NULL,'',NULL,NULL,0,0,'','2022-08-12 11:40:15','',NULL),(285,225,'20220812202238',5,'IQC20220812005',5,NULL,'',NULL,NULL,0,0,'','2022-08-12 13:54:10','',NULL),(286,222,'20251201082651',29,'QI20251201042',42,NULL,'',NULL,NULL,0,0,'','2022-08-12 14:20:34','',NULL),(287,205,'20220813012808',21,'ITEM00000109',109,NULL,'',NULL,NULL,0,0,'','2022-08-12 16:00:23','',NULL),(288,226,'20220812214513',3,'R20220812003',3,NULL,'',NULL,NULL,0,0,'','2022-08-12 16:51:18','',NULL),(289,205,'20220813133124',10,'ITEM00000119',119,NULL,'',NULL,NULL,0,0,'','2022-08-13 01:28:09','',NULL),(290,226,'20220813152657',5,'R20220813005',5,NULL,'',NULL,NULL,0,0,'','2022-08-13 01:47:52','',NULL),(291,215,'20220813232357',10,'MO202208130010',10,NULL,'',NULL,NULL,0,0,'','2022-08-13 08:50:33','',NULL),(292,207,'20220813134013',7,'C00031',31,NULL,'',NULL,NULL,0,0,'','2022-08-13 11:24:03','',NULL),(293,220,'20220815153054',12,'R1052',1052,NULL,'',NULL,NULL,0,0,'','2022-08-13 11:37:04','',NULL),(294,209,'20220816172957',8,'WS034',34,NULL,'',NULL,NULL,0,0,'','2022-08-13 13:39:46','',NULL),(295,207,'20220813134017',6,'C00037',37,NULL,'',NULL,NULL,0,0,'','2022-08-13 13:40:15','',NULL),(296,207,'20220815132333',20,'C00057',57,NULL,'',NULL,NULL,0,0,'','2022-08-13 13:40:18','',NULL),(297,225,'20220813225044',3,'IQC20220813003',3,NULL,'',NULL,NULL,0,0,'','2022-08-13 15:14:15','',NULL),(298,205,'20220815085111',12,'ITEM00000131',131,NULL,'',NULL,NULL,0,0,'','2022-08-13 21:48:41','',NULL),(299,230,'20220815103546',5,'SUB009',9,NULL,'',NULL,NULL,0,0,'','2022-08-13 22:00:17','',NULL),(300,206,'20220815143043',4,'ITEM_TYPE_0066',66,NULL,'',NULL,NULL,0,0,'','2022-08-13 23:18:41','',NULL),(301,219,'20220815164921',9,'PROCESS077',77,NULL,'',NULL,NULL,0,0,'','2022-08-13 23:32:16','',NULL),(302,215,'20220814231425',5,'MO202208140005',5,NULL,'',NULL,NULL,0,0,'','2022-08-14 10:40:29','',NULL),(303,212,'20220818105233',4,'A0021',21,NULL,'',NULL,NULL,0,0,'','2022-08-14 11:19:56','',NULL),(304,227,'20220814214249',1,'T026',26,NULL,'',NULL,NULL,0,0,'','2022-08-14 21:42:49','',NULL),(305,227,'20220817195511',33,'T058',58,NULL,'',NULL,NULL,0,0,'','2022-08-14 21:42:54','',NULL),(306,210,'20220817170523',21,'WH100',100,NULL,'',NULL,NULL,0,0,'','2022-08-14 23:13:23','',NULL),(307,208,'20220816133617',7,'V00031',31,NULL,'',NULL,NULL,0,0,'','2022-08-14 23:16:45','',NULL),(308,205,'20220815110633',5,'ITEM00000136',136,NULL,'',NULL,NULL,0,0,'','2022-08-15 08:51:13','',NULL),(309,218,'20251129172928',39,'T00062',62,NULL,'',NULL,NULL,0,0,'','2022-08-15 09:53:55','',NULL),(310,215,'20220815185151',18,'MO202208150018',18,NULL,'',NULL,NULL,0,0,'','2022-08-15 10:12:07','',NULL),(311,226,'20220815143729',8,'R20220815008',8,NULL,'',NULL,NULL,0,0,'','2022-08-15 10:44:44','',NULL),(312,205,'20220815140036',3,'ITEM00000139',139,NULL,'',NULL,NULL,0,0,'','2022-08-15 11:06:35','',NULL),(313,225,'20220815111142',1,'IQC20220815001',1,NULL,'',NULL,NULL,0,0,'','2022-08-15 11:11:42','',NULL),(314,207,'20220815132338',6,'C00063',63,NULL,'',NULL,NULL,0,0,'','2022-08-15 13:23:35','',NULL),(315,207,'20220815132340',4,'C00067',67,NULL,'',NULL,NULL,0,0,'','2022-08-15 13:23:39','',NULL),(316,207,'20220822100445',95,'C00162',162,NULL,'',NULL,NULL,0,0,'','2022-08-15 13:23:41','',NULL),(317,230,'20220818164931',21,'SUB030',30,NULL,'',NULL,NULL,0,0,'','2022-08-15 14:40:05','',NULL),(318,205,'20220817093425',51,'ITEM00000190',190,NULL,'',NULL,NULL,0,0,'','2022-08-15 15:43:11','',NULL),(319,219,'20220818141839',28,'PROCESS105',105,NULL,'',NULL,NULL,0,0,'','2022-08-15 16:50:54','',NULL),(320,229,'20220815172658',2,'RTV20220815002',2,NULL,'',NULL,NULL,0,0,'','2022-08-15 17:12:49','',NULL),(321,220,'20220815200538',2,'R1054',1054,NULL,'',NULL,NULL,0,0,'','2022-08-15 19:52:44','',NULL),(322,220,'20220816155501',6,'R1060',1060,NULL,'',NULL,NULL,0,0,'','2022-08-16 00:59:25','',NULL),(323,226,'20220816173419',18,'R20220816018',18,NULL,'',NULL,NULL,0,0,'','2022-08-16 09:24:37','',NULL),(324,215,'20220816232550',38,'MO202208160038',38,NULL,'',NULL,NULL,0,0,'','2022-08-16 10:18:25','',NULL),(325,225,'20220816201615',4,'IQC20220816004',4,NULL,'',NULL,NULL,0,0,'','2022-08-16 10:32:14','',NULL),(326,208,'20220816140813',5,'V00036',36,NULL,'',NULL,NULL,0,0,'','2022-08-16 13:36:19','',NULL),(327,208,'20220823111843',12,'V00048',48,NULL,'',NULL,NULL,0,0,'','2022-08-16 14:08:15','',NULL),(328,229,'20220816195356',6,'RTV20220816006',6,NULL,'',NULL,NULL,0,0,'','2022-08-16 17:35:14','',NULL),(329,220,'20220818105353',6,'R1066',1066,NULL,'',NULL,NULL,0,0,'','2022-08-16 19:55:41','',NULL),(330,217,'20220819093714',7,'TT032',32,NULL,'',NULL,NULL,0,0,'','2022-08-16 19:58:24','',NULL),(331,215,'20220817222518',14,'MO202208170014',14,NULL,'',NULL,NULL,0,0,'','2022-08-17 08:47:52','',NULL),(332,209,'20220820094836',17,'WS051',51,NULL,'',NULL,NULL,0,0,'','2022-08-17 08:55:43','',NULL),(333,229,'20220817091138',2,'RTV20220817002',2,NULL,'',NULL,NULL,0,0,'','2022-08-17 09:11:36','',NULL),(334,205,'20220818115033',32,'ITEM00000222',222,NULL,'',NULL,NULL,0,0,'','2022-08-17 09:34:26','',NULL),(335,206,'20220822091118',19,'ITEM_TYPE_0085',85,NULL,'',NULL,NULL,0,0,'','2022-08-17 11:14:35','',NULL),(336,226,'20220817205507',22,'R20220817022',22,NULL,'',NULL,NULL,0,0,'','2022-08-17 14:03:20','',NULL),(337,225,'20220817203604',5,'IQC20220817005',5,NULL,'',NULL,NULL,0,0,'','2022-08-17 15:57:28','',NULL),(338,210,'20220817170524',1,'WH101',101,NULL,'',NULL,NULL,0,0,'','2022-08-17 17:05:24','',NULL),(339,233,'20220817231312',6,'ISSUE20220817006',6,NULL,'',NULL,NULL,0,0,'','2022-08-17 23:02:13','',NULL),(340,226,'20220818211659',12,'R20220818012',12,NULL,'',NULL,NULL,0,0,'','2022-08-18 09:30:26','',NULL),(341,210,'20220822145345',35,'WH136',136,NULL,'',NULL,NULL,0,0,'','2022-08-18 09:39:40','',NULL),(342,225,'20220818165508',12,'IQC20220818012',12,NULL,'',NULL,NULL,0,0,'','2022-08-18 09:41:21','',NULL),(343,229,'20220818180526',7,'RTV20220818007',7,NULL,'',NULL,NULL,0,0,'','2022-08-18 10:10:40','',NULL),(344,215,'20220818230633',77,'MO202208180077',77,NULL,'',NULL,NULL,0,0,'','2022-08-18 10:33:04','',NULL),(345,220,'20220819091351',17,'R1083',1083,NULL,'',NULL,NULL,0,0,'','2022-08-18 10:53:54','',NULL),(346,212,'20220820170019',5,'A0026',26,NULL,'',NULL,NULL,0,0,'','2022-08-18 11:07:01','',NULL),(347,216,'20220818164828',11,'WS0045',45,NULL,'',NULL,NULL,0,0,'','2022-08-18 11:39:49','',NULL),(348,227,'20220818160823',8,'T066',66,NULL,'',NULL,NULL,0,0,'','2022-08-18 13:40:18','',NULL),(349,205,'20220818134540',1,'ITEM00000223',223,NULL,'',NULL,NULL,0,0,'','2022-08-18 13:45:40','',NULL),(350,205,'20220818141238',3,'ITEM00000226',226,NULL,'',NULL,NULL,0,0,'','2022-08-18 14:04:54','',NULL),(351,205,'20220819101459',33,'ITEM00000259',259,NULL,'',NULL,NULL,0,0,'','2022-08-18 14:13:35','',NULL),(352,219,'20220818144345',2,'PROCESS107',107,NULL,'',NULL,NULL,0,0,'','2022-08-18 14:43:21','',NULL),(353,227,'20220818175718',3,'T069',69,NULL,'',NULL,NULL,0,0,'','2022-08-18 16:08:27','',NULL),(354,216,'20251129171351',77,'WS0122',122,NULL,'',NULL,NULL,0,0,'','2022-08-18 16:48:30','',NULL),(355,230,'20251129172724',22,'SUB052',52,NULL,'',NULL,NULL,0,0,'','2022-08-18 16:56:44','',NULL),(356,227,'20220820110823',7,'T076',76,NULL,'',NULL,NULL,0,0,'','2022-08-18 17:57:45','',NULL),(357,219,'20251130151013',92,'PROCESS199',199,NULL,'',NULL,NULL,0,0,'','2022-08-19 00:22:13','',NULL),(358,226,'20220819211451',22,'R20220819022',22,NULL,'',NULL,NULL,0,0,'','2022-08-19 08:46:50','',NULL),(359,215,'20220819211957',44,'MO202208190044',44,NULL,'',NULL,NULL,0,0,'','2022-08-19 08:47:15','',NULL),(360,225,'20220819213654',41,'IQC20220819041',41,NULL,'',NULL,NULL,0,0,'','2022-08-19 08:49:46','',NULL),(361,214,'20220821094813',15,'M0041',41,NULL,'',NULL,NULL,0,0,'','2022-08-19 09:12:52','',NULL),(362,220,'20220819173023',13,'R1096',1096,NULL,'',NULL,NULL,0,0,'','2022-08-19 09:13:52','',NULL),(363,217,'20220821133355',15,'TT047',47,NULL,'',NULL,NULL,0,0,'','2022-08-19 09:37:15','',NULL),(364,236,'20220819111319',3,'32323232323232323232323232ITEM_TYPE_',14,NULL,'',NULL,NULL,0,0,'','2022-08-19 11:13:16','',NULL),(365,236,'20220819142129',64,'IF2022081929',72,NULL,'',NULL,NULL,0,0,'','2022-08-19 11:16:04','',NULL),(366,236,'20220819145515',12,'IF2022081915',1094,NULL,'',NULL,NULL,0,0,'','2022-08-19 14:21:30','',NULL),(367,236,'20220819205101',16,'IF2022081901',21,NULL,'',NULL,NULL,0,0,'','2022-08-19 16:18:20','',NULL),(368,236,'20220823103219',76,'IF2022082319',48,NULL,'',NULL,NULL,0,0,'','2022-08-19 20:51:03','',NULL),(369,229,'20220819205514',1,'RTV20220819001',1,NULL,'',NULL,NULL,0,0,'','2022-08-19 20:55:14','',NULL),(370,220,'20251130160326',29,'R1125',1125,NULL,'',NULL,NULL,0,0,'','2022-08-19 21:12:27','',NULL),(371,209,'20220820160129',7,'WS058',58,NULL,'',NULL,NULL,0,0,'','2022-08-20 09:48:37','',NULL),(372,215,'20220820222241',39,'MO202208200039',39,NULL,'',NULL,NULL,0,0,'','2022-08-20 10:00:14','',NULL),(373,226,'20220820215444',21,'R20220820021',21,NULL,'',NULL,NULL,0,0,'','2022-08-20 10:13:38','',NULL),(374,227,'20220820110825',2,'T078',78,NULL,'',NULL,NULL,0,0,'','2022-08-20 11:08:24','',NULL),(375,227,'20220820220731',17,'T095',95,NULL,'',NULL,NULL,0,0,'','2022-08-20 11:08:26','',NULL),(376,225,'20220820160353',3,'IQC20220820003',3,NULL,'',NULL,NULL,0,0,'','2022-08-20 13:27:37','',NULL),(377,209,'20251129171254',27,'WS085',85,NULL,'',NULL,NULL,0,0,'','2022-08-20 16:01:30','',NULL),(378,227,'20220823083639',10,'T105',105,NULL,'',NULL,NULL,0,0,'','2022-08-20 22:07:33','',NULL),(379,215,'20220821192938',5,'MO202208210005',5,NULL,'',NULL,NULL,0,0,'','2022-08-21 00:51:58','',NULL),(380,214,'20220821094815',1,'M0042',42,NULL,'',NULL,NULL,0,0,'','2022-08-21 09:48:15','',NULL),(381,212,'20251129172407',12,'A0038',38,NULL,'',NULL,NULL,0,0,'','2022-08-21 13:28:13','',NULL),(382,214,'20251129192339',19,'M0061',61,NULL,'',NULL,NULL,0,0,'','2022-08-21 13:31:39','',NULL),(383,217,'20251129172853',16,'TT063',63,NULL,'',NULL,NULL,0,0,'','2022-08-21 13:45:53','',NULL),(384,226,'20220821225220',7,'R20220821007',7,NULL,'',NULL,NULL,0,0,'','2022-08-21 15:16:36','',NULL),(385,215,'20220822234830',19,'MO202208220019',19,NULL,'',NULL,NULL,0,0,'','2022-08-22 08:38:59','',NULL),(386,226,'20220822192029',25,'R20220822025',25,NULL,'',NULL,NULL,0,0,'','2022-08-22 08:48:16','',NULL),(387,219,'20220822090456',1,'PROCESS140',140,NULL,'',NULL,NULL,0,0,'','2022-08-22 09:04:56','',NULL),(388,219,'20220822090503',1,'PROCESS152',152,NULL,'',NULL,NULL,0,0,'','2022-08-22 09:05:03','',NULL),(389,206,'20241106221223',18,'ITEM_TYPE_0103',103,NULL,'',NULL,NULL,0,0,'','2022-08-22 09:11:56','',NULL),(390,229,'20220822155824',7,'RTV20220822007',7,NULL,'',NULL,NULL,0,0,'','2022-08-22 09:13:49','',NULL),(391,207,'20220822100442',1,'C00153',153,NULL,'',NULL,NULL,0,0,'','2022-08-22 10:04:42','',NULL),(392,207,'20220822102252',5,'C00167',167,NULL,'',NULL,NULL,0,0,'','2022-08-22 10:05:02','',NULL),(393,207,'20251201144010',36,'C00203',203,NULL,'',NULL,NULL,0,0,'','2022-08-22 10:22:53','',NULL),(394,210,'20220823083833',3,'WH139',139,NULL,'',NULL,NULL,0,0,'','2022-08-22 14:53:46','',NULL),(395,225,'20220822154721',1,'IQC20220822001',1,NULL,'',NULL,NULL,0,0,'','2022-08-22 15:47:21','',NULL),(396,226,'20220823203609',20,'R20220823020',20,NULL,'',NULL,NULL,0,0,'','2022-08-23 00:41:07','',NULL),(397,215,'20220823200644',52,'MO202208230052',52,NULL,'',NULL,NULL,0,0,'','2022-08-23 07:51:01','',NULL),(398,210,'20251129172343',26,'WH165',165,NULL,'',NULL,NULL,0,0,'','2022-08-23 08:38:34','',NULL),(399,229,'20220823205401',5,'RTV20220823005',5,NULL,'',NULL,NULL,0,0,'','2022-08-23 08:43:32','',NULL),(400,227,'20251202005433',33,'T138',138,NULL,'',NULL,NULL,0,0,'','2022-08-23 08:58:07','',NULL),(401,225,'20220823192837',7,'IQC20220823007',7,NULL,'',NULL,NULL,0,0,'','2022-08-23 09:47:54','',NULL),(402,236,'20220823173612',17,'IF2022082312',51,NULL,'',NULL,NULL,0,0,'','2022-08-23 10:41:04','',NULL),(403,208,'20251129171243',22,'V00070',70,NULL,'',NULL,NULL,0,0,'','2022-08-23 15:09:35','',NULL),(404,236,'20220823192141',10,'IF2022082341',154,NULL,'',NULL,NULL,0,0,'','2022-08-23 19:08:33','',NULL),(405,236,'20251129171116',25,'IF2025112916161',161,NULL,'',NULL,NULL,0,0,'','2022-08-23 19:21:45','',NULL),(406,215,'20220828084935',6,'MO202208280006',6,NULL,'',NULL,NULL,0,0,'','2022-08-28 08:36:52','',NULL),(407,237,'20220829224554',4,'IPQC202208290004',4,NULL,'',NULL,NULL,0,0,'','2022-08-29 22:09:01','',NULL),(408,225,'20220831211548',3,'IQC20220831003',3,NULL,'',NULL,NULL,0,0,'','2022-08-31 20:57:09','',NULL),(409,238,'20220901212705',4,'OQC20220901004',4,NULL,'',NULL,NULL,0,0,'','2022-09-01 20:35:11','',NULL),(410,226,'20220902104056',4,'R20220902004',4,NULL,'',NULL,NULL,0,0,'','2022-09-02 10:36:07','',NULL),(411,233,'20220902104302',1,'ISSUE20220902001',1,NULL,'',NULL,NULL,0,0,'','2022-09-02 10:43:02','',NULL),(412,239,'20220904223417',10,'PBACK20220904010',10,NULL,'',NULL,NULL,0,0,'','2022-09-03 23:50:32','',NULL),(413,237,'20220909211934',1,'IPQC202209090001',1,NULL,'',NULL,NULL,0,0,'','2022-09-09 21:19:38','',NULL),(414,226,'20220910111422',2,'R20220910002',2,NULL,'',NULL,NULL,0,0,'','2022-09-10 10:57:18','',NULL),(415,226,'20220912232033',1,'R20220912001',1,NULL,'',NULL,NULL,0,0,'','2022-09-12 23:20:33','',NULL),(416,226,'20220913223354',1,'R20220913001',1,NULL,'',NULL,NULL,0,0,'','2022-09-13 22:33:54','',NULL),(417,233,'20220913225049',2,'ISSUE20220913002',2,NULL,'',NULL,NULL,0,0,'','2022-09-13 22:35:02','',NULL),(418,240,'20220915232017',1,'RT202209150001',1,NULL,'',NULL,NULL,0,0,'','2022-09-15 23:20:17','',NULL),(419,226,'20220916212404',1,'R20220916001',1,NULL,'',NULL,NULL,0,0,'','2022-09-16 21:24:06','',NULL),(420,241,'20220923105914',1,'PR20220923001',1,NULL,'',NULL,NULL,0,0,'','2022-09-23 10:59:14','',NULL),(421,215,'20220926212817',2,'MO202209260002',2,NULL,'',NULL,NULL,0,0,'','2022-09-26 21:27:05','',NULL),(422,215,'20220927112106',2,'MO202209270002',2,NULL,'',NULL,NULL,0,0,'','2022-09-27 10:25:50','',NULL),(423,226,'20220927131833',2,'R20220927002',2,NULL,'',NULL,NULL,0,0,'','2022-09-27 13:15:57','',NULL),(424,242,'20220928220423',2,'REP2022002',2,NULL,'',NULL,NULL,0,0,'','2022-09-28 22:02:26','',NULL),(425,243,'20221005194837',3,'PS20221005003',3,NULL,'',NULL,NULL,0,0,'','2022-10-05 19:46:57','',NULL),(426,233,'20221006132703',1,'ISSUE20221006001',1,NULL,'',NULL,NULL,0,0,'','2022-10-06 13:27:03','',NULL),(427,244,'20221006214134',1,'RS20221006001',1,NULL,'',NULL,NULL,0,0,'','2022-10-06 21:41:34','',NULL),(428,245,'20221011233528',7,'PACK202210110007',7,NULL,'',NULL,NULL,0,0,'','2022-10-11 01:23:50','',NULL),(429,240,'20221015152217',1,'RT202210150001',1,NULL,'',NULL,NULL,0,0,'','2022-10-15 15:22:17','',NULL),(430,226,'20241107220824',1,'R20241107001',1,NULL,'',NULL,NULL,0,0,'','2024-11-07 22:08:24','',NULL),(431,241,'20241107221822',1,'PR20241107001',1,NULL,'',NULL,NULL,0,0,'','2024-11-07 22:18:22','',NULL),(432,229,'20241107223515',1,'RTV20241107001',1,NULL,'',NULL,NULL,0,0,'','2024-11-07 22:35:15','',NULL),(433,233,'20241107230103',4,'ISSUE20241107004',4,NULL,'',NULL,NULL,0,0,'','2024-11-07 22:41:28','',NULL),(434,215,'20241107224201',1,'MO202411070001',1,NULL,'',NULL,NULL,0,0,'','2024-11-07 22:42:01','',NULL),(435,243,'20241108163232',1,'PS20241108001',1,NULL,'',NULL,NULL,0,0,'','2024-11-08 16:32:32','',NULL),(436,245,'20241108164429',1,'PACK202411080001',1,NULL,'',NULL,NULL,0,0,'','2024-11-08 16:44:29','',NULL),(437,231,'20241108170104',1,'PLAN2024001',1,NULL,'',NULL,NULL,0,0,'','2024-11-08 17:01:04','',NULL),(438,242,'20241108170727',1,'REP2024001',1,NULL,'',NULL,NULL,0,0,'','2024-11-08 17:07:27','',NULL),(439,215,'20241108171839',1,'MO202411080001',1,NULL,'',NULL,NULL,0,0,'','2024-11-08 17:18:39','',NULL),(440,228,'20241113112617',2,'PLAN2024002',2,NULL,'',NULL,NULL,0,0,'','2024-11-08 17:23:23','',NULL),(441,226,'20241115143456',2,'R20241115002',2,NULL,'',NULL,NULL,0,0,'','2024-11-15 14:34:19','',NULL),(442,240,'20241115144003',1,'RT202411150001',1,NULL,'',NULL,NULL,0,0,'','2024-11-15 14:40:03','',NULL),(443,241,'20241115144129',1,'PR20241115001',1,NULL,'',NULL,NULL,0,0,'','2024-11-15 14:41:29','',NULL),(444,244,'20241115144419',1,'RS20241115001',1,NULL,'',NULL,NULL,0,0,'','2024-11-15 14:44:19','',NULL),(445,215,'20241115145906',1,'MO202411150001',1,NULL,'',NULL,NULL,0,0,'','2024-11-15 14:59:06','',NULL),(446,221,'20241115151040',1,'TASK20240001',1,NULL,'',NULL,NULL,0,0,'','2024-11-15 15:10:40','',NULL),(447,223,'20241115162325',1,'QCT2024001',1,NULL,'',NULL,NULL,0,0,'','2024-11-15 16:23:25','',NULL),(448,225,'20241115162805',2,'IQC20241115002',2,NULL,'',NULL,NULL,0,0,'','2024-11-15 16:25:16','',NULL),(449,237,'20241115163044',1,'IPQC202411150001',1,NULL,'',NULL,NULL,0,0,'','2024-11-15 16:30:44','',NULL),(450,238,'20241115163312',1,'OQC20241115001',1,NULL,'',NULL,NULL,0,0,'','2024-11-15 16:33:12','',NULL),(451,245,'20251129172632',3,'PACK202511290003',3,NULL,'',NULL,NULL,0,0,'','2025-11-29 15:04:20','',NULL),(452,231,'20251129172840',3,'PLAN2025003',3,NULL,'',NULL,NULL,0,0,'','2025-11-29 15:07:36','',NULL),(453,242,'20251129172733',2,'REP2025002',2,NULL,'',NULL,NULL,0,0,'','2025-11-29 15:08:38','',NULL),(454,225,'20251129172956',3,'IQC20251129003',3,NULL,'',NULL,NULL,0,0,'','2025-11-29 15:12:22','',NULL),(455,237,'20251129173026',5,'IPQC202511290005',5,NULL,'',NULL,NULL,0,0,'','2025-11-29 15:13:53','',NULL),(456,238,'20251129173056',3,'OQC20251129003',3,NULL,'',NULL,NULL,0,0,'','2025-11-29 15:15:10','',NULL),(457,247,'20251129171722',2,'IR20251129002',2,NULL,'',NULL,NULL,0,0,'','2025-11-29 17:01:08','',NULL),(458,250,'20251129172157',4,'RI20251129004',4,NULL,'',NULL,NULL,0,0,'','2025-11-29 17:01:18','',NULL),(459,251,'20251129172449',3,'PS20251129003',3,NULL,'',NULL,NULL,0,0,'','2025-11-29 17:01:30','',NULL),(460,249,'20251129171733',1,'RV20251129001',1,NULL,'',NULL,NULL,0,0,'','2025-11-29 17:17:33','',NULL),(461,248,'20251129173553',1,'PR20251129001',1,NULL,'',NULL,NULL,0,0,'','2025-11-29 17:35:53','',NULL),(462,252,'20251129181354',2,'RS20251129002',2,NULL,'',NULL,NULL,0,0,'','2025-11-29 17:36:09','',NULL),(463,233,'20251130101121',1,'ISSUE20251130001',1,NULL,'',NULL,NULL,0,0,'','2025-11-30 10:11:21','',NULL),(464,215,'20251130191339',22,'MO202511300022',22,NULL,'',NULL,NULL,0,0,'','2025-11-30 11:13:39','',NULL),(465,221,'20251130220530',10,'TASK20250010',10,NULL,'',NULL,NULL,0,0,'','2025-11-30 20:36:32','',NULL),(466,254,'20251201000935',2,'QD20251201002',2,NULL,'',NULL,NULL,0,0,'','2025-12-01 00:09:20','',NULL),(467,223,'20251201152047',8,'QCT2025008',8,NULL,'',NULL,NULL,0,0,'','2025-12-01 09:00:58','',NULL),(468,225,'20251201152112',1,'IQC20251201001',1,NULL,'',NULL,NULL,0,0,'','2025-12-01 15:21:12','',NULL),(469,228,'20251201220631',7,'PLAN2025007',7,NULL,'',NULL,NULL,0,0,'','2025-12-01 20:33:36','',NULL);
/*!40000 ALTER TABLE `sys_auto_code_result` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_auto_code_rule`
--

DROP TABLE IF EXISTS `sys_auto_code_rule`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_auto_code_rule` (
  `rule_id` bigint NOT NULL AUTO_INCREMENT COMMENT '规则ID',
  `rule_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '规则编码',
  `rule_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '规则名称',
  `rule_desc` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '描述',
  `max_length` int DEFAULT NULL COMMENT '最大长度',
  `is_padded` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '是否补齐',
  `padded_char` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '补齐字符',
  `padded_method` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT 'L' COMMENT '补齐方式',
  `enable_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'Y' COMMENT '是否启用',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`rule_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=257 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='编码生成规则表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_auto_code_rule`
--

LOCK TABLES `sys_auto_code_rule` WRITE;
/*!40000 ALTER TABLE `sys_auto_code_rule` DISABLE KEYS */;
INSERT INTO `sys_auto_code_rule` VALUES (206,'ITEM_TYPE_CODE','物料分类编码',NULL,14,'N',NULL,'L','Y',NULL,NULL,NULL,0,0,'admin','2022-04-26 23:01:09','',NULL),(207,'CLIENT_CODE','客户编码规则',NULL,6,'N',NULL,'L','Y',NULL,NULL,NULL,0,0,'admin','2022-05-06 21:20:29','',NULL),(208,'VENDOR_CODE','供应商编码规则',NULL,6,'N',NULL,'L','Y',NULL,NULL,NULL,0,0,'admin','2022-05-06 22:50:13','',NULL),(209,'WORKSHOP_CODE','车间编码生成规则',NULL,5,'N',NULL,'L','Y',NULL,NULL,NULL,0,0,'admin','2022-05-07 17:48:52','',NULL),(210,'WAREHOUSE_CODE','仓库编码规则',NULL,5,'N',NULL,'L','Y',NULL,NULL,NULL,0,0,'admin','2022-05-07 21:59:51','',NULL),(211,'LOCATION_CODE','库区编码生成规则',NULL,4,'N',NULL,'L','Y',NULL,NULL,NULL,0,0,'admin','2022-05-08 14:49:56','',NULL),(212,'AREA_CODE','库位编码规则',NULL,5,'N',NULL,'L','Y',NULL,NULL,NULL,0,0,'admin','2022-05-08 18:38:08','',NULL),(213,'MACHINERY_TYPE_CODE','设备类型编码规则',NULL,10,'N',NULL,'L','Y',NULL,NULL,NULL,0,0,'admin','2022-05-08 19:46:09','',NULL),(214,'MACHINERY_CODE','设备编码规则',NULL,13,'N',NULL,'L','Y',NULL,NULL,NULL,0,0,'admin','2022-05-08 21:26:39','admin','2022-08-23 09:15:17'),(215,'WORKORDER_CODE','生产工单编码规则1',NULL,14,'N',NULL,'L','Y',NULL,NULL,NULL,0,0,'admin','2022-05-09 11:39:59','admin','2022-08-20 09:12:40'),(216,'WORKSTATION_CODE','工作站编码规则',NULL,6,'N',NULL,'L','Y',NULL,NULL,NULL,0,0,'admin','2022-05-10 21:55:24','',NULL),(217,'TOOL_TYPE_CODE','工装夹具类型编码',NULL,5,'N',NULL,'L','Y',NULL,NULL,NULL,0,0,'admin','2022-05-11 00:21:37','',NULL),(218,'TOOL_CODE','工装夹具编码规则',NULL,6,'N',NULL,'L','Y',NULL,NULL,NULL,0,0,'admin','2022-05-11 22:07:17','',NULL),(219,'PROCESS_CODE','工序编码规则',NULL,10,'N',NULL,'L','Y',NULL,NULL,NULL,0,0,'admin','2022-05-12 00:09:45','',NULL),(220,'ROUTE_CODE','工艺流程编码规则',NULL,5,'N',NULL,'L','Y',NULL,NULL,NULL,0,0,'admin','2022-05-12 23:06:36','',NULL),(221,'TASK_CODE','生产任务编码规则',NULL,12,'N',NULL,'L','Y',NULL,NULL,NULL,0,0,'admin','2022-05-15 18:22:29','',NULL),(222,'QC_INDEX_CODE','QC_INDEX_CODE','QC Index Auto Code Rule',13,'N',NULL,'L','Y','',NULL,NULL,0,0,'admin','2025-12-01 08:26:22','',NULL),(223,'QC_TEMPLATE_CODE','检测模板编码规则',NULL,10,'N',NULL,'L','Y',NULL,NULL,NULL,0,0,'admin','2022-05-17 22:43:08','',NULL),(224,'DEFECT_CODE','常见缺陷编码',NULL,5,'N',NULL,'L','Y',NULL,NULL,NULL,0,0,'admin','2022-05-19 11:33:27','',NULL),(225,'QC_IQC_CODE','来料检验单编码规则',NULL,14,'N',NULL,'L','Y',NULL,NULL,NULL,0,0,'admin','2022-05-19 16:28:07','',NULL),(226,'ITEMRECPT_CODE','物料入库单编码规则',NULL,12,'N',NULL,'L','Y',NULL,NULL,NULL,0,0,'admin','2022-05-22 20:51:29','admin','2022-05-22 20:53:12'),(227,'CAL_TEAM_CODE','班组编码规则',NULL,4,'N',NULL,'L','Y',NULL,NULL,NULL,0,0,'admin','2022-06-06 19:54:22','',NULL),(228,'CAL_PLAN_CODE','排班计划编号',NULL,11,'N',NULL,'L','Y',NULL,NULL,NULL,0,0,'admin','2022-06-06 22:08:10','',NULL),(229,'WM_RTVENDOR_CODE','供应商退货单编码',NULL,14,'N',NULL,'L','Y',NULL,NULL,NULL,0,0,'admin','2022-06-13 15:48:07','',NULL),(230,'SUBJECT_CODE','设备点检保养项目编码',NULL,6,'N',NULL,'L','Y',NULL,NULL,NULL,0,0,'admin','2022-06-16 20:27:54','',NULL),(231,'CHECKPLAN_CODE','点检编码规则',NULL,11,'N',NULL,'L','Y',NULL,NULL,NULL,0,0,'admin','2022-06-16 21:50:00','',NULL),(232,'BATCH_CODE','批次规则',NULL,11,'N',NULL,'L','Y',NULL,NULL,NULL,0,0,'admin','2022-07-14 12:02:10','',NULL),(233,'ISSUE_CODE','生产领料单编码',NULL,16,'N',NULL,'L','Y',NULL,NULL,NULL,0,0,'admin','2022-07-17 19:32:10','admin','2022-07-17 19:32:57'),(234,'1','2',NULL,1,'Y','3','L','Y',NULL,NULL,NULL,0,0,'admin','2022-07-29 16:34:20','',NULL),(236,'ITEM_CODE','物料规则',NULL,10,'N','32','L','Y',NULL,NULL,NULL,0,0,'admin','2022-08-19 10:44:20','admin','2022-08-19 11:26:02'),(237,'IPQC_CODE','过程检验单编码',NULL,16,'N',NULL,'L','Y',NULL,NULL,NULL,0,0,'admin','2022-08-29 22:07:13','',NULL),(238,'OQC_CODE','出货编码规则',NULL,14,'N',NULL,'L','Y',NULL,NULL,NULL,0,0,'admin','2022-09-01 20:30:31','',NULL),(239,'PBACK_CODE','生产退料单编码','生产退料单编码',16,'N','0','L','Y',NULL,NULL,NULL,0,0,'admin','2022-09-03 23:47:11','admin','2022-09-03 23:47:57'),(240,'RTISSUE_CODE','生产退库单编号规则',NULL,14,'N',NULL,'L','Y',NULL,NULL,NULL,0,0,'admin','2022-09-15 23:18:40','admin','2022-09-15 23:19:04'),(241,'PRODUCTRECPT_CODE','产品入库单编码规则',NULL,13,'N',NULL,'L','Y',NULL,NULL,NULL,0,0,'admin','2022-09-23 10:57:47','',NULL),(242,'REPAIR_CODE','维修工单编号规则',NULL,10,'N',NULL,'L','Y',NULL,NULL,NULL,0,0,'admin','2022-09-28 21:59:54','',NULL),(243,'PRODUCTSALSE_CODE','销售出库单编号',NULL,13,'N',NULL,'L','Y',NULL,NULL,NULL,0,0,'admin','2022-10-05 19:45:35','',NULL),(244,'RTSALSE_CODE','销售退货单编码规则',NULL,13,'N',NULL,'L','Y',NULL,NULL,NULL,0,0,'admin','2022-10-06 21:40:18','',NULL),(245,'PACKAGE_CODE','装箱单编码规则',NULL,16,'N',NULL,'L','Y',NULL,NULL,NULL,0,0,'admin','2022-10-11 01:22:08','',NULL),(246,'FEEDBACK_CODE','报工单',NULL,10,'N',NULL,'L','Y',NULL,NULL,NULL,0,0,'admin','2024-11-15 15:23:34','admin','2024-11-15 18:05:42'),(247,'ITEM_RECPT_CODE','Item Receipt Code',NULL,13,'N',NULL,'L','Y','',NULL,NULL,0,0,'admin','2025-11-29 16:40:07','',NULL),(248,'PRODUCT_RECPT_CODE','Product Receipt Code',NULL,13,'N',NULL,'L','Y','',NULL,NULL,0,0,'admin','2025-11-29 16:40:22','',NULL),(249,'RT_VENDOR_CODE','RT Vendor Code',NULL,13,'N',NULL,'L','Y','',NULL,NULL,0,0,'admin','2025-11-29 16:40:22','',NULL),(250,'RT_ISSUE_CODE','RT Issue Code',NULL,13,'N',NULL,'L','Y','',NULL,NULL,0,0,'admin','2025-11-29 16:40:22','',NULL),(251,'PRODUCT_SALSE_CODE','Product Salse Code',NULL,13,'N',NULL,'L','Y','',NULL,NULL,0,0,'admin','2025-11-29 16:40:22','',NULL),(252,'RT_SALSE_CODE','RT Salse Code',NULL,13,'N',NULL,'L','Y','',NULL,NULL,0,0,'admin','2025-11-29 16:40:22','',NULL),(254,'QC_DEFECT_CODE','QC_DEFECT_CODE','QC Defect Auto Code Rule',13,'N',NULL,'L','Y','',NULL,NULL,0,0,'admin','2025-12-01 00:08:56','',NULL),(255,'QC_INDEX_CODE','QC_INDEX_CODE','QC Index Auto Code Rule',13,'N',NULL,'L','Y','',NULL,NULL,0,0,'admin','2025-12-01 08:26:22','',NULL),(256,'QC_TEMPLATE_CODE','QC_TEMPLATE_CODE','QC Template Auto Code Rule',13,'N',NULL,'L','Y','',NULL,NULL,0,0,'admin','2025-12-01 08:58:18','',NULL);
/*!40000 ALTER TABLE `sys_auto_code_rule` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_config`
--

DROP TABLE IF EXISTS `sys_config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_config` (
  `config_id` int NOT NULL AUTO_INCREMENT COMMENT '参数主键',
  `config_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '参数名称',
  `config_key` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '参数键名',
  `config_value` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '参数键值',
  `config_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT 'N' COMMENT '系统内置（Y是 N否）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`config_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=100 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='参数配置表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_config`
--

LOCK TABLES `sys_config` WRITE;
/*!40000 ALTER TABLE `sys_config` DISABLE KEYS */;
INSERT INTO `sys_config` VALUES (1,'主框架页-默认皮肤样式名称','sys.index.skinName','skin-blue','Y','admin','2024-11-01 09:39:14','',NULL,'蓝色 skin-blue、绿色 skin-green、紫色 skin-purple、红色 skin-red、黄色 skin-yellow'),(2,'用户管理-账号初始密码','sys.user.initPassword','123456','Y','admin','2024-11-01 09:39:14','',NULL,'初始化密码 123456'),(3,'主框架页-侧边栏主题','sys.index.sideTheme','theme-dark','Y','admin','2024-11-01 09:39:14','',NULL,'深色主题theme-dark，浅色主题theme-light'),(4,'账号自助-验证码开关','sys.account.captchaOnOff','true','Y','admin','2024-11-01 09:39:14','',NULL,'是否开启验证码功能（true开启，false关闭）'),(5,'账号自助-是否开启用户注册功能','sys.account.registerUser','false','Y','admin','2024-11-01 09:39:14','',NULL,'是否开启注册用户功能（true开启，false关闭）');
/*!40000 ALTER TABLE `sys_config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_dept`
--

DROP TABLE IF EXISTS `sys_dept`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_dept` (
  `dept_id` bigint NOT NULL AUTO_INCREMENT COMMENT '部门id',
  `parent_id` bigint DEFAULT '0' COMMENT '父部门id',
  `ancestors` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '祖级列表',
  `dept_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '部门名称',
  `order_num` int DEFAULT '0' COMMENT '显示顺序',
  `leader` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '负责人',
  `phone` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '联系电话',
  `email` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '邮箱',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '0' COMMENT '部门状态（0正常 1停用）',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`dept_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=200 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='部门表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_dept`
--

LOCK TABLES `sys_dept` WRITE;
/*!40000 ALTER TABLE `sys_dept` DISABLE KEYS */;
INSERT INTO `sys_dept` VALUES (100,0,'0','XX科技公司',0,'XX','15888888888','XX@qq.com','0','0','admin','2024-11-01 09:39:13','xt','2024-11-06 17:55:29'),(101,100,'0,100','青岛总公司',1,'青岛','15888888888','qd@qq.com','0','0','admin','2024-11-01 09:39:13','xt','2024-11-06 17:55:19'),(102,100,'0,100','长沙分公司',2,'若依','15888888888','ry@qq.com','0','0','admin','2024-11-01 09:39:13','',NULL),(103,101,'0,100,101','研发部门',1,'若依','15888888888','ry@qq.com','0','0','admin','2024-11-01 09:39:13','',NULL),(104,101,'0,100,101','市场部门',2,'若依','15888888888','ry@qq.com','0','0','admin','2024-11-01 09:39:13','',NULL),(105,101,'0,100,101','测试部门',3,'若依','15888888888','ry@qq.com','0','0','admin','2024-11-01 09:39:13','',NULL),(106,101,'0,100,101','财务部门',4,'若依','15888888888','ry@qq.com','0','0','admin','2024-11-01 09:39:13','',NULL),(107,101,'0,100,101','运维部门',5,'若依','15888888888','ry@qq.com','0','0','admin','2024-11-01 09:39:13','',NULL),(108,102,'0,100,102','市场部门',1,'若依','15888888888','ry@qq.com','0','0','admin','2024-11-01 09:39:13','',NULL),(109,102,'0,100,102','财务部门',2,'若依','15888888888','ry@qq.com','0','0','admin','2024-11-01 09:39:13','',NULL);
/*!40000 ALTER TABLE `sys_dept` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_dict_data`
--

DROP TABLE IF EXISTS `sys_dict_data`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_dict_data` (
  `dict_code` bigint NOT NULL AUTO_INCREMENT COMMENT '字典编码',
  `dict_sort` int DEFAULT '0' COMMENT '字典排序',
  `dict_label` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '字典标签',
  `dict_value` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '字典键值',
  `dict_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '字典类型',
  `css_class` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '样式属性（其他样式扩展）',
  `list_class` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '表格回显样式',
  `is_default` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT 'N' COMMENT '是否默认（Y是 N否）',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`dict_code`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=200 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='字典数据表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_dict_data`
--

LOCK TABLES `sys_dict_data` WRITE;
/*!40000 ALTER TABLE `sys_dict_data` DISABLE KEYS */;
INSERT INTO `sys_dict_data` VALUES (1,1,'男','0','sys_user_sex','','info','Y','0','admin','2022-04-07 00:29:32','admin','2022-08-19 20:53:31','性别男'),(2,2,'女','1','sys_user_sex','','','N','0','admin','2022-04-07 00:29:32','',NULL,'性别女'),(3,3,'未知','2','sys_user_sex','','','N','0','admin','2022-04-07 00:29:32','',NULL,'性别未知'),(4,1,'显示','0','sys_show_hide','','primary','Y','0','admin','2022-04-07 00:29:32','',NULL,'显示菜单'),(5,2,'隐藏','1','sys_show_hide','','danger','N','0','admin','2022-04-07 00:29:32','',NULL,'隐藏菜单'),(6,1,'正常','0','sys_normal_disable','','primary','Y','0','admin','2022-04-07 00:29:32','',NULL,'正常状态'),(7,2,'停用','1','sys_normal_disable','','danger','N','0','admin','2022-04-07 00:29:32','',NULL,'停用状态'),(8,1,'正常','0','sys_job_status','','primary','Y','0','admin','2022-04-07 00:29:32','',NULL,'正常状态'),(9,2,'暂停','1','sys_job_status','','danger','N','0','admin','2022-04-07 00:29:32','',NULL,'停用状态'),(10,1,'默认','DEFAULT','sys_job_group','','','Y','0','admin','2022-04-07 00:29:32','',NULL,'默认分组'),(11,2,'系统','SYSTEM','sys_job_group','','','N','0','admin','2022-04-07 00:29:32','',NULL,'系统分组'),(12,1,'是','Y','sys_yes_no','','primary','Y','0','admin','2022-04-07 00:29:32','',NULL,'系统默认是'),(13,2,'否','N','sys_yes_no','','danger','N','0','admin','2022-04-07 00:29:32','',NULL,'系统默认否'),(14,1,'通知','1','sys_notice_type','','warning','Y','0','admin','2022-04-07 00:29:32','',NULL,'通知'),(15,2,'公告','2','sys_notice_type','','success','N','0','admin','2022-04-07 00:29:32','',NULL,'公告'),(16,1,'正常','0','sys_notice_status','','primary','Y','0','admin','2022-04-07 00:29:32','',NULL,'正常状态'),(17,2,'关闭','1','sys_notice_status','','danger','N','0','admin','2022-04-07 00:29:32','',NULL,'关闭状态'),(18,1,'新增','1','sys_oper_type','','info','N','0','admin','2022-04-07 00:29:32','',NULL,'新增操作'),(19,2,'修改','2','sys_oper_type','','info','N','0','admin','2022-04-07 00:29:32','',NULL,'修改操作'),(20,3,'删除','3','sys_oper_type','','danger','N','0','admin','2022-04-07 00:29:32','',NULL,'删除操作'),(21,4,'授权','4','sys_oper_type','','primary','N','0','admin','2022-04-07 00:29:32','',NULL,'授权操作'),(22,5,'导出','5','sys_oper_type','','warning','N','0','admin','2022-04-07 00:29:32','',NULL,'导出操作'),(23,6,'导入','6','sys_oper_type','','warning','N','0','admin','2022-04-07 00:29:32','',NULL,'导入操作'),(24,7,'强退','7','sys_oper_type','','danger','N','0','admin','2022-04-07 00:29:32','',NULL,'强退操作'),(25,8,'生成代码','8','sys_oper_type','','warning','N','0','admin','2022-04-07 00:29:32','',NULL,'生成操作'),(26,9,'清空数据','9','sys_oper_type','','danger','N','0','admin','2022-04-07 00:29:32','',NULL,'清空操作'),(27,1,'成功','0','sys_common_status','','primary','N','0','admin','2022-04-07 00:29:32','',NULL,'正常状态'),(28,2,'失败','1','sys_common_status','','danger','N','0','admin','2022-04-07 00:29:32','',NULL,'停用状态'),(100,1,'物料','ITEM','mes_item_product',NULL,'default','N','0','admin','2022-04-16 16:34:46','',NULL,NULL),(101,2,'产品','PRODUCT','mes_item_product',NULL,'default','N','0','admin','2022-04-16 16:35:02','',NULL,NULL),(102,1,'输入字符','INPUTCHAR','sys_autocode_parttype',NULL,'default','N','0','admin','2022-04-26 15:33:47','',NULL,NULL),(103,2,'当前日期时间','NOWDATE','sys_autocode_parttype',NULL,'default','N','0','admin','2022-04-26 15:34:07','',NULL,NULL),(104,3,'固定字符','FIXCHAR','sys_autocode_parttype',NULL,'default','N','0','admin','2022-04-26 15:34:27','',NULL,NULL),(105,4,'流水号','SERIALNO','sys_autocode_parttype',NULL,'default','N','0','admin','2022-04-26 15:34:53','',NULL,NULL),(106,1,'按年','YEAR','sys_autocode_cyclemethod',NULL,'default','N','0','admin','2022-04-26 15:35:17','',NULL,NULL),(107,2,'按月','MONTH','sys_autocode_cyclemethod',NULL,'default','N','0','admin','2022-04-26 15:35:29','admin','2022-04-26 15:35:55',NULL),(108,3,'按天','DAY','sys_autocode_cyclemethod',NULL,'default','N','0','admin','2022-04-26 15:36:13','',NULL,NULL),(109,4,'按小时','HOUR','sys_autocode_cyclemethod',NULL,'default','N','0','admin','2022-04-26 15:36:34','',NULL,NULL),(110,5,'按分钟','MINUTE','sys_autocode_cyclemethod',NULL,'default','N','0','admin','2022-04-26 15:36:59','',NULL,NULL),(111,6,'按传入字符','OTHER','sys_autocode_cyclemethod',NULL,'default','N','0','admin','2022-04-26 15:37:19','',NULL,NULL),(112,1,'企业客户','ENTERPRISE','mes_client_type',NULL,'default','N','0','admin','2022-05-06 20:54:37','',NULL,NULL),(113,2,'个人','PERSON','mes_client_type',NULL,'default','N','0','admin','2022-05-06 20:55:00','',NULL,NULL),(114,1,'优质供应商','A','mes_vendor_level',NULL,'default','N','0','admin','2022-05-06 22:45:52','',NULL,NULL),(115,2,'正常','B','mes_vendor_level',NULL,'default','N','0','admin','2022-05-06 22:46:02','',NULL,NULL),(116,3,'重点关注','C','mes_vendor_level',NULL,'default','N','0','admin','2022-05-06 22:46:15','',NULL,NULL),(117,4,'劣质供应商','D','mes_vendor_level',NULL,'default','N','0','admin','2022-05-06 22:46:41','',NULL,NULL),(118,5,'黑名单','E','mes_vendor_level',NULL,'default','N','0','admin','2022-05-06 22:46:54','',NULL,NULL),(119,1,'草稿','PREPARE','mes_order_status',NULL,'default','N','0','admin','2022-05-09 10:35:34','',NULL,NULL),(120,2,'已确认','CONFIRMED','mes_order_status',NULL,'default','N','0','admin','2022-05-09 10:36:37','',NULL,NULL),(121,3,'审批中','APPROVING','mes_order_status',NULL,'default','N','0','admin','2022-05-09 10:39:30','',NULL,NULL),(122,4,'已审批','APPROVED','mes_order_status',NULL,'default','N','0','admin','2022-05-09 10:39:45','',NULL,NULL),(123,5,'已完成','FINISHED','mes_order_status',NULL,'default','N','0','admin','2022-05-09 10:40:07','',NULL,NULL),(124,1,'客户订单','ORDER','mes_workorder_sourcetype',NULL,'default','N','0','admin','2022-05-09 11:23:47','',NULL,NULL),(125,2,'库存备货','STORE','mes_workorder_sourcetype',NULL,'default','N','0','admin','2022-05-09 11:24:04','admin','2022-05-09 11:24:24',NULL),(126,1,'定期维护','REGULAR','mes_mainten_type',NULL,'default','N','0','admin','2022-05-10 23:40:57','',NULL,NULL),(127,2,'按使用次数维护','USAGE','mes_mainten_type',NULL,'default','N','0','admin','2022-05-10 23:41:31','',NULL,NULL),(128,1,'在库','STORE','mes_tool_status',NULL,'default','N','0','admin','2022-05-11 20:51:13','',NULL,NULL),(129,2,'被领用','ISSUE','mes_tool_status',NULL,'default','N','0','admin','2022-05-11 20:51:36','',NULL,NULL),(130,3,'报废','SCRAP','mes_tool_status',NULL,'default','N','0','admin','2022-05-11 20:52:02','',NULL,NULL),(131,4,'维修中','REPARE','mes_tool_status',NULL,'default','N','0','admin','2022-05-11 20:52:20','',NULL,NULL),(132,1,'S-to-S','SS','mes_link_type',NULL,'default','N','0','admin','2022-05-13 21:51:28','',NULL,NULL),(133,2,'F-to-F','FF','mes_link_type',NULL,'default','N','0','admin','2022-05-13 21:51:51','',NULL,NULL),(134,3,'S-to-F','SF','mes_link_type',NULL,'default','N','0','admin','2022-05-13 21:52:05','',NULL,NULL),(135,4,'F-to-S','FS','mes_link_type',NULL,'default','N','0','admin','2022-05-13 21:52:21','',NULL,NULL),(136,1,'秒','SECOND','mes_time_type',NULL,'default','N','0','admin','2022-05-14 08:41:14','',NULL,NULL),(137,2,'分钟','MINUTE','mes_time_type',NULL,'default','N','0','admin','2022-05-14 08:41:25','',NULL,NULL),(138,3,'小时','HOUR','mes_time_type',NULL,'default','N','0','admin','2022-05-14 08:41:46','',NULL,NULL),(139,4,'天','DAY','mes_time_type',NULL,'default','N','0','admin','2022-05-14 08:41:57','',NULL,NULL),(140,5,'周','WEEK','mes_time_type',NULL,'default','N','0','admin','2022-05-14 08:42:12','',NULL,NULL),(141,6,'月','MONTH','mes_time_type',NULL,'default','N','0','admin','2022-05-14 08:42:26','',NULL,NULL),(142,1,'尺寸','SIZE','mes_index_type',NULL,'default','N','0','admin','2022-05-17 21:26:34','',NULL,NULL),(143,2,'外观','APPEARANCE','mes_index_type',NULL,'default','N','0','admin','2022-05-17 21:28:19','',NULL,NULL),(144,3,'重量','WEIGHT','mes_index_type',NULL,'default','N','0','admin','2022-05-17 21:28:31','',NULL,NULL),(145,4,'性能','PERFORMANCE','mes_index_type',NULL,'default','N','0','admin','2022-05-17 21:29:28','',NULL,NULL),(146,5,'成分','COMPONENT','mes_index_type',NULL,'default','N','0','admin','2022-05-17 21:30:34','',NULL,NULL),(147,1,'[来料检验]','IQC','mes_qc_type',NULL,'default','N','0','admin','2022-05-18 09:38:58','admin','2022-05-18 10:38:43',NULL),(148,2,'[首检]','FIRST','mes_qc_type',NULL,'default','N','0','admin','2022-05-18 09:39:19','admin','2022-09-08 22:22:34',NULL),(149,3,'[末检]','FINAL','mes_qc_type',NULL,'default','N','0','admin','2022-05-18 09:39:46','admin','2022-09-08 22:22:39',NULL),(150,4,'[巡检]','PATROL','mes_qc_type',NULL,'default','N','0','admin','2022-05-18 09:40:05','admin','2022-09-08 22:22:55',NULL),(151,5,'[成品检验]','FQC','mes_qc_type',NULL,'default','N','0','admin','2022-05-18 09:40:27','admin','2022-05-18 10:39:08',NULL),(152,6,'[发货检验]','OQC','mes_qc_type',NULL,'default','N','0','admin','2022-05-18 09:40:52','admin','2022-05-18 10:39:14',NULL),(153,1,'致命缺陷','CR','mes_defect_level',NULL,'default','N','0','admin','2022-05-19 10:24:05','',NULL,NULL),(154,2,'严重缺陷','MAJ','mes_defect_level',NULL,'default','N','0','admin','2022-05-19 10:24:20','',NULL,NULL),(155,3,'轻微缺陷','MIN','mes_defect_level',NULL,'default','N','0','admin','2022-05-19 10:24:33','',NULL,NULL),(156,1,'检验通过','ACCEPT','mes_qc_result',NULL,'default','N','0','admin','2022-05-19 16:38:07','',NULL,NULL),(157,2,'检验不通过','REJECT','mes_qc_result',NULL,'default','N','0','admin','2022-05-19 16:38:22','',NULL,NULL),(159,1,'白班','SINGLE','mes_shift_type',NULL,'default','N','0','admin','2022-06-06 21:33:56','admin','2022-06-06 21:35:05',NULL),(160,2,'两班倒','SHIFT_TWO','mes_shift_type',NULL,'default','N','0','admin','2022-06-06 21:34:19','',NULL,NULL),(161,3,'三班倒','SHIFT_THREE','mes_shift_type',NULL,'default','N','0','admin','2022-06-06 21:34:38','admin','2022-06-06 21:34:45',NULL),(162,1,'按天','DAY','mes_shift_method',NULL,'default','N','0','admin','2022-06-06 21:39:51','',NULL,NULL),(163,2,'按周','WEEK','mes_shift_method',NULL,'default','N','0','admin','2022-06-06 21:40:14','',NULL,NULL),(164,3,'按月','MONTH','mes_shift_method',NULL,'default','N','0','admin','2022-06-06 21:40:31','',NULL,NULL),(165,4,'按季度','QUARTER','mes_shift_method',NULL,'default','N','0','admin','2022-06-06 21:40:55','',NULL,NULL),(166,1,'注塑','ZS','mes_calendar_type',NULL,'default','N','0','admin','2022-06-08 13:27:23','admin','2022-06-11 21:05:57',NULL),(167,2,'机加工','CNC','mes_calendar_type',NULL,'default','N','0','admin','2022-06-08 13:27:35','',NULL,NULL),(168,3,'组装','ZZ','mes_calendar_type',NULL,'default','N','0','admin','2022-06-08 13:27:55','',NULL,NULL),(169,4,'仓库','CK','mes_calendar_type',NULL,'default','N','0','admin','2022-06-08 13:28:24','',NULL,NULL),(170,1,'设备点检','CHECK','mes_dvsubject_type',NULL,'default','N','0','admin','2022-06-16 16:50:51','',NULL,NULL),(171,2,'设备保养','MAINTEN','mes_dvsubject_type',NULL,'default','N','0','admin','2022-06-16 16:51:19','',NULL,NULL),(172,1,'小时','HOUR','mes_cycle_type',NULL,'default','N','0','admin','2022-06-16 20:47:54','',NULL,NULL),(173,2,'天','DAY','mes_cycle_type',NULL,'default','N','0','admin','2022-06-16 20:49:07','',NULL,NULL),(174,3,'周','WEEK','mes_cycle_type',NULL,'default','N','0','admin','2022-06-16 20:49:21','',NULL,NULL),(175,4,'月','MONTH','mes_cycle_type',NULL,'default','N','0','admin','2022-06-16 20:49:32','',NULL,NULL),(176,5,'季度','QUARTER','mes_cycle_type',NULL,'default','N','0','admin','2022-06-16 20:50:00','',NULL,NULL),(177,6,'年','YEAR','mes_cycle_type',NULL,'default','N','0','admin','2022-06-16 20:50:22','',NULL,NULL),(178,1,'设备点检计划','CHECK','dv_plan_type',NULL,'default','N','0','admin','2022-06-19 17:03:44','',NULL,NULL),(179,2,'设备保养计划','MAINTEN','dv_plan_type',NULL,'default','N','0','admin','2022-06-19 17:03:56','',NULL,NULL),(180,1,'QR二维码','QR_CODE','mes_barcode_formart',NULL,'default','N','0','admin','2022-08-01 11:06:50','',NULL,NULL),(181,2,'EAN码','EAN_CODE','mes_barcode_formart',NULL,'default','N','0','admin','2022-08-01 11:07:40','',NULL,NULL),(182,3,'UPC码','UPC_CODE','mes_barcode_formart',NULL,'default','N','0','admin','2022-08-01 11:07:58','admin','2022-08-01 11:08:03',NULL),(183,1,'物料产品条码','ITEM','mes_barcode_type',NULL,'default','N','0','admin','2022-08-01 11:09:07','',NULL,NULL),(184,2,'小包装条码','BOX_SMALL','mes_barcode_type',NULL,'default','N','0','admin','2022-08-01 11:10:19','',NULL,NULL),(185,3,'库存条码','STOCK','mes_barcode_type',NULL,'default','N','0','admin','2022-08-01 11:10:40','',NULL,NULL),(186,1,'修复成功','SUCCESS','mes_repair_result',NULL,'default','N','0','admin','2022-08-06 11:27:48','',NULL,NULL),(187,2,'报废','SCRAP','mes_repair_result',NULL,'default','N','0','admin','2022-08-06 11:28:18','',NULL,NULL),(188,0,'汉族','0','nation_type',NULL,'default','N','0','admin','2022-08-15 14:26:52','admin','2022-08-15 14:27:35',NULL),(189,1,'首检','FIRST','mes_ipqc_type',NULL,'default','N','0','admin','2022-08-29 20:19:20','',NULL,NULL),(190,2,'末检','FINAL','mes_ipqc_type',NULL,'default','N','0','admin','2022-08-29 20:19:38','',NULL,NULL),(191,3,'自检','SELF','mes_ipqc_type',NULL,'default','N','0','admin','2022-08-29 20:19:52','admin','2022-08-29 20:19:57',NULL),(192,4,'巡检','PATROL','mes_ipqc_type',NULL,'default','N','0','admin','2022-08-29 20:20:13','',NULL,NULL),(193,5,'点检','CHECK','mes_ipqc_type',NULL,'default','N','0','admin','2022-08-29 20:20:28','',NULL,NULL),(194,6,'终检','FQC','mes_ipqc_type',NULL,'default','N','0','admin','2022-08-29 20:20:44','admin','2022-08-29 20:58:07',NULL),(195,1,'自行报工','SELF','mes_feedback_type',NULL,'default','N','0','admin','2022-10-02 15:52:45','',NULL,NULL),(196,2,'统一报工','UNI','mes_feedback_type',NULL,'default','N','0','admin','2022-10-02 15:53:03','',NULL,NULL),(197,1,'停机','STOP','mes_machinery_status',NULL,'default','N','0','admin','2022-10-09 19:24:34','',NULL,NULL),(198,2,'生产中','WORKING','mes_machinery_status',NULL,'default','N','0','admin','2022-10-09 19:24:54','',NULL,NULL),(199,3,'维修中','REPAIR','mes_machinery_status',NULL,'default','N','0','admin','2022-10-09 19:25:28','',NULL,NULL);
/*!40000 ALTER TABLE `sys_dict_data` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_dict_type`
--

DROP TABLE IF EXISTS `sys_dict_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_dict_type` (
  `dict_id` bigint NOT NULL AUTO_INCREMENT COMMENT '字典主键',
  `dict_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '字典名称',
  `dict_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '字典类型',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`dict_id`) USING BTREE,
  UNIQUE KEY `dict_type` (`dict_type`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=129 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='字典类型表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_dict_type`
--

LOCK TABLES `sys_dict_type` WRITE;
/*!40000 ALTER TABLE `sys_dict_type` DISABLE KEYS */;
INSERT INTO `sys_dict_type` VALUES (1,'用户性别','sys_user_sex','0','admin','2022-04-07 00:29:32','',NULL,'用户性别列表'),(2,'菜单状态','sys_show_hide','0','admin','2022-04-07 00:29:32','',NULL,'菜单状态列表'),(3,'系统开关','sys_normal_disable','0','admin','2022-04-07 00:29:32','',NULL,'系统开关列表'),(4,'任务状态','sys_job_status','0','admin','2022-04-07 00:29:32','',NULL,'任务状态列表'),(5,'任务分组','sys_job_group','0','admin','2022-04-07 00:29:32','',NULL,'任务分组列表'),(6,'系统是否','sys_yes_no','0','admin','2022-04-07 00:29:32','',NULL,'系统是否列表'),(7,'通知类型','sys_notice_type','0','admin','2022-04-07 00:29:32','',NULL,'通知类型列表'),(8,'通知状态','sys_notice_status','0','admin','2022-04-07 00:29:32','',NULL,'通知状态列表'),(9,'操作类型','sys_oper_type','0','admin','2022-04-07 00:29:32','',NULL,'操作类型列表'),(10,'系统状态','sys_common_status','0','admin','2022-04-07 00:29:32','',NULL,'登录状态列表'),(100,'物料or产品','mes_item_product','0','admin','2022-04-16 16:34:20','',NULL,NULL),(101,'编码规则组成类型','sys_autocode_parttype','0','admin','2022-04-26 15:32:42','',NULL,NULL),(102,'编码规则组成循环方式','sys_autocode_cyclemethod','0','admin','2022-04-26 15:33:02','',NULL,NULL),(103,'客户类型','mes_client_type','0','admin','2022-05-06 20:53:28','',NULL,NULL),(104,'供应商级别','mes_vendor_level','0','admin','2022-05-06 22:44:56','admin','2022-05-06 22:45:35',NULL),(105,'单据状态【通用】','mes_order_status','0','admin','2022-05-09 10:34:41','admin','2022-05-09 10:35:10',NULL),(106,'生产工单来源','mes_workorder_sourcetype','0','admin','2022-05-09 11:23:22','',NULL,NULL),(107,'维护类型表','mes_mainten_type','0','admin','2022-05-10 23:40:36','',NULL,NULL),(108,'工装夹具状态','mes_tool_status','0','admin','2022-05-11 20:50:46','',NULL,NULL),(109,'工序关系类型','mes_link_type','0','admin','2022-05-13 21:50:44','',NULL,NULL),(110,'时间单位','mes_time_type','0','admin','2022-05-14 08:40:53','',NULL,NULL),(111,'检测项类型','mes_index_type','0','admin','2022-05-17 21:26:05','',NULL,NULL),(112,'检测类型','mes_qc_type','0','admin','2022-05-18 09:38:32','',NULL,NULL),(113,'缺陷等级','mes_defect_level','0','admin','2022-05-19 10:23:38','',NULL,NULL),(114,'检验结果','mes_qc_result','0','admin','2022-05-19 16:37:45','',NULL,NULL),(116,'倒班方式','mes_shift_type','0','admin','2022-06-06 21:33:17','',NULL,NULL),(117,'轮班方式','mes_shift_method','0','admin','2022-06-06 21:39:26','',NULL,NULL),(118,'排班类型','mes_calendar_type','0','admin','2022-06-08 13:26:56','',NULL,NULL),(119,'设备点检保养项目类型','mes_dvsubject_type','0','admin','2022-06-16 16:50:14','admin','2022-06-16 16:50:29',NULL),(120,'设备点检频率','mes_cycle_type','0','admin','2022-06-16 20:47:19','admin','2022-06-16 20:51:22',NULL),(121,'设备点检保养计划类型','dv_plan_type','0','admin','2022-06-19 17:03:18','admin','2022-06-19 17:04:17',NULL),(122,'条码格式','mes_barcode_formart','0','admin','2022-08-01 11:05:54','admin','2022-08-01 11:06:15',NULL),(123,'条码类型','mes_barcode_type','0','admin','2022-08-01 11:08:27','',NULL,NULL),(124,'维修结果','mes_repair_result','0','admin','2022-08-06 11:27:05','',NULL,NULL),(125,'民族','nation_type','0','admin','2022-08-15 14:25:55','admin','2022-08-15 14:26:34','民族'),(126,'过程质量检验类型','mes_ipqc_type','0','admin','2022-08-29 20:18:48','admin','2022-08-29 20:18:59',NULL),(127,'生产报工类型','mes_feedback_type','0','admin','2022-10-02 15:51:21','',NULL,NULL),(128,'设备状态','mes_machinery_status','0','admin','2022-10-09 19:23:54','',NULL,NULL);
/*!40000 ALTER TABLE `sys_dict_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_job`
--

DROP TABLE IF EXISTS `sys_job`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_job` (
  `job_id` bigint NOT NULL AUTO_INCREMENT COMMENT '任务ID',
  `job_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '' COMMENT '任务名称',
  `job_group` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'DEFAULT' COMMENT '任务组名',
  `invoke_target` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调用目标字符串',
  `cron_expression` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT 'cron执行表达式',
  `misfire_policy` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '3' COMMENT '计划执行错误策略（1立即执行 2执行一次 3放弃执行）',
  `concurrent` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '1' COMMENT '是否并发执行（0允许 1禁止）',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '0' COMMENT '状态（0正常 1暂停）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注信息',
  PRIMARY KEY (`job_id`,`job_name`,`job_group`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=100 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='定时任务调度表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_job`
--

LOCK TABLES `sys_job` WRITE;
/*!40000 ALTER TABLE `sys_job` DISABLE KEYS */;
INSERT INTO `sys_job` VALUES (1,'系统默认（无参）','DEFAULT','ryTask.ryNoParams','0/10 * * * * ?','3','1','1','admin','2024-11-01 09:39:14','',NULL,''),(2,'系统默认（有参）','DEFAULT','ryTask.ryParams(\'ry\')','0/15 * * * * ?','3','1','1','admin','2024-11-01 09:39:14','',NULL,''),(3,'系统默认（多参）','DEFAULT','ryTask.ryMultipleParams(\'ry\', true, 2000L, 316.50D, 100)','0/20 * * * * ?','3','1','1','admin','2024-11-01 09:39:14','',NULL,'');
/*!40000 ALTER TABLE `sys_job` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_job_log`
--

DROP TABLE IF EXISTS `sys_job_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_job_log` (
  `job_log_id` bigint NOT NULL AUTO_INCREMENT COMMENT '任务日志ID',
  `job_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '任务名称',
  `job_group` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '任务组名',
  `invoke_target` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调用目标字符串',
  `job_message` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '日志信息',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '0' COMMENT '执行状态（0正常 1失败）',
  `exception_info` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '异常信息',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`job_log_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='定时任务调度日志表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_job_log`
--

LOCK TABLES `sys_job_log` WRITE;
/*!40000 ALTER TABLE `sys_job_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `sys_job_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_logininfor`
--

DROP TABLE IF EXISTS `sys_logininfor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_logininfor` (
  `info_id` bigint NOT NULL AUTO_INCREMENT COMMENT '访问ID',
  `user_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '用户账号',
  `ipaddr` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '登录IP地址',
  `login_location` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '登录地点',
  `browser` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '浏览器类型',
  `os` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '操作系统',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '0' COMMENT '登录状态（0成功 1失败）',
  `msg` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '提示消息',
  `login_time` datetime DEFAULT NULL COMMENT '访问时间',
  PRIMARY KEY (`info_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=167 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='系统访问记录';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_logininfor`
--

LOCK TABLES `sys_logininfor` WRITE;
/*!40000 ALTER TABLE `sys_logininfor` DISABLE KEYS */;
INSERT INTO `sys_logininfor` VALUES (100,'admin','127.0.0.1','内网IP','Chrome 12','Windows 10','0','登录成功','2024-11-01 20:36:49'),(101,'admin','127.0.0.1','内网IP','Chrome 13','Windows 10','0','登录成功','2024-11-05 17:16:07'),(102,'admin','127.0.0.1','内网IP','Chrome 13','Windows 10','0','登录成功','2024-11-05 17:58:29'),(103,'admin','127.0.0.1','内网IP','Chrome 13','Windows 10','0','登录成功','2024-11-05 21:16:29'),(104,'admin','127.0.0.1','内网IP','Chrome 13','Windows 10','0','登录成功','2024-11-05 21:51:26'),(105,'admin','127.0.0.1','内网IP','Chrome 13','Windows 10','0','登录成功','2024-11-06 10:55:43'),(106,'admin','127.0.0.1','内网IP','Chrome 13','Windows 10','0','登录成功','2024-11-06 15:17:34'),(107,'admin','127.0.0.1','内网IP','Chrome 13','Windows 10','0','登录成功','2024-11-06 17:47:55'),(108,'admin','127.0.0.1','内网IP','Chrome 13','Windows 10','0','退出成功','2024-11-06 17:50:46'),(109,'ry','127.0.0.1','内网IP','Chrome 13','Windows 10','0','登录成功','2024-11-06 17:50:55'),(110,'ry','127.0.0.1','内网IP','Chrome 13','Windows 10','0','退出成功','2024-11-06 17:51:26'),(111,'xt','127.0.0.1','内网IP','Chrome 13','Windows 10','0','登录成功','2024-11-06 17:52:07'),(112,'xt','127.0.0.1','内网IP','Chrome 13','Windows 10','0','退出成功','2024-11-06 17:59:31'),(113,'admin','127.0.0.1','内网IP','Chrome 13','Windows 10','0','登录成功','2024-11-06 17:59:37'),(114,'admin','127.0.0.1','内网IP','Chrome 13','Windows 10','0','登录成功','2024-11-06 22:02:52'),(115,'admin','127.0.0.1','内网IP','Chrome 13','Windows 10','1','验证码错误','2024-11-07 21:48:20'),(116,'admin','127.0.0.1','内网IP','Chrome 13','Windows 10','0','登录成功','2024-11-07 21:48:24'),(117,'admin','127.0.0.1','内网IP','Chrome 12','Windows 10','0','登录成功','2024-11-08 14:58:44'),(118,'admin','127.0.0.1','内网IP','Chrome 12','Windows 10','0','退出成功','2024-11-08 15:01:09'),(119,'admin','127.0.0.1','内网IP','Chrome 12','Windows 10','0','退出成功','2024-11-08 15:01:09'),(120,'admin','127.0.0.1','内网IP','Chrome 12','Windows 10','1','验证码错误','2024-11-08 15:08:26'),(121,'admin','127.0.0.1','内网IP','Chrome 12','Windows 10','0','登录成功','2024-11-08 15:08:31'),(122,'admin','127.0.0.1','内网IP','Chrome 12','Windows 10','0','登录成功','2024-11-08 16:22:49'),(123,'admin','127.0.0.1','内网IP','Chrome 13','Windows 10','0','登录成功','2024-11-12 10:27:23'),(124,'admin','127.0.0.1','内网IP','Chrome 13','Windows 10','0','登录成功','2024-11-12 14:02:32'),(125,'admin','127.0.0.1','内网IP','Chrome 13','Windows 10','0','登录成功','2024-11-12 15:12:52'),(126,'admin','127.0.0.1','内网IP','Chrome 13','Windows 10','0','登录成功','2024-11-13 09:32:11'),(127,'admin','127.0.0.1','内网IP','Chrome 13','Windows 10','0','登录成功','2024-11-13 10:19:27'),(128,'admin','127.0.0.1','内网IP','Chrome 13','Windows 10','0','登录成功','2024-11-13 15:05:23'),(129,'admin','127.0.0.1','内网IP','Chrome 13','Windows 10','0','登录成功','2024-11-13 16:13:24'),(130,'admin','127.0.0.1','内网IP','Chrome 13','Windows 10','0','登录成功','2024-11-15 14:29:06'),(131,'admin','127.0.0.1','内网IP','Chrome 13','Windows 10','0','登录成功','2024-11-15 17:34:19'),(132,'admin','127.0.0.1','内网IP','Chrome 13','Windows 10','0','登录成功','2024-11-16 21:15:43'),(133,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','0','登录成功','2025-11-05 17:23:30'),(134,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','0','登录成功','2025-11-29 08:32:49'),(135,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','0','登录成功','2025-11-29 14:00:29'),(136,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','0','登录成功','2025-11-29 18:14:05'),(137,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','0','登录成功','2025-11-29 19:23:04'),(138,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','1','验证码错误','2025-11-29 20:43:36'),(139,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','0','登录成功','2025-11-29 20:43:42'),(140,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','0','登录成功','2025-11-29 20:50:26'),(141,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','1','验证码错误','2025-11-29 21:05:09'),(142,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','1','验证码错误','2025-11-29 21:05:14'),(143,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','0','登录成功','2025-11-29 21:05:17'),(144,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','0','登录成功','2025-11-30 00:17:19'),(145,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','0','登录成功','2025-11-30 10:11:00'),(146,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','0','登录成功','2025-11-30 11:02:01'),(147,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','0','退出成功','2025-11-30 11:42:54'),(148,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','0','登录成功','2025-11-30 11:43:41'),(149,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','0','登录成功','2025-11-30 13:01:12'),(150,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','0','登录成功','2025-11-30 14:55:53'),(151,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','0','退出成功','2025-11-30 15:08:48'),(152,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','1','验证码错误','2025-11-30 15:09:28'),(153,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','1','验证码错误','2025-11-30 15:09:32'),(154,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','0','登录成功','2025-11-30 15:09:36'),(155,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','1','验证码已失效','2025-11-30 15:55:44'),(156,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','0','登录成功','2025-11-30 15:55:48'),(157,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','0','登录成功','2025-11-30 18:57:29'),(158,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','0','登录成功','2025-11-30 20:12:20'),(159,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','0','登录成功','2025-11-30 22:04:55'),(160,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','0','登录成功','2025-11-30 23:00:38'),(161,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','0','登录成功','2025-12-01 08:16:16'),(162,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','0','登录成功','2025-12-01 14:39:26'),(163,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','0','登录成功','2025-12-01 19:09:33'),(164,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','0','登录成功','2025-12-01 20:22:25'),(165,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','0','登录成功','2025-12-01 22:00:40'),(166,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','0','登录成功','2025-12-02 00:04:58');
/*!40000 ALTER TABLE `sys_logininfor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_menu`
--

DROP TABLE IF EXISTS `sys_menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_menu` (
  `menu_id` bigint NOT NULL AUTO_INCREMENT COMMENT '菜单ID',
  `menu_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '菜单名称',
  `parent_id` bigint DEFAULT '0' COMMENT '父菜单ID',
  `order_num` int DEFAULT '0' COMMENT '显示顺序',
  `path` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '路由地址',
  `component` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '组件路径',
  `query` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '路由参数',
  `is_frame` int DEFAULT '1' COMMENT '是否为外链（0是 1否）',
  `is_cache` int DEFAULT '0' COMMENT '是否缓存（0缓存 1不缓存）',
  `menu_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '菜单类型（M目录 C菜单 F按钮）',
  `visible` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '菜单状态（0显示 1隐藏）',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '菜单状态（0正常 1停用）',
  `perms` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '权限标识',
  `icon` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '#' COMMENT '菜单图标',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '备注',
  PRIMARY KEY (`menu_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2256 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='菜单权限表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_menu`
--

LOCK TABLES `sys_menu` WRITE;
/*!40000 ALTER TABLE `sys_menu` DISABLE KEYS */;
INSERT INTO `sys_menu` VALUES (1,'系统管理',0,1,'system',NULL,'',1,0,'M','0','0','','system','admin','2022-04-07 00:29:31','',NULL,'系统管理目录'),(2,'系统监控',0,2,'monitor',NULL,'',1,0,'M','0','0','','monitor','admin','2022-04-07 00:29:31','',NULL,'系统监控目录'),(3,'系统工具',0,3,'tool',NULL,'',1,0,'M','0','0','','tool','admin','2022-04-07 00:29:31','',NULL,'系统工具目录'),(100,'用户管理',2210,4,'user','system/user/index','',1,0,'C','0','0','system:user:list','user','admin','2022-04-07 00:29:31','admin','2022-08-13 21:41:42','用户管理菜单'),(101,'角色管理',2210,3,'role','system/role/index','',1,0,'C','0','0','system:role:list','peoples','admin','2022-04-07 00:29:31','admin','2022-08-13 21:42:03','角色管理菜单'),(102,'菜单管理',1,3,'menu','system/menu/index','',1,0,'C','0','0','system:menu:list','tree-table','admin','2022-04-07 00:29:31','',NULL,'菜单管理菜单'),(103,'部门管理',2210,1,'dept','system/dept/index','',1,0,'C','0','0','system:dept:list','tree','admin','2022-04-07 00:29:31','admin','2022-08-13 21:42:27','部门管理菜单'),(104,'岗位管理',2210,2,'post','system/post/index','',1,0,'C','0','0','system:post:list','post','admin','2022-04-07 00:29:31','admin','2022-08-13 21:42:38','岗位管理菜单'),(105,'字典管理',1,6,'dict','system/dict/index','',1,0,'C','0','0','system:dict:list','dict','admin','2022-04-07 00:29:31','',NULL,'字典管理菜单'),(106,'参数设置',1,7,'config','system/config/index','',1,0,'C','0','0','system:config:list','edit','admin','2022-04-07 00:29:31','',NULL,'参数设置菜单'),(107,'通知公告',1,8,'notice','system/notice/index','',1,0,'C','0','0','system:notice:list','message','admin','2022-04-07 00:29:31','',NULL,'通知公告菜单'),(108,'日志管理',1,9,'log','','',1,0,'M','0','0','','log','admin','2022-04-07 00:29:31','',NULL,'日志管理菜单'),(109,'在线用户',2,1,'online','monitor/online/index','',1,0,'C','0','0','monitor:online:list','online','admin','2022-04-07 00:29:31','',NULL,'在线用户菜单'),(110,'定时任务',2,2,'job','monitor/job/index','',1,0,'C','0','0','monitor:job:list','job','admin','2022-04-07 00:29:31','',NULL,'定时任务菜单'),(111,'数据监控',2,3,'druid','monitor/druid/index','',1,0,'C','0','0','monitor:druid:list','druid','admin','2022-04-07 00:29:31','',NULL,'数据监控菜单'),(112,'服务监控',2,4,'server','monitor/server/index','',1,0,'C','0','0','monitor:server:list','server','admin','2022-04-07 00:29:31','',NULL,'服务监控菜单'),(113,'缓存监控',2,5,'cache','monitor/cache/index','',1,0,'C','0','0','monitor:cache:list','redis','admin','2022-04-07 00:29:31','',NULL,'缓存监控菜单'),(114,'表单构建',3,1,'build','tool/build/index','',1,0,'C','0','0','tool:build:list','build','admin','2022-04-07 00:29:31','',NULL,'表单构建菜单'),(115,'代码生成',3,2,'gen','tool/gen/index','',1,0,'C','0','0','tool:gen:list','code','admin','2022-04-07 00:29:31','',NULL,'代码生成菜单'),(116,'系统接口',3,3,'swagger','tool/swagger/index','',1,0,'C','0','0','tool:swagger:list','swagger','admin','2022-04-07 00:29:31','',NULL,'系统接口菜单'),(500,'操作日志',108,1,'operlog','monitor/operlog/index','',1,0,'C','0','0','monitor:operlog:list','form','admin','2022-04-07 00:29:31','',NULL,'操作日志菜单'),(501,'登录日志',108,2,'logininfor','monitor/logininfor/index','',1,0,'C','0','0','monitor:logininfor:list','logininfor','admin','2022-04-07 00:29:31','',NULL,'登录日志菜单'),(1001,'用户查询',100,1,'','','',1,0,'F','0','0','system:user:query','#','admin','2022-04-07 00:29:31','',NULL,''),(1002,'用户新增',100,2,'','','',1,0,'F','0','0','system:user:add','#','admin','2022-04-07 00:29:31','',NULL,''),(1003,'用户修改',100,3,'','','',1,0,'F','0','0','system:user:edit','#','admin','2022-04-07 00:29:31','',NULL,''),(1004,'用户删除',100,4,'','','',1,0,'F','0','0','system:user:remove','#','admin','2022-04-07 00:29:31','',NULL,''),(1005,'用户导出',100,5,'','','',1,0,'F','0','0','system:user:export','#','admin','2022-04-07 00:29:31','',NULL,''),(1006,'用户导入',100,6,'','','',1,0,'F','0','0','system:user:import','#','admin','2022-04-07 00:29:31','',NULL,''),(1007,'重置密码',100,7,'','','',1,0,'F','0','0','system:user:resetPwd','#','admin','2022-04-07 00:29:31','',NULL,''),(1008,'角色查询',101,1,'','','',1,0,'F','0','0','system:role:query','#','admin','2022-04-07 00:29:31','',NULL,''),(1009,'角色新增',101,2,'','','',1,0,'F','0','0','system:role:add','#','admin','2022-04-07 00:29:31','',NULL,''),(1010,'角色修改',101,3,'','','',1,0,'F','0','0','system:role:edit','#','admin','2022-04-07 00:29:31','',NULL,''),(1011,'角色删除',101,4,'','','',1,0,'F','0','0','system:role:remove','#','admin','2022-04-07 00:29:31','',NULL,''),(1012,'角色导出',101,5,'','','',1,0,'F','0','0','system:role:export','#','admin','2022-04-07 00:29:31','',NULL,''),(1013,'菜单查询',102,1,'','','',1,0,'F','0','0','system:menu:query','#','admin','2022-04-07 00:29:31','',NULL,''),(1014,'菜单新增',102,2,'','','',1,0,'F','0','0','system:menu:add','#','admin','2022-04-07 00:29:31','',NULL,''),(1015,'菜单修改',102,3,'','','',1,0,'F','0','0','system:menu:edit','#','admin','2022-04-07 00:29:31','',NULL,''),(1016,'菜单删除',102,4,'','','',1,0,'F','0','0','system:menu:remove','#','admin','2022-04-07 00:29:31','',NULL,''),(1017,'部门查询',103,1,'','','',1,0,'F','0','0','system:dept:query','#','admin','2022-04-07 00:29:31','',NULL,''),(1018,'部门新增',103,2,'','','',1,0,'F','0','0','system:dept:add','#','admin','2022-04-07 00:29:31','',NULL,''),(1019,'部门修改',103,3,'','','',1,0,'F','0','0','system:dept:edit','#','admin','2022-04-07 00:29:31','',NULL,''),(1020,'部门删除',103,4,'','','',1,0,'F','0','0','system:dept:remove','#','admin','2022-04-07 00:29:31','',NULL,''),(1021,'岗位查询',104,1,'','','',1,0,'F','0','0','system:post:query','#','admin','2022-04-07 00:29:31','',NULL,''),(1022,'岗位新增',104,2,'','','',1,0,'F','0','0','system:post:add','#','admin','2022-04-07 00:29:31','',NULL,''),(1023,'岗位修改',104,3,'','','',1,0,'F','0','0','system:post:edit','#','admin','2022-04-07 00:29:31','',NULL,''),(1024,'岗位删除',104,4,'','','',1,0,'F','0','0','system:post:remove','#','admin','2022-04-07 00:29:31','',NULL,''),(1025,'岗位导出',104,5,'','','',1,0,'F','0','0','system:post:export','#','admin','2022-04-07 00:29:31','',NULL,''),(1026,'字典查询',105,1,'#','','',1,0,'F','0','0','system:dict:query','#','admin','2022-04-07 00:29:31','',NULL,''),(1027,'字典新增',105,2,'#','','',1,0,'F','0','0','system:dict:add','#','admin','2022-04-07 00:29:31','',NULL,''),(1028,'字典修改',105,3,'#','','',1,0,'F','0','0','system:dict:edit','#','admin','2022-04-07 00:29:31','',NULL,''),(1029,'字典删除',105,4,'#','','',1,0,'F','0','0','system:dict:remove','#','admin','2022-04-07 00:29:31','',NULL,''),(1030,'字典导出',105,5,'#','','',1,0,'F','0','0','system:dict:export','#','admin','2022-04-07 00:29:31','',NULL,''),(1031,'参数查询',106,1,'#','','',1,0,'F','0','0','system:config:query','#','admin','2022-04-07 00:29:31','',NULL,''),(1032,'参数新增',106,2,'#','','',1,0,'F','0','0','system:config:add','#','admin','2022-04-07 00:29:31','',NULL,''),(1033,'参数修改',106,3,'#','','',1,0,'F','0','0','system:config:edit','#','admin','2022-04-07 00:29:31','',NULL,''),(1034,'参数删除',106,4,'#','','',1,0,'F','0','0','system:config:remove','#','admin','2022-04-07 00:29:31','',NULL,''),(1035,'参数导出',106,5,'#','','',1,0,'F','0','0','system:config:export','#','admin','2022-04-07 00:29:31','',NULL,''),(1036,'公告查询',107,1,'#','','',1,0,'F','0','0','system:notice:query','#','admin','2022-04-07 00:29:31','',NULL,''),(1037,'公告新增',107,2,'#','','',1,0,'F','0','0','system:notice:add','#','admin','2022-04-07 00:29:31','',NULL,''),(1038,'公告修改',107,3,'#','','',1,0,'F','0','0','system:notice:edit','#','admin','2022-04-07 00:29:31','',NULL,''),(1039,'公告删除',107,4,'#','','',1,0,'F','0','0','system:notice:remove','#','admin','2022-04-07 00:29:31','',NULL,''),(1040,'操作查询',500,1,'#','','',1,0,'F','0','0','monitor:operlog:query','#','admin','2022-04-07 00:29:31','',NULL,''),(1041,'操作删除',500,2,'#','','',1,0,'F','0','0','monitor:operlog:remove','#','admin','2022-04-07 00:29:31','',NULL,''),(1042,'日志导出',500,4,'#','','',1,0,'F','0','0','monitor:operlog:export','#','admin','2022-04-07 00:29:31','',NULL,''),(1043,'登录查询',501,1,'#','','',1,0,'F','0','0','monitor:logininfor:query','#','admin','2022-04-07 00:29:31','',NULL,''),(1044,'登录删除',501,2,'#','','',1,0,'F','0','0','monitor:logininfor:remove','#','admin','2022-04-07 00:29:31','',NULL,''),(1045,'日志导出',501,3,'#','','',1,0,'F','0','0','monitor:logininfor:export','#','admin','2022-04-07 00:29:31','',NULL,''),(1046,'在线查询',109,1,'#','','',1,0,'F','0','0','monitor:online:query','#','admin','2022-04-07 00:29:31','',NULL,''),(1047,'批量强退',109,2,'#','','',1,0,'F','0','0','monitor:online:batchLogout','#','admin','2022-04-07 00:29:31','',NULL,''),(1048,'单条强退',109,3,'#','','',1,0,'F','0','0','monitor:online:forceLogout','#','admin','2022-04-07 00:29:31','',NULL,''),(1049,'任务查询',110,1,'#','','',1,0,'F','0','0','monitor:job:query','#','admin','2022-04-07 00:29:31','',NULL,''),(1050,'任务新增',110,2,'#','','',1,0,'F','0','0','monitor:job:add','#','admin','2022-04-07 00:29:31','',NULL,''),(1051,'任务修改',110,3,'#','','',1,0,'F','0','0','monitor:job:edit','#','admin','2022-04-07 00:29:31','',NULL,''),(1052,'任务删除',110,4,'#','','',1,0,'F','0','0','monitor:job:remove','#','admin','2022-04-07 00:29:31','',NULL,''),(1053,'状态修改',110,5,'#','','',1,0,'F','0','0','monitor:job:changeStatus','#','admin','2022-04-07 00:29:31','',NULL,''),(1054,'任务导出',110,7,'#','','',1,0,'F','0','0','monitor:job:export','#','admin','2022-04-07 00:29:31','',NULL,''),(1055,'生成查询',115,1,'#','','',1,0,'F','0','0','tool:gen:query','#','admin','2022-04-07 00:29:31','',NULL,''),(1056,'生成修改',115,2,'#','','',1,0,'F','0','0','tool:gen:edit','#','admin','2022-04-07 00:29:31','',NULL,''),(1057,'生成删除',115,3,'#','','',1,0,'F','0','0','tool:gen:remove','#','admin','2022-04-07 00:29:31','',NULL,''),(1058,'导入代码',115,2,'#','','',1,0,'F','0','0','tool:gen:import','#','admin','2022-04-07 00:29:31','',NULL,''),(1059,'预览代码',115,4,'#','','',1,0,'F','0','0','tool:gen:preview','#','admin','2022-04-07 00:29:31','',NULL,''),(1060,'生成代码',115,5,'#','','',1,0,'F','0','0','tool:gen:code','#','admin','2022-04-07 00:29:31','',NULL,''),(2000,'主数据',0,4,'mes/md',NULL,NULL,1,0,'M','0','0','','build','admin','2022-04-16 14:41:55','admin','2022-08-18 11:44:29',''),(2001,'物料产品管理',2000,1,'mditem','mes/md/mditem/index',NULL,1,0,'C','0','0','ms:md:mditem','excel','admin','2022-04-16 14:44:00','admin','2022-05-04 18:13:08',''),(2002,'物料产品分类',2000,2,'itemtype','mes/md/itemtype/index',NULL,1,0,'C','0','0','mes:md:itemtype','nested','admin','2022-04-16 16:03:18','admin','2022-04-16 16:05:56',''),(2003,'编码规则',1,10,'autocodeRule','system/autocode/index',NULL,1,0,'C','0','0','system:autocode:rule','code','admin','2022-04-24 21:43:28','admin','2022-04-24 21:49:31',''),(2004,'编码规则查询',2003,1,'',NULL,NULL,1,0,'F','0','0','system:autocode:rule:list','#','admin','2022-04-24 21:46:05','',NULL,''),(2005,'编码规则新增',2003,2,'',NULL,NULL,1,0,'F','0','0','system:autocode:rule:add','#','admin','2022-04-24 21:46:30','',NULL,''),(2006,'编码规则更新',2003,3,'',NULL,NULL,1,0,'F','0','0','system:autocode:rule:edit','#','admin','2022-04-24 21:46:59','admin','2022-04-24 21:47:42',''),(2007,'编码规则删除',2003,4,'',NULL,NULL,1,0,'F','0','0','system:autocode:rule:remove','#','admin','2022-04-24 21:47:20','',NULL,''),(2008,'新增物料分类',2002,1,'',NULL,NULL,1,0,'F','0','0','mes:md:itemtype:add','#','admin','2022-04-27 16:46:06','admin','2022-08-16 16:15:39',''),(2009,'更新物料分类',2002,2,'',NULL,NULL,1,0,'F','0','0','mes:md:itemtype:edit','#','admin','2022-04-27 16:46:51','',NULL,''),(2010,'删除物料分类',2002,3,'',NULL,NULL,1,0,'F','0','0','mes:md:itemtype:remove','#','admin','2022-04-27 16:47:16','',NULL,''),(2011,'新增物料产品',2001,1,'',NULL,NULL,1,0,'F','0','0','mes:md:mditem:add','#','admin','2022-04-27 16:47:46','admin','2022-08-17 08:56:36',''),(2012,'更新物料产品',2001,2,'',NULL,NULL,1,0,'F','0','0','mes:md:mditem:edit','#','admin','2022-04-27 16:48:11','admin','2022-05-04 18:05:40',''),(2013,'删除物料产品',2001,3,'',NULL,NULL,1,0,'F','0','0','mes:md:mditem:remove','#','admin','2022-04-27 16:48:36','admin','2022-05-04 18:05:55',''),(2014,'计量单位',2000,3,'unitmeasure','mes/md/unitmeasure/index',NULL,1,0,'C','0','0','mes:md:unitmeasure','tab','admin','2022-04-27 18:08:08','admin','2022-04-27 21:27:43',''),(2015,'新增单位',2014,1,'',NULL,NULL,1,0,'F','0','0','mes:md:unitmeasure:add','#','admin','2022-04-27 18:14:06','',NULL,''),(2016,'更新单位',2014,2,'',NULL,NULL,1,0,'F','0','0','mes:md:unitmeasure:edit','#','admin','2022-04-27 18:14:25','',NULL,''),(2017,'删除单位',2014,3,'',NULL,NULL,1,0,'F','0','0','mes:md:unitmeasure:remove','#','admin','2022-04-27 18:14:44','',NULL,''),(2018,'物料明细查看',2001,4,'',NULL,NULL,1,0,'F','0','0','mes:md:mditem:query','#','admin','2022-05-04 17:51:19','admin','2022-05-04 18:06:04',''),(2019,'物料分类明细',2002,4,'',NULL,NULL,1,0,'F','0','0','mes:md:itemtype:query','#','admin','2022-05-04 17:52:22','admin','2022-08-16 16:16:59',''),(2020,'单位明细',2014,4,'',NULL,NULL,1,0,'F','0','0','mes:md:unitmeasure:query','#','admin','2022-05-04 17:54:06','',NULL,''),(2021,'物料产品列表查询',2001,0,'',NULL,NULL,1,0,'F','0','0','mes:md:mditem:list','#','admin','2022-05-04 18:04:36','admin','2022-05-04 18:05:23',''),(2022,'物料分类列表查询',2002,0,'',NULL,NULL,1,0,'F','0','0','mes:md:itemtype:list','#','admin','2022-05-04 18:08:57','',NULL,''),(2023,'单位列表查询',2014,0,'',NULL,NULL,1,0,'F','0','0','mes:md:unitmeasure:list','#','admin','2022-05-04 18:09:25','',NULL,''),(2024,'客户管理',2000,4,'client','mes/md/client/index',NULL,1,0,'C','0','0','mes:md:client','people','admin','2022-05-06 20:37:28','admin','2022-05-06 20:43:03',''),(2025,'客户列表查询',2024,1,'',NULL,NULL,1,0,'F','0','0','mes:md:client:list','#','admin','2022-05-06 20:38:07','',NULL,''),(2026,'客户新增',2024,2,'',NULL,NULL,1,0,'F','0','0','mes:md:client:add','#','admin','2022-05-06 20:38:33','',NULL,''),(2027,'客户编辑',2024,3,'',NULL,NULL,1,0,'F','0','0','mes:md:client:edit','#','admin','2022-05-06 20:38:55','',NULL,''),(2028,'客户明细',2024,4,'',NULL,NULL,1,0,'F','0','0','mes:md:client:query','#','admin','2022-05-06 20:39:23','',NULL,''),(2029,'客户删除',2024,5,'',NULL,NULL,1,0,'F','0','0','mes:md:client:remove','#','admin','2022-05-06 20:39:49','',NULL,''),(2030,'供应商管理',2000,5,'vendor','mes/md/vendor/index',NULL,1,0,'C','0','0','mes:md:vendor','peoples','admin','2022-05-06 22:34:09','',NULL,''),(2031,'供应商列表查询',2030,1,'',NULL,NULL,1,0,'F','0','0','mes:md:vendor:list','#','admin','2022-05-06 22:34:34','',NULL,''),(2032,'供应商查看',2030,2,'',NULL,NULL,1,0,'F','0','0','mes:md:vendor:query','#','admin','2022-05-06 22:35:16','',NULL,''),(2033,'供应商新增',2030,3,'',NULL,NULL,1,0,'F','0','0','mes:md:vendor:add','#','admin','2022-05-06 22:35:38','',NULL,''),(2034,'供应商编辑',2030,4,'',NULL,NULL,1,0,'F','0','0','mes:md:vendor:edit','#','admin','2022-05-06 22:35:59','',NULL,''),(2035,'供应商删除',2030,5,'',NULL,NULL,1,0,'F','0','0','mes:md:vendor:remove','#','admin','2022-05-06 22:36:21','',NULL,''),(2036,'车间设置',2000,6,'workshop','mes/md/workshop/index',NULL,1,0,'C','0','0','mes:md:workshop','zip','admin','2022-05-07 16:40:48','',NULL,''),(2037,'车间列表查询',2036,1,'',NULL,NULL,1,0,'F','0','0','mes:md:workshop:list','#','admin','2022-05-07 16:41:09','',NULL,''),(2038,'车间查看',2036,2,'',NULL,NULL,1,0,'F','0','0','mes:md:workshop:query','#','admin','2022-05-07 16:41:36','',NULL,''),(2039,'车间新增',2036,3,'',NULL,NULL,1,0,'F','0','0','mes:md:workshop:add','#','admin','2022-05-07 16:41:58','',NULL,''),(2040,'车间修改',2036,4,'',NULL,NULL,1,0,'F','0','0','mes:md:workshop:edit','#','admin','2022-05-07 16:42:18','',NULL,''),(2041,'车间删除',2036,5,'',NULL,NULL,1,0,'F','0','0','mes:md:workshop:remove','#','admin','2022-05-07 16:42:39','',NULL,''),(2042,'仓储管理',0,5,'mes/wm',NULL,NULL,1,0,'M','0','0','','zip','admin','2022-05-07 21:06:28','admin','2022-08-13 21:44:45',''),(2043,'仓库设置',2042,1,'warehouse','mes/wm/warehouse/index',NULL,1,0,'C','0','0','mes:wm:warehouse','dict','admin','2022-05-07 21:07:56','',NULL,''),(2044,'仓库清单查询',2043,1,'',NULL,NULL,1,0,'F','0','0','mes:wm:warehouse:list','#','admin','2022-05-07 21:08:25','',NULL,''),(2045,'仓库查看',2043,2,'',NULL,NULL,1,0,'F','0','0','mes:wm:warehouse:query','#','admin','2022-05-07 21:08:56','',NULL,''),(2046,'仓库新增',2043,3,'',NULL,NULL,1,0,'F','0','0','mes:wm:warehouse:add','#','admin','2022-05-07 21:09:29','',NULL,''),(2047,'仓库编辑',2043,4,'',NULL,NULL,1,0,'F','0','0','mes:wm:warehouse:edit','#','admin','2022-05-07 21:09:51','',NULL,''),(2048,'仓库删除',2043,5,'',NULL,NULL,1,0,'F','0','0','mes:wm:warehouse:remove','#','admin','2022-05-07 21:10:13','',NULL,''),(2049,'库区列表查询',2043,6,'',NULL,NULL,1,0,'F','0','0','mes:wm:location:list','#','admin','2022-05-08 18:19:51','',NULL,''),(2050,'库区查看',2043,7,'',NULL,NULL,1,0,'F','0','0','mes:wm:location:query','#','admin','2022-05-08 18:20:28','',NULL,''),(2051,'库区新增',2043,8,'',NULL,NULL,1,0,'F','0','0','mes:wm:location:add','#','admin','2022-05-08 18:20:57','',NULL,''),(2052,'库区编辑',2043,9,'',NULL,NULL,1,0,'F','0','0','mes:wm:location:edit','#','admin','2022-05-08 18:21:23','',NULL,''),(2053,'库区删除',2043,10,'',NULL,NULL,1,0,'F','0','0','mes:wm:location:remove','#','admin','2022-05-08 18:21:57','admin','2022-05-08 18:24:34',''),(2054,'库位列表查询',2043,11,'',NULL,NULL,1,0,'F','0','0','mes:wm:area:list','#','admin','2022-05-08 18:22:30','',NULL,''),(2055,'库位查看',2043,12,'',NULL,NULL,1,0,'F','0','0','mes:wm:area:query','#','admin','2022-05-08 18:22:54','',NULL,''),(2056,'库位新增',2043,13,'',NULL,NULL,1,0,'F','0','0','mes:wm:area:add','#','admin','2022-05-08 18:23:17','',NULL,''),(2057,'库位编辑',2043,14,'',NULL,NULL,1,0,'F','0','0','mes:wm:area:edit','#','admin','2022-05-08 18:23:43','admin','2022-05-08 18:23:53',''),(2058,'库位删除',2043,15,'',NULL,NULL,1,0,'F','0','0','mes:wm:area:remove','#','admin','2022-05-08 18:24:58','',NULL,''),(2059,'设备管理',0,6,'mes/dv',NULL,NULL,1,0,'M','0','0',NULL,'redis','admin','2022-05-08 19:10:32','',NULL,''),(2060,'设备类型设置',2059,1,'machinerytype','mes/dv/machinerytype/index',NULL,1,0,'C','0','0','mes:dv:machinerytype','swagger','admin','2022-05-08 19:11:58','',NULL,''),(2061,'设备类型列表',2060,1,'',NULL,NULL,1,0,'F','0','0','mes:dv:machinerytype:list','#','admin','2022-05-08 19:12:35','',NULL,''),(2062,'设备类型查看',2060,2,'',NULL,NULL,1,0,'F','0','0','mes:dv:machinerytype:query','#','admin','2022-05-08 19:12:58','',NULL,''),(2063,'设备类型新增',2060,3,'',NULL,NULL,1,0,'F','0','0','mes:dv:machinerytype:add','#','admin','2022-05-08 19:13:16','',NULL,''),(2064,'设备类型编辑',2060,4,'',NULL,NULL,1,0,'F','0','0','mes:dv:machinerytype:edit','#','admin','2022-05-08 19:13:33','',NULL,''),(2065,'设备类型删除',2060,5,'',NULL,NULL,1,0,'F','0','0','mes:dv:machinerytype:remove','#','admin','2022-05-08 19:13:59','',NULL,''),(2066,'设备台账',2059,2,'machinery','mes/dv/machinery/index',NULL,1,0,'C','0','0','mes:dv:machinery','system','admin','2022-05-08 21:28:16','',NULL,''),(2067,'设备列表查询',2066,1,'',NULL,NULL,1,0,'F','0','0','mes:dv:machinery:list','#','admin','2022-05-08 21:29:14','',NULL,''),(2068,'设备查看',2066,2,'',NULL,NULL,1,0,'F','0','0','mes:dv:machinery:query','#','admin','2022-05-08 21:29:35','',NULL,''),(2069,'设备新增',2066,3,'',NULL,NULL,1,0,'F','0','0','mes:dv:machinery:add','#','admin','2022-05-08 21:30:00','',NULL,''),(2070,'设备编辑',2066,4,'',NULL,NULL,1,0,'F','0','0','mes:dv:machinery:edit','#','admin','2022-05-08 21:30:16','admin','2022-05-08 21:30:40',''),(2071,'设备删除',2066,5,'',NULL,NULL,1,0,'F','0','0','mes:dv:machinery:remove','#','admin','2022-05-08 21:30:32','',NULL,''),(2072,'生产管理',0,8,'mes/pro',NULL,NULL,1,0,'M','0','0','','switch','admin','2022-05-09 10:58:07','admin','2022-05-11 00:07:21',''),(2073,'生产工单',2072,1,'workorder','mes/pro/workorder/index',NULL,1,0,'C','0','0','mes:pro:workorder','log','admin','2022-05-09 10:59:26','',NULL,''),(2074,'工单列表查询',2073,1,'',NULL,NULL,1,0,'F','0','0','mes:pro:workorder:list','#','admin','2022-05-09 11:00:02','',NULL,''),(2075,'工单查看',2073,2,'',NULL,NULL,1,0,'F','0','0','mes:pro:workorder:query','#','admin','2022-05-09 11:00:24','',NULL,''),(2076,'工单新增',2073,3,'',NULL,NULL,1,0,'F','0','0','mes:pro:workorder:add','#','admin','2022-05-09 11:00:55','',NULL,''),(2077,'工单编辑',2073,4,'',NULL,NULL,1,0,'F','0','0','mes:pro:workorder:edit','#','admin','2022-05-09 11:01:16','',NULL,''),(2078,'工单删除',2073,5,'',NULL,NULL,1,0,'F','0','0','mes:pro:workorder:remove','#','admin','2022-05-09 11:01:38','',NULL,''),(2079,'BOM列表查询',2001,5,'',NULL,NULL,1,0,'F','0','0','mes:md:bom:list','#','admin','2022-05-10 10:17:25','',NULL,''),(2080,'BOM查看',2001,6,'',NULL,NULL,1,0,'F','0','0','mes:md:bom:query','#','admin','2022-05-10 10:17:55','',NULL,''),(2081,'BOM新增',2001,7,'',NULL,NULL,1,0,'F','0','0','mes:md:bom:add','#','admin','2022-05-10 10:18:22','',NULL,''),(2082,'BOM编辑',2001,8,'',NULL,NULL,1,0,'F','0','0','mes:md:bom:edit','#','admin','2022-05-10 10:18:44','',NULL,''),(2083,'BOM删除',2001,9,'',NULL,NULL,1,0,'F','0','0','mes:md:bom:remove','#','admin','2022-05-10 10:19:05','',NULL,''),(2084,'工单BOM列表查询',2073,6,'',NULL,NULL,1,0,'F','0','0','mes:pro:workorderbom:list','#','admin','2022-05-10 16:17:25','',NULL,''),(2085,'工单BOM查看',2073,7,'',NULL,NULL,1,0,'F','0','0','mes:pro:workorderbom:query','#','admin','2022-05-10 16:17:58','',NULL,''),(2086,'工单BOM编辑',2073,8,'',NULL,NULL,1,0,'F','0','0','mes:pro:workorderbom:edit','#','admin','2022-05-10 16:18:28','',NULL,''),(2087,'工单BOM删除',2073,9,'',NULL,NULL,1,0,'F','0','0','mes:pro:workorderbom:remove','#','admin','2022-05-10 16:18:59','',NULL,''),(2088,'工作站',2000,7,'workstation','mes/md/workstation/index',NULL,1,0,'C','0','0','mes:md:workstation','job','admin','2022-05-10 21:44:36','',NULL,''),(2089,'工作站列表查询',2088,1,'',NULL,NULL,1,0,'F','0','0','mes:md:workstation:list','#','admin','2022-05-10 21:45:11','',NULL,''),(2090,'工作站查看',2088,2,'',NULL,NULL,1,0,'F','0','0','mes:md:workstation:query','#','admin','2022-05-10 21:45:32','',NULL,''),(2091,'工作站新增',2088,3,'',NULL,NULL,1,0,'F','0','0','mes:md:workstation:add','#','admin','2022-05-10 21:45:48','',NULL,''),(2092,'工作站编辑',2088,4,'',NULL,NULL,1,0,'F','0','0','mes:md:workstation:edit','#','admin','2022-05-10 21:46:05','',NULL,''),(2093,'工作站删除',2088,5,'',NULL,NULL,1,0,'F','0','0','mes:md:workstation:remove','#','admin','2022-05-10 21:46:28','',NULL,''),(2094,'工作站导出',2088,6,'',NULL,NULL,1,0,'F','0','0','mes:md:workstation:export','#','admin','2022-05-10 21:47:04','',NULL,''),(2095,'工装夹具管理',0,7,'tm',NULL,NULL,1,0,'M','0','0',NULL,'lock','admin','2022-05-11 00:07:13','',NULL,''),(2096,'类型设置',2095,1,'tooltype','mes/tm/tooltype/index',NULL,1,0,'C','0','0','mes:tm:tooltype','tree','admin','2022-05-11 00:08:25','',NULL,''),(2097,'类型列表查询',2096,1,'',NULL,NULL,1,0,'F','0','0','mes:tm:tooltype:list','#','admin','2022-05-11 00:09:01','',NULL,''),(2098,'类型查看',2096,2,'',NULL,NULL,1,0,'F','0','0','mes:tm:tooltype:query','#','admin','2022-05-11 00:09:27','admin','2022-05-11 00:09:48',''),(2099,'类型新增',2096,3,'',NULL,NULL,1,0,'F','0','0','mes:tm:tooltype:add','#','admin','2022-05-11 00:10:14','',NULL,''),(2100,'类型编辑',2096,4,'',NULL,NULL,1,0,'F','0','0','mes:tm:tooltype:edit','#','admin','2022-05-11 00:10:35','',NULL,''),(2101,'类型删除',2096,5,'',NULL,NULL,1,0,'F','0','0','mes:tm:tooltype:remove','#','admin','2022-05-11 00:10:56','',NULL,''),(2102,'工装夹具台账',2095,2,'tool','mes/tm/tool/index',NULL,1,0,'C','0','0','mes:tm:tool','date-range','admin','2022-05-11 21:23:23','',NULL,''),(2103,'工装夹具列表查询',2102,1,'',NULL,NULL,1,0,'F','0','0','mes:tm:tool:list','#','admin','2022-05-11 21:23:53','',NULL,''),(2104,'工装夹具查看',2102,2,'',NULL,NULL,1,0,'F','0','0','mes:tm:tool:query','#','admin','2022-05-11 21:24:15','',NULL,''),(2105,'工装夹具新增',2102,3,'',NULL,NULL,1,0,'F','0','0','mes:tm:tool:add','#','admin','2022-05-11 21:24:35','',NULL,''),(2106,'工装夹具编辑',2102,4,'',NULL,NULL,1,0,'F','0','0','mes:tm:tool:edit','#','admin','2022-05-11 21:24:56','',NULL,''),(2107,'工装夹具删除',2102,5,'',NULL,NULL,1,0,'F','0','0','mes:tm:tool:remove','#','admin','2022-05-11 21:25:23','',NULL,''),(2108,'工装夹具导出',2102,6,'',NULL,NULL,1,0,'F','0','0','mes:tm:tool:export','#','admin','2022-05-11 21:25:46','',NULL,''),(2109,'工序设置',2072,2,'process','mes/pro/process/index',NULL,1,0,'C','0','0','mes:pro:process','druid','admin','2022-05-12 00:03:58','',NULL,''),(2110,'工序列表查询',2109,1,'',NULL,NULL,1,0,'F','0','0','mes:pro:process:list','#','admin','2022-05-12 00:04:23','',NULL,''),(2111,'工序查看',2109,2,'',NULL,NULL,1,0,'F','0','0','mes:pro:process:query','#','admin','2022-05-12 00:04:39','',NULL,''),(2112,'工序新增',2109,3,'',NULL,NULL,1,0,'F','0','0','mes:pro:process:add','#','admin','2022-05-12 00:04:54','',NULL,''),(2113,'工序编辑',2109,4,'',NULL,NULL,1,0,'F','0','0','mes:pro:process:edit','#','admin','2022-05-12 00:05:10','',NULL,''),(2114,'工序删除',2109,5,'',NULL,NULL,1,0,'F','0','0','mes:pro:process:remove','#','admin','2022-05-12 00:05:28','',NULL,''),(2115,'工序导出',2109,6,'',NULL,NULL,1,0,'F','0','0','mes:pro:process:export','#','admin','2022-05-12 00:05:41','',NULL,''),(2116,'工艺流程',2072,3,'proroute','mes/pro/proroute/index',NULL,1,0,'C','0','0','mes:pro:proroute','nested','admin','2022-05-12 23:08:26','',NULL,''),(2117,'工艺流程列表查询',2116,1,'',NULL,NULL,1,0,'F','0','0','mes:pro:proroute:list','#','admin','2022-05-12 23:08:51','',NULL,''),(2118,'工艺流程查看',2116,2,'',NULL,NULL,1,0,'F','0','0','mes:pro:proroute:query','#','admin','2022-05-12 23:09:13','',NULL,''),(2119,'工艺流程新增',2116,3,'',NULL,NULL,1,0,'F','0','0','mes:pro:proroute:add','#','admin','2022-05-12 23:09:36','',NULL,''),(2120,'工艺流程编辑',2116,4,'',NULL,NULL,1,0,'F','0','0','mes:pro:proroute:edit','#','admin','2022-05-12 23:09:53','',NULL,''),(2121,'工艺流程删除',2116,5,'',NULL,NULL,1,0,'F','0','0','mes:pro:proroute:remove','#','admin','2022-05-12 23:10:11','',NULL,''),(2122,'工艺流程导出',2116,6,'',NULL,NULL,1,0,'F','0','0','mes:pro:proroute:export','#','admin','2022-05-12 23:10:31','',NULL,''),(2123,'生产排产',2072,4,'proschedule','mes/pro/schedule/index',NULL,1,0,'C','0','0','mes:pro:schedule','build','admin','2022-05-15 15:01:21','admin','2022-05-15 15:01:36',''),(2124,'质量管理',0,9,'mes/qc',NULL,NULL,1,0,'M','0','0','','time-range','admin','2022-05-17 21:51:23','admin','2022-08-13 21:45:33',''),(2125,'检测项设置',2124,2,'qcindex','mes/qc/qcindex/index',NULL,1,0,'C','0','0','mes:qc:qcindex','checkbox','admin','2022-05-17 21:52:33','admin','2022-05-19 11:26:35',''),(2126,'检测项列表查询',2125,1,'',NULL,NULL,1,0,'F','0','0','mes:qc:qcindex:list','#','admin','2022-05-17 21:53:07','',NULL,''),(2127,'检测项查看',2125,2,'',NULL,NULL,1,0,'F','0','0','mes:qc:qcindex:query','#','admin','2022-05-17 21:53:36','',NULL,''),(2128,'检测项新增',2125,3,'',NULL,NULL,1,0,'F','0','0','mes:qc:qcindex:add','#','admin','2022-05-17 21:54:04','',NULL,''),(2129,'检测项编辑',2125,4,'',NULL,NULL,1,0,'F','0','0','mes:qc:qcindex:edit','#','admin','2022-05-17 21:54:24','',NULL,''),(2130,'检测项删除',2125,5,'',NULL,NULL,1,0,'F','0','0','mes:qc:qcindex:remove','#','admin','2022-05-17 21:54:50','',NULL,''),(2131,'检测项导出',2125,6,'',NULL,NULL,1,0,'F','0','0','mes:qc:qcindex:export','#','admin','2022-05-17 21:55:12','',NULL,''),(2132,'检测模板',2124,3,'qctemplate','mes/qc/qctemplate/index',NULL,1,0,'C','0','0','mes:qc:qctemplate','example','admin','2022-05-17 22:23:48','admin','2022-05-19 11:26:41',''),(2133,'检测模板列表查询',2132,1,'',NULL,NULL,1,0,'F','0','0','mes:qc:qctemplate:list','#','admin','2022-05-17 22:24:05','',NULL,''),(2134,'检测模板查看',2132,2,'',NULL,NULL,1,0,'F','0','0','mes:qc:qctemplate:query','#','admin','2022-05-17 22:24:32','',NULL,''),(2135,'检测模板新增',2132,3,'',NULL,NULL,1,0,'F','0','0','mes:qc:qctemplate:add','#','admin','2022-05-17 22:24:50','',NULL,''),(2136,'检测模板编辑',2132,4,'',NULL,NULL,1,0,'F','0','0','mes:qc:qctemplate:edit','#','admin','2022-05-17 22:25:09','',NULL,''),(2137,'检测模板删除',2132,5,'',NULL,NULL,1,0,'F','0','0','mes:qc:qctemplate:remove','#','admin','2022-05-17 22:25:32','',NULL,''),(2138,'常见缺陷',2124,1,'qcdefect','mes/qc/qcdefect/index',NULL,1,0,'C','0','0','mes:qc:qcdefect','bug','admin','2022-05-19 11:26:15','',NULL,''),(2139,'缺陷列表查询',2138,1,'',NULL,NULL,1,0,'F','0','0','mes:qc:qcdefect:list','#','admin','2022-05-19 11:27:04','',NULL,''),(2140,'缺陷查看',2138,2,'',NULL,NULL,1,0,'F','0','0','mes:qc:qcdefect:query','#','admin','2022-05-19 11:27:28','',NULL,''),(2141,'缺陷新增',2138,3,'',NULL,NULL,1,0,'F','0','0','mes:qc:qcdefect:add','#','admin','2022-05-19 11:27:47','',NULL,''),(2142,'缺陷编辑',2138,4,'',NULL,NULL,1,0,'F','0','0','mes:qc:qcdefect:edit','#','admin','2022-05-19 11:28:11','',NULL,''),(2143,'缺陷删除',2138,5,'',NULL,NULL,1,0,'F','0','0','mes:qc:qcdefect:remove','#','admin','2022-05-19 11:28:31','',NULL,''),(2144,'来料检验',2124,4,'iqc','mes/qc/iqc/iqc',NULL,1,0,'C','0','0','mes:qc:iqc','edit','admin','2022-05-19 16:32:24','',NULL,''),(2145,'来料检验单列表查询',2144,1,'',NULL,NULL,1,0,'F','0','0','mes:qc:iqc:list','#','admin','2022-05-19 16:33:18','',NULL,''),(2146,'来料检验单查看',2144,2,'',NULL,NULL,1,0,'F','0','0','mes:qc:iqc:query','#','admin','2022-05-19 16:33:41','',NULL,''),(2147,'来料检验单新增',2144,3,'',NULL,NULL,1,0,'F','0','0','mes:qc:iqc:add','#','admin','2022-05-19 16:34:01','',NULL,''),(2148,'来料检验单编辑',2144,4,'',NULL,NULL,1,0,'F','0','0','mes:qc:iqc:edit','#','admin','2022-05-19 16:34:19','',NULL,''),(2149,'来料检验单删除',2144,5,'',NULL,NULL,1,0,'F','0','0','mes:qc:iqc:remove','#','admin','2022-05-19 16:34:35','',NULL,''),(2150,'来料检验单导出',2144,6,'',NULL,NULL,1,0,'F','0','0','mes:qc:iqc:export','#','admin','2022-05-19 16:34:56','',NULL,''),(2151,'物料入库单',2042,3,'itemrecpt','mes/wm/itemrecpt/index',NULL,1,0,'C','0','0','mes:wm:itemrecpt','form','admin','2022-05-22 17:35:11','admin','2022-06-14 16:22:12',''),(2152,'物料入库单列表查询',2151,1,'',NULL,NULL,1,0,'F','0','0','mes:wm:itemrecpt:list','#','admin','2022-05-22 17:35:39','',NULL,''),(2153,'物料入库单查看',2151,2,'',NULL,NULL,1,0,'F','0','0','mes:wm:itemrecpt:query','#','admin','2022-05-22 17:35:53','',NULL,''),(2154,'物料入库单新增',2151,3,'',NULL,NULL,1,0,'F','0','0','mes:wm:itemrecpt:add','#','admin','2022-05-22 17:36:09','',NULL,''),(2155,'物料入库单编辑',2151,4,'',NULL,NULL,1,0,'F','0','0','mes:wm:itemrecpt:edit','#','admin','2022-05-22 17:36:23','',NULL,''),(2156,'物料入库单删除',2151,5,'',NULL,NULL,1,0,'F','0','0','mes:wm:itemrecpt:remove','#','admin','2022-05-22 17:36:39','',NULL,''),(2157,'库存现有量',2042,2,'wmstock','mes/wm/wmstock/index',NULL,1,0,'C','0','0','mes:wm:wmstock','chart','admin','2022-05-30 23:36:40','admin','2022-06-14 16:22:19',''),(2158,'库存现有量列表查询',2157,1,'',NULL,NULL,1,0,'F','0','0','mes:wm:wmstock:list','#','admin','2022-05-30 23:37:07','',NULL,''),(2159,'库存现有量导出',2157,2,'',NULL,NULL,1,0,'F','0','0','mes:wm:wmstock:export','#','admin','2022-05-30 23:37:30','',NULL,''),(2160,'排班管理',0,10,'cal',NULL,NULL,1,0,'M','0','0',NULL,'peoples','admin','2022-06-05 21:52:34','',NULL,''),(2161,'班组设置    ',2160,1,'team','mes/cal/team/index',NULL,1,0,'C','0','0','mes:cal:team','peoples','admin','2022-06-05 21:53:23','',NULL,''),(2162,'班组列表查看',2161,1,'',NULL,NULL,1,0,'F','0','0','mes:cal:team:list','#','admin','2022-06-05 21:56:58','',NULL,''),(2163,'班组查看',2161,2,'',NULL,NULL,1,0,'F','0','0','mes:cal:team:query','#','admin','2022-06-05 21:57:20','',NULL,''),(2164,'班组新增',2161,3,'',NULL,NULL,1,0,'F','0','0','mes:cal:team:add','#','admin','2022-06-05 21:57:40','',NULL,''),(2165,'班组编辑',2161,4,'',NULL,NULL,1,0,'F','0','0','mes:cal:team:edit','#','admin','2022-06-05 21:57:59','',NULL,''),(2168,'排班计划',2160,2,'plan','mes/cal/plan/index',NULL,1,0,'C','0','0','mes:cal:plan','build','admin','2022-06-06 21:47:04','',NULL,''),(2169,'排班计划列表查询',2168,1,'',NULL,NULL,1,0,'F','0','0','mes:cal:plan:list','#','admin','2022-06-06 21:47:27','',NULL,''),(2170,'排班计划查看',2168,2,'',NULL,NULL,1,0,'F','0','0','mes:cal:plan:query','#','admin','2022-06-06 21:47:49','',NULL,''),(2171,'排班计划新增',2168,3,'',NULL,NULL,1,0,'F','0','0','mes:cal:plan:add','#','admin','2022-06-06 21:48:13','',NULL,''),(2172,'排班计划编辑',2168,4,'',NULL,NULL,1,0,'F','0','0','mes:cal:plan:edit','#','admin','2022-06-06 21:48:30','',NULL,''),(2173,'排班计划删除',2168,5,'',NULL,NULL,1,0,'F','0','0','mes:cal:plan:remove','#','admin','2022-06-06 21:48:49','',NULL,''),(2174,'节假日设置',2160,3,'holiday','mes/cal/holiday/index',NULL,1,0,'C','0','0','mes:cal:holiday','date','admin','2022-06-07 23:25:52','',NULL,''),(2175,'节假日查看',2174,1,'',NULL,NULL,1,0,'F','0','0','mes:cal:holiday:query','#','admin','2022-06-07 23:26:18','',NULL,''),(2176,'节假日设置',2174,2,'',NULL,NULL,1,0,'F','0','0','mes:cal:holiday:edit','#','admin','2022-06-07 23:26:41','',NULL,''),(2177,'排班日历',2160,4,'calendar','mes/cal/calendar/index',NULL,1,0,'C','0','0','mes:cal:calendar','date-range','admin','2022-06-09 21:08:06','',NULL,''),(2178,'查看排班日历',2177,1,'',NULL,NULL,1,0,'F','0','0','mes:cal:calendar:list','#','admin','2022-06-09 21:08:52','',NULL,''),(2179,'供应商退货',2042,4,'rtvendor','mes/wm/rtvendor/index',NULL,1,0,'C','0','0','mes:wm:rtvendor','link','admin','2022-06-13 15:29:43','',NULL,''),(2180,'退货单列表查询',2179,1,'',NULL,NULL,1,0,'F','0','0','mes:wm:rtvendor:list','#','admin','2022-06-13 15:30:45','',NULL,''),(2181,'退货单信息查看',2179,2,'',NULL,NULL,1,0,'F','0','0','mes:wm:rtvendor:query','#','admin','2022-06-13 15:31:13','',NULL,''),(2182,'退货单新增',2179,3,'',NULL,NULL,1,0,'F','0','0','mes:wm:rtvendor:add','#','admin','2022-06-13 15:31:32','',NULL,''),(2183,'退货单编辑',2179,4,'',NULL,NULL,1,0,'F','0','0','mes:wm:rtvendor:edit','#','admin','2022-06-13 15:31:49','',NULL,''),(2184,'退货单删除',2179,5,'',NULL,NULL,1,0,'F','0','0','mes:wm:rtvendor:remove','#','admin','2022-06-13 15:32:06','',NULL,''),(2185,'点检保养项目',2059,3,'dvsubject','mes/dv/subject/index',NULL,1,0,'C','0','0','mes:dv:dvsubject','cascader','admin','2022-06-16 20:17:37','admin','2022-06-16 20:20:44',''),(2186,'项目列表查询',2185,1,'',NULL,NULL,1,0,'F','0','0','mes:dv:dvsubject:list','#','admin','2022-06-16 20:18:10','',NULL,''),(2187,'项目信息查看',2185,2,'',NULL,NULL,1,0,'F','0','0','mes:dv:dvsubject:query','#','admin','2022-06-16 20:18:37','',NULL,''),(2188,'项目信息新增',2185,3,'',NULL,NULL,1,0,'F','0','0','mes:dv:dvsubject:add','#','admin','2022-06-16 20:18:56','',NULL,''),(2189,'项目信息编辑',2185,4,'',NULL,NULL,1,0,'F','0','0','mes:dv:dvsubject:edit','#','admin','2022-06-16 20:19:18','',NULL,''),(2190,'项目删除',2185,5,'',NULL,NULL,1,0,'F','0','0','mes:dv:dvsubject:remove','#','admin','2022-06-16 20:19:54','',NULL,''),(2191,'点检保养计划',2059,4,'checkplan','mes/dv/checkplan/index',NULL,1,0,'C','0','0','mes:dv:checkplan','build','admin','2022-06-16 21:35:31','admin','2022-09-01 22:17:50',''),(2192,'点检计划列表查询',2191,1,'',NULL,NULL,1,0,'F','0','0','mes:dv:checkplan:list','#','admin','2022-06-16 21:36:03','',NULL,''),(2193,'点检计划查看',2191,2,'',NULL,NULL,1,0,'F','0','0','mes:dv:checkplan:query','#','admin','2022-06-16 21:36:34','',NULL,''),(2194,'点检计划新增',2191,3,'',NULL,NULL,1,0,'F','0','0','mes:dv:checkplan:add','#','admin','2022-06-16 21:36:56','',NULL,''),(2195,'点检计划编辑',2191,4,'',NULL,NULL,1,0,'F','0','0','mes:dv:checkplan:edit','#','admin','2022-06-16 21:37:15','',NULL,''),(2196,'点检计划删除',2191,5,'',NULL,NULL,1,0,'F','0','0','mes:dv:checkplan:remove','#','admin','2022-06-16 21:37:35','',NULL,''),(2197,'生产领料',2042,5,'issue','mes/wm/issue/index',NULL,1,0,'C','0','0','mes:wm:issueheader','edit','admin','2022-07-17 19:24:17','admin','2022-08-22 13:52:30',''),(2198,'生产领料新增',2197,1,'',NULL,NULL,1,0,'F','0','0','mes:wm:issueheader:add','#','admin','2022-07-17 19:24:43','',NULL,''),(2199,'生产领料列表查询',2197,2,'',NULL,NULL,1,0,'F','0','0','mes:wm:issueheader:list','#','admin','2022-07-17 19:25:12','',NULL,''),(2200,'生产领料信息查看',2197,3,'',NULL,NULL,1,0,'F','0','0','mes:wm:issueheader:query','#','admin','2022-07-17 19:25:37','',NULL,''),(2201,'生产领料编辑',2197,3,'',NULL,NULL,1,0,'F','0','0','mes:wm:issueheader:edit','#','admin','2022-07-17 19:25:54','',NULL,''),(2202,'生产领料删除',2197,5,'',NULL,NULL,1,0,'F','0','0','mes:wm:issueheader:remove','#','admin','2022-07-17 19:26:12','',NULL,''),(2203,'条码清单',2042,10,'barcode','mes/wm/barcode/index',NULL,1,0,'C','0','0','mes:wm:barcode','barcode','admin','2022-08-01 11:19:01','admin','2022-10-10 12:50:47',''),(2204,'条码清单',2203,1,'',NULL,NULL,1,0,'F','0','0','mes:wm:barcode:list','#','admin','2022-08-01 11:19:23','',NULL,''),(2205,'维修单',2059,5,'repair','mes/dv/repair/index',NULL,1,0,'C','0','0','mes:dv:repair','system','admin','2022-08-06 15:19:26','',NULL,''),(2206,'维修单列表查询',2205,1,'',NULL,NULL,1,0,'F','0','0','mes:dv:repair:list','#','admin','2022-08-06 15:19:59','',NULL,''),(2207,'维修单查看',2205,2,'',NULL,NULL,1,0,'F','0','0','mes:dv:repair:query','#','admin','2022-08-06 15:20:19','',NULL,''),(2208,'维修单修改',2205,3,'',NULL,NULL,1,0,'F','0','0','mes:dv:repair:edit','#','admin','2022-08-06 15:20:41','',NULL,''),(2209,'维修单删除',2205,4,'',NULL,NULL,1,0,'F','0','0','mes:dv:repair:remove','#','admin','2022-08-06 15:20:58','',NULL,''),(2210,'组织架构',0,0,'user',NULL,NULL,1,0,'M','0','0',NULL,'tree','admin','2022-08-13 21:41:16','',NULL,''),(2214,'过程检验',2124,5,'ipqc','mes/qc/ipqc/index',NULL,1,0,'C','0','0','mes:qc:ipqc','job','admin','2022-08-29 20:46:27','admin','2022-08-29 20:46:45',''),(2215,'过程检验单列表查询',2214,1,'',NULL,NULL,1,0,'F','0','0','mes:qc:ipqc:list','#','admin','2022-08-29 20:47:26','admin','2022-08-29 20:47:46',''),(2216,'过程检验单详情查看',2214,2,'',NULL,NULL,1,0,'F','0','0','mes:qc:ipqc:query','#','admin','2022-08-29 20:48:10','',NULL,''),(2217,'过程检验单新增',2214,3,'',NULL,NULL,1,0,'F','0','0','mes:qc:ipqc:add','#','admin','2022-08-29 20:48:39','admin','2022-08-29 20:48:56',''),(2218,'过程检验单编辑',2214,4,'',NULL,NULL,1,0,'F','0','0','mes:qc:ipqc:edit','#','admin','2022-08-29 20:49:22','',NULL,''),(2219,'过程检验单删除',2214,5,'',NULL,NULL,1,0,'F','0','0','mes:qc:ipqc:remove','#','admin','2022-08-29 20:49:44','',NULL,''),(2220,'出货检验',2124,6,'oqc','mes/qc/oqc/index',NULL,1,0,'C','0','0','mes:qc:oqc','guide','admin','2022-08-31 22:17:39','',NULL,''),(2221,'出货检验单列表查询',2220,1,'',NULL,NULL,1,0,'F','0','0','mes:qc:oqc:list','#','admin','2022-08-31 22:18:20','',NULL,''),(2222,'出货检验单明细查看',2220,2,'',NULL,NULL,1,0,'F','0','0','mes:qc:oqc:query','#','admin','2022-08-31 22:18:47','',NULL,''),(2223,'出货检验单新增',2220,3,'',NULL,NULL,1,0,'F','0','0','mes:qc:oqc:add','#','admin','2022-08-31 22:19:10','',NULL,''),(2224,'出货检验单编辑',2220,4,'',NULL,NULL,1,0,'F','0','0','mes:qc:oqc:edit','#','admin','2022-08-31 22:19:27','',NULL,''),(2225,'出货检验单删除',2220,5,'',NULL,NULL,1,0,'F','0','0','mes:qc:oqc:remove','#','admin','2022-08-31 22:19:45','',NULL,''),(2226,'生产退料',2042,6,'rtissue','mes/wm/rtissue/index',NULL,1,0,'C','0','0','mes:wm:rtissue','logininfor','admin','2022-09-03 23:39:43','admin','2022-09-15 22:59:05','生产退料单头菜单'),(2227,'生产退料单列表查询',2226,1,'#','',NULL,1,0,'F','0','0','mes:wm:rtissue:list','#','admin','2022-09-03 23:39:43','admin','2022-09-15 22:59:42',''),(2228,'生产退料单头新增',2226,2,'#','',NULL,1,0,'F','0','0','mes:wm:rtissue:add','#','admin','2022-09-03 23:39:43','admin','2022-09-15 22:59:55',''),(2229,'生产退料单头修改',2226,3,'#','',NULL,1,0,'F','0','0','mes:wm:rtissue:edit','#','admin','2022-09-03 23:39:43','admin','2022-09-15 23:00:06',''),(2230,'生产退料单头删除',2226,4,'#','',NULL,1,0,'F','0','0','mes:wm:rtissue:remove','#','admin','2022-09-03 23:39:43','admin','2022-09-15 23:00:17',''),(2231,'生产退料明细查看',2226,5,'#','',NULL,1,0,'F','0','0','mes:wm:rtissue:query','#','admin','2022-09-03 23:39:43','admin','2022-09-15 23:00:44',''),(2232,'产品入库',2042,7,'productrecpt','mes/wm/productrecpt/index',NULL,1,0,'C','0','0','mes:wm:productrecpt','shopping','admin','2022-09-22 21:02:47','admin','2022-10-06 18:20:41',''),(2233,'产品入库单列表查询',2232,1,'',NULL,NULL,1,0,'F','0','0','mes:productrecpt:list','#','admin','2022-09-22 21:03:12','',NULL,''),(2234,'产品入库单明细查看',2232,2,'',NULL,NULL,1,0,'F','0','0','mes:productrecpt:query','#','admin','2022-09-22 21:03:34','',NULL,''),(2235,'产品入库单编辑',2232,3,'',NULL,NULL,1,0,'F','0','0','mes:productrecpt:edit','#','admin','2022-09-22 21:03:57','',NULL,''),(2236,'产品入库单删除',2232,4,'',NULL,NULL,1,0,'F','0','0','mes:productrecpt:remove','#','admin','2022-09-22 21:04:15','',NULL,''),(2237,'生产报工',2072,5,'feedback','mes/pro/feedback/index',NULL,1,0,'C','0','0','mes:pro:feedback','chart','admin','2022-10-03 20:13:20','admin','2022-10-03 20:13:43',''),(2238,'销售出库',2042,8,'productsalse','mes/wm/productsalse/index',NULL,1,0,'C','0','0','mes:wm:productsalse','guide','admin','2022-10-05 18:54:42','',NULL,''),(2239,'出库单列表查询',2238,1,'',NULL,NULL,1,0,'F','0','0','mes:wm:productsalse:list','#','admin','2022-10-05 18:55:18','',NULL,''),(2240,'销售出库单明细查看',2238,2,'',NULL,NULL,1,0,'F','0','0','mes:wm:productsalse:query','#','admin','2022-10-05 18:55:43','',NULL,''),(2241,'销售出库单新增',2238,3,'',NULL,NULL,1,0,'F','0','0','mes:wm:productsalse:add','#','admin','2022-10-05 18:56:04','',NULL,''),(2242,'销售出库单编辑',2238,4,'',NULL,NULL,1,0,'F','0','0','mes:wm:productsalse:edit','#','admin','2022-10-05 18:56:21','',NULL,''),(2243,'销售出库单删除',2238,5,'',NULL,NULL,1,0,'F','0','0','mes:wm:productsalse:remove','#','admin','2022-10-05 18:56:51','',NULL,''),(2244,'销售退货',2042,9,'rtsalse','mes/wm/rtsalse/index',NULL,1,0,'C','0','0','mes:wm:rtsalse','link','admin','2022-10-06 21:28:47','admin','2022-10-06 22:02:18',''),(2245,'退货单列表查询',2244,1,'',NULL,NULL,1,0,'F','0','0','mes:wm:rtsalse:list','#','admin','2022-10-06 21:29:27','',NULL,''),(2246,'销售退货单明细查看',2244,2,'',NULL,NULL,1,0,'F','0','0','mes:wm:rtsalse:query','#','admin','2022-10-06 21:29:51','',NULL,''),(2247,'销售退货单新增',2244,3,'',NULL,NULL,1,0,'F','0','0','mes:wm:rtsalse:add','#','admin','2022-10-06 21:30:18','',NULL,''),(2248,'销售退货单编辑',2244,4,'',NULL,NULL,1,0,'F','0','0','mes:wm:rtsalse:edit','#','admin','2022-10-06 21:30:39','',NULL,''),(2249,'销售退货单删除',2244,5,'',NULL,NULL,1,0,'F','0','0','mes:wm:rtsalse:remove','#','admin','2022-10-06 21:31:03','',NULL,''),(2250,'装箱管理',2042,11,'package','mes/wm/package/index',NULL,1,0,'C','0','0','mes:wm:package','table','admin','2022-10-10 12:48:22','admin','2022-10-10 12:51:46',''),(2251,'装箱单列表查询',2250,1,'',NULL,NULL,1,0,'F','0','0','mes:wm:package:list','#','admin','2022-10-10 12:49:03','',NULL,''),(2252,'装箱单明细查看',2250,2,'',NULL,NULL,1,0,'F','0','0','mes:wm:package:query','#','admin','2022-10-10 12:49:26','',NULL,''),(2253,'装箱单新增',2250,3,'',NULL,NULL,1,0,'F','0','0','mes:wm:package:add','#','admin','2022-10-10 12:49:42','',NULL,''),(2254,'装箱单编辑',2250,4,'',NULL,NULL,1,0,'F','0','0','mes:wm:package:edit','#','admin','2022-10-10 12:50:01','',NULL,''),(2255,'装箱单删除',2250,5,'',NULL,NULL,1,0,'F','0','0','mes:wm:package:remove','#','admin','2022-10-10 12:50:23','',NULL,'');
/*!40000 ALTER TABLE `sys_menu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_message`
--

DROP TABLE IF EXISTS `sys_message`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_message` (
  `message_id` bigint NOT NULL AUTO_INCREMENT COMMENT '附件ID',
  `message_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '消息类型',
  `message_level` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '消息级别',
  `message_title` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '标题',
  `message_content` longblob COMMENT '内容',
  `sender_id` bigint DEFAULT NULL COMMENT '发送人ID',
  `sender_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '发送人名称',
  `sender_nick` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '发送人昵称',
  `recipient_id` bigint NOT NULL COMMENT '接收人ID',
  `recipient_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '接收人名称',
  `recipient_nick` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '接收人昵称',
  `process_time` datetime DEFAULT NULL COMMENT '处理时间',
  `call_back` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '回调地址',
  `status` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'UNREAD' COMMENT '状态',
  `deleted_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'N' COMMENT '是否删除',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`message_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=200 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='消息表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_message`
--

LOCK TABLES `sys_message` WRITE;
/*!40000 ALTER TABLE `sys_message` DISABLE KEYS */;
/*!40000 ALTER TABLE `sys_message` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_notice`
--

DROP TABLE IF EXISTS `sys_notice`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_notice` (
  `notice_id` int NOT NULL AUTO_INCREMENT COMMENT '公告ID',
  `notice_title` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '公告标题',
  `notice_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '公告类型（1通知 2公告）',
  `notice_content` longblob COMMENT '公告内容',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '0' COMMENT '公告状态（0正常 1关闭）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`notice_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='通知公告表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_notice`
--

LOCK TABLES `sys_notice` WRITE;
/*!40000 ALTER TABLE `sys_notice` DISABLE KEYS */;
INSERT INTO `sys_notice` VALUES (1,'温馨提醒：2018-07-01 若依新版本发布啦','2',_binary '新版本内容','0','admin','2024-11-01 09:39:14','',NULL,'管理员'),(2,'维护通知：2018-07-01 若依系统凌晨维护','1',_binary '维护内容','0','admin','2024-11-01 09:39:14','',NULL,'管理员');
/*!40000 ALTER TABLE `sys_notice` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_oper_log`
--

DROP TABLE IF EXISTS `sys_oper_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_oper_log` (
  `oper_id` bigint NOT NULL AUTO_INCREMENT COMMENT '日志主键',
  `title` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '模块标题',
  `business_type` int DEFAULT '0' COMMENT '业务类型（0其它 1新增 2修改 3删除）',
  `method` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '方法名称',
  `request_method` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '请求方式',
  `operator_type` int DEFAULT '0' COMMENT '操作类别（0其它 1后台用户 2手机端用户）',
  `oper_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '操作人员',
  `dept_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '部门名称',
  `oper_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '请求URL',
  `oper_ip` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '主机地址',
  `oper_location` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '操作地点',
  `oper_param` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '请求参数',
  `json_result` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '返回参数',
  `status` int DEFAULT '0' COMMENT '操作状态（0正常 1异常）',
  `error_msg` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '错误消息',
  `oper_time` datetime DEFAULT NULL COMMENT '操作时间',
  PRIMARY KEY (`oper_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=944 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='操作日志记录';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_oper_log`
--

LOCK TABLES `sys_oper_log` WRITE;
/*!40000 ALTER TABLE `sys_oper_log` DISABLE KEYS */;
INSERT INTO `sys_oper_log` VALUES (100,'单位',1,'com.ktg.mes.md.controller.MdUnitMeasureController.add()','POST',1,'admin',NULL,'/mes/md/unitmeasure','127.0.0.1','内网IP','{\"measureId\":200,\"params\":{},\"measureName\":\"千克\",\"primaryFlag\":\"Y\",\"measureCode\":\"11\",\"createTime\":1730466014879,\"enableFlag\":\"Y\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-01 21:00:14'),(101,'物料管理',1,'com.ktg.mes.md.controller.MdItemController.add()','POST',1,'admin',NULL,'/mes/md/mditem','127.0.0.1','内网IP','{\"itemCode\":\"1001\",\"safeStockFlag\":\"N\",\"itemName\":\"测试物料\",\"itemTypeId\":200,\"enableFlag\":\"Y\",\"itemOrProduct\":\"PRODUCT\",\"unitName\":\"千克\",\"unitOfMeasure\":\"11\",\"itemTypeCode\":\"ITEM_TYPE_0000\",\"params\":{},\"minStock\":0.0,\"itemId\":200,\"createBy\":\"admin\",\"maxStock\":0.0,\"itemTypeName\":\"物料产品分类\"}','{\"msg\":\"操作成功\",\"code\":200,\"data\":200}',0,NULL,'2024-11-01 21:00:33'),(102,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/ITEM_CODE','127.0.0.1','内网IP','{ruleCode=ITEM_CODE}',NULL,1,'Cannot parse null string','2024-11-05 17:16:35'),(103,'用户头像',2,'com.ktg.web.controller.system.SysProfileController.avatar()','POST',1,'admin',NULL,'/system/user/profile/avatar','127.0.0.1','内网IP','','{\"msg\":\"操作成功\",\"imgUrl\":\"/profile/avatar/2024/11/05/blob_20241105172307A001.jpeg\",\"code\":200}',0,NULL,'2024-11-05 17:23:07'),(104,'生产工单',5,'com.ktg.mes.pro.controller.ProWorkorderController.export()','POST',1,'admin',NULL,'/mes/pro/workorder/export','127.0.0.1','内网IP','{\"children\":[],\"params\":{}}',NULL,0,NULL,'2024-11-05 18:00:29'),(105,'物料管理',5,'com.ktg.mes.md.controller.MdItemController.export()','POST',1,'admin',NULL,'/mes/md/mditem/export','127.0.0.1','内网IP','{\"itemTypeId\":0,\"params\":{}}',NULL,0,NULL,'2024-11-05 22:02:54'),(106,'个人信息',2,'com.ktg.web.controller.system.SysProfileController.updateProfile()','PUT',1,'admin',NULL,'/system/user/profile','127.0.0.1','内网IP','{\"roles\":[{\"flag\":false,\"roleId\":1,\"admin\":true,\"dataScope\":\"1\",\"params\":{},\"roleSort\":\"1\",\"deptCheckStrictly\":false,\"menuCheckStrictly\":false,\"roleKey\":\"admin\",\"roleName\":\"超级管理员\",\"status\":\"0\"}],\"phonenumber\":\"15888888888\",\"admin\":true,\"loginDate\":1730877454000,\"remark\":\"管理员\",\"delFlag\":\"0\",\"loginIp\":\"127.0.0.1\",\"email\":\"admin@163.com\",\"nickName\":\"超级管理员\",\"sex\":\"1\",\"deptId\":103,\"avatar\":\"/profile/avatar/2024/11/05/blob_20241105172307A001.jpeg\",\"dept\":{\"deptName\":\"研发部门\",\"leader\":\"若依\",\"deptId\":103,\"orderNum\":\"1\",\"params\":{},\"parentId\":101,\"children\":[],\"status\":\"0\"},\"params\":{},\"userName\":\"admin\",\"userId\":1,\"createBy\":\"admin\",\"createTime\":1730425153000,\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-06 17:48:20'),(107,'角色管理',2,'com.ktg.web.controller.system.SysRoleController.edit()','PUT',1,'admin',NULL,'/system/role','127.0.0.1','内网IP','{\"flag\":false,\"roleId\":2,\"admin\":false,\"remark\":\"普通角色\",\"dataScope\":\"2\",\"delFlag\":\"0\",\"params\":{},\"roleSort\":\"2\",\"deptCheckStrictly\":true,\"createTime\":1730425153000,\"updateBy\":\"admin\",\"menuCheckStrictly\":true,\"roleKey\":\"common\",\"roleName\":\"系统管理员角色\",\"menuIds\":[1,2210,103,1017,1018,1019,1020,104,1021,1022,1023,1024,1025,101,1008,1009,1010,1011,1012,100,1001,1002,1003,1004,1005,1006,1007,102,1013,1014,1015,1016,105,1026,1027,1028,1029,1030,106,1031,1032,1033,1034,1035,107,1036,1037,1038,1039,108,500,1040,1041,1042,501,1043,1044,1045,2,109,1046,1047,1048,110,1049,1050,1051,1052,1053,1054,111,112,113,3,114,115,1055,1056,1058,1057,1059,1060,116],\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-06 17:49:51'),(108,'用户管理',2,'com.ktg.web.controller.system.SysUserController.edit()','PUT',1,'admin',NULL,'/system/user','127.0.0.1','内网IP','{\"roles\":[{\"flag\":false,\"roleId\":2,\"admin\":false,\"dataScope\":\"2\",\"params\":{},\"roleSort\":\"2\",\"deptCheckStrictly\":false,\"menuCheckStrictly\":false,\"roleKey\":\"common\",\"roleName\":\"系统管理员角色\",\"status\":\"0\"}],\"phonenumber\":\"15666666666\",\"admin\":false,\"loginDate\":1730425153000,\"remark\":\"测试员\",\"delFlag\":\"0\",\"password\":\"\",\"updateBy\":\"admin\",\"postIds\":[2],\"loginIp\":\"127.0.0.1\",\"email\":\"xt@qq.com\",\"nickName\":\"系统管理员\",\"sex\":\"1\",\"deptId\":105,\"avatar\":\"\",\"dept\":{\"deptName\":\"测试部门\",\"leader\":\"若依\",\"deptId\":105,\"orderNum\":\"3\",\"params\":{},\"parentId\":101,\"children\":[],\"status\":\"0\"},\"params\":{},\"userName\":\"ry\",\"userId\":2,\"createBy\":\"admin\",\"roleIds\":[2],\"createTime\":1730425153000,\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-06 17:50:30'),(109,'部门管理',2,'com.ktg.web.controller.system.SysDeptController.edit()','PUT',1,'xt',NULL,'/system/dept','127.0.0.1','内网IP','{\"deptName\":\"XX科技公司\",\"leader\":\"XX\",\"deptId\":100,\"orderNum\":\"0\",\"delFlag\":\"0\",\"params\":{},\"parentId\":0,\"createBy\":\"admin\",\"children\":[],\"createTime\":1730425153000,\"phone\":\"15888888888\",\"updateBy\":\"xt\",\"ancestors\":\"0\",\"email\":\"ry@qq.com\",\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-06 17:54:32'),(110,'部门管理',2,'com.ktg.web.controller.system.SysDeptController.edit()','PUT',1,'xt',NULL,'/system/dept','127.0.0.1','内网IP','{\"deptName\":\"青岛总公司\",\"leader\":\"青岛\",\"deptId\":101,\"orderNum\":\"1\",\"delFlag\":\"0\",\"params\":{},\"parentId\":100,\"createBy\":\"admin\",\"children\":[],\"createTime\":1730425153000,\"phone\":\"15888888888\",\"updateBy\":\"xt\",\"ancestors\":\"0,100\",\"email\":\"qd@qq.com\",\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-06 17:55:19'),(111,'部门管理',2,'com.ktg.web.controller.system.SysDeptController.edit()','PUT',1,'xt',NULL,'/system/dept','127.0.0.1','内网IP','{\"deptName\":\"XX科技公司\",\"leader\":\"XX\",\"deptId\":100,\"orderNum\":\"0\",\"delFlag\":\"0\",\"params\":{},\"parentId\":0,\"createBy\":\"admin\",\"children\":[],\"createTime\":1730425153000,\"phone\":\"15888888888\",\"updateBy\":\"xt\",\"ancestors\":\"0\",\"email\":\"XX@qq.com\",\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-06 17:55:29'),(112,'单位',2,'com.ktg.mes.md.controller.MdUnitMeasureController.edit()','PUT',1,'admin',NULL,'/mes/md/unitmeasure','127.0.0.1','内网IP','{\"measureId\":200,\"remark\":\"\",\"updateTime\":1730901895244,\"params\":{},\"measureName\":\"千克\",\"primaryFlag\":\"Y\",\"attr4\":0,\"attr3\":0,\"createBy\":\"\",\"measureCode\":\"kg\",\"createTime\":1730466015000,\"updateBy\":\"\",\"enableFlag\":\"Y\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-06 22:04:55'),(113,'单位',1,'com.ktg.mes.md.controller.MdUnitMeasureController.add()','POST',1,'admin',NULL,'/mes/md/unitmeasure','127.0.0.1','内网IP','{\"measureId\":201,\"params\":{},\"measureName\":\"克\",\"primaryFlag\":\"Y\",\"measureCode\":\"g\",\"createTime\":1730901912022,\"enableFlag\":\"Y\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-06 22:05:12'),(114,'单位',2,'com.ktg.mes.md.controller.MdUnitMeasureController.edit()','PUT',1,'admin',NULL,'/mes/md/unitmeasure','127.0.0.1','内网IP','{\"measureId\":201,\"remark\":\"\",\"updateTime\":1730901932910,\"params\":{},\"primaryId\":200,\"measureName\":\"克\",\"primaryFlag\":\"N\",\"attr4\":0,\"attr3\":0,\"createBy\":\"\",\"measureCode\":\"g\",\"createTime\":1730901912000,\"updateBy\":\"\",\"changeRate\":1000,\"enableFlag\":\"Y\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-06 22:05:32'),(115,'单位',2,'com.ktg.mes.md.controller.MdUnitMeasureController.edit()','PUT',1,'admin',NULL,'/mes/md/unitmeasure','127.0.0.1','内网IP','{\"measureId\":201,\"remark\":\"\",\"updateTime\":1730902004328,\"params\":{},\"primaryId\":200,\"measureName\":\"克\",\"primaryFlag\":\"N\",\"attr4\":0,\"attr3\":0,\"createBy\":\"\",\"measureCode\":\"g\",\"createTime\":1730901912000,\"updateBy\":\"\",\"changeRate\":1000,\"enableFlag\":\"Y\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-06 22:06:44'),(116,'单位',1,'com.ktg.mes.md.controller.MdUnitMeasureController.add()','POST',1,'admin',NULL,'/mes/md/unitmeasure','127.0.0.1','内网IP','{\"measureId\":202,\"params\":{},\"measureName\":\"米\",\"primaryFlag\":\"Y\",\"measureCode\":\"m\",\"createTime\":1730902024464,\"enableFlag\":\"Y\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-06 22:07:04'),(117,'单位',1,'com.ktg.mes.md.controller.MdUnitMeasureController.add()','POST',1,'admin',NULL,'/mes/md/unitmeasure','127.0.0.1','内网IP','{\"measureId\":203,\"params\":{},\"primaryId\":202,\"measureName\":\"厘米\",\"primaryFlag\":\"N\",\"measureCode\":\"cm\",\"createTime\":1730902047188,\"changeRate\":100,\"enableFlag\":\"Y\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-06 22:07:27'),(118,'单位',1,'com.ktg.mes.md.controller.MdUnitMeasureController.add()','POST',1,'admin',NULL,'/mes/md/unitmeasure','127.0.0.1','内网IP','{\"measureId\":204,\"params\":{},\"primaryId\":202,\"measureName\":\"毫米\",\"primaryFlag\":\"N\",\"measureCode\":\"mm\",\"createTime\":1730902069000,\"changeRate\":1000,\"enableFlag\":\"Y\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-06 22:07:49'),(119,'单位',1,'com.ktg.mes.md.controller.MdUnitMeasureController.add()','POST',1,'admin',NULL,'/mes/md/unitmeasure','127.0.0.1','内网IP','{\"measureId\":205,\"params\":{},\"measureName\":\"顿\",\"primaryFlag\":\"Y\",\"measureCode\":\"T\",\"createTime\":1730902094261,\"enableFlag\":\"Y\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-06 22:08:14'),(120,'单位',2,'com.ktg.mes.md.controller.MdUnitMeasureController.edit()','PUT',1,'admin',NULL,'/mes/md/unitmeasure','127.0.0.1','内网IP','{\"measureId\":200,\"remark\":\"\",\"updateTime\":1730902143709,\"params\":{},\"measureName\":\"公斤\",\"primaryFlag\":\"Y\",\"attr4\":0,\"attr3\":0,\"createBy\":\"\",\"measureCode\":\"kg\",\"createTime\":1730466015000,\"updateBy\":\"\",\"enableFlag\":\"Y\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-06 22:09:03'),(121,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','POST',1,'admin',NULL,'/mes/md/itemtype','127.0.0.1','内网IP','ITEM_TYPE_CODE','\"ITEM_TYPE_0096\"',0,NULL,'2024-11-06 22:10:03'),(122,'新增物料产品分类信息',1,'com.ktg.mes.md.controller.ItemTypeController.add()','POST',1,'admin',NULL,'/mes/md/itemtype','127.0.0.1','内网IP','{\"parentTypeId\":200,\"itemTypeCode\":\"ITEM_TYPE_0096\",\"orderNum\":1,\"params\":{},\"createBy\":\"admin\",\"children\":[],\"itemTypeName\":\"原材料\",\"ancestors\":\"0,200\",\"enableFlag\":\"Y\",\"itemOrProduct\":\"ITEM\"}','{\"msg\":\"操作成功\",\"code\":200,\"data\":1}',0,NULL,'2024-11-06 22:10:03'),(123,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','POST',1,'admin',NULL,'/mes/md/itemtype','127.0.0.1','内网IP','ITEM_TYPE_CODE','\"ITEM_TYPE_0097\"',0,NULL,'2024-11-06 22:10:22'),(124,'新增物料产品分类信息',1,'com.ktg.mes.md.controller.ItemTypeController.add()','POST',1,'admin',NULL,'/mes/md/itemtype','127.0.0.1','内网IP','{\"parentTypeId\":201,\"itemTypeCode\":\"ITEM_TYPE_0097\",\"orderNum\":1,\"params\":{},\"createBy\":\"admin\",\"children\":[],\"itemTypeName\":\"五金类\",\"ancestors\":\"0,200,201\",\"enableFlag\":\"Y\",\"itemOrProduct\":\"ITEM\"}','{\"msg\":\"操作成功\",\"code\":200,\"data\":1}',0,NULL,'2024-11-06 22:10:22'),(125,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','POST',1,'admin',NULL,'/mes/md/itemtype','127.0.0.1','内网IP','ITEM_TYPE_CODE','\"ITEM_TYPE_0098\"',0,NULL,'2024-11-06 22:10:44'),(126,'新增物料产品分类信息',1,'com.ktg.mes.md.controller.ItemTypeController.add()','POST',1,'admin',NULL,'/mes/md/itemtype','127.0.0.1','内网IP','{\"parentTypeId\":201,\"itemTypeCode\":\"ITEM_TYPE_0098\",\"orderNum\":1,\"params\":{},\"createBy\":\"admin\",\"children\":[],\"itemTypeName\":\"包装类\",\"ancestors\":\"0,200,201\",\"enableFlag\":\"Y\",\"itemOrProduct\":\"ITEM\"}','{\"msg\":\"操作成功\",\"code\":200,\"data\":1}',0,NULL,'2024-11-06 22:10:44'),(127,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','POST',1,'admin',NULL,'/mes/md/itemtype','127.0.0.1','内网IP','ITEM_TYPE_CODE','\"ITEM_TYPE_0099\"',0,NULL,'2024-11-06 22:11:10'),(128,'新增物料产品分类信息',1,'com.ktg.mes.md.controller.ItemTypeController.add()','POST',1,'admin',NULL,'/mes/md/itemtype','127.0.0.1','内网IP','{\"parentTypeId\":201,\"itemTypeCode\":\"ITEM_TYPE_0099\",\"orderNum\":1,\"params\":{},\"createBy\":\"admin\",\"children\":[],\"itemTypeName\":\"原料药\",\"ancestors\":\"0,200,201\",\"enableFlag\":\"Y\",\"itemOrProduct\":\"ITEM\"}','{\"msg\":\"操作成功\",\"code\":200,\"data\":1}',0,NULL,'2024-11-06 22:11:10'),(129,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','POST',1,'admin',NULL,'/mes/md/itemtype','127.0.0.1','内网IP','ITEM_TYPE_CODE','\"ITEM_TYPE_0100\"',0,NULL,'2024-11-06 22:11:27'),(130,'新增物料产品分类信息',1,'com.ktg.mes.md.controller.ItemTypeController.add()','POST',1,'admin',NULL,'/mes/md/itemtype','127.0.0.1','内网IP','{\"parentTypeId\":201,\"itemTypeCode\":\"ITEM_TYPE_0100\",\"orderNum\":1,\"params\":{},\"createBy\":\"admin\",\"children\":[],\"itemTypeName\":\"医药辅料\",\"ancestors\":\"0,200,201\",\"enableFlag\":\"Y\",\"itemOrProduct\":\"ITEM\"}','{\"msg\":\"操作成功\",\"code\":200,\"data\":1}',0,NULL,'2024-11-06 22:11:27'),(131,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','POST',1,'admin',NULL,'/mes/md/itemtype','127.0.0.1','内网IP','ITEM_TYPE_CODE','\"ITEM_TYPE_0101\"',0,NULL,'2024-11-06 22:11:52'),(132,'新增物料产品分类信息',1,'com.ktg.mes.md.controller.ItemTypeController.add()','POST',1,'admin',NULL,'/mes/md/itemtype','127.0.0.1','内网IP','{\"parentTypeId\":200,\"itemTypeCode\":\"ITEM_TYPE_0101\",\"orderNum\":2,\"params\":{},\"createBy\":\"admin\",\"children\":[],\"itemTypeName\":\"产品\",\"ancestors\":\"0,200\",\"enableFlag\":\"Y\",\"itemOrProduct\":\"PRODUCT\"}','{\"msg\":\"操作成功\",\"code\":200,\"data\":1}',0,NULL,'2024-11-06 22:11:52'),(133,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','POST',1,'admin',NULL,'/mes/md/itemtype','127.0.0.1','内网IP','ITEM_TYPE_CODE','\"ITEM_TYPE_0102\"',0,NULL,'2024-11-06 22:12:11'),(134,'新增物料产品分类信息',1,'com.ktg.mes.md.controller.ItemTypeController.add()','POST',1,'admin',NULL,'/mes/md/itemtype','127.0.0.1','内网IP','{\"parentTypeId\":206,\"itemTypeCode\":\"ITEM_TYPE_0102\",\"orderNum\":1,\"params\":{},\"createBy\":\"admin\",\"children\":[],\"itemTypeName\":\"半成品\",\"ancestors\":\"0,200,206\",\"enableFlag\":\"Y\",\"itemOrProduct\":\"PRODUCT\"}','{\"msg\":\"操作成功\",\"code\":200,\"data\":1}',0,NULL,'2024-11-06 22:12:11'),(135,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','POST',1,'admin',NULL,'/mes/md/itemtype','127.0.0.1','内网IP','ITEM_TYPE_CODE','\"ITEM_TYPE_0103\"',0,NULL,'2024-11-06 22:12:23'),(136,'新增物料产品分类信息',1,'com.ktg.mes.md.controller.ItemTypeController.add()','POST',1,'admin',NULL,'/mes/md/itemtype','127.0.0.1','内网IP','{\"parentTypeId\":206,\"itemTypeCode\":\"ITEM_TYPE_0103\",\"orderNum\":2,\"params\":{},\"createBy\":\"admin\",\"children\":[],\"itemTypeName\":\"产成品\",\"ancestors\":\"0,200,206\",\"enableFlag\":\"Y\",\"itemOrProduct\":\"PRODUCT\"}','{\"msg\":\"操作成功\",\"code\":200,\"data\":1}',0,NULL,'2024-11-06 22:12:23'),(137,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/ITEM_CODE','127.0.0.1','内网IP','{ruleCode=ITEM_CODE}','\"IF2024110631\"',0,NULL,'2024-11-06 22:13:31'),(138,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/ITEM_CODE','127.0.0.1','内网IP','{ruleCode=ITEM_CODE}','\"IF2024110635\"',0,NULL,'2024-11-06 22:15:35'),(139,'物料管理',1,'com.ktg.mes.md.controller.MdItemController.add()','POST',1,'admin',NULL,'/mes/md/mditem','127.0.0.1','内网IP','{\"highValue\":\"false\",\"itemCode\":\"IF2024110635\",\"safeStockFlag\":\"N\",\"itemName\":\"铁板\",\"itemTypeId\":202,\"enableFlag\":\"Y\",\"itemOrProduct\":\"ITEM\",\"unitName\":\"毫米\",\"unitOfMeasure\":\"mm\",\"itemTypeCode\":\"ITEM_TYPE_0097\",\"specification\":\"100\",\"params\":{},\"minStock\":0.0,\"createBy\":\"admin\",\"maxStock\":0.0,\"itemTypeName\":\"五金类\"}',NULL,1,'\r\n### Error updating database.  Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'high_value\' at row 1\r\n### The error may exist in file [E:\\IdeaProjects\\ktg-mes-master\\ktg-mes\\target\\classes\\mapper\\md\\MdItemMapper.xml]\r\n### The error may involve com.ktg.mes.md.mapper.MdItemMapper.insertMdItem-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into md_item(    item_code,    item_name,     specification,     unit_of_measure,        unit_name,     item_or_product,    item_type_id,     item_type_code,      item_type_name,      enable_flag,     safe_stock_flag,               high_value,                               create_by,     create_time   )   values (    ?,    ?,     ?,     ?,     ?,     ?,    ?,     ?,      ?,      ?,     ?,               ?,                               ?,     sysdate()   )\r\n### Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'high_value\' at row 1\n; Data truncation: Data too long for column \'high_value\' at row 1; nested exception is com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'high_value\' at row 1','2024-11-06 22:17:05'),(140,'物料管理',1,'com.ktg.mes.md.controller.MdItemController.add()','POST',1,'admin',NULL,'/mes/md/mditem','127.0.0.1','内网IP','{\"highValue\":\"true\",\"itemCode\":\"IF2024110635\",\"safeStockFlag\":\"N\",\"itemName\":\"铁板\",\"itemTypeId\":202,\"enableFlag\":\"Y\",\"itemOrProduct\":\"ITEM\",\"unitName\":\"毫米\",\"unitOfMeasure\":\"mm\",\"itemTypeCode\":\"ITEM_TYPE_0097\",\"specification\":\"100\",\"params\":{},\"minStock\":0.0,\"createBy\":\"admin\",\"maxStock\":0.0,\"itemTypeName\":\"五金类\"}',NULL,1,'\r\n### Error updating database.  Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'high_value\' at row 1\r\n### The error may exist in file [E:\\IdeaProjects\\ktg-mes-master\\ktg-mes\\target\\classes\\mapper\\md\\MdItemMapper.xml]\r\n### The error may involve com.ktg.mes.md.mapper.MdItemMapper.insertMdItem-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into md_item(    item_code,    item_name,     specification,     unit_of_measure,        unit_name,     item_or_product,    item_type_id,     item_type_code,      item_type_name,      enable_flag,     safe_stock_flag,               high_value,                               create_by,     create_time   )   values (    ?,    ?,     ?,     ?,     ?,     ?,    ?,     ?,      ?,      ?,     ?,               ?,                               ?,     sysdate()   )\r\n### Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'high_value\' at row 1\n; Data truncation: Data too long for column \'high_value\' at row 1; nested exception is com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'high_value\' at row 1','2024-11-06 22:19:09'),(141,'物料管理',1,'com.ktg.mes.md.controller.MdItemController.add()','POST',1,'admin',NULL,'/mes/md/mditem','127.0.0.1','内网IP','{\"highValue\":\"true\",\"itemCode\":\"IF2024110635\",\"safeStockFlag\":\"N\",\"itemName\":\"铁板\",\"itemTypeId\":202,\"enableFlag\":\"Y\",\"itemOrProduct\":\"ITEM\",\"unitName\":\"毫米\",\"unitOfMeasure\":\"mm\",\"itemTypeCode\":\"ITEM_TYPE_0097\",\"specification\":\"100\",\"params\":{},\"minStock\":0.0,\"itemId\":201,\"createBy\":\"admin\",\"maxStock\":0.0,\"itemTypeName\":\"五金类\"}','{\"msg\":\"操作成功\",\"code\":200,\"data\":201}',0,NULL,'2024-11-06 22:21:43'),(142,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/ITEM_CODE','127.0.0.1','内网IP','{ruleCode=ITEM_CODE}','\"IF2024110624\"',0,NULL,'2024-11-06 22:22:24'),(143,'单位',1,'com.ktg.mes.md.controller.MdUnitMeasureController.add()','POST',1,'admin',NULL,'/mes/md/unitmeasure','127.0.0.1','内网IP','{\"measureId\":206,\"params\":{},\"measureName\":\"个\",\"primaryFlag\":\"Y\",\"measureCode\":\"PCS\",\"createTime\":1730903055152,\"enableFlag\":\"Y\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-06 22:24:15'),(144,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/ITEM_CODE','127.0.0.1','内网IP','{ruleCode=ITEM_CODE}','\"IF2024110625\"',0,NULL,'2024-11-06 22:24:25'),(145,'物料管理',1,'com.ktg.mes.md.controller.MdItemController.add()','POST',1,'admin',NULL,'/mes/md/mditem','127.0.0.1','内网IP','{\"itemCode\":\"IF2024110625\",\"safeStockFlag\":\"N\",\"itemName\":\"螺丝刀刀柄\",\"itemTypeId\":207,\"enableFlag\":\"Y\",\"itemOrProduct\":\"PRODUCT\",\"unitName\":\"个\",\"unitOfMeasure\":\"PCS\",\"itemTypeCode\":\"ITEM_TYPE_0102\",\"specification\":\"10\",\"params\":{},\"minStock\":0.0,\"itemId\":202,\"createBy\":\"admin\",\"maxStock\":0.0,\"itemTypeName\":\"半成品\"}','{\"msg\":\"操作成功\",\"code\":200,\"data\":202}',0,NULL,'2024-11-06 22:25:11'),(146,'产品BOM关系',1,'com.ktg.mes.md.controller.MdProductBomController.add()','POST',1,'admin',NULL,'/mes/md/bom','127.0.0.1','内网IP','{\"bomId\":200,\"quantity\":1,\"unitOfMeasure\":\"PCS\",\"bomItemCode\":\"IF2024110625\",\"params\":{},\"bomItemId\":202,\"bomItemName\":\"螺丝刀刀柄\",\"itemId\":202,\"createTime\":1730903617893,\"enableFlag\":\"Y\",\"bomItemSpec\":\"10\",\"itemOrProduct\":\"PRODUCT\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-06 22:33:37'),(147,'产品SOP',1,'com.ktg.mes.md.controller.MdProductSopController.add()','POST',1,'admin',NULL,'/mes/md/sop','127.0.0.1','内网IP','{\"sopId\":200,\"orderNum\":1,\"params\":{},\"sopTitle\":\"测试sop\",\"itemId\":202,\"createTime\":1730903836682,\"sopUrl\":\"http://127.0.0.1:9000/public-bucket-mes/2024/11/06/c2_20241106223709A002.jpg\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-06 22:37:16'),(148,'产品SOP',3,'com.ktg.mes.md.controller.MdProductSopController.remove()','DELETE',1,'admin',NULL,'/mes/md/sop/200','127.0.0.1','内网IP','{sopIds=200}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-06 22:55:07'),(149,'产品SOP',1,'com.ktg.mes.md.controller.MdProductSopController.add()','POST',1,'admin',NULL,'/mes/md/sop','127.0.0.1','内网IP','{\"sopId\":201,\"orderNum\":1,\"params\":{},\"sopTitle\":\"测试sop1\",\"itemId\":202,\"createTime\":1730904952892,\"sopUrl\":\"http://127.0.0.1:9000/public-bucket-mes/2024/11/06/d1_20241106225546A003.jpg\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-06 22:55:52'),(150,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/CLIENT_CODE','127.0.0.1','内网IP','{ruleCode=CLIENT_CODE}','\"C00200\"',0,NULL,'2024-11-07 21:52:00'),(151,'客户',1,'com.ktg.mes.md.controller.MdClientController.add()','POST',1,'admin',NULL,'/mes/md/client','127.0.0.1','内网IP','{\"clientName\":\"张三\",\"clientType\":\"ENTERPRISE\",\"enableFlag\":\"Y\",\"clientId\":200,\"params\":{},\"clientEn\":\"zs\",\"createTime\":1730987561522,\"clientCode\":\"C00200\",\"clientNick\":\"zs\"}','{\"msg\":\"操作成功\",\"code\":200,\"data\":200}',0,NULL,'2024-11-07 21:52:41'),(152,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/VENDOR_CODE','127.0.0.1','内网IP','{ruleCode=VENDOR_CODE}','\"V00059\"',0,NULL,'2024-11-07 21:53:27'),(153,'供应商',1,'com.ktg.mes.md.controller.MdVendorController.add()','POST',1,'admin',NULL,'/mes/md/vendor','127.0.0.1','内网IP','{\"vendorId\":200,\"vendorCode\":\"V00059\",\"vendorNick\":\"BYD\",\"vendorEn\":\"BYD\",\"enableFlag\":\"Y\",\"vendorLevel\":\"B\",\"params\":{},\"vendorName\":\"比亚迪\",\"createTime\":1730987654520,\"vendorScore\":0,\"contact1\":\"15866667777\"}','{\"msg\":\"操作成功\",\"code\":200,\"data\":200}',0,NULL,'2024-11-07 21:54:14'),(154,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/WORKSHOP_CODE','127.0.0.1','内网IP','{ruleCode=WORKSHOP_CODE}','\"WS081\"',0,NULL,'2024-11-07 21:54:47'),(155,'车间',1,'com.ktg.mes.md.controller.MdWorkshopController.add()','POST',1,'admin',NULL,'/mes/md/workshop','127.0.0.1','内网IP','{\"area\":50,\"charge\":\"李四\",\"workshopName\":\"五金车间\",\"params\":{},\"createTime\":1730987701536,\"workshopId\":200,\"workshopCode\":\"WS081\",\"enableFlag\":\"Y\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-07 21:55:01'),(156,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/WORKSTATION_CODE','127.0.0.1','内网IP','{ruleCode=WORKSTATION_CODE}','\"WS0119\"',0,NULL,'2024-11-07 21:55:20'),(157,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/PROCESS_CODE','127.0.0.1','内网IP','{ruleCode=PROCESS_CODE}','\"PROCESS195\"',0,NULL,'2024-11-07 21:57:01'),(158,'生产工序',1,'com.ktg.mes.pro.controller.ProProcessController.add()','POST',1,'admin',NULL,'/mes/pro/process','127.0.0.1','内网IP','{\"params\":{},\"createTime\":1730987844502,\"processId\":200,\"processName\":\"注塑\",\"processCode\":\"PROCESS195\",\"enableFlag\":\"Y\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-07 21:57:24'),(159,'仓库设置',2,'com.ktg.mes.wm.controller.WmWarehouseController.edit()','PUT',1,'admin',NULL,'/mes/wm/warehouse','127.0.0.1','内网IP','{\"area\":10,\"remark\":\"\",\"updateTime\":1730987917374,\"params\":{},\"warehouseName\":\"线边库-虚拟\",\"attr4\":0,\"warehouseCode\":\"XBK_VIRTUAL\",\"attr3\":0,\"createBy\":\"\",\"children\":[{\"area\":-1,\"params\":{},\"children\":[{\"area\":-1,\"params\":{}}],\"warehouseId\":200}],\"updateBy\":\"\",\"warehouseId\":200}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-07 21:58:37'),(160,'仓库设置',2,'com.ktg.mes.wm.controller.WmWarehouseController.edit()','PUT',1,'admin',NULL,'/mes/wm/warehouse','127.0.0.1','内网IP','{\"area\":10,\"remark\":\"\",\"updateTime\":1730987940959,\"params\":{},\"warehouseName\":\"线边库-虚拟\",\"attr4\":0,\"warehouseCode\":\"XBK_VIRTUAL\",\"attr3\":0,\"createBy\":\"\",\"children\":[{\"area\":10,\"params\":{},\"children\":[{\"area\":10,\"params\":{}}],\"warehouseId\":200}],\"updateBy\":\"\",\"warehouseId\":200,\"location\":\"2排2号\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-07 21:59:00'),(161,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/ITEMRECPT_CODE','127.0.0.1','内网IP','{ruleCode=ITEMRECPT_CODE}','\"R20241107001\"',0,NULL,'2024-11-07 22:08:24'),(162,'物料入库单',1,'com.ktg.mes.wm.controller.WmItemRecptController.add()','POST',1,'admin',NULL,'/mes/wm/itemrecpt','127.0.0.1','内网IP','{\"recptName\":\"PVC颗粒采购\",\"recptId\":200,\"vendorId\":200,\"vendorCode\":\"V00059\",\"vendorNick\":\"BYD\",\"poCode\":\"100·\",\"recptDate\":1730908800000,\"recptCode\":\"R20241107001\",\"params\":{},\"vendorName\":\"比亚迪\",\"createBy\":\"admin\",\"createTime\":1730988552645,\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-07 22:09:12'),(163,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/WORKSTATION_CODE','127.0.0.1','内网IP','{ruleCode=WORKSTATION_CODE}','\"WS0120\"',0,NULL,'2024-11-07 22:13:10'),(164,'工作站',1,'com.ktg.mes.md.controller.MdWorkstationController.add()','POST',1,'admin',NULL,'/mes/md/workstation','127.0.0.1','内网IP','{\"workshopName\":\"五金车间\",\"warehouseName\":\"线边库-虚拟\",\"warehouseCode\":\"XBK_VIRTUAL\",\"workstationCode\":\"WS0120\",\"areaName\":\"线边库库位-虚拟\",\"processId\":200,\"processName\":\"注塑\",\"locationId\":200,\"workstationId\":200,\"enableFlag\":\"Y\",\"locationName\":\"线边库库区-虚拟\",\"workstationName\":\"测试工作站\",\"params\":{},\"areaCode\":\"XBKKW_VIRTUAL\",\"areaId\":200,\"createTime\":1730988806029,\"warehouseId\":200,\"processCode\":\"PROCESS195\",\"workshopId\":200,\"workshopCode\":\"WS081\",\"locationCode\":\"XBKKQ_VIRTUAL\"}','{\"msg\":\"操作成功\",\"code\":200,\"data\":200}',0,NULL,'2024-11-07 22:13:26'),(165,'物料入库单',2,'com.ktg.mes.wm.controller.WmItemRecptController.execute()','PUT',1,'admin',NULL,'/mes/wm/itemrecpt/200','127.0.0.1','内网IP','200',NULL,1,'事务数量不能为空','2024-11-07 22:13:54'),(166,'库位设置',2,'com.ktg.mes.wm.controller.WmStorageAreaController.edit()','PUT',1,'admin',NULL,'/mes/wm/area','127.0.0.1','内网IP','{\"area\":20,\"remark\":\"\",\"updateTime\":1730989041250,\"params\":{},\"attr4\":0,\"attr3\":0,\"positionX\":2,\"positionY\":1,\"positionZ\":3,\"areaCode\":\"XBKKW_VIRTUAL\",\"createBy\":\"\",\"areaId\":200,\"maxLoa\":20,\"areaName\":\"线边库库位-虚拟\",\"updateBy\":\"\",\"locationId\":200,\"enableFlag\":\"Y\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-07 22:17:21'),(167,'物料入库单',2,'com.ktg.mes.wm.controller.WmItemRecptController.execute()','PUT',1,'admin',NULL,'/mes/wm/itemrecpt/200','127.0.0.1','内网IP','200',NULL,1,'事务数量不能为空','2024-11-07 22:17:51'),(168,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/PRODUCTRECPT_CODE','127.0.0.1','内网IP','{ruleCode=PRODUCTRECPT_CODE}','\"PR20241107001\"',0,NULL,'2024-11-07 22:18:22'),(169,'库区设置',2,'com.ktg.mes.wm.controller.WmStorageLocationController.edit()','PUT',1,'admin',NULL,'/mes/wm/location','127.0.0.1','内网IP','{\"area\":10,\"locationName\":\"线边库库区-虚拟\",\"remark\":\"\",\"updateTime\":1730989892214,\"params\":{},\"attr4\":0,\"attr3\":0,\"createBy\":\"\",\"areaFlag\":\"Y\",\"updateBy\":\"\",\"warehouseId\":200,\"locationId\":200,\"locationCode\":\"XBKKQ_VIRTUAL\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-07 22:31:32'),(170,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/AREA_CODE','127.0.0.1','内网IP','{ruleCode=AREA_CODE}','\"A0035\"',0,NULL,'2024-11-07 22:31:48'),(171,'库位设置',1,'com.ktg.mes.wm.controller.WmStorageAreaController.add()','POST',1,'admin',NULL,'/mes/wm/area','127.0.0.1','内网IP','{\"area\":10,\"params\":{},\"positionX\":2,\"positionY\":2,\"positionZ\":2,\"areaCode\":\"A0035\",\"areaId\":201,\"maxLoa\":100,\"areaName\":\"测试库位\",\"createTime\":1730989930004,\"locationId\":200,\"enableFlag\":\"Y\"}','{\"msg\":\"操作成功\",\"code\":200,\"data\":201}',0,NULL,'2024-11-07 22:32:10'),(172,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/WM_RTVENDOR_CODE','127.0.0.1','内网IP','{ruleCode=WM_RTVENDOR_CODE}','\"RTV20241107001\"',0,NULL,'2024-11-07 22:35:15'),(173,'供应商退货',1,'com.ktg.mes.wm.controller.WmRtVendorController.add()','POST',1,'admin',NULL,'/mes/wm/rtvendor','127.0.0.1','内网IP','{\"rtCode\":\"RTV20241107001\",\"batchCode\":\"1001\",\"rtId\":200,\"vendorId\":200,\"params\":{},\"vendorName\":\"比亚迪\",\"vendorCode\":\"V00059\",\"createBy\":\"admin\",\"vendorNick\":\"BYD\",\"createTime\":1730990138515,\"poCode\":\"1001\",\"rtDate\":1730908800000,\"rtName\":\"PVC\",\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-07 22:35:38'),(174,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','POST',1,'admin',NULL,'/mes/dv/machinerytype','127.0.0.1','内网IP','MACHINERY_TYPE_CODE','\"M_TYPE_025\"',0,NULL,'2024-11-07 22:38:57'),(175,'设备类型',1,'com.ktg.mes.dv.controller.DvMachineryTypeController.add()','POST',1,'admin',NULL,'/mes/dv/machinerytype','127.0.0.1','内网IP','{\"parentTypeId\":200,\"params\":{},\"children\":[],\"createTime\":1730990337200,\"machineryTypeId\":201,\"ancestors\":\"0,200\",\"machineryTypeCode\":\"M_TYPE_025\",\"enableFlag\":\"Y\",\"machineryTypeName\":\"设备1\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-07 22:38:57'),(176,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','POST',1,'admin',NULL,'/mes/dv/machinerytype','127.0.0.1','内网IP','MACHINERY_TYPE_CODE','\"M_TYPE_026\"',0,NULL,'2024-11-07 22:39:10'),(177,'设备类型',1,'com.ktg.mes.dv.controller.DvMachineryTypeController.add()','POST',1,'admin',NULL,'/mes/dv/machinerytype','127.0.0.1','内网IP','{\"parentTypeId\":200,\"params\":{},\"children\":[],\"createTime\":1730990350511,\"machineryTypeId\":202,\"ancestors\":\"0,200\",\"machineryTypeCode\":\"M_TYPE_026\",\"enableFlag\":\"Y\",\"machineryTypeName\":\"设备2\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-07 22:39:10'),(178,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/ISSUE_CODE','127.0.0.1','内网IP','{ruleCode=ISSUE_CODE}','\"ISSUE20241107001\"',0,NULL,'2024-11-07 22:41:28'),(179,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/WORKORDER_CODE','127.0.0.1','内网IP','{ruleCode=WORKORDER_CODE}','\"MO202411070001\"',0,NULL,'2024-11-07 22:42:01'),(180,'生产工单',1,'com.ktg.mes.pro.controller.ProWorkorderController.add()','POST',1,'admin',NULL,'/mes/pro/workorder','127.0.0.1','内网IP','{\"productName\":\"测试物料\",\"sourceCode\":\"1001\",\"workorderId\":200,\"children\":[],\"workorderName\":\"生产PVC\",\"workorderType\":\"SELF\",\"requestDate\":1730995200000,\"ancestors\":\"0\",\"orderSource\":\"ORDER\",\"quantity\":1,\"productId\":200,\"unitOfMeasure\":\"千克\",\"batchCode\":\"1\",\"params\":{},\"parentId\":0,\"createBy\":\"admin\",\"productCode\":\"1001\",\"workorderCode\":\"MO202411070001\",\"createTime\":1730990573155,\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200,\"data\":200}',0,NULL,'2024-11-07 22:42:53'),(181,'生产工单',2,'com.ktg.mes.pro.controller.ProWorkorderController.edit()','PUT',1,'admin',NULL,'/mes/pro/workorder','127.0.0.1','内网IP','{\"productName\":\"测试物料\",\"sourceCode\":\"1001\",\"workorderId\":200,\"children\":[],\"workorderName\":\"生产PVC\",\"workorderType\":\"SELF\",\"requestDate\":1730995200000,\"orderSource\":\"ORDER\",\"quantity\":1,\"productId\":200,\"unitOfMeasure\":\"千克\",\"batchCode\":\"1\",\"updateTime\":1730990584039,\"params\":{},\"parentId\":0,\"productCode\":\"1001\",\"workorderCode\":\"MO202411070001\",\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-07 22:43:04'),(182,'生产工单',2,'com.ktg.mes.pro.controller.ProWorkorderController.edit()','PUT',1,'admin',NULL,'/mes/pro/workorder','127.0.0.1','内网IP','{\"productName\":\"测试物料\",\"sourceCode\":\"1001\",\"workorderId\":200,\"children\":[],\"workorderName\":\"生产PVC\",\"workorderType\":\"SELF\",\"requestDate\":1730995200000,\"orderSource\":\"ORDER\",\"quantity\":1,\"productId\":200,\"unitOfMeasure\":\"千克\",\"batchCode\":\"1\",\"updateTime\":1730990592206,\"params\":{},\"parentId\":0,\"productCode\":\"1001\",\"workorderCode\":\"MO202411070001\",\"status\":\"CONFIRMED\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-07 22:43:12'),(183,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/ISSUE_CODE','127.0.0.1','内网IP','{ruleCode=ISSUE_CODE}','\"ISSUE20241107002\"',0,NULL,'2024-11-07 22:43:37'),(184,'条码清单',1,'com.ktg.mes.wm.controller.WmBarcodeController.add()','POST',1,'admin',NULL,'/mes/wm/barcode','127.0.0.1','内网IP','{\"barcodeFormart\":\"EAN_CODE\",\"barcodeType\":\"STOCK\",\"barcodeContent\":\"测试\",\"params\":{},\"enableFlag\":\"Y\"}',NULL,1,'生成条码发生错误：Invalid characters found. Valid are 0-9 only. Message: 测试','2024-11-07 22:50:43'),(185,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/ISSUE_CODE','127.0.0.1','内网IP','{ruleCode=ISSUE_CODE}','\"ISSUE20241107003\"',0,NULL,'2024-11-07 22:54:18'),(186,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/ISSUE_CODE','127.0.0.1','内网IP','{ruleCode=ISSUE_CODE}','\"ISSUE20241107004\"',0,NULL,'2024-11-07 23:01:03'),(187,'生产领料单头',1,'com.ktg.mes.wm.controller.WmIssueHeaderController.add()','POST',1,'admin',NULL,'/mes/wm/issueheader','127.0.0.1','内网IP','{\"issueName\":\"领料\",\"workstationCode\":\"WS0120\",\"workorderId\":200,\"workstationId\":200,\"issueDate\":1731078000000,\"issueCode\":\"ISSUE20241107004\",\"issueId\":200,\"workstationName\":\"测试工作站\",\"params\":{},\"createBy\":\"admin\",\"workorderCode\":\"MO202411070001\",\"createTime\":1730991698591,\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-07 23:01:38'),(188,'物料入库单',2,'com.ktg.mes.wm.controller.WmItemRecptController.execute()','PUT',1,'admin',NULL,'/mes/wm/itemrecpt/200','127.0.0.1','内网IP','200',NULL,1,'事务数量不能为空','2024-11-08 15:20:29'),(189,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/WAREHOUSE_CODE','127.0.0.1','内网IP','{ruleCode=WAREHOUSE_CODE}','\"WH158\"',0,NULL,'2024-11-08 15:32:27'),(190,'仓库设置',1,'com.ktg.mes.wm.controller.WmWarehouseController.add()','POST',1,'admin',NULL,'/mes/wm/warehouse','127.0.0.1','内网IP','{\"area\":100,\"charge\":\"李四\",\"params\":{},\"warehouseName\":\"测试仓库\",\"warehouseCode\":\"WH158\",\"createTime\":1731051164745,\"warehouseId\":201}','{\"msg\":\"操作成功\",\"code\":200,\"data\":201}',0,NULL,'2024-11-08 15:32:44'),(191,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/LOCATION_CODE','127.0.0.1','内网IP','{ruleCode=LOCATION_CODE}','\"L046\"',0,NULL,'2024-11-08 15:32:56'),(192,'库区设置',1,'com.ktg.mes.wm.controller.WmStorageLocationController.add()','POST',1,'admin',NULL,'/mes/wm/location','127.0.0.1','内网IP','{\"area\":50,\"locationName\":\"1库区\",\"params\":{},\"createTime\":1731051193318,\"warehouseId\":201,\"locationId\":201,\"locationCode\":\"L046\"}','{\"msg\":\"操作成功\",\"code\":200,\"data\":201}',0,NULL,'2024-11-08 15:33:13'),(193,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/AREA_CODE','127.0.0.1','内网IP','{ruleCode=AREA_CODE}','\"A0036\"',0,NULL,'2024-11-08 15:33:21'),(194,'库位设置',1,'com.ktg.mes.wm.controller.WmStorageAreaController.add()','POST',1,'admin',NULL,'/mes/wm/area','127.0.0.1','内网IP','{\"area\":10,\"params\":{},\"positionX\":1,\"positionY\":1,\"positionZ\":1,\"areaCode\":\"A0036\",\"areaId\":202,\"maxLoa\":10,\"areaName\":\"1原料位\",\"createTime\":1731051226718,\"locationId\":201,\"enableFlag\":\"Y\"}','{\"msg\":\"操作成功\",\"code\":200,\"data\":202}',0,NULL,'2024-11-08 15:33:46'),(195,'物料入库单行',1,'com.ktg.mes.wm.controller.WmItemRecptLineController.add()','POST',1,'admin',NULL,'/mes/wm/itemrecptline','127.0.0.1','内网IP','{\"iqcCheck\":\"N\",\"itemCode\":\"1001\",\"recptId\":200,\"warehouseName\":\"测试仓库\",\"quantityRecived\":1,\"warehouseCode\":\"WH158\",\"itemName\":\"测试物料\",\"areaName\":\"1原料位\",\"locationId\":201,\"expireDate\":1731686400000,\"locationName\":\"1库区\",\"unitOfMeasure\":\"11\",\"batchCode\":\"101\",\"lineId\":200,\"params\":{},\"itemId\":200,\"areaCode\":\"A0036\",\"createBy\":\"admin\",\"areaId\":202,\"createTime\":1731051276453,\"warehouseId\":201,\"locationCode\":\"L046\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-08 15:34:36'),(196,'物料入库单',2,'com.ktg.mes.wm.controller.WmItemRecptController.execute()','PUT',1,'admin',NULL,'/mes/wm/itemrecpt/200','127.0.0.1','内网IP','200',NULL,1,'\r\n### Error querying database.  Cause: java.sql.SQLSyntaxErrorException: Unknown column \'production_date\' in \'field list\'\r\n### The error may exist in file [E:\\IdeaProjects\\ktg-mes-master\\ktg-mes\\target\\classes\\mapper\\wm\\WmMaterialStockMapper.xml]\r\n### The error may involve com.ktg.mes.wm.mapper.WmMaterialStockMapper.loadMaterialStock-Inline\r\n### The error occurred while setting parameters\r\n### SQL: select material_stock_id, item_type_id, item_id, item_code, item_name, specification, unit_of_measure, batch_code, warehouse_id, warehouse_code, warehouse_name, location_id, location_code, location_name, area_id, area_code, area_name, vendor_id, vendor_code, vendor_name, vendor_nick, quantity_onhand,recpt_date,workorder_id,workorder_code, expire_date, production_date,frozen_flag, attr1, attr2, attr3, attr4, create_by, create_time, update_by, update_time from wm_material_stock                WHERE  item_id = ?              and unit_of_measure = ?              and batch_code = ?              and warehouse_id = ?              and location_id = ?              and area_id = ?              and vendor_id = ?          and 1=1 limit 1\r\n### Cause: java.sql.SQLSyntaxErrorException: Unknown column \'production_date\' in \'field list\'\n; bad SQL grammar []; nested exception is java.sql.SQLSyntaxErrorException: Unknown column \'production_date\' in \'field list\'','2024-11-08 15:34:54'),(197,'物料入库单',2,'com.ktg.mes.wm.controller.WmItemRecptController.execute()','PUT',1,'admin',NULL,'/mes/wm/itemrecpt/200','127.0.0.1','内网IP','200','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-08 15:42:41'),(198,'物料管理',2,'com.ktg.mes.md.controller.MdItemController.edit()','PUT',1,'admin',NULL,'/mes/md/mditem','127.0.0.1','内网IP','{\"highValue\":\"N\",\"itemCode\":\"1001\",\"remark\":\"\",\"safeStockFlag\":\"N\",\"itemName\":\"测试物料\",\"updateBy\":\"admin\",\"itemTypeId\":202,\"enableFlag\":\"Y\",\"itemOrProduct\":\"ITEM\",\"unitName\":\"个\",\"unitOfMeasure\":\"PCS\",\"itemTypeCode\":\"ITEM_TYPE_0097\",\"params\":{},\"minStock\":0.0,\"itemId\":200,\"createBy\":\"admin\",\"createTime\":1730466033000,\"maxStock\":0.0,\"itemTypeName\":\"五金类\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-08 16:26:23'),(199,'产品BOM关系',1,'com.ktg.mes.md.controller.MdProductBomController.add()','POST',1,'admin',NULL,'/mes/md/bom','127.0.0.1','内网IP','{\"bomId\":201,\"quantity\":1,\"unitOfMeasure\":\"mm\",\"bomItemCode\":\"IF2024110635\",\"params\":{},\"bomItemId\":201,\"bomItemName\":\"铁板\",\"itemId\":201,\"createTime\":1731054411204,\"enableFlag\":\"Y\",\"bomItemSpec\":\"100\",\"itemOrProduct\":\"ITEM\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-08 16:26:51'),(200,'物料管理',2,'com.ktg.mes.md.controller.MdItemController.edit()','PUT',1,'admin',NULL,'/mes/md/mditem','127.0.0.1','内网IP','{\"highValue\":\"true\",\"itemCode\":\"IF2024110635\",\"remark\":\"\",\"safeStockFlag\":\"N\",\"itemName\":\"铁板\",\"updateBy\":\"admin\",\"itemTypeId\":202,\"enableFlag\":\"Y\",\"itemOrProduct\":\"ITEM\",\"unitName\":\"毫米\",\"unitOfMeasure\":\"mm\",\"itemTypeCode\":\"ITEM_TYPE_0097\",\"specification\":\"100\",\"params\":{},\"minStock\":0.0,\"itemId\":201,\"createBy\":\"admin\",\"createTime\":1730902902000,\"maxStock\":0.0,\"itemTypeName\":\"五金类\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-08 16:26:56'),(201,'产品BOM关系',1,'com.ktg.mes.md.controller.MdProductBomController.add()','POST',1,'admin',NULL,'/mes/md/bom','127.0.0.1','内网IP','{\"bomId\":202,\"quantity\":1,\"unitOfMeasure\":\"PCS\",\"bomItemCode\":\"1001\",\"params\":{},\"bomItemId\":200,\"bomItemName\":\"测试物料\",\"itemId\":200,\"createTime\":1731054495647,\"enableFlag\":\"Y\",\"itemOrProduct\":\"ITEM\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-08 16:28:15'),(202,'物料管理',2,'com.ktg.mes.md.controller.MdItemController.edit()','PUT',1,'admin',NULL,'/mes/md/mditem','127.0.0.1','内网IP','{\"highValue\":\"N\",\"itemCode\":\"1001\",\"remark\":\"\",\"safeStockFlag\":\"N\",\"itemName\":\"测试物料\",\"updateBy\":\"admin\",\"itemTypeId\":202,\"enableFlag\":\"Y\",\"itemOrProduct\":\"ITEM\",\"unitName\":\"个\",\"unitOfMeasure\":\"PCS\",\"itemTypeCode\":\"ITEM_TYPE_0097\",\"params\":{},\"minStock\":0.0,\"itemId\":200,\"createBy\":\"admin\",\"createTime\":1730466033000,\"maxStock\":0.0,\"itemTypeName\":\"五金类\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-08 16:28:27'),(203,'物料管理',2,'com.ktg.mes.md.controller.MdItemController.edit()','PUT',1,'admin',NULL,'/mes/md/mditem','127.0.0.1','内网IP','{\"highValue\":\"N\",\"itemCode\":\"IF2024110625\",\"remark\":\"\",\"safeStockFlag\":\"N\",\"itemName\":\"螺丝刀刀柄\",\"updateBy\":\"admin\",\"itemTypeId\":207,\"enableFlag\":\"Y\",\"itemOrProduct\":\"PRODUCT\",\"unitName\":\"个\",\"unitOfMeasure\":\"PCS\",\"itemTypeCode\":\"ITEM_TYPE_0102\",\"specification\":\"10\",\"params\":{},\"minStock\":0.0,\"itemId\":202,\"createBy\":\"admin\",\"createTime\":1730903111000,\"maxStock\":0.0,\"itemTypeName\":\"半成品\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-08 16:28:48'),(204,'生产领料单头',2,'com.ktg.mes.wm.controller.WmIssueHeaderController.execute()','PUT',1,'admin',NULL,'/mes/wm/issueheader/200','127.0.0.1','内网IP','200','{\"msg\":\"请指定领出的物资\",\"code\":500}',0,NULL,'2024-11-08 16:29:40'),(205,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/ITEM_CODE','127.0.0.1','内网IP','{ruleCode=ITEM_CODE}','\"IF2024110838\"',0,NULL,'2024-11-08 16:30:38'),(206,'物料管理',1,'com.ktg.mes.md.controller.MdItemController.add()','POST',1,'admin',NULL,'/mes/md/mditem','127.0.0.1','内网IP','{\"itemCode\":\"IF2024110838\",\"safeStockFlag\":\"N\",\"itemName\":\"测试物料2\",\"itemTypeId\":203,\"enableFlag\":\"Y\",\"itemOrProduct\":\"ITEM\",\"unitName\":\"个\",\"unitOfMeasure\":\"PCS\",\"itemTypeCode\":\"ITEM_TYPE_0098\",\"specification\":\"100\",\"params\":{},\"minStock\":0.0,\"itemId\":203,\"createBy\":\"admin\",\"maxStock\":0.0,\"itemTypeName\":\"包装类\"}','{\"msg\":\"操作成功\",\"code\":200,\"data\":203}',0,NULL,'2024-11-08 16:31:00'),(207,'产品BOM关系',1,'com.ktg.mes.md.controller.MdProductBomController.add()','POST',1,'admin',NULL,'/mes/md/bom','127.0.0.1','内网IP','{\"bomId\":203,\"quantity\":1,\"unitOfMeasure\":\"PCS\",\"bomItemCode\":\"IF2024110838\",\"params\":{},\"bomItemId\":203,\"bomItemName\":\"测试物料2\",\"itemId\":203,\"createTime\":1731054677533,\"enableFlag\":\"Y\",\"bomItemSpec\":\"100\",\"itemOrProduct\":\"ITEM\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-08 16:31:17'),(208,'物料管理',2,'com.ktg.mes.md.controller.MdItemController.edit()','PUT',1,'admin',NULL,'/mes/md/mditem','127.0.0.1','内网IP','{\"highValue\":\"N\",\"itemCode\":\"IF2024110838\",\"remark\":\"\",\"safeStockFlag\":\"N\",\"itemName\":\"测试物料2\",\"updateBy\":\"admin\",\"itemTypeId\":203,\"enableFlag\":\"Y\",\"itemOrProduct\":\"ITEM\",\"unitName\":\"个\",\"unitOfMeasure\":\"PCS\",\"itemTypeCode\":\"ITEM_TYPE_0098\",\"specification\":\"100\",\"params\":{},\"minStock\":0.0,\"itemId\":203,\"createBy\":\"admin\",\"createTime\":1731054660000,\"maxStock\":0.0,\"itemTypeName\":\"包装类\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-08 16:31:20'),(209,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/PRODUCTSALSE_CODE','127.0.0.1','内网IP','{ruleCode=PRODUCTSALSE_CODE}','\"PS20241108001\"',0,NULL,'2024-11-08 16:32:32'),(210,'销售出库单',1,'com.ktg.mes.wm.controller.WmProductSalseController.add()','POST',1,'admin',NULL,'/mes/wm/productsalse','127.0.0.1','内网IP','{\"soCode\":\"102\",\"salseCode\":\"PS20241108001\",\"salseDate\":1730995200000,\"params\":{},\"salseId\":200,\"createBy\":\"admin\",\"createTime\":1731054765355,\"clientCode\":\"101\",\"salseName\":\"出库1\",\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-08 16:32:45'),(211,'销售出库单',2,'com.ktg.mes.wm.controller.WmProductSalseController.execute()','PUT',1,'admin',NULL,'/mes/wm/productsalse/200','127.0.0.1','内网IP','200','{\"msg\":\"出库物资不能为空\",\"code\":500}',0,NULL,'2024-11-08 16:32:57'),(212,'产品销售出库行',1,'com.ktg.mes.wm.controller.WmProductSalseLineController.add()','POST',1,'admin',NULL,'/mes/wm/productsalseline','127.0.0.1','内网IP','{\"quantitySalse\":1,\"itemCode\":\"1001\",\"warehouseName\":\"测试仓库\",\"warehouseCode\":\"WH158\",\"itemName\":\"测试物料\",\"oqcCheck\":\"N\",\"areaName\":\"1原料位\",\"locationId\":201,\"materialStockId\":200,\"locationName\":\"1库区\",\"unitOfMeasure\":\"11\",\"batchCode\":\"101\",\"lineId\":200,\"specification\":\"100\",\"params\":{},\"itemId\":200,\"salseId\":200,\"areaCode\":\"A0036\",\"createBy\":\"admin\",\"areaId\":202,\"createTime\":1731054807580,\"warehouseId\":201,\"locationCode\":\"L046\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-08 16:33:27'),(213,'销售出库单',2,'com.ktg.mes.wm.controller.WmProductSalseController.edit()','PUT',1,'admin',NULL,'/mes/wm/productsalse','127.0.0.1','内网IP','{\"remark\":\"\",\"soCode\":\"102\",\"updateBy\":\"\",\"salseCode\":\"PS20241108001\",\"salseDate\":1730995200000,\"updateTime\":1731054811827,\"params\":{},\"attr4\":0,\"attr3\":0,\"salseId\":200,\"createBy\":\"admin\",\"createTime\":1731054765000,\"clientCode\":\"101\",\"salseName\":\"出库1\",\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-08 16:33:31'),(214,'条码清单',1,'com.ktg.mes.wm.controller.WmBarcodeController.add()','POST',1,'admin',NULL,'/mes/wm/barcode','127.0.0.1','内网IP','{\"barcodeFormart\":\"QR_CODE\",\"barcodeType\":\"BOX_SMALL\",\"barcodeContent\":\"测试\",\"params\":{},\"createTime\":1731054881828,\"barcodeUrl\":\"http://127.0.0.1:9000/public-bucket-mes/2024/11/08/测试_20241108163441A001.png\",\"enableFlag\":\"Y\"}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'bussiness_id\' doesn\'t have a default value\r\n### The error may exist in file [E:\\IdeaProjects\\ktg-mes-master\\ktg-mes\\target\\classes\\mapper\\wm\\WmBarcodeMapper.xml]\r\n### The error may involve com.ktg.mes.wm.mapper.WmBarcodeMapper.insertWmBarcode-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into wm_barcode          ( barcode_formart,             barcode_type,             barcode_content,                                                    barcode_url,             enable_flag,                                                                                           create_time )           values ( ?,             ?,             ?,                                                    ?,             ?,                                                                                           ? )\r\n### Cause: java.sql.SQLException: Field \'bussiness_id\' doesn\'t have a default value\n; Field \'bussiness_id\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'bussiness_id\' doesn\'t have a default value','2024-11-08 16:34:41'),(215,'条码清单',1,'com.ktg.mes.wm.controller.WmBarcodeController.add()','POST',1,'admin',NULL,'/mes/wm/barcode','127.0.0.1','内网IP','{\"barcodeFormart\":\"QR_CODE\",\"barcodeType\":\"ITEM\",\"barcodeContent\":\"测试\",\"params\":{},\"createTime\":1731054919188,\"barcodeUrl\":\"http://127.0.0.1:9000/public-bucket-mes/2024/11/08/测试_20241108163519A002.png\",\"enableFlag\":\"Y\"}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'bussiness_id\' doesn\'t have a default value\r\n### The error may exist in file [E:\\IdeaProjects\\ktg-mes-master\\ktg-mes\\target\\classes\\mapper\\wm\\WmBarcodeMapper.xml]\r\n### The error may involve com.ktg.mes.wm.mapper.WmBarcodeMapper.insertWmBarcode-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into wm_barcode          ( barcode_formart,             barcode_type,             barcode_content,                                                    barcode_url,             enable_flag,                                                                                           create_time )           values ( ?,             ?,             ?,                                                    ?,             ?,                                                                                           ? )\r\n### Cause: java.sql.SQLException: Field \'bussiness_id\' doesn\'t have a default value\n; Field \'bussiness_id\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'bussiness_id\' doesn\'t have a default value','2024-11-08 16:35:19'),(216,'条码清单',1,'com.ktg.mes.wm.controller.WmBarcodeController.add()','POST',1,'admin',NULL,'/mes/wm/barcode','127.0.0.1','内网IP','{\"bussinessId\":203,\"barcodeFormart\":\"QR_CODE\",\"barcodeType\":\"ITEM\",\"barcodeContent\":\"ITEM-IF2024110838\",\"bussinessName\":\"测试物料2\",\"params\":{},\"createTime\":1731055145822,\"bussinessCode\":\"IF2024110838\",\"barcodeUrl\":\"http://127.0.0.1:9000/public-bucket-mes/2024/11/08/ITEM-IF2024110838_20241108163905A003.png\",\"enableFlag\":\"Y\",\"barcodeId\":200}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-08 16:39:05'),(217,'条码清单',1,'com.ktg.mes.wm.controller.WmBarcodeController.add()','POST',1,'admin',NULL,'/mes/wm/barcode','127.0.0.1','内网IP','{\"barcodeFormart\":\"EAN_CODE\",\"barcodeType\":\"BOX_SMALL\",\"barcodeContent\":\"hello\",\"params\":{},\"enableFlag\":\"Y\"}',NULL,1,'生成条码发生错误：Invalid characters found. Valid are 0-9 only. Message: hello','2024-11-08 16:39:25'),(218,'条码清单',1,'com.ktg.mes.wm.controller.WmBarcodeController.add()','POST',1,'admin',NULL,'/mes/wm/barcode','127.0.0.1','内网IP','{\"barcodeFormart\":\"EAN_CODE\",\"barcodeType\":\"BOX_SMALL\",\"barcodeContent\":\"你好\",\"params\":{},\"enableFlag\":\"Y\"}',NULL,1,'生成条码发生错误：Invalid characters found. Valid are 0-9 only. Message: 你好','2024-11-08 16:39:34'),(219,'条码清单',1,'com.ktg.mes.wm.controller.WmBarcodeController.add()','POST',1,'admin',NULL,'/mes/wm/barcode','127.0.0.1','内网IP','{\"barcodeFormart\":\"EAN_CODE\",\"barcodeType\":\"BOX_SMALL\",\"barcodeContent\":\"1230\",\"params\":{},\"enableFlag\":\"Y\"}',NULL,1,'生成条码发生错误：Message must be 11 or 12 characters long. Message: 1230','2024-11-08 16:39:47'),(220,'条码清单',1,'com.ktg.mes.wm.controller.WmBarcodeController.add()','POST',1,'admin',NULL,'/mes/wm/barcode','127.0.0.1','内网IP','{\"barcodeFormart\":\"EAN_CODE\",\"barcodeType\":\"BOX_SMALL\",\"barcodeContent\":\"15544455566\",\"params\":{},\"enableFlag\":\"Y\"}',NULL,1,'生成条码发生错误：Message must be 11 or 12 characters long. Message: 15544455566','2024-11-08 16:40:04'),(221,'条码清单',1,'com.ktg.mes.wm.controller.WmBarcodeController.add()','POST',1,'admin',NULL,'/mes/wm/barcode','127.0.0.1','内网IP','{\"barcodeFormart\":\"EAN_CODE\",\"barcodeType\":\"BOX_SMALL\",\"barcodeContent\":\"1554445556\",\"params\":{},\"enableFlag\":\"Y\"}',NULL,1,'生成条码发生错误：Message must be 11 or 12 characters long. Message: 1554445556','2024-11-08 16:40:21'),(222,'条码清单',1,'com.ktg.mes.wm.controller.WmBarcodeController.add()','POST',1,'admin',NULL,'/mes/wm/barcode','127.0.0.1','内网IP','{\"bussinessId\":200,\"barcodeFormart\":\"EAN_CODE\",\"barcodeType\":\"STOCK\",\"barcodeContent\":\"STOCK-200\",\"bussinessName\":\"测试物料|null|比亚迪|101\",\"params\":{},\"bussinessCode\":\"1001\",\"enableFlag\":\"Y\"}',NULL,1,'生成条码发生错误：Invalid characters found. Valid are 0-9 only. Message: STOCK-200','2024-11-08 16:40:32'),(223,'条码清单',1,'com.ktg.mes.wm.controller.WmBarcodeController.add()','POST',1,'admin',NULL,'/mes/wm/barcode','127.0.0.1','内网IP','{\"bussinessId\":200,\"barcodeFormart\":\"EAN_CODE\",\"barcodeType\":\"STOCK\",\"barcodeContent\":\"200\",\"bussinessName\":\"测试物料|null|比亚迪|101\",\"params\":{},\"bussinessCode\":\"1001\",\"enableFlag\":\"Y\"}',NULL,1,'生成条码发生错误：Message must be 11 or 12 characters long. Message: 200','2024-11-08 16:40:54'),(224,'条码清单',1,'com.ktg.mes.wm.controller.WmBarcodeController.add()','POST',1,'admin',NULL,'/mes/wm/barcode','127.0.0.1','内网IP','{\"bussinessId\":200,\"barcodeFormart\":\"EAN_CODE\",\"barcodeType\":\"STOCK\",\"barcodeContent\":\"1234567890as\",\"bussinessName\":\"测试物料|null|比亚迪|101\",\"params\":{},\"bussinessCode\":\"1001\",\"enableFlag\":\"Y\"}',NULL,1,'生成条码发生错误：Invalid characters found. Valid are 0-9 only. Message: 1234567890as','2024-11-08 16:41:35'),(225,'条码清单',1,'com.ktg.mes.wm.controller.WmBarcodeController.add()','POST',1,'admin',NULL,'/mes/wm/barcode','127.0.0.1','内网IP','{\"bussinessId\":200,\"barcodeFormart\":\"EAN_CODE\",\"barcodeType\":\"STOCK\",\"barcodeContent\":\"abc123abcsd\",\"bussinessName\":\"测试物料|null|比亚迪|101\",\"params\":{},\"bussinessCode\":\"1001\",\"enableFlag\":\"Y\"}',NULL,1,'生成条码发生错误：Invalid characters found. Valid are 0-9 only. Message: abc123abcsd','2024-11-08 16:41:52'),(226,'条码清单',1,'com.ktg.mes.wm.controller.WmBarcodeController.add()','POST',1,'admin',NULL,'/mes/wm/barcode','127.0.0.1','内网IP','{\"bussinessId\":200,\"barcodeFormart\":\"EAN_CODE\",\"barcodeType\":\"STOCK\",\"barcodeContent\":\"12345678901\",\"bussinessName\":\"测试物料|null|比亚迪|101\",\"params\":{},\"bussinessCode\":\"1001\",\"enableFlag\":\"Y\"}',NULL,1,'生成条码发生错误：Message must be 11 or 12 characters long. Message: 12345678901','2024-11-08 16:42:48'),(227,'条码清单',1,'com.ktg.mes.wm.controller.WmBarcodeController.add()','POST',1,'admin',NULL,'/mes/wm/barcode','127.0.0.1','内网IP','{\"bussinessId\":200,\"barcodeFormart\":\"EAN_CODE\",\"barcodeType\":\"STOCK\",\"barcodeContent\":\"1234567890\",\"bussinessName\":\"测试物料|null|比亚迪|101\",\"params\":{},\"bussinessCode\":\"1001\",\"enableFlag\":\"Y\"}',NULL,1,'生成条码发生错误：Message must be 11 or 12 characters long. Message: 1234567890','2024-11-08 16:42:55'),(228,'条码清单',1,'com.ktg.mes.wm.controller.WmBarcodeController.add()','POST',1,'admin',NULL,'/mes/wm/barcode','127.0.0.1','内网IP','{\"bussinessId\":200,\"barcodeFormart\":\"UPC_CODE\",\"barcodeType\":\"BOX_SMALL\",\"barcodeContent\":\"1234567890\",\"bussinessName\":\"测试物料|null|比亚迪|101\",\"params\":{},\"bussinessCode\":\"1001\",\"enableFlag\":\"Y\"}',NULL,1,'生成条码发生错误：Message must be 11 or 12 characters long. Message: 1234567890','2024-11-08 16:43:49'),(229,'条码清单',1,'com.ktg.mes.wm.controller.WmBarcodeController.add()','POST',1,'admin',NULL,'/mes/wm/barcode','127.0.0.1','内网IP','{\"bussinessId\":200,\"barcodeFormart\":\"UPC_CODE\",\"barcodeType\":\"BOX_SMALL\",\"barcodeContent\":\"12345678901\",\"bussinessName\":\"测试物料|null|比亚迪|101\",\"params\":{},\"createTime\":1731055457156,\"bussinessCode\":\"1001\",\"barcodeUrl\":\"http://127.0.0.1:9000/public-bucket-mes/2024/11/08/12345678901_20241108164417A004.png\",\"enableFlag\":\"Y\",\"barcodeId\":201}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-08 16:44:17'),(230,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/PACKAGE_CODE','127.0.0.1','内网IP','{ruleCode=PACKAGE_CODE}','\"PACK202411080001\"',0,NULL,'2024-11-08 16:44:29'),(231,'装箱单',1,'com.ktg.mes.wm.controller.WmPackageController.add()','POST',1,'admin',NULL,'/mes/wm/package','127.0.0.1','内网IP','{\"clientName\":\"张三\",\"soCode\":\"101\",\"enableFlag\":\"Y\",\"packageId\":200,\"barcodeContent\":\"PACKAGE-PACK202411080001\",\"updateTime\":1731055480551,\"params\":{},\"packageDate\":1730995200000,\"createTime\":1731055480500,\"clientCode\":\"101\",\"packageCode\":\"PACK202411080001\",\"barcodeUrl\":\"http://127.0.0.1:9000/public-bucket-mes/2024/11/08/PACKAGE-PACK202411080001_20241108164440A005.png\",\"barcodeId\":202,\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-08 16:44:40'),(232,'装箱单',2,'com.ktg.mes.wm.controller.WmPackageController.edit()','PUT',1,'admin',NULL,'/mes/wm/package','127.0.0.1','内网IP','{\"crossWeight\":15,\"clientName\":\"张三\",\"packageWidth\":11,\"remark\":\"\",\"inspectorName\":\"张三\",\"soCode\":\"101\",\"updateBy\":\"\",\"packageLength\":11,\"ancestors\":\"0\",\"enableFlag\":\"Y\",\"packageId\":200,\"barcodeContent\":\"PACKAGE-PACK202411080001\",\"updateTime\":1731055772010,\"params\":{},\"attr4\":0,\"parentId\":0,\"attr3\":0,\"createBy\":\"\",\"netWeight\":10,\"packageDate\":1730995200000,\"packageHeight\":11,\"createTime\":1731055481000,\"clientCode\":\"101\",\"packageCode\":\"PACK202411080001\",\"barcodeUrl\":\"http://127.0.0.1:9000/public-bucket-mes/2024/11/08/PACKAGE-PACK202411080001_20241108164440A005.png\",\"barcodeId\":202,\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-08 16:49:32'),(233,'装箱明细',1,'com.ktg.mes.wm.controller.WmPackageLineController.add()','POST',1,'admin',NULL,'/mes/wm/packageline','127.0.0.1','内网IP','{\"itemCode\":\"1001\",\"itemName\":\"测试物料\",\"workorderId\":200,\"unitOfMeasure\":\"千克\",\"packageId\":200,\"lineId\":200,\"params\":{},\"itemId\":200,\"workorderCode\":\"MO202411070001\",\"createTime\":1731055873081,\"quantityPackage\":0}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-08 16:51:13'),(234,'装箱单',2,'com.ktg.mes.wm.controller.WmPackageController.edit()','PUT',1,'admin',NULL,'/mes/wm/package','127.0.0.1','内网IP','{\"crossWeight\":15,\"clientName\":\"张三\",\"packageWidth\":11,\"remark\":\"\",\"inspectorName\":\"张三\",\"soCode\":\"101\",\"updateBy\":\"\",\"packageLength\":11,\"ancestors\":\"0\",\"enableFlag\":\"Y\",\"packageId\":200,\"barcodeContent\":\"PACKAGE-PACK202411080001\",\"updateTime\":1731055890769,\"params\":{},\"attr4\":0,\"parentId\":0,\"attr3\":0,\"createBy\":\"\",\"netWeight\":10,\"packageDate\":1730995200000,\"packageHeight\":11,\"createTime\":1731055481000,\"clientCode\":\"101\",\"packageCode\":\"PACK202411080001\",\"barcodeUrl\":\"http://127.0.0.1:9000/public-bucket-mes/2024/11/08/PACKAGE-PACK202411080001_20241108164440A005.png\",\"barcodeId\":202,\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-08 16:51:30'),(235,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/MACHINERY_CODE','127.0.0.1','内网IP','{ruleCode=MACHINERY_CODE}','\"M0056\"',0,NULL,'2024-11-08 16:58:59'),(236,'设备',1,'com.ktg.mes.dv.controller.DvMachineryController.add()','POST',1,'admin',NULL,'/mes/dv/machinery','127.0.0.1','内网IP','{\"machineryCode\":\"M0056\",\"machineryId\":200,\"machineryName\":\"设备11\",\"machinerySpec\":\"111\",\"params\":{},\"createTime\":1731056361670,\"machineryTypeId\":201,\"workshopId\":200,\"machineryBrand\":\"华为\",\"status\":\"STOP\"}','{\"msg\":\"操作成功\",\"code\":200,\"data\":200}',0,NULL,'2024-11-08 16:59:21'),(237,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/SUBJECT_CODE','127.0.0.1','内网IP','{ruleCode=SUBJECT_CODE}','\"SUB049\"',0,NULL,'2024-11-08 17:00:31'),(238,'设备点检保养项目',1,'com.ktg.mes.dv.controller.DvSubjectController.add()','POST',1,'admin',NULL,'/mes/dv/dvsubject','127.0.0.1','内网IP','{\"params\":{},\"subjectType\":\"CHECK\",\"subjectId\":200,\"subjectContent\":\"检查电路\",\"createTime\":1731056450174,\"enableFlag\":\"Y\",\"subjectCode\":\"SUB049\",\"subjectName\":\"保养1\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-08 17:00:50'),(239,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/CHECKPLAN_CODE','127.0.0.1','内网IP','{ruleCode=CHECKPLAN_CODE}','\"PLAN2024001\"',0,NULL,'2024-11-08 17:01:04'),(240,'设备点检计划头',1,'com.ktg.mes.dv.controller.DvCheckPlanController.add()','POST',1,'admin',NULL,'/mes/dv/checkplan','127.0.0.1','内网IP','{\"planType\":\"MAINTEN\",\"endDate\":1731686400000,\"planName\":\"计划1\",\"params\":{},\"planCode\":\"PLAN2024001\",\"cycleType\":\"DAY\",\"createTime\":1731056484811,\"planId\":200,\"cycleCount\":1,\"startDate\":1730995200000,\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-08 17:01:24'),(241,'点检设备',1,'com.ktg.mes.dv.controller.DvCheckMachineryController.add()','POST',1,'admin',NULL,'/mes/dv/checkmachinery','127.0.0.1','内网IP','{\"machineryCode\":\"M0056\",\"machineryId\":200,\"machineryName\":\"设备11\",\"machinerySpec\":\"111\",\"remark\":\"\",\"params\":{},\"attr4\":0,\"attr3\":0,\"recordId\":200,\"createBy\":\"\",\"createTime\":1731056493350,\"updateBy\":\"\",\"planId\":200,\"machineryBrand\":\"华为\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-08 17:01:33'),(242,'点检项目',1,'com.ktg.mes.dv.controller.DvCheckSubjectController.add()','POST',1,'admin',NULL,'/mes/dv/checksubject','127.0.0.1','内网IP','{\"remark\":\"\",\"params\":{},\"subjectType\":\"CHECK\",\"attr4\":0,\"subjectId\":200,\"attr3\":0,\"recordId\":200,\"createBy\":\"\",\"subjectContent\":\"检查电路\",\"createTime\":1731056498189,\"updateBy\":\"\",\"planId\":200,\"subjectCode\":\"SUB049\",\"subjectName\":\"保养1\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-08 17:01:38'),(243,'设备点检计划头',2,'com.ktg.mes.dv.controller.DvCheckPlanController.edit()','PUT',1,'admin',NULL,'/mes/dv/checkplan','127.0.0.1','内网IP','{\"planType\":\"MAINTEN\",\"endDate\":1731686400000,\"planName\":\"计划1\",\"remark\":\"\",\"updateTime\":1731056500959,\"params\":{},\"attr4\":0,\"planCode\":\"PLAN2024001\",\"attr3\":0,\"cycleType\":\"DAY\",\"createBy\":\"\",\"createTime\":1731056485000,\"updateBy\":\"\",\"planId\":200,\"cycleCount\":1,\"startDate\":1730995200000,\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-08 17:01:40'),(244,'设备点检计划头',2,'com.ktg.mes.dv.controller.DvCheckPlanController.edit()','PUT',1,'admin',NULL,'/mes/dv/checkplan','127.0.0.1','内网IP','{\"planType\":\"MAINTEN\",\"endDate\":1731686400000,\"planName\":\"计划1\",\"remark\":\"\",\"updateTime\":1731056505863,\"params\":{},\"attr4\":0,\"planCode\":\"PLAN2024001\",\"attr3\":0,\"cycleType\":\"DAY\",\"createBy\":\"\",\"createTime\":1731056485000,\"updateBy\":\"\",\"planId\":200,\"cycleCount\":1,\"startDate\":1730995200000,\"status\":\"FINISHED\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-08 17:01:45'),(245,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/REPAIR_CODE','127.0.0.1','内网IP','{ruleCode=REPAIR_CODE}','\"REP2024001\"',0,NULL,'2024-11-08 17:07:27'),(246,'设备维修单',1,'com.ktg.mes.dv.controller.DvRepairController.add()','POST',1,'admin',NULL,'/mes/dv/repair','127.0.0.1','内网IP','{\"machineryCode\":\"M0056\",\"machineryId\":200,\"repairId\":200,\"machineryTypeId\":201,\"repairCode\":\"REP2024001\",\"requireDate\":1731081600000,\"machineryName\":\"设备11\",\"params\":{},\"repairResult\":\"\",\"repairName\":\"维修1\",\"createTime\":1731056861609,\"machineryBrand\":\"华为\",\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-08 17:07:41'),(247,'设备维修单行',1,'com.ktg.mes.dv.controller.DvRepairLineController.add()','POST',1,'admin',NULL,'/mes/dv/repairline','127.0.0.1','内网IP','{\"lineId\":200,\"repairId\":200,\"params\":{},\"malfunction\":\"线路有问题\",\"createTime\":1731056887045,\"subjectName\":\"维系设备\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-08 17:08:07'),(248,'设备维修单',2,'com.ktg.mes.dv.controller.DvRepairController.edit()','PUT',1,'admin',NULL,'/mes/dv/repair','127.0.0.1','内网IP','{\"machineryCode\":\"M0056\",\"machineryId\":200,\"remark\":\"\",\"repairId\":200,\"updateBy\":\"\",\"machineryTypeId\":201,\"repairCode\":\"REP2024001\",\"requireDate\":1731081600000,\"machineryName\":\"设备11\",\"updateTime\":1731056897308,\"params\":{},\"attr4\":0,\"attr3\":0,\"repairResult\":\"\",\"createBy\":\"\",\"repairName\":\"维修1\",\"createTime\":1731056862000,\"machineryBrand\":\"华为\",\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-08 17:08:17'),(249,'设备维修单行',2,'com.ktg.mes.dv.controller.DvRepairLineController.edit()','PUT',1,'admin',NULL,'/mes/dv/repairline','127.0.0.1','内网IP','{\"lineId\":200,\"repairDes\":\"已解决\",\"remark\":\"\",\"repairId\":200,\"updateTime\":1731056918908,\"params\":{},\"attr4\":0,\"attr3\":0,\"createBy\":\"\",\"malfunction\":\"线路有问题\",\"createTime\":1731056887000,\"updateBy\":\"\",\"malfunctionUrl\":\"线路有问题\",\"subjectName\":\"维系设备\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-08 17:08:38'),(250,'设备维修单',2,'com.ktg.mes.dv.controller.DvRepairController.edit()','PUT',1,'admin',NULL,'/mes/dv/repair','127.0.0.1','内网IP','{\"machineryCode\":\"M0056\",\"machineryId\":200,\"remark\":\"\",\"repairId\":200,\"updateBy\":\"\",\"machineryTypeId\":201,\"repairCode\":\"REP2024001\",\"requireDate\":1731081600000,\"machineryName\":\"设备11\",\"updateTime\":1731056922290,\"params\":{},\"attr4\":0,\"attr3\":0,\"repairResult\":\"\",\"createBy\":\"\",\"repairName\":\"维修1\",\"createTime\":1731056862000,\"machineryBrand\":\"华为\",\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-08 17:08:42'),(251,'设备维修单行',1,'com.ktg.mes.dv.controller.DvRepairLineController.add()','POST',1,'admin',NULL,'/mes/dv/repairline','127.0.0.1','内网IP','{\"lineId\":201,\"repairDes\":\"维修完毕\",\"repairId\":200,\"params\":{},\"malfunction\":\"机器故障\",\"createTime\":1731057017436,\"subjectName\":\"维修2\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-08 17:10:17'),(252,'设备维修单',2,'com.ktg.mes.dv.controller.DvRepairController.edit()','PUT',1,'admin',NULL,'/mes/dv/repair','127.0.0.1','内网IP','{\"machineryCode\":\"M0056\",\"machineryId\":200,\"remark\":\"\",\"repairId\":200,\"updateBy\":\"\",\"machineryTypeId\":201,\"repairCode\":\"REP2024001\",\"requireDate\":1731081600000,\"machineryName\":\"设备11\",\"updateTime\":1731057024209,\"params\":{},\"attr4\":0,\"attr3\":0,\"repairResult\":\"\",\"createBy\":\"\",\"repairName\":\"维修1\",\"createTime\":1731056862000,\"machineryBrand\":\"华为\",\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-08 17:10:24'),(253,'生产工序内容',1,'com.ktg.mes.pro.controller.ProProcessContentController.add()','POST',1,'admin',NULL,'/mes/pro/processcontent','127.0.0.1','内网IP','{\"contentId\":200,\"orderNum\":1,\"params\":{},\"createTime\":1731057209518,\"processId\":200,\"docUrl\":\"材料\",\"device\":\"设备1\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-08 17:13:29'),(254,'生产工序',2,'com.ktg.mes.pro.controller.ProProcessController.edit()','PUT',1,'admin',NULL,'/mes/pro/process','127.0.0.1','内网IP','{\"remark\":\"\",\"updateTime\":1731057217668,\"params\":{},\"attr4\":0,\"attr3\":0,\"createBy\":\"\",\"createTime\":1730987845000,\"processId\":200,\"processName\":\"注塑\",\"updateBy\":\"\",\"processCode\":\"PROCESS195\",\"enableFlag\":\"Y\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-08 17:13:37'),(255,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/ROUTE_CODE','127.0.0.1','内网IP','{ruleCode=ROUTE_CODE}','\"R1123\"',0,NULL,'2024-11-08 17:14:02'),(256,'工艺路线',1,'com.ktg.mes.pro.controller.ProRouteController.add()','POST',1,'admin',NULL,'/mes/pro/proroute','127.0.0.1','内网IP','{\"routeCode\":\"R1123\",\"params\":{},\"routeDesc\":\"工艺\",\"routeName\":\"工艺1\",\"routeId\":200,\"createTime\":1731057251339,\"enableFlag\":\"Y\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-08 17:14:11'),(257,'工艺组成',1,'com.ktg.mes.pro.controller.ProRouteProcessController.add()','POST',1,'admin',NULL,'/mes/pro/routeprocess','127.0.0.1','内网IP','{\"orderNum\":1,\"nextProcessName\":\"无\",\"recordId\":200,\"routeId\":200,\"processId\":200,\"processName\":\"注塑\",\"defaultPreTime\":0,\"params\":{},\"isCheck\":\"N\",\"createTime\":1731057272205,\"keyFlag\":\"Y\",\"processCode\":\"PROCESS195\",\"nextProcessId\":0,\"colorCode\":\"#00AEF3\",\"linkType\":\"FF\",\"defaultSufTime\":0}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-08 17:14:32'),(258,'产品制程',1,'com.ktg.mes.pro.controller.ProRouteProductController.add()','POST',1,'admin',NULL,'/mes/pro/routeproduct','127.0.0.1','内网IP','{\"unitOfMeasure\":\"PCS\",\"itemCode\":\"IF2024110838\",\"specification\":\"100\",\"params\":{},\"recordId\":200,\"itemId\":203,\"itemName\":\"测试物料2\",\"routeId\":200,\"createTime\":1731057283489}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-08 17:14:43'),(259,'工艺路线',2,'com.ktg.mes.pro.controller.ProRouteController.edit()','PUT',1,'admin',NULL,'/mes/pro/proroute','127.0.0.1','内网IP','{\"routeCode\":\"R1123\",\"remark\":\"\",\"updateTime\":1731057286561,\"params\":{},\"routeDesc\":\"工艺\",\"attr4\":0,\"attr3\":0,\"routeName\":\"工艺1\",\"createBy\":\"\",\"routeId\":200,\"createTime\":1731057251000,\"updateBy\":\"\",\"enableFlag\":\"Y\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-08 17:14:46'),(260,'工艺组成',1,'com.ktg.mes.pro.controller.ProRouteProcessController.add()','POST',1,'admin',NULL,'/mes/pro/routeprocess','127.0.0.1','内网IP','{\"orderNum\":1,\"routeId\":200,\"processId\":200,\"defaultPreTime\":0,\"params\":{},\"isCheck\":\"N\",\"keyFlag\":\"Y\",\"colorCode\":\"#00AEF3\",\"linkType\":\"FS\",\"defaultSufTime\":0}','{\"msg\":\"序号已存在！\",\"code\":500}',0,NULL,'2024-11-08 17:16:48'),(261,'工艺组成',1,'com.ktg.mes.pro.controller.ProRouteProcessController.add()','POST',1,'admin',NULL,'/mes/pro/routeprocess','127.0.0.1','内网IP','{\"orderNum\":2,\"routeId\":200,\"processId\":200,\"defaultPreTime\":0,\"params\":{},\"isCheck\":\"N\",\"keyFlag\":\"Y\",\"colorCode\":\"#00AEF3\",\"linkType\":\"FS\",\"defaultSufTime\":0}','{\"msg\":\"不能重复添加工序！\",\"code\":500}',0,NULL,'2024-11-08 17:16:53'),(262,'工艺组成',1,'com.ktg.mes.pro.controller.ProRouteProcessController.add()','POST',1,'admin',NULL,'/mes/pro/routeprocess','127.0.0.1','内网IP','{\"orderNum\":3,\"routeId\":200,\"processId\":200,\"defaultPreTime\":0,\"params\":{},\"isCheck\":\"N\",\"keyFlag\":\"Y\",\"colorCode\":\"#00AEF3\",\"linkType\":\"FS\",\"defaultSufTime\":0}','{\"msg\":\"不能重复添加工序！\",\"code\":500}',0,NULL,'2024-11-08 17:16:59'),(263,'工艺组成',1,'com.ktg.mes.pro.controller.ProRouteProcessController.add()','POST',1,'admin',NULL,'/mes/pro/routeprocess','127.0.0.1','内网IP','{\"orderNum\":3,\"routeId\":200,\"processId\":200,\"defaultPreTime\":0,\"params\":{},\"isCheck\":\"N\",\"keyFlag\":\"Y\",\"colorCode\":\"#00AEF3\",\"linkType\":\"SS\",\"defaultSufTime\":0}','{\"msg\":\"不能重复添加工序！\",\"code\":500}',0,NULL,'2024-11-08 17:17:09'),(264,'工艺组成',2,'com.ktg.mes.pro.controller.ProRouteProcessController.edit()','PUT',1,'admin',NULL,'/mes/pro/routeprocess','127.0.0.1','内网IP','{\"orderNum\":1,\"remark\":\"\",\"nextProcessName\":\"无\",\"recordId\":200,\"routeId\":200,\"processId\":200,\"processName\":\"注塑\",\"updateBy\":\"\",\"defaultPreTime\":1,\"updateTime\":1731057452386,\"params\":{},\"attr4\":0,\"attr3\":0,\"createBy\":\"\",\"isCheck\":\"N\",\"createTime\":1731057272000,\"keyFlag\":\"Y\",\"processCode\":\"PROCESS195\",\"nextProcessId\":0,\"colorCode\":\"#00AEF3\",\"linkType\":\"SS\",\"defaultSufTime\":1}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-08 17:17:32'),(265,'产品制程',1,'com.ktg.mes.pro.controller.ProRouteProductController.add()','POST',1,'admin',NULL,'/mes/pro/routeproduct','127.0.0.1','内网IP','{\"unitOfMeasure\":\"mm\",\"itemCode\":\"IF2024110635\",\"specification\":\"100\",\"params\":{},\"recordId\":201,\"itemId\":201,\"itemName\":\"铁板\",\"routeId\":200,\"createTime\":1731057469134}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-08 17:17:49'),(266,'工艺组成',1,'com.ktg.mes.pro.controller.ProRouteProcessController.add()','POST',1,'admin',NULL,'/mes/pro/routeprocess','127.0.0.1','内网IP','{\"orderNum\":2,\"routeId\":200,\"processId\":200,\"defaultPreTime\":1,\"params\":{},\"isCheck\":\"N\",\"keyFlag\":\"Y\",\"colorCode\":\"#00AEF3\",\"linkType\":\"FF\",\"defaultSufTime\":1}','{\"msg\":\"不能重复添加工序！\",\"code\":500}',0,NULL,'2024-11-08 17:18:10'),(267,'工艺路线',2,'com.ktg.mes.pro.controller.ProRouteController.edit()','PUT',1,'admin',NULL,'/mes/pro/proroute','127.0.0.1','内网IP','{\"routeCode\":\"R1123\",\"remark\":\"\",\"updateTime\":1731057500143,\"params\":{},\"routeDesc\":\"工艺\",\"attr4\":0,\"attr3\":0,\"routeName\":\"工艺1\",\"createBy\":\"\",\"routeId\":200,\"createTime\":1731057251000,\"updateBy\":\"\",\"enableFlag\":\"Y\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-08 17:18:20'),(268,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/WORKORDER_CODE','127.0.0.1','内网IP','{ruleCode=WORKORDER_CODE}','\"MO202411080001\"',0,NULL,'2024-11-08 17:18:39'),(269,'生产工单',1,'com.ktg.mes.pro.controller.ProWorkorderController.add()','POST',1,'admin',NULL,'/mes/pro/workorder','127.0.0.1','内网IP','{\"productSpc\":\"100\",\"productName\":\"铁板\",\"sourceCode\":\"1001\",\"workorderId\":201,\"children\":[],\"workorderName\":\"工单2\",\"workorderType\":\"SELF\",\"requestDate\":1732204800000,\"ancestors\":\"0,0\",\"orderSource\":\"ORDER\",\"quantity\":1,\"productId\":201,\"unitOfMeasure\":\"毫米\",\"batchCode\":\"2\",\"params\":{},\"parentId\":200,\"createBy\":\"admin\",\"productCode\":\"IF2024110635\",\"workorderCode\":\"MO202411080001\",\"createTime\":1731057542900,\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200,\"data\":201}',0,NULL,'2024-11-08 17:19:02'),(270,'生产工单',2,'com.ktg.mes.pro.controller.ProWorkorderController.edit()','PUT',1,'admin',NULL,'/mes/pro/workorder','127.0.0.1','内网IP','{\"productSpc\":\"100\",\"productName\":\"铁板\",\"sourceCode\":\"1001\",\"workorderId\":201,\"children\":[],\"workorderName\":\"工单2\",\"workorderType\":\"SELF\",\"requestDate\":1732204800000,\"orderSource\":\"ORDER\",\"quantity\":1,\"productId\":201,\"unitOfMeasure\":\"毫米\",\"batchCode\":\"2\",\"updateTime\":1731057550937,\"params\":{},\"parentId\":200,\"productCode\":\"IF2024110635\",\"workorderCode\":\"MO202411080001\",\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-08 17:19:10'),(271,'生产工单',2,'com.ktg.mes.pro.controller.ProWorkorderController.edit()','PUT',1,'admin',NULL,'/mes/pro/workorder','127.0.0.1','内网IP','{\"productSpc\":\"100\",\"productName\":\"铁板\",\"sourceCode\":\"1001\",\"workorderId\":201,\"children\":[],\"workorderName\":\"工单2\",\"workorderType\":\"SELF\",\"requestDate\":1732204800000,\"orderSource\":\"ORDER\",\"quantity\":1,\"productId\":201,\"unitOfMeasure\":\"毫米\",\"batchCode\":\"2\",\"updateTime\":1731057557377,\"params\":{},\"parentId\":200,\"productCode\":\"IF2024110635\",\"workorderCode\":\"MO202411080001\",\"status\":\"CONFIRMED\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-08 17:19:17'),(272,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/PROCESS_CODE','127.0.0.1','内网IP','{ruleCode=PROCESS_CODE}','\"PROCESS196\"',0,NULL,'2024-11-08 17:19:32'),(273,'生产工序',1,'com.ktg.mes.pro.controller.ProProcessController.add()','POST',1,'admin',NULL,'/mes/pro/process','127.0.0.1','内网IP','{\"params\":{},\"createTime\":1731057584579,\"processId\":201,\"processName\":\"半成品\",\"processCode\":\"PROCESS196\",\"enableFlag\":\"Y\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-08 17:19:44'),(274,'生产工序内容',1,'com.ktg.mes.pro.controller.ProProcessContentController.add()','POST',1,'admin',NULL,'/mes/pro/processcontent','127.0.0.1','内网IP','{\"contentId\":201,\"orderNum\":1,\"params\":{},\"material\":\"2\",\"createTime\":1731057597516,\"processId\":201,\"docUrl\":\"2\",\"device\":\"2\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-08 17:19:57'),(275,'生产工序',2,'com.ktg.mes.pro.controller.ProProcessController.edit()','PUT',1,'admin',NULL,'/mes/pro/process','127.0.0.1','内网IP','{\"remark\":\"\",\"updateTime\":1731057602620,\"params\":{},\"attr4\":0,\"attr3\":0,\"createBy\":\"\",\"createTime\":1731057585000,\"processId\":201,\"processName\":\"半成品\",\"updateBy\":\"\",\"processCode\":\"PROCESS196\",\"enableFlag\":\"Y\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-08 17:20:02'),(276,'工艺组成',1,'com.ktg.mes.pro.controller.ProRouteProcessController.add()','POST',1,'admin',NULL,'/mes/pro/routeprocess','127.0.0.1','内网IP','{\"orderNum\":2,\"routeId\":200,\"processId\":201,\"defaultPreTime\":0,\"params\":{},\"isCheck\":\"N\",\"keyFlag\":\"Y\",\"colorCode\":\"#00AEF3\",\"linkType\":\"FF\",\"defaultSufTime\":0}','{\"msg\":\"当前工艺路线已经指定过关键工序\",\"code\":500}',0,NULL,'2024-11-08 17:20:24'),(277,'工艺组成',1,'com.ktg.mes.pro.controller.ProRouteProcessController.add()','POST',1,'admin',NULL,'/mes/pro/routeprocess','127.0.0.1','内网IP','{\"orderNum\":2,\"nextProcessName\":\"无\",\"recordId\":201,\"routeId\":200,\"processId\":201,\"processName\":\"半成品\",\"defaultPreTime\":0,\"params\":{},\"isCheck\":\"N\",\"createTime\":1731057629880,\"keyFlag\":\"N\",\"processCode\":\"PROCESS196\",\"nextProcessId\":0,\"colorCode\":\"#00AEF3\",\"linkType\":\"FF\",\"defaultSufTime\":0}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-08 17:20:29'),(278,'工艺路线',2,'com.ktg.mes.pro.controller.ProRouteController.edit()','PUT',1,'admin',NULL,'/mes/pro/proroute','127.0.0.1','内网IP','{\"routeCode\":\"R1123\",\"remark\":\"\",\"updateTime\":1731057633926,\"params\":{},\"routeDesc\":\"工艺\",\"attr4\":0,\"attr3\":0,\"routeName\":\"工艺1\",\"createBy\":\"\",\"routeId\":200,\"createTime\":1731057251000,\"updateBy\":\"\",\"enableFlag\":\"Y\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-08 17:20:33'),(279,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/ROUTE_CODE','127.0.0.1','内网IP','{ruleCode=ROUTE_CODE}','\"R1124\"',0,NULL,'2024-11-08 17:21:01'),(280,'工艺路线',1,'com.ktg.mes.pro.controller.ProRouteController.add()','POST',1,'admin',NULL,'/mes/pro/proroute','127.0.0.1','内网IP','{\"routeCode\":\"R1124\",\"params\":{},\"routeName\":\"工艺2\",\"routeId\":201,\"createTime\":1731057668110,\"enableFlag\":\"Y\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-08 17:21:08'),(281,'工艺路线',2,'com.ktg.mes.pro.controller.ProRouteController.edit()','PUT',1,'admin',NULL,'/mes/pro/proroute','127.0.0.1','内网IP','{\"routeCode\":\"R1123\",\"remark\":\"\",\"updateTime\":1731057675043,\"params\":{},\"routeDesc\":\"工艺\",\"attr4\":0,\"attr3\":0,\"routeName\":\"工艺1\",\"createBy\":\"\",\"routeId\":200,\"createTime\":1731057251000,\"updateBy\":\"\",\"enableFlag\":\"Y\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-08 17:21:15'),(282,'工艺组成',1,'com.ktg.mes.pro.controller.ProRouteProcessController.add()','POST',1,'admin',NULL,'/mes/pro/routeprocess','127.0.0.1','内网IP','{\"orderNum\":2,\"nextProcessName\":\"无\",\"recordId\":202,\"routeId\":201,\"processId\":201,\"processName\":\"半成品\",\"defaultPreTime\":1,\"params\":{},\"isCheck\":\"N\",\"createTime\":1731057695543,\"keyFlag\":\"Y\",\"processCode\":\"PROCESS196\",\"nextProcessId\":0,\"colorCode\":\"#00AEF3\",\"linkType\":\"SF\",\"defaultSufTime\":1}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-08 17:21:35'),(283,'工艺路线',2,'com.ktg.mes.pro.controller.ProRouteController.edit()','PUT',1,'admin',NULL,'/mes/pro/proroute','127.0.0.1','内网IP','{\"routeCode\":\"R1124\",\"remark\":\"\",\"updateTime\":1731057699359,\"params\":{},\"attr4\":0,\"attr3\":0,\"routeName\":\"工艺2\",\"createBy\":\"\",\"routeId\":201,\"createTime\":1731057668000,\"updateBy\":\"\",\"enableFlag\":\"Y\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-08 17:21:39'),(284,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/CAL_TEAM_CODE','127.0.0.1','内网IP','{ruleCode=CAL_TEAM_CODE}','\"T118\"',0,NULL,'2024-11-08 17:22:20'),(285,'班组',1,'com.ktg.mes.cal.controller.CalTeamController.add()','POST',1,'admin',NULL,'/mes/cal/team','127.0.0.1','内网IP','{\"teamName\":\"班组1\",\"calendarType\":\"ZS\",\"teamCode\":\"T118\",\"params\":{},\"createTime\":1731057759263,\"teamId\":200}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-08 17:22:39'),(286,'班组成员',1,'com.ktg.mes.cal.controller.CalTeamMemberController.add()','POST',1,'admin',NULL,'/mes/cal/teammember','127.0.0.1','内网IP','{\"nickName\":\"系统管理员\",\"params\":{},\"userName\":\"xt\",\"userId\":2,\"createTime\":1731057770142,\"teamId\":200,\"tel\":\"15666666666\",\"memberId\":200}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-08 17:22:50'),(287,'班组',2,'com.ktg.mes.cal.controller.CalTeamController.edit()','PUT',1,'admin',NULL,'/mes/cal/team','127.0.0.1','内网IP','{\"teamName\":\"班组1\",\"calendarType\":\"ZS\",\"teamCode\":\"T118\",\"remark\":\"\",\"updateTime\":1731057773342,\"params\":{},\"attr4\":0,\"attr3\":0,\"createBy\":\"\",\"createTime\":1731057759000,\"updateBy\":\"\",\"teamId\":200}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-08 17:22:53'),(288,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/CAL_TEAM_CODE','127.0.0.1','内网IP','{ruleCode=CAL_TEAM_CODE}','\"T119\"',0,NULL,'2024-11-08 17:22:59'),(289,'班组',1,'com.ktg.mes.cal.controller.CalTeamController.add()','POST',1,'admin',NULL,'/mes/cal/team','127.0.0.1','内网IP','{\"teamName\":\"班组2\",\"calendarType\":\"ZZ\",\"teamCode\":\"T119\",\"params\":{},\"createTime\":1731057788545,\"teamId\":201}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-08 17:23:08'),(290,'班组成员',1,'com.ktg.mes.cal.controller.CalTeamMemberController.add()','POST',1,'admin',NULL,'/mes/cal/teammember','127.0.0.1','内网IP','{\"nickName\":\"超级管理员\",\"params\":{},\"userName\":\"admin\",\"userId\":1,\"createTime\":1731057796079,\"teamId\":201,\"tel\":\"15888888888\",\"memberId\":201}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-08 17:23:16'),(291,'班组',2,'com.ktg.mes.cal.controller.CalTeamController.edit()','PUT',1,'admin',NULL,'/mes/cal/team','127.0.0.1','内网IP','{\"teamName\":\"班组2\",\"calendarType\":\"ZZ\",\"teamCode\":\"T119\",\"remark\":\"\",\"updateTime\":1731057797520,\"params\":{},\"attr4\":0,\"attr3\":0,\"createBy\":\"\",\"createTime\":1731057789000,\"updateBy\":\"\",\"teamId\":201}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-08 17:23:17'),(292,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/CAL_PLAN_CODE','127.0.0.1','内网IP','{ruleCode=CAL_PLAN_CODE}','\"PLAN2024001\"',0,NULL,'2024-11-08 17:23:23'),(293,'排班计划',1,'com.ktg.mes.cal.controller.CalPlanController.add()','POST',1,'admin',NULL,'/mes/cal/calplan','127.0.0.1','内网IP','{\"calendarType\":\"ZS\",\"shiftType\":\"SHIFT_TWO\",\"endDate\":1731686400000,\"planName\":\"计划1\",\"params\":{},\"planCode\":\"PLAN2024001\",\"createTime\":1731057825592,\"shiftCount\":1,\"planId\":200,\"shiftMethod\":\"WEEK\",\"startDate\":1731081600000,\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-08 17:23:45'),(294,'计划班组',1,'com.ktg.mes.cal.controller.CalPlanTeamController.add()','POST',1,'admin',NULL,'/mes/cal/planteam','127.0.0.1','内网IP','{\"teamName\":\"班组1\",\"teamCode\":\"T118\",\"params\":{},\"recordId\":200,\"createTime\":1731057924512,\"teamId\":200,\"planId\":200}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-08 17:25:24'),(295,'排班计划',2,'com.ktg.mes.cal.controller.CalPlanController.edit()','PUT',1,'admin',NULL,'/mes/cal/calplan','127.0.0.1','内网IP','{\"calendarType\":\"ZS\",\"shiftType\":\"SHIFT_TWO\",\"endDate\":1731686400000,\"planName\":\"计划1\",\"remark\":\"\",\"params\":{},\"attr4\":0,\"planCode\":\"PLAN2024001\",\"attr3\":0,\"createBy\":\"\",\"createTime\":1731057826000,\"shiftCount\":1,\"updateBy\":\"\",\"planId\":200,\"shiftMethod\":\"WEEK\",\"startDate\":1731081600000,\"status\":\"CONFIRMED\"}','{\"msg\":\"两班倒请配置两个班组!\",\"code\":500}',0,NULL,'2024-11-08 17:25:34'),(296,'计划班组',1,'com.ktg.mes.cal.controller.CalPlanTeamController.add()','POST',1,'admin',NULL,'/mes/cal/planteam','127.0.0.1','内网IP','{\"teamName\":\"班组2\",\"teamCode\":\"T119\",\"params\":{},\"recordId\":201,\"createTime\":1731057941402,\"teamId\":201,\"planId\":200}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-08 17:25:41'),(297,'排班计划',2,'com.ktg.mes.cal.controller.CalPlanController.edit()','PUT',1,'admin',NULL,'/mes/cal/calplan','127.0.0.1','内网IP','{\"calendarType\":\"ZS\",\"shiftType\":\"SHIFT_TWO\",\"endDate\":1731686400000,\"planName\":\"计划1\",\"remark\":\"\",\"updateTime\":1731057947345,\"params\":{},\"attr4\":0,\"planCode\":\"PLAN2024001\",\"attr3\":0,\"createBy\":\"\",\"createTime\":1731057826000,\"shiftCount\":1,\"updateBy\":\"\",\"planId\":200,\"shiftMethod\":\"WEEK\",\"startDate\":1731081600000,\"status\":\"CONFIRMED\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-08 17:25:47'),(298,'节假日设置',1,'com.ktg.mes.cal.controller.CalHolidayController.add()','POST',1,'admin',NULL,'/mes/cal/calholiday','127.0.0.1','内网IP','{\"params\":{},\"theDay\":1731772800000,\"holidayType\":\"HOLIDAY\",\"createTime\":1731058097212,\"startTime\":1730996892884,\"endTime\":1731079692884,\"holidayId\":200}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-08 17:28:17'),(299,'节假日设置',1,'com.ktg.mes.cal.controller.CalHolidayController.add()','POST',1,'admin',NULL,'/mes/cal/calholiday','127.0.0.1','内网IP','{\"params\":{},\"theDay\":1731168000000,\"holidayType\":\"HOLIDAY\",\"createTime\":1731058101125,\"startTime\":1730996898748,\"endTime\":1731079698748,\"holidayId\":201}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-08 17:28:21'),(300,'物料管理',2,'com.ktg.mes.md.controller.MdItemController.edit()','PUT',1,'admin',NULL,'/mes/md/mditem','127.0.0.1','内网IP','{\"highValue\":\"N\",\"itemCode\":\"1001\",\"remark\":\"\",\"safeStockFlag\":\"N\",\"itemName\":\"测试物料\",\"updateBy\":\"admin\",\"itemTypeId\":202,\"enableFlag\":\"Y\",\"itemOrProduct\":\"ITEM\",\"unitName\":\"个\",\"unitOfMeasure\":\"PCS\",\"itemTypeCode\":\"ITEM_TYPE_0097\",\"specification\":\"200\",\"params\":{},\"minStock\":0.0,\"itemId\":200,\"createBy\":\"admin\",\"createTime\":1730466033000,\"maxStock\":0.0,\"itemTypeName\":\"五金类\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-12 10:27:42'),(301,'仓库设置',2,'com.ktg.mes.wm.controller.WmWarehouseController.edit()','PUT',1,'admin',NULL,'/mes/wm/warehouse','127.0.0.1','内网IP','{\"area\":100,\"charge\":\"李四\",\"remark\":\"\",\"updateTime\":1731461892743,\"params\":{},\"warehouseName\":\"测试仓库\",\"attr4\":0,\"warehouseCode\":\"WH158\",\"attr3\":0,\"createBy\":\"\",\"children\":[{\"area\":100,\"params\":{},\"children\":[{\"area\":100,\"params\":{}}],\"warehouseId\":201}],\"createTime\":1731051165000,\"updateBy\":\"\",\"warehouseId\":201}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-13 09:38:12'),(302,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/CAL_PLAN_CODE','127.0.0.1','内网IP','{ruleCode=CAL_PLAN_CODE}','\"PLAN2024002\"',0,NULL,'2024-11-13 11:26:17'),(303,'排班计划',1,'com.ktg.mes.cal.controller.CalPlanController.add()','POST',1,'admin',NULL,'/mes/cal/calplan','127.0.0.1','内网IP','{\"calendarType\":\"ZS\",\"shiftType\":\"SHIFT_TWO\",\"endDate\":1732896000000,\"planName\":\"测试1\",\"params\":{},\"planCode\":\"PLAN2024002\",\"createTime\":1731468405720,\"shiftCount\":1,\"planId\":201,\"shiftMethod\":\"WEEK\",\"startDate\":1731772800000,\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-13 11:26:45'),(304,'计划班组',1,'com.ktg.mes.cal.controller.CalPlanTeamController.add()','POST',1,'admin',NULL,'/mes/cal/planteam','127.0.0.1','内网IP','{\"teamName\":\"班组1\",\"teamCode\":\"T118\",\"params\":{},\"recordId\":202,\"createTime\":1731468439657,\"teamId\":200,\"planId\":201}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-13 11:27:19'),(305,'计划班组',1,'com.ktg.mes.cal.controller.CalPlanTeamController.add()','POST',1,'admin',NULL,'/mes/cal/planteam','127.0.0.1','内网IP','{\"teamName\":\"班组2\",\"teamCode\":\"T119\",\"params\":{},\"recordId\":203,\"createTime\":1731468439994,\"teamId\":201,\"planId\":201}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-13 11:27:20'),(306,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/ITEMRECPT_CODE','127.0.0.1','内网IP','{ruleCode=ITEMRECPT_CODE}','\"R20241115001\"',0,NULL,'2024-11-15 14:34:19'),(307,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/ITEMRECPT_CODE','127.0.0.1','内网IP','{ruleCode=ITEMRECPT_CODE}','\"R20241115002\"',0,NULL,'2024-11-15 14:34:56'),(308,'物料入库单',1,'com.ktg.mes.wm.controller.WmItemRecptController.add()','POST',1,'admin',NULL,'/mes/wm/itemrecpt','127.0.0.1','内网IP','{\"recptName\":\"测试2\",\"recptId\":201,\"vendorId\":200,\"remark\":\"测试测试\",\"warehouseName\":\"测试仓库\",\"warehouseCode\":\"WH158\",\"vendorCode\":\"V00059\",\"vendorNick\":\"BYD\",\"areaName\":\"1原料位\",\"locationId\":201,\"poCode\":\"1002\",\"recptDate\":1731340800000,\"recptCode\":\"R20241115002\",\"locationName\":\"1库区\",\"params\":{},\"vendorName\":\"比亚迪\",\"areaCode\":\"A0036\",\"createBy\":\"admin\",\"areaId\":202,\"createTime\":1731652529370,\"warehouseId\":201,\"locationCode\":\"L046\",\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-15 14:35:29'),(309,'物料入库单行',1,'com.ktg.mes.wm.controller.WmItemRecptLineController.add()','POST',1,'admin',NULL,'/mes/wm/itemrecptline','127.0.0.1','内网IP','{\"iqcCheck\":\"N\",\"itemCode\":\"1001\",\"recptId\":201,\"warehouseName\":\"测试仓库\",\"quantityRecived\":1,\"warehouseCode\":\"WH158\",\"itemName\":\"测试物料\",\"areaName\":\"1原料位\",\"locationId\":201,\"expireDate\":1732896000000,\"locationName\":\"1库区\",\"unitOfMeasure\":\"PCS\",\"batchCode\":\"1002\",\"lineId\":201,\"specification\":\"200\",\"params\":{},\"itemId\":200,\"areaCode\":\"A0036\",\"createBy\":\"admin\",\"areaId\":202,\"createTime\":1731652640254,\"warehouseId\":201,\"locationCode\":\"L046\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-15 14:37:20'),(310,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/RTISSUE_CODE','127.0.0.1','内网IP','{ruleCode=RTISSUE_CODE}','\"RT202411150001\"',0,NULL,'2024-11-15 14:40:03'),(311,'生产退料单头',1,'com.ktg.mes.wm.controller.WmRtIssueController.add()','POST',1,'admin',NULL,'/mes/wm/rtissue','127.0.0.1','内网IP','{\"rtCode\":\"RT202411150001\",\"rtId\":200,\"remark\":\"测试退料\",\"warehouseName\":\"测试仓库\",\"warehouseCode\":\"WH158\",\"workorderId\":200,\"areaName\":\"1原料位\",\"locationId\":201,\"rtDate\":1731600000000,\"locationName\":\"1库区\",\"params\":{},\"areaCode\":\"A0036\",\"createBy\":\"admin\",\"areaId\":202,\"workorderCode\":\"MO202411070001\",\"createTime\":1731652826639,\"warehouseId\":201,\"locationCode\":\"L046\",\"rtName\":\"测试2\",\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-15 14:40:26'),(312,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/PRODUCTRECPT_CODE','127.0.0.1','内网IP','{ruleCode=PRODUCTRECPT_CODE}','\"PR20241115001\"',0,NULL,'2024-11-15 14:41:29'),(313,'产品入库记录',1,'com.ktg.mes.wm.controller.WmProductRecptController.add()','POST',1,'admin',NULL,'/mes/wm/productrecpt','127.0.0.1','内网IP','{\"recptName\":\"测试2\",\"itemCode\":\"1001\",\"recptId\":200,\"remark\":\"测试\",\"itemName\":\"测试物料\",\"workorderId\":200,\"workorderName\":\"生产PVC\",\"recptDate\":1731600000000,\"recptCode\":\"PR20241115001\",\"unitOfMeasure\":\"千克\",\"params\":{},\"itemId\":200,\"createBy\":\"admin\",\"workorderCode\":\"MO202411070001\",\"createTime\":1731652907440,\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-15 14:41:47'),(314,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/RTSALSE_CODE','127.0.0.1','内网IP','{ruleCode=RTSALSE_CODE}','\"RS20241115001\"',0,NULL,'2024-11-15 14:44:19'),(315,'产品销售退货单',1,'com.ktg.mes.wm.controller.WmRtSalseController.add()','POST',1,'admin',NULL,'/mes/wm/rtsalse','127.0.0.1','内网IP','{\"rtCode\":\"RS20241115001\",\"clientName\":\"张三\",\"rtId\":200,\"warehouseName\":\"测试仓库\",\"warehouseCode\":\"WH158\",\"soCode\":\"1002\",\"areaName\":\"1原料位\",\"locationId\":201,\"rtDate\":1731600000000,\"clientId\":200,\"locationName\":\"1库区\",\"rtReason\":\"不需要了\",\"params\":{},\"areaCode\":\"A0036\",\"createBy\":\"admin\",\"areaId\":202,\"createTime\":1731653108645,\"warehouseId\":201,\"clientCode\":\"C00200\",\"locationCode\":\"L046\",\"rtName\":\"测试2\",\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-15 14:45:08'),(316,'条码清单',1,'com.ktg.mes.wm.controller.WmBarcodeController.add()','POST',1,'admin',NULL,'/mes/wm/barcode','127.0.0.1','内网IP','{\"bussinessId\":200,\"barcodeFormart\":\"QR_CODE\",\"barcodeType\":\"ITEM\",\"barcodeContent\":\"ITEM-1001\",\"bussinessName\":\"测试物料\",\"params\":{},\"createTime\":1731653296607,\"bussinessCode\":\"1001\",\"enableFlag\":\"Y\",\"barcodeId\":203}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-15 14:48:16'),(317,'条码清单',3,'com.ktg.mes.wm.controller.WmBarcodeController.remove()','DELETE',1,'admin',NULL,'/mes/wm/barcode/203','127.0.0.1','内网IP','{barcodeIds=203}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-15 14:48:36'),(318,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/WORKORDER_CODE','127.0.0.1','内网IP','{ruleCode=WORKORDER_CODE}','\"MO202411150001\"',0,NULL,'2024-11-15 14:59:06'),(319,'生产工单',1,'com.ktg.mes.pro.controller.ProWorkorderController.add()','POST',1,'admin',NULL,'/mes/pro/workorder','127.0.0.1','内网IP','{\"productSpc\":\"200\",\"productName\":\"测试物料\",\"sourceCode\":\"1002\",\"workorderId\":202,\"children\":[],\"workorderName\":\"测试工单\",\"workorderType\":\"SELF\",\"requestDate\":1732896000000,\"ancestors\":\"0\",\"orderSource\":\"ORDER\",\"quantity\":1,\"productId\":200,\"unitOfMeasure\":\"个\",\"batchCode\":\"11\",\"params\":{},\"parentId\":0,\"createBy\":\"admin\",\"productCode\":\"1001\",\"workorderCode\":\"MO202411150001\",\"createTime\":1731653971129,\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200,\"data\":202}',0,NULL,'2024-11-15 14:59:31'),(320,'生产工单',2,'com.ktg.mes.pro.controller.ProWorkorderController.edit()','PUT',1,'admin',NULL,'/mes/pro/workorder','127.0.0.1','内网IP','{\"remark\":\"\",\"productSpc\":\"200\",\"productName\":\"测试物料\",\"sourceCode\":\"1002\",\"workorderId\":202,\"children\":[],\"updateBy\":\"\",\"workorderName\":\"测试工单\",\"workorderType\":\"SELF\",\"requestDate\":1732896000000,\"ancestors\":\"0\",\"quantityProduced\":0,\"orderSource\":\"ORDER\",\"quantity\":1,\"productId\":200,\"unitOfMeasure\":\"个\",\"batchCode\":\"11\",\"updateTime\":1731654113196,\"params\":{},\"attr4\":0,\"parentId\":0,\"attr3\":0,\"createBy\":\"\",\"productCode\":\"1001\",\"workorderCode\":\"MO202411150001\",\"createTime\":1731653971000,\"status\":\"CONFIRMED\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-15 15:01:53'),(321,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','POST',1,'admin',NULL,'/mes/pro/protask','127.0.0.1','内网IP','TASK_CODE','\"TASK20240001\"',0,NULL,'2024-11-15 15:10:40'),(322,'生产任务',1,'com.ktg.mes.pro.controller.ProTaskController.add()','POST',1,'admin',NULL,'/mes/pro/protask','127.0.0.1','内网IP','{\"itemCode\":\"IF2024110635\",\"duration\":4,\"itemName\":\"铁板\",\"workstationCode\":\"WS0120\",\"routeId\":200,\"workorderId\":201,\"taskCode\":\"TASK20240001\",\"processId\":200,\"processName\":\"注塑\",\"workorderName\":\"工单2\",\"workstationId\":200,\"startTime\":1731513600000,\"routeCode\":\"R1123\",\"quantity\":5,\"unitOfMeasure\":\"毫米\",\"specification\":\"100\",\"workstationName\":\"测试工作站\",\"params\":{},\"itemId\":201,\"workorderCode\":\"MO202411080001\",\"createTime\":1731654640502,\"processCode\":\"PROCESS195\",\"colorCode\":\"#00AEF3\",\"taskName\":\"铁板【5】毫米\",\"endTime\":1731628800000,\"taskId\":200}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-15 15:10:40'),(323,'生产报工记录',1,'com.ktg.mes.pro.controller.ProFeedbackController.add()','POST',1,'admin',NULL,'/mes/pro/feedback','127.0.0.1','内网IP','{\"itemCode\":\"1001\",\"feedbackTime\":1731600000000,\"itemName\":\"测试物料\",\"workorderId\":200,\"taskCode\":\"测试\",\"workorderName\":\"生产PVC\",\"recordNick\":\"超级管理员\",\"quantity\":0,\"unitOfMeasure\":\"千克\",\"nickName\":\"系统管理员\",\"quantityQualified\":0,\"quantityUncheck\":5,\"params\":{},\"quantityFeedback\":5,\"userName\":\"xt\",\"itemId\":200,\"recordUser\":\"admin\",\"workorderCode\":\"MO202411070001\",\"feedbackType\":\"SELF\",\"quantityUnquanlified\":0,\"status\":\"PREPARE\"}','{\"msg\":\"当前生产任务对应的工作站不存在！\",\"code\":500}',0,NULL,'2024-11-15 15:13:54'),(324,'生产报工记录',1,'com.ktg.mes.pro.controller.ProFeedbackController.add()','POST',1,'admin',NULL,'/mes/pro/feedback','127.0.0.1','内网IP','{\"itemCode\":\"1001\",\"feedbackTime\":1731600000000,\"itemName\":\"测试物料\",\"workorderId\":200,\"taskCode\":\"测试\",\"workorderName\":\"生产PVC\",\"recordNick\":\"超级管理员\",\"quantity\":0,\"unitOfMeasure\":\"千克\",\"nickName\":\"系统管理员\",\"quantityQualified\":0,\"quantityUncheck\":5,\"params\":{},\"quantityFeedback\":5,\"userName\":\"xt\",\"itemId\":200,\"recordUser\":\"admin\",\"workorderCode\":\"MO202411070001\",\"feedbackType\":\"SELF\",\"quantityUnquanlified\":0,\"status\":\"PREPARE\"}','{\"msg\":\"当前生产任务对应的工作站不存在！\",\"code\":500}',0,NULL,'2024-11-15 15:14:05'),(325,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','POST',1,'admin',NULL,'/mes/pro/feedback','127.0.0.1','内网IP','FEEDBACK_CODE',NULL,1,'未获取到指定类型:[FEEDBACK_CODE]的业务编码生成规则','2024-11-15 15:15:12'),(326,'生产报工记录',1,'com.ktg.mes.pro.controller.ProFeedbackController.add()','POST',1,'admin',NULL,'/mes/pro/feedback','127.0.0.1','内网IP','{\"itemCode\":\"IF2024110635\",\"feedbackTime\":1731600000000,\"itemName\":\"铁板\",\"workstationCode\":\"WS0120\",\"routeId\":200,\"workorderId\":201,\"taskCode\":\"TASK20240001\",\"processId\":200,\"processName\":\"注塑\",\"workorderName\":\"工单2\",\"workstationId\":200,\"recordNick\":\"超级管理员\",\"routeCode\":\"R1123\",\"quantity\":0,\"unitOfMeasure\":\"毫米\",\"nickName\":\"系统管理员\",\"quantityQualified\":5,\"quantityUncheck\":0,\"specification\":\"100\",\"workstationName\":\"测试工作站\",\"params\":{},\"quantityFeedback\":5,\"userName\":\"xt\",\"itemId\":201,\"isCheck\":\"N\",\"recordUser\":\"admin\",\"workorderCode\":\"MO202411080001\",\"processCode\":\"PROCESS195\",\"feedbackType\":\"SELF\",\"taskId\":200,\"quantityUnquanlified\":0,\"status\":\"PREPARE\"}',NULL,1,'未获取到指定类型:[FEEDBACK_CODE]的业务编码生成规则','2024-11-15 15:15:12'),(327,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','POST',1,'admin',NULL,'/mes/pro/feedback','127.0.0.1','内网IP','FEEDBACK_CODE',NULL,1,'未获取到指定类型:[FEEDBACK_CODE]的业务编码生成规则','2024-11-15 15:15:33'),(328,'生产报工记录',1,'com.ktg.mes.pro.controller.ProFeedbackController.add()','POST',1,'admin',NULL,'/mes/pro/feedback','127.0.0.1','内网IP','{\"itemCode\":\"IF2024110635\",\"feedbackTime\":1731600000000,\"itemName\":\"铁板\",\"workstationCode\":\"WS0120\",\"routeId\":200,\"workorderId\":201,\"taskCode\":\"TASK20240001\",\"processId\":200,\"processName\":\"注塑\",\"workorderName\":\"工单2\",\"workstationId\":200,\"recordNick\":\"超级管理员\",\"routeCode\":\"R1123\",\"quantity\":0,\"unitOfMeasure\":\"毫米\",\"nickName\":\"系统管理员\",\"quantityQualified\":5,\"quantityUncheck\":0,\"specification\":\"100\",\"workstationName\":\"测试工作站\",\"params\":{},\"quantityFeedback\":5,\"userName\":\"xt\",\"itemId\":201,\"isCheck\":\"N\",\"recordUser\":\"admin\",\"workorderCode\":\"MO202411080001\",\"processCode\":\"PROCESS195\",\"feedbackType\":\"SELF\",\"taskId\":200,\"quantityUnquanlified\":0,\"status\":\"PREPARE\"}',NULL,1,'未获取到指定类型:[FEEDBACK_CODE]的业务编码生成规则','2024-11-15 15:15:33'),(329,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','POST',1,'admin',NULL,'/mes/pro/feedback','127.0.0.1','内网IP','FEEDBACK_CODE',NULL,1,'未获取到指定类型:[FEEDBACK_CODE]的业务编码生成规则','2024-11-15 15:19:29'),(330,'生产报工记录',1,'com.ktg.mes.pro.controller.ProFeedbackController.add()','POST',1,'admin',NULL,'/mes/pro/feedback','127.0.0.1','内网IP','{\"itemCode\":\"IF2024110635\",\"feedbackTime\":1731600000000,\"itemName\":\"铁板\",\"workstationCode\":\"WS0120\",\"routeId\":200,\"workorderId\":201,\"taskCode\":\"TASK20240001\",\"processId\":200,\"processName\":\"注塑\",\"workorderName\":\"工单2\",\"workstationId\":200,\"routeCode\":\"R1123\",\"quantity\":0,\"unitOfMeasure\":\"毫米\",\"nickName\":\"系统管理员\",\"quantityQualified\":5,\"quantityUncheck\":0,\"specification\":\"100\",\"workstationName\":\"测试工作站\",\"params\":{},\"quantityFeedback\":5,\"userName\":\"xt\",\"itemId\":201,\"isCheck\":\"N\",\"workorderCode\":\"MO202411080001\",\"processCode\":\"PROCESS195\",\"feedbackType\":\"UNI\",\"taskId\":200,\"quantityUnquanlified\":0,\"status\":\"PREPARE\"}',NULL,1,'未获取到指定类型:[FEEDBACK_CODE]的业务编码生成规则','2024-11-15 15:19:29'),(331,'新增自动编码规则',1,'com.ktg.web.controller.system.SysAutoCodeRuleController.add()','POST',1,'admin',NULL,'/system/autocode/rule','127.0.0.1','内网IP','{\"isPadded\":\"N\",\"params\":{},\"ruleCode\":\"FEEDBACK_CODE\",\"createBy\":\"admin\",\"ruleName\":\"报工单\",\"enableFlag\":\"Y\",\"maxLength\":10}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-15 15:23:34'),(332,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','POST',1,'admin',NULL,'/mes/pro/feedback','127.0.0.1','内网IP','FEEDBACK_CODE',NULL,1,'规则：[FEEDBACK_CODE]生成的编码为空！','2024-11-15 15:24:06'),(333,'生产报工记录',1,'com.ktg.mes.pro.controller.ProFeedbackController.add()','POST',1,'admin',NULL,'/mes/pro/feedback','127.0.0.1','内网IP','{\"itemCode\":\"IF2024110635\",\"feedbackTime\":1731600000000,\"itemName\":\"铁板\",\"workstationCode\":\"WS0120\",\"routeId\":200,\"workorderId\":201,\"taskCode\":\"TASK20240001\",\"processId\":200,\"processName\":\"注塑\",\"workorderName\":\"工单2\",\"workstationId\":200,\"routeCode\":\"R1123\",\"quantity\":0,\"unitOfMeasure\":\"毫米\",\"nickName\":\"系统管理员\",\"quantityQualified\":10,\"quantityUncheck\":0,\"specification\":\"100\",\"workstationName\":\"测试工作站\",\"params\":{},\"quantityFeedback\":10,\"userName\":\"xt\",\"itemId\":201,\"isCheck\":\"N\",\"workorderCode\":\"MO202411080001\",\"processCode\":\"PROCESS195\",\"feedbackType\":\"SELF\",\"taskId\":200,\"quantityUnquanlified\":0,\"status\":\"PREPARE\"}',NULL,1,'规则：[FEEDBACK_CODE]生成的编码为空！','2024-11-15 15:24:06'),(334,'更新自动编码规则',2,'com.ktg.web.controller.system.SysAutoCodeRuleController.updateInfo()','PUT',1,'admin',NULL,'/system/autocode/rule','127.0.0.1','内网IP','{\"isPadded\":\"N\",\"params\":{},\"paddedMethod\":\"L\",\"ruleCode\":\"FEEDBACK_CODE\",\"createBy\":\"admin\",\"createTime\":1731655414000,\"updateBy\":\"admin\",\"ruleName\":\"报工单\",\"ruleId\":246,\"enableFlag\":\"Y\",\"maxLength\":14}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-15 15:25:22'),(335,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','POST',1,'admin',NULL,'/mes/pro/feedback','127.0.0.1','内网IP','FEEDBACK_CODE',NULL,1,'规则：[FEEDBACK_CODE]生成的编码为空！','2024-11-15 15:27:16'),(336,'生产报工记录',1,'com.ktg.mes.pro.controller.ProFeedbackController.add()','POST',1,'admin',NULL,'/mes/pro/feedback','127.0.0.1','内网IP','{\"itemCode\":\"IF2024110635\",\"feedbackTime\":1731600000000,\"itemName\":\"铁板\",\"workstationCode\":\"WS0120\",\"routeId\":200,\"workorderId\":201,\"taskCode\":\"TASK20240001\",\"processId\":200,\"processName\":\"注塑\",\"workorderName\":\"工单2\",\"workstationId\":200,\"routeCode\":\"R1123\",\"quantity\":0,\"unitOfMeasure\":\"毫米\",\"nickName\":\"系统管理员\",\"quantityQualified\":5,\"quantityUncheck\":0,\"specification\":\"100\",\"workstationName\":\"测试工作站\",\"params\":{},\"quantityFeedback\":5,\"userName\":\"xt\",\"itemId\":201,\"isCheck\":\"N\",\"workorderCode\":\"MO202411080001\",\"processCode\":\"PROCESS195\",\"feedbackType\":\"SELF\",\"taskId\":200,\"quantityUnquanlified\":0,\"status\":\"PREPARE\"}',NULL,1,'规则：[FEEDBACK_CODE]生成的编码为空！','2024-11-15 15:27:16'),(337,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','POST',1,'admin',NULL,'/mes/pro/feedback','127.0.0.1','内网IP','FEEDBACK_CODE',NULL,1,'规则：[FEEDBACK_CODE]生成的编码为空！','2024-11-15 15:38:12'),(338,'生产报工记录',1,'com.ktg.mes.pro.controller.ProFeedbackController.add()','POST',1,'admin',NULL,'/mes/pro/feedback','127.0.0.1','内网IP','{\"itemCode\":\"IF2024110635\",\"feedbackTime\":1731600000000,\"itemName\":\"铁板\",\"workstationCode\":\"WS0120\",\"routeId\":200,\"workorderId\":201,\"taskCode\":\"TASK20240001\",\"processId\":200,\"processName\":\"注塑\",\"workorderName\":\"工单2\",\"workstationId\":200,\"routeCode\":\"R1123\",\"quantity\":0,\"unitOfMeasure\":\"毫米\",\"nickName\":\"系统管理员\",\"quantityQualified\":5,\"quantityUncheck\":0,\"specification\":\"100\",\"workstationName\":\"测试工作站\",\"params\":{},\"quantityFeedback\":5,\"userName\":\"xt\",\"itemId\":201,\"isCheck\":\"N\",\"workorderCode\":\"MO202411080001\",\"processCode\":\"PROCESS195\",\"feedbackType\":\"SELF\",\"taskId\":200,\"quantityUnquanlified\":0,\"status\":\"PREPARE\"}',NULL,1,'规则：[FEEDBACK_CODE]生成的编码为空！','2024-11-15 15:38:12'),(339,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','POST',1,'admin',NULL,'/mes/pro/feedback','127.0.0.1','内网IP','FEEDBACK_CODE',NULL,1,'规则：[FEEDBACK_CODE]生成的编码为空！','2024-11-15 15:49:18'),(340,'生产报工记录',1,'com.ktg.mes.pro.controller.ProFeedbackController.add()','POST',1,'admin',NULL,'/mes/pro/feedback','127.0.0.1','内网IP','{\"itemCode\":\"IF2024110635\",\"feedbackTime\":1731600000000,\"itemName\":\"铁板\",\"workstationCode\":\"WS0120\",\"routeId\":200,\"workorderId\":201,\"taskCode\":\"TASK20240001\",\"processId\":200,\"processName\":\"注塑\",\"workorderName\":\"工单2\",\"workstationId\":200,\"routeCode\":\"R1123\",\"quantity\":0,\"unitOfMeasure\":\"毫米\",\"nickName\":\"系统管理员\",\"quantityQualified\":10,\"quantityUncheck\":0,\"specification\":\"100\",\"workstationName\":\"测试工作站\",\"params\":{},\"quantityFeedback\":10,\"userName\":\"xt\",\"itemId\":201,\"isCheck\":\"N\",\"workorderCode\":\"MO202411080001\",\"processCode\":\"PROCESS195\",\"feedbackType\":\"SELF\",\"taskId\":200,\"quantityUnquanlified\":0,\"status\":\"PREPARE\"}',NULL,1,'规则：[FEEDBACK_CODE]生成的编码为空！','2024-11-15 15:49:18'),(341,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','POST',1,'admin',NULL,'/mes/pro/feedback','127.0.0.1','内网IP','FEEDBACK_CODE',NULL,1,'规则：[FEEDBACK_CODE]生成的编码为空！','2024-11-15 15:56:29'),(342,'生产报工记录',1,'com.ktg.mes.pro.controller.ProFeedbackController.add()','POST',1,'admin',NULL,'/mes/pro/feedback','127.0.0.1','内网IP','{\"itemCode\":\"IF2024110635\",\"feedbackTime\":1731600000000,\"itemName\":\"铁板\",\"workstationCode\":\"WS0120\",\"routeId\":200,\"workorderId\":201,\"taskCode\":\"TASK20240001\",\"processId\":200,\"processName\":\"注塑\",\"workorderName\":\"工单2\",\"workstationId\":200,\"routeCode\":\"R1123\",\"quantity\":0,\"unitOfMeasure\":\"毫米\",\"nickName\":\"系统管理员\",\"quantityQualified\":10,\"quantityUncheck\":0,\"specification\":\"100\",\"workstationName\":\"测试工作站\",\"params\":{},\"quantityFeedback\":10,\"userName\":\"xt\",\"itemId\":201,\"isCheck\":\"N\",\"workorderCode\":\"MO202411080001\",\"processCode\":\"PROCESS195\",\"feedbackType\":\"SELF\",\"taskId\":200,\"quantityUnquanlified\":0,\"status\":\"PREPARE\"}',NULL,1,'规则：[FEEDBACK_CODE]生成的编码为空！','2024-11-15 15:56:29'),(343,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','POST',1,'admin',NULL,'/mes/pro/feedback','127.0.0.1','内网IP','FEEDBACK_CODE',NULL,1,'规则：[FEEDBACK_CODE]生成的编码为空！','2024-11-15 16:04:32'),(344,'生产报工记录',1,'com.ktg.mes.pro.controller.ProFeedbackController.add()','POST',1,'admin',NULL,'/mes/pro/feedback','127.0.0.1','内网IP','{\"itemCode\":\"IF2024110635\",\"feedbackTime\":1731600000000,\"itemName\":\"铁板\",\"workstationCode\":\"WS0120\",\"routeId\":200,\"workorderId\":201,\"taskCode\":\"TASK20240001\",\"processId\":200,\"processName\":\"注塑\",\"workorderName\":\"工单2\",\"workstationId\":200,\"routeCode\":\"R1123\",\"quantity\":0,\"unitOfMeasure\":\"毫米\",\"nickName\":\"系统管理员\",\"quantityQualified\":5,\"quantityUncheck\":0,\"specification\":\"100\",\"workstationName\":\"测试工作站\",\"params\":{},\"quantityFeedback\":5,\"userName\":\"xt\",\"itemId\":201,\"isCheck\":\"N\",\"workorderCode\":\"MO202411080001\",\"processCode\":\"PROCESS195\",\"feedbackType\":\"SELF\",\"taskId\":200,\"quantityUnquanlified\":0,\"status\":\"PREPARE\"}',NULL,1,'规则：[FEEDBACK_CODE]生成的编码为空！','2024-11-15 16:04:32'),(345,'更新自动编码规则',2,'com.ktg.web.controller.system.SysAutoCodeRuleController.updateInfo()','PUT',1,'admin',NULL,'/system/autocode/rule','127.0.0.1','内网IP','{\"isPadded\":\"N\",\"params\":{},\"paddedMethod\":\"L\",\"ruleCode\":\"FEEDBACK_CODE\",\"createBy\":\"admin\",\"createTime\":1731655414000,\"ruleName\":\"物料分类编码\",\"ruleId\":246,\"enableFlag\":\"Y\",\"maxLength\":14}','{\"msg\":\"自动编码规则的名称重复\",\"code\":500}',0,NULL,'2024-11-15 16:06:03'),(346,'更新自动编码规则',2,'com.ktg.web.controller.system.SysAutoCodeRuleController.updateInfo()','PUT',1,'admin',NULL,'/system/autocode/rule','127.0.0.1','内网IP','{\"isPadded\":\"N\",\"params\":{},\"paddedMethod\":\"L\",\"ruleCode\":\"FEEDBACK_CODE\",\"createBy\":\"admin\",\"createTime\":1731655414000,\"updateBy\":\"admin\",\"ruleName\":\"物料分类编码1\",\"ruleId\":246,\"enableFlag\":\"Y\",\"maxLength\":14}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-15 16:06:08'),(347,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','POST',1,'admin',NULL,'/mes/pro/feedback','127.0.0.1','内网IP','FEEDBACK_CODE',NULL,1,'规则：[FEEDBACK_CODE]生成的编码为空！','2024-11-15 16:06:43'),(348,'生产报工记录',1,'com.ktg.mes.pro.controller.ProFeedbackController.add()','POST',1,'admin',NULL,'/mes/pro/feedback','127.0.0.1','内网IP','{\"itemCode\":\"IF2024110635\",\"feedbackTime\":1731600000000,\"itemName\":\"铁板\",\"workstationCode\":\"WS0120\",\"routeId\":200,\"workorderId\":201,\"taskCode\":\"TASK20240001\",\"processId\":200,\"processName\":\"注塑\",\"workorderName\":\"工单2\",\"workstationId\":200,\"routeCode\":\"R1123\",\"quantity\":0,\"unitOfMeasure\":\"毫米\",\"nickName\":\"系统管理员\",\"quantityQualified\":6,\"quantityUncheck\":0,\"specification\":\"100\",\"workstationName\":\"测试工作站\",\"params\":{},\"quantityFeedback\":6,\"userName\":\"xt\",\"itemId\":201,\"isCheck\":\"N\",\"workorderCode\":\"MO202411080001\",\"processCode\":\"PROCESS195\",\"feedbackType\":\"SELF\",\"taskId\":200,\"quantityUnquanlified\":0,\"status\":\"PREPARE\"}',NULL,1,'规则：[FEEDBACK_CODE]生成的编码为空！','2024-11-15 16:06:43'),(349,'更新自动编码规则',2,'com.ktg.web.controller.system.SysAutoCodeRuleController.updateInfo()','PUT',1,'admin',NULL,'/system/autocode/rule','127.0.0.1','内网IP','{\"isPadded\":\"N\",\"params\":{},\"paddedMethod\":\"L\",\"ruleCode\":\"WORKORDER_CODE\",\"createBy\":\"admin\",\"createTime\":1731655414000,\"ruleName\":\"物料分类编码1\",\"ruleId\":246,\"enableFlag\":\"Y\",\"maxLength\":14}','{\"msg\":\"自动编码规则的编号重复\",\"code\":500}',0,NULL,'2024-11-15 16:07:27'),(350,'生产报工记录',1,'com.ktg.mes.pro.controller.ProFeedbackController.add()','POST',1,'admin',NULL,'/mes/pro/feedback','127.0.0.1','内网IP','{\"itemCode\":\"IF2024110635\",\"feedbackTime\":1731600000000,\"itemName\":\"铁板\",\"workstationCode\":\"WS0120\",\"routeId\":200,\"workorderId\":201,\"taskCode\":\"TASK20240001\",\"processId\":200,\"processName\":\"注塑\",\"workorderName\":\"工单2\",\"workstationId\":200,\"routeCode\":\"R1123\",\"quantity\":0,\"unitOfMeasure\":\"毫米\",\"nickName\":\"系统管理员\",\"quantityQualified\":5,\"quantityUncheck\":0,\"specification\":\"100\",\"workstationName\":\"测试工作站\",\"params\":{},\"quantityFeedback\":5,\"userName\":\"xt\",\"itemId\":201,\"isCheck\":\"N\",\"workorderCode\":\"MO202411080001\",\"processCode\":\"PROCESS195\",\"feedbackType\":\"SELF\",\"taskId\":200,\"quantityUnquanlified\":0,\"status\":\"PREPARE\"}',NULL,1,'规则：[FEEDBACK_CODE]生成的编码为空！','2024-11-15 16:13:08'),(351,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','POST',1,'admin',NULL,'/mes/pro/feedback','127.0.0.1','内网IP','FEEDBACK_CODE',NULL,1,'规则：[FEEDBACK_CODE]生成的编码为空！','2024-11-15 16:13:08'),(352,'生产报工记录',1,'com.ktg.mes.pro.controller.ProFeedbackController.add()','POST',1,'admin',NULL,'/mes/pro/feedback','127.0.0.1','内网IP','{\"itemCode\":\"IF2024110635\",\"feedbackCode\":\"54b12f21-9023-468a-a17e-e0254cd20f9f\",\"feedbackTime\":1731600000000,\"recordId\":200,\"itemName\":\"铁板\",\"workstationCode\":\"WS0120\",\"routeId\":200,\"workorderId\":201,\"taskCode\":\"TASK20240001\",\"processId\":200,\"processName\":\"注塑\",\"workorderName\":\"工单2\",\"workstationId\":200,\"routeCode\":\"R1123\",\"quantity\":0,\"unitOfMeasure\":\"毫米\",\"nickName\":\"系统管理员\",\"quantityQualified\":10,\"quantityUncheck\":0,\"specification\":\"100\",\"workstationName\":\"测试工作站\",\"params\":{},\"quantityFeedback\":10,\"userName\":\"xt\",\"itemId\":201,\"createBy\":\"admin\",\"isCheck\":\"N\",\"workorderCode\":\"MO202411080001\",\"createTime\":1731658534986,\"processCode\":\"PROCESS195\",\"feedbackType\":\"SELF\",\"taskId\":200,\"quantityUnquanlified\":0,\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-15 16:15:35'),(353,'生产报工记录',2,'com.ktg.mes.pro.controller.ProFeedbackController.edit()','PUT',1,'admin',NULL,'/mes/pro/feedback','127.0.0.1','内网IP','{\"itemCode\":\"IF2024110635\",\"remark\":\"\",\"feedbackTime\":1731600000000,\"recordId\":200,\"itemName\":\"铁板\",\"workstationCode\":\"WS0120\",\"routeId\":200,\"workorderId\":201,\"taskCode\":\"TASK20240001\",\"processId\":200,\"processName\":\"注塑\",\"updateBy\":\"\",\"workorderName\":\"工单2\",\"workstationId\":200,\"routeCode\":\"R1123\",\"quantity\":0,\"unitOfMeasure\":\"毫米\",\"nickName\":\"系统管理员\",\"quantityQualified\":10,\"quantityUncheck\":0,\"specification\":\"100\",\"workstationName\":\"测试工作站\",\"updateTime\":1731658628786,\"params\":{},\"quantityFeedback\":10,\"userName\":\"xt\",\"attr4\":0,\"attr3\":0,\"itemId\":201,\"createBy\":\"admin\",\"isCheck\":\"N\",\"workorderCode\":\"MO202411080001\",\"createTime\":1731658535000,\"processCode\":\"PROCESS195\",\"feedbackType\":\"SELF\",\"taskId\":200,\"quantityUnquanlified\":0,\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-15 16:17:08'),(354,'生产报工记录',2,'com.ktg.mes.pro.controller.ProFeedbackController.edit()','PUT',1,'admin',NULL,'/mes/pro/feedback','127.0.0.1','内网IP','{\"itemCode\":\"IF2024110635\",\"remark\":\"\",\"feedbackTime\":1731600000000,\"recordId\":200,\"itemName\":\"铁板\",\"workstationCode\":\"WS0120\",\"routeId\":200,\"workorderId\":201,\"taskCode\":\"TASK20240001\",\"processId\":200,\"processName\":\"注塑\",\"updateBy\":\"\",\"workorderName\":\"工单2\",\"workstationId\":200,\"routeCode\":\"R1123\",\"quantity\":0,\"unitOfMeasure\":\"毫米\",\"nickName\":\"系统管理员\",\"quantityQualified\":10,\"quantityUncheck\":0,\"specification\":\"100\",\"workstationName\":\"测试工作站\",\"updateTime\":1731658633840,\"params\":{},\"quantityFeedback\":10,\"userName\":\"xt\",\"attr4\":0,\"attr3\":0,\"itemId\":201,\"createBy\":\"admin\",\"isCheck\":\"N\",\"workorderCode\":\"MO202411080001\",\"createTime\":1731658535000,\"processCode\":\"PROCESS195\",\"feedbackType\":\"SELF\",\"taskId\":200,\"quantityUnquanlified\":0,\"status\":\"APPROVING\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-15 16:17:13'),(355,'生产报工执行',2,'com.ktg.mes.pro.controller.ProFeedbackController.execute()','PUT',1,'admin',NULL,'/mes/pro/feedback/200','127.0.0.1','内网IP','200','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-15 16:17:25'),(356,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','POST',1,'admin',NULL,'/mes/qc/qcdefect','127.0.0.1','内网IP','DEFECT_CODE','\"DF009\"',0,NULL,'2024-11-15 16:20:54'),(357,'常见缺陷',1,'com.ktg.mes.qc.controller.QcDefectController.add()','POST',1,'admin',NULL,'/mes/qc/qcdefect','127.0.0.1','内网IP','{\"defectName\":\"零件有瑕疵\",\"params\":{},\"defectCode\":\"DF009\",\"indexType\":\"APPEARANCE\",\"createTime\":1731658854949,\"defectLevel\":\"MIN\",\"defectId\":200}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-15 16:20:54'),(358,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/QC_INDEX_CODE','127.0.0.1','内网IP','{ruleCode=QC_INDEX_CODE}','\"I0035\"',0,NULL,'2024-11-15 16:21:49'),(359,'检测项',1,'com.ktg.mes.qc.controller.QcIndexController.add()','POST',1,'admin',NULL,'/mes/qc/qcindex','127.0.0.1','内网IP','{\"qcTool\":\"测试\",\"indexName\":\"弹性怎样\",\"indexCode\":\"I0035\",\"params\":{},\"indexType\":\"PERFORMANCE\",\"createTime\":1731658963860,\"indexId\":200}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-15 16:22:43'),(360,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/QC_TEMPLATE_CODE','127.0.0.1','内网IP','{ruleCode=QC_TEMPLATE_CODE}','\"QCT2024001\"',0,NULL,'2024-11-15 16:23:25'),(361,'检测模板',1,'com.ktg.mes.qc.controller.QcTemplateController.add()','POST',1,'admin',NULL,'/mes/qc/qctemplate','127.0.0.1','内网IP','{\"templateCode\":\"QCT2024001\",\"params\":{},\"templateId\":200,\"qcTypes\":\"FIRST,FINAL,PATROL,FQC,OQC\",\"createTime\":1731659024838,\"templateName\":\"模板1\",\"enableFlag\":\"Y\",\"qcTypesParam\":[\"FIRST\",\"FINAL\",\"PATROL\",\"FQC\",\"OQC\"]}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-15 16:23:44'),(362,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/QC_IQC_CODE','127.0.0.1','内网IP','{ruleCode=QC_IQC_CODE}','\"IQC20241115001\"',0,NULL,'2024-11-15 16:25:16'),(363,'来料检验单',1,'com.ktg.mes.qc.controller.QcIqcController.add()','POST',1,'admin',NULL,'/mes/qc/iqc','127.0.0.1','内网IP','{\"inspectDate\":1731600000000,\"itemCode\":\"1001\",\"vendorId\":200,\"checkResult\":\"ACCEPT\",\"quantityRecived\":6,\"vendorCode\":\"V00059\",\"itemName\":\"测试物料\",\"reciveDate\":1731340800000,\"vendorNick\":\"BYD\",\"quantityUnqualified\":0,\"iqcCode\":\"IQC20241115001\",\"unitOfMeasure\":\"PCS\",\"specification\":\"200\",\"params\":{},\"vendorName\":\"比亚迪\",\"itemId\":200,\"quantityCheck\":2,\"iqcName\":\"测试检验单\",\"status\":\"PREPARE\"}','{\"msg\":\"当前产品未配置检测模板！\",\"code\":500}',0,NULL,'2024-11-15 16:26:00'),(364,'来料检验单',1,'com.ktg.mes.qc.controller.QcIqcController.add()','POST',1,'admin',NULL,'/mes/qc/iqc','127.0.0.1','内网IP','{\"inspectDate\":1731600000000,\"itemCode\":\"1001\",\"vendorId\":200,\"checkResult\":\"ACCEPT\",\"quantityRecived\":6,\"vendorCode\":\"V00059\",\"itemName\":\"测试物料\",\"reciveDate\":1731340800000,\"vendorNick\":\"BYD\",\"quantityUnqualified\":0,\"iqcCode\":\"IQC20241115001\",\"unitOfMeasure\":\"PCS\",\"specification\":\"200\",\"params\":{},\"vendorName\":\"比亚迪\",\"itemId\":200,\"quantityCheck\":2,\"iqcName\":\"测试检验单\",\"status\":\"PREPARE\"}','{\"msg\":\"当前产品未配置检测模板！\",\"code\":500}',0,NULL,'2024-11-15 16:26:36'),(365,'检测模板-检测项',1,'com.ktg.mes.qc.controller.QcTemplateIndexController.add()','POST',1,'admin',NULL,'/mes/qc/templateindex','127.0.0.1','内网IP','{\"qcTool\":\"测试\",\"indexName\":\"弹性怎样\",\"indexCode\":\"I0035\",\"params\":{},\"templateId\":200,\"thresholdMax\":1,\"recordId\":200,\"indexType\":\"PERFORMANCE\",\"thresholdMin\":-1,\"createTime\":1731659244814,\"indexId\":200}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-15 16:27:24'),(366,'检测模板-产品',1,'com.ktg.mes.qc.controller.QcTemplateProductController.add()','POST',1,'admin',NULL,'/mes/qc/templateproduct','127.0.0.1','内网IP','{\"unitOfMeasure\":\"PCS\",\"itemCode\":\"1001\",\"specification\":\"200\",\"params\":{},\"templateId\":200,\"recordId\":200,\"itemId\":200,\"itemName\":\"测试物料\",\"crRate\":2,\"createTime\":1731659275471,\"quantityCheck\":6,\"quantityUnqualified\":1,\"minRate\":100,\"majRate\":2}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-15 16:27:55'),(367,'检测模板',2,'com.ktg.mes.qc.controller.QcTemplateController.edit()','PUT',1,'admin',NULL,'/mes/qc/qctemplate','127.0.0.1','内网IP','{\"remark\":\"\",\"updateTime\":1731659279314,\"templateCode\":\"QCT2024001\",\"params\":{},\"templateId\":200,\"attr4\":0,\"attr3\":0,\"qcTypes\":\"FIRST,FINAL,PATROL,FQC,OQC\",\"createBy\":\"\",\"createTime\":1731659025000,\"templateName\":\"模板1\",\"updateBy\":\"\",\"enableFlag\":\"Y\",\"qcTypesParam\":[\"FIRST\",\"FINAL\",\"PATROL\",\"FQC\",\"OQC\"]}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-15 16:27:59'),(368,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/QC_IQC_CODE','127.0.0.1','内网IP','{ruleCode=QC_IQC_CODE}','\"IQC20241115002\"',0,NULL,'2024-11-15 16:28:05'),(369,'来料检验单',1,'com.ktg.mes.qc.controller.QcIqcController.add()','POST',1,'admin',NULL,'/mes/qc/iqc','127.0.0.1','内网IP','{\"inspectDate\":1731600000000,\"itemCode\":\"1001\",\"vendorId\":200,\"iqcId\":200,\"templateId\":200,\"checkResult\":\"ACCEPT\",\"quantityRecived\":6,\"vendorCode\":\"V00059\",\"itemName\":\"测试物料\",\"reciveDate\":1731340800000,\"vendorNick\":\"BYD\",\"quantityUnqualified\":0,\"iqcCode\":\"IQC20241115002\",\"unitOfMeasure\":\"PCS\",\"specification\":\"200\",\"inspector\":\"admin\",\"params\":{},\"vendorName\":\"比亚迪\",\"itemId\":200,\"createTime\":1731659318100,\"quantityCheck\":2,\"iqcName\":\"测试检验单\",\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200,\"data\":200}',0,NULL,'2024-11-15 16:28:38'),(370,'来料检验单',2,'com.ktg.mes.qc.controller.QcIqcController.edit()','PUT',1,'admin',NULL,'/mes/qc/iqc','127.0.0.1','内网IP','{\"inspectDate\":1731600000000,\"itemCode\":\"1001\",\"vendorId\":200,\"iqcId\":200,\"templateId\":200,\"checkResult\":\"ACCEPT\",\"quantityRecived\":6,\"vendorCode\":\"V00059\",\"itemName\":\"测试物料\",\"reciveDate\":1731340800000,\"vendorNick\":\"BYD\",\"quantityUnqualified\":0,\"iqcCode\":\"IQC20241115002\",\"unitOfMeasure\":\"PCS\",\"specification\":\"200\",\"updateTime\":1731659328600,\"inspector\":\"admin\",\"params\":{},\"vendorName\":\"比亚迪\",\"itemId\":200,\"quantityCheck\":2,\"iqcName\":\"测试检验单\",\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-15 16:28:48'),(371,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/IPQC_CODE','127.0.0.1','内网IP','{ruleCode=IPQC_CODE}','\"IPQC202411150001\"',0,NULL,'2024-11-15 16:30:44'),(372,'过程检验单',1,'com.ktg.mes.qc.controller.QcIpqcController.add()','POST',1,'admin',NULL,'/mes/qc/ipqc','127.0.0.1','内网IP','{\"inspectDate\":1731600000000,\"itemCode\":\"1001\",\"templateId\":200,\"checkResult\":\"ACCEPT\",\"itemName\":\"测试物料\",\"workorderId\":202,\"workorderName\":\"测试工单\",\"workstationId\":200,\"ipqcName\":\"过程检验\",\"unitOfMeasure\":\"个\",\"params\":{},\"itemId\":200,\"status\":\"PREPARE\",\"workstationCode\":\"WS0120\",\"ipqcType\":\"PATROL\",\"quantityUnqualified\":1,\"quantityQualified\":9,\"specification\":\"200\",\"workstationName\":\"测试工作站\",\"workorderCode\":\"MO202411150001\",\"createTime\":1731659506397,\"quantityCheck\":10,\"ipqcCode\":\"IPQC202411150001\",\"ipqcId\":200}','{\"msg\":\"操作成功\",\"code\":200,\"data\":200}',0,NULL,'2024-11-15 16:31:46'),(373,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/OQC_CODE','127.0.0.1','内网IP','{ruleCode=OQC_CODE}','\"OQC20241115001\"',0,NULL,'2024-11-15 16:33:12'),(374,'出货检验单',1,'com.ktg.mes.qc.controller.QcOqcController.add()','POST',1,'admin',NULL,'/mes/qc/oqc','127.0.0.1','内网IP','{\"clientName\":\"张三\",\"inspectDate\":1731600000000,\"itemCode\":\"1001\",\"templateId\":200,\"checkResult\":\"ACCEPT\",\"quantityOut\":10,\"itemName\":\"测试物料\",\"oqcName\":\"出货1\",\"quantityUnqualified\":0,\"outDate\":1731600000000,\"clientId\":200,\"unitOfMeasure\":\"PCS\",\"specification\":\"200\",\"inspector\":\"admin\",\"params\":{},\"oqcId\":200,\"itemId\":200,\"oqcCode\":\"OQC20241115001\",\"createTime\":1731659623700,\"quantityCheck\":2,\"clientCode\":\"C00200\",\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200,\"data\":200}',0,NULL,'2024-11-15 16:33:43'),(375,'更新自动编码规则',2,'com.ktg.web.controller.system.SysAutoCodeRuleController.updateInfo()','PUT',1,'admin',NULL,'/system/autocode/rule','127.0.0.1','内网IP','{\"isPadded\":\"N\",\"params\":{},\"paddedMethod\":\"L\",\"ruleCode\":\"FEEDBACK_CODE\",\"createBy\":\"admin\",\"createTime\":1731655414000,\"updateBy\":\"admin\",\"ruleName\":\"报工单\",\"ruleId\":246,\"enableFlag\":\"Y\",\"maxLength\":14}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-15 18:03:44'),(376,'更新自动编码规则',2,'com.ktg.web.controller.system.SysAutoCodeRuleController.updateInfo()','PUT',1,'admin',NULL,'/system/autocode/rule','127.0.0.1','内网IP','{\"isPadded\":\"N\",\"params\":{},\"paddedMethod\":\"L\",\"ruleCode\":\"FEEDBACK_CODE\",\"createBy\":\"admin\",\"createTime\":1731655414000,\"updateBy\":\"admin\",\"ruleName\":\"报工单\",\"ruleId\":246,\"enableFlag\":\"Y\",\"maxLength\":10}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-15 18:05:42'),(377,'新增编码生产规则组成部分',1,'com.ktg.web.controller.system.SysAutoCodePartController.add()','POST',1,'admin',NULL,'/system/autocode/part','127.0.0.1','内网IP','{\"partLength\":3,\"fixCharacter\":\"FED\",\"partCode\":\"PREFIX\",\"params\":{},\"partIndex\":1,\"partName\":\"前缀\",\"createBy\":\"admin\",\"ruleId\":246,\"partType\":\"FIXCHAR\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-15 18:07:38'),(378,'新增编码生产规则组成部分',1,'com.ktg.web.controller.system.SysAutoCodePartController.add()','POST',1,'admin',NULL,'/system/autocode/part','127.0.0.1','内网IP','{\"partLength\":4,\"dateFormat\":\"yyyy\",\"partCode\":\"DATE\",\"params\":{},\"partIndex\":1,\"partName\":\"日期\",\"ruleId\":246,\"partType\":\"NOWDATE\"}','{\"msg\":\"规则组成不唯一，清检查组成编码、组成名称、组成序号\",\"code\":500}',0,NULL,'2024-11-15 18:09:12'),(379,'新增编码生产规则组成部分',1,'com.ktg.web.controller.system.SysAutoCodePartController.add()','POST',1,'admin',NULL,'/system/autocode/part','127.0.0.1','内网IP','{\"partLength\":4,\"dateFormat\":\"yyyy\",\"partCode\":\"DATE\",\"params\":{},\"partIndex\":2,\"partName\":\"日期\",\"createBy\":\"admin\",\"ruleId\":246,\"partType\":\"NOWDATE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-15 18:09:22'),(380,'新增编码生产规则组成部分',1,'com.ktg.web.controller.system.SysAutoCodePartController.add()','POST',1,'admin',NULL,'/system/autocode/part','127.0.0.1','内网IP','{\"partLength\":3,\"seriaStep\":1,\"seriaStartNo\":1,\"partCode\":\"SERIAL\",\"params\":{},\"partIndex\":3,\"partName\":\"流水号\",\"createBy\":\"admin\",\"cycleFlag\":\"Y\",\"cycleMethod\":\"YEAR\",\"ruleId\":246,\"partType\":\"SERIALNO\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-11-15 18:11:03'),(381,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/VENDOR_CODE','127.0.0.1','内网IP','{ruleCode=VENDOR_CODE}','\"V00060\"',0,NULL,'2025-11-29 08:36:05'),(382,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/VENDOR_CODE','127.0.0.1','内网IP','{ruleCode=VENDOR_CODE}','\"V00061\"',0,NULL,'2025-11-29 08:36:07'),(383,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/VENDOR_CODE','127.0.0.1','内网IP','{ruleCode=VENDOR_CODE}','\"V00062\"',0,NULL,'2025-11-29 08:36:08'),(384,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/VENDOR_CODE','127.0.0.1','内网IP','{ruleCode=VENDOR_CODE}','\"V00063\"',0,NULL,'2025-11-29 08:36:39'),(385,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/VENDOR_CODE','127.0.0.1','内网IP','{ruleCode=VENDOR_CODE}','\"V00064\"',0,NULL,'2025-11-29 08:36:40'),(386,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/VENDOR_CODE','127.0.0.1','内网IP','{ruleCode=VENDOR_CODE}','\"V00065\"',0,NULL,'2025-11-29 08:36:41'),(387,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/VENDOR_CODE','127.0.0.1','内网IP','{ruleCode=VENDOR_CODE}','\"V00066\"',0,NULL,'2025-11-29 08:36:42'),(388,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/VENDOR_CODE','127.0.0.1','内网IP','{ruleCode=VENDOR_CODE}','\"V00067\"',0,NULL,'2025-11-29 08:36:43'),(389,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/VENDOR_CODE','127.0.0.1','内网IP','{ruleCode=VENDOR_CODE}','\"V00068\"',0,NULL,'2025-11-29 08:36:45'),(390,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/WORKSHOP_CODE','127.0.0.1','内网IP','{ruleCode=WORKSHOP_CODE}','\"WS082\"',0,NULL,'2025-11-29 08:36:54'),(391,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/WORKSHOP_CODE','127.0.0.1','内网IP','{ruleCode=WORKSHOP_CODE}','\"WS083\"',0,NULL,'2025-11-29 08:36:55'),(392,'用户头像',2,'com.ktg.web.controller.system.SysProfileController.avatar()','POST',1,'admin',NULL,'/system/user/profile/avatar','127.0.0.1','内网IP','','{\"msg\":\"操作成功\",\"imgUrl\":\"/profile/avatar/2025/11/29/blob_20251129091728A001.jpeg\",\"code\":200}',0,NULL,'2025-11-29 09:17:28'),(393,'用户头像',2,'com.ktg.web.controller.system.SysProfileController.avatar()','POST',1,'admin',NULL,'/system/user/profile/avatar','127.0.0.1','内网IP','','{\"msg\":\"操作成功\",\"imgUrl\":\"/profile/avatar/2025/11/29/blob_20251129091819A002.jpeg\",\"code\":200}',0,NULL,'2025-11-29 09:18:19'),(394,'个人信息',2,'com.ktg.web.controller.system.SysProfileController.updateProfile()','PUT',1,'admin',NULL,'/system/user/profile','127.0.0.1','内网IP','{\"roles\":[{\"flag\":false,\"roleId\":1,\"admin\":true,\"dataScope\":\"1\",\"params\":{},\"roleSort\":\"1\",\"deptCheckStrictly\":false,\"menuCheckStrictly\":false,\"roleKey\":\"admin\",\"roleName\":\"超级管理员\",\"status\":\"0\"}],\"phonenumber\":\"15888888888\",\"admin\":true,\"loginDate\":1762334610000,\"remark\":\"管理员\",\"delFlag\":\"0\",\"loginIp\":\"127.0.0.1\",\"email\":\"admin@163.com\",\"nickName\":\"超级管理员\",\"sex\":\"1\",\"deptId\":103,\"avatar\":\"/profile/avatar/2024/11/05/blob_20241105172307A001.jpeg\",\"dept\":{\"deptName\":\"研发部门\",\"leader\":\"若依\",\"deptId\":103,\"orderNum\":\"1\",\"params\":{},\"parentId\":101,\"children\":[],\"status\":\"0\"},\"params\":{},\"userName\":\"admin\",\"userId\":1,\"createBy\":\"admin\",\"createTime\":1730425153000,\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 09:19:59'),(395,'用户头像',2,'com.ktg.web.controller.system.SysProfileController.avatar()','POST',1,'admin',NULL,'/system/user/profile/avatar','127.0.0.1','内网IP','','{\"msg\":\"操作成功\",\"imgUrl\":\"/profile/avatar/2025/11/29/blob_20251129140115A001.jpeg\",\"code\":200}',0,NULL,'2025-11-29 14:01:15'),(396,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/RT_VENDOR_CODE','127.0.0.1','内网IP','{ruleCode=RT_VENDOR_CODE}',NULL,1,'未获取到指定类型:[RT_VENDOR_CODE]的业务编码生成规则','2025-11-29 14:20:15'),(397,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/RT_VENDOR_CODE','127.0.0.1','内网IP','{ruleCode=RT_VENDOR_CODE}',NULL,1,'未获取到指定类型:[RT_VENDOR_CODE]的业务编码生成规则','2025-11-29 14:20:55'),(398,'供应商退货单',1,'com.ktg.mes.wm.controller.WmRtVendorController.add()','POST',1,'admin',NULL,'/mes/wm/rtvendor','127.0.0.1','内网IP','{\"rtCode\":\"123\",\"rtId\":201,\"params\":{},\"createBy\":\"admin\",\"createTime\":1764397289509,\"rtDate\":1764345600000,\"rtName\":\"123\",\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 14:21:29'),(399,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/WAREHOUSE_CODE','127.0.0.1','内网IP','{ruleCode=WAREHOUSE_CODE}','\"WH159\"',0,NULL,'2025-11-29 14:36:07'),(400,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/WAREHOUSE_CODE','127.0.0.1','内网IP','{ruleCode=WAREHOUSE_CODE}','\"WH160\"',0,NULL,'2025-11-29 14:36:10'),(401,'仓库设置',1,'com.ktg.mes.wm.controller.WmWarehouseController.add()','POST',1,'admin',NULL,'/mes/wm/warehouse','127.0.0.1','内网IP','{\"area\":0,\"params\":{},\"warehouseName\":\"mjj\",\"warehouseCode\":\"WH160\",\"createBy\":\"admin\",\"createTime\":1764398175642}',NULL,1,'Invalid bound statement (not found): com.ktg.mes.wm.mapper.WmWarehouseMapper.insertWmWarehouse','2025-11-29 14:36:15'),(402,'仓库设置',1,'com.ktg.mes.wm.controller.WmWarehouseController.add()','POST',1,'admin',NULL,'/mes/wm/warehouse','127.0.0.1','内网IP','{\"area\":0,\"params\":{},\"warehouseName\":\"mjj\",\"warehouseCode\":\"WH160\",\"createBy\":\"admin\",\"createTime\":1764398354994}',NULL,1,'Invalid bound statement (not found): com.ktg.mes.wm.mapper.WmWarehouseMapper.insertWmWarehouse','2025-11-29 14:39:15'),(403,'仓库设置',2,'com.ktg.mes.wm.controller.WmWarehouseController.edit()','PUT',1,'admin',NULL,'/mes/wm/warehouse','127.0.0.1','内网IP','{\"area\":10,\"remark\":\"\",\"updateTime\":1730987941000,\"params\":{},\"warehouseName\":\"线边库-虚拟-1\",\"attr4\":0,\"warehouseCode\":\"XBK_VIRTUAL\",\"attr3\":0,\"createBy\":\"\",\"children\":[{\"area\":10,\"params\":{},\"children\":[{\"area\":10,\"params\":{}}],\"warehouseId\":200}],\"createTime\":1764398370188,\"updateBy\":\"admin\",\"warehouseId\":200,\"location\":\"2排2号\"}',NULL,1,'Invalid bound statement (not found): com.ktg.mes.wm.mapper.WmWarehouseMapper.insertWmWarehouse','2025-11-29 14:39:30'),(404,'仓库设置',3,'com.ktg.mes.wm.controller.WmWarehouseController.remove()','DELETE',1,'admin',NULL,'/mes/wm/warehouse/201','127.0.0.1','内网IP','{warehouseIds=201}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 14:40:14'),(405,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/ITEM_CODE','127.0.0.1','内网IP','{ruleCode=ITEM_CODE}','\"IF2025112928\"',0,NULL,'2025-11-29 14:40:28'),(406,'物料管理',1,'com.ktg.mes.md.controller.MdItemController.add()','POST',1,'admin',NULL,'/mes/md/mditem','127.0.0.1','内网IP','{\"itemCode\":\"IF2025112928\",\"safeStockFlag\":\"N\",\"itemName\":\"123\",\"itemTypeId\":202,\"enableFlag\":\"Y\",\"itemOrProduct\":\"ITEM\",\"unitName\":\"克\",\"unitOfMeasure\":\"g\",\"itemTypeCode\":\"ITEM_TYPE_0097\",\"params\":{},\"minStock\":0.0,\"itemId\":204,\"createBy\":\"admin\",\"maxStock\":0.0,\"itemTypeName\":\"五金类\"}','{\"msg\":\"操作成功\",\"code\":200,\"data\":204}',0,NULL,'2025-11-29 14:40:40'),(407,'物料管理',2,'com.ktg.mes.md.controller.MdItemController.edit()','PUT',1,'admin',NULL,'/mes/md/mditem','127.0.0.1','内网IP','{\"highValue\":\"N\",\"itemCode\":\"IF2025112928\",\"remark\":\"test\",\"safeStockFlag\":\"N\",\"itemName\":\"123\",\"updateBy\":\"admin\",\"itemTypeId\":202,\"enableFlag\":\"Y\",\"itemOrProduct\":\"ITEM\",\"unitName\":\"克\",\"unitOfMeasure\":\"g\",\"itemTypeCode\":\"ITEM_TYPE_0097\",\"params\":{},\"minStock\":0.0,\"itemId\":204,\"createBy\":\"admin\",\"createTime\":1764398440000,\"maxStock\":0.0,\"itemTypeName\":\"五金类\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 14:40:51'),(408,'物料管理',5,'com.ktg.mes.md.controller.MdItemController.export()','POST',1,'admin',NULL,'/mes/md/mditem/export','127.0.0.1','内网IP','{\"itemTypeId\":0,\"params\":{}}',NULL,0,NULL,'2025-11-29 14:41:04'),(409,'物料管理',3,'com.ktg.mes.md.controller.MdItemController.remove()','DELETE',1,'admin',NULL,'/mes/md/mditem/204','127.0.0.1','内网IP','{itemIds=204}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 14:41:32'),(410,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','POST',1,'admin',NULL,'/mes/md/mditem/importData','127.0.0.1','内网IP','ITEM_CODE','\"IF2025112916\"',0,NULL,'2025-11-29 14:42:16'),(411,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','POST',1,'admin',NULL,'/mes/md/mditem/importData','127.0.0.1','内网IP','ITEM_CODE','\"IF2025112916\"',0,NULL,'2025-11-29 14:42:16'),(412,'物料管理',6,'com.ktg.mes.md.controller.MdItemController.importData()','POST',1,'admin',NULL,'/mes/md/mditem/importData','127.0.0.1','内网IP','false',NULL,1,'导入失败！共 4 条数据格式不正确，错误如下：<br/>1、物料/产品 测试物料 已存在<br/>2、物料/产品 铁板 已存在<br/>3、物料/产品 螺丝刀刀柄 已存在<br/>4、物料/产品 测试物料2 已存在','2025-11-29 14:42:16'),(413,'单位',1,'com.ktg.mes.md.controller.MdUnitMeasureController.add()','POST',1,'admin',NULL,'/mes/md/unitmeasure','127.0.0.1','内网IP','{\"measureId\":207,\"params\":{},\"primaryId\":206,\"measureName\":\"米珈颉\",\"primaryFlag\":\"N\",\"measureCode\":\"mjj\",\"createTime\":1764398874977,\"changeRate\":10,\"enableFlag\":\"N\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 14:47:55'),(414,'单位',2,'com.ktg.mes.md.controller.MdUnitMeasureController.edit()','PUT',1,'admin',NULL,'/mes/md/unitmeasure','127.0.0.1','内网IP','{\"measureId\":207,\"remark\":\"\",\"updateTime\":1764398892483,\"params\":{},\"primaryId\":206,\"measureName\":\"米珈颉\",\"primaryFlag\":\"N\",\"attr4\":0,\"attr3\":0,\"createBy\":\"\",\"measureCode\":\"mjj\",\"createTime\":1764398875000,\"updateBy\":\"\",\"changeRate\":9,\"enableFlag\":\"N\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 14:48:12'),(415,'单位',3,'com.ktg.mes.md.controller.MdUnitMeasureController.remove()','DELETE',1,'admin',NULL,'/mes/md/unitmeasure/207','127.0.0.1','内网IP','{measureIds=207}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 14:48:15'),(416,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/CLIENT_CODE','127.0.0.1','内网IP','{ruleCode=CLIENT_CODE}','\"C00201\"',0,NULL,'2025-11-29 14:48:20'),(417,'客户',1,'com.ktg.mes.md.controller.MdClientController.add()','POST',1,'admin',NULL,'/mes/md/client','127.0.0.1','内网IP','{\"clientName\":\"米珈颉\",\"clientType\":\"PERSON\",\"enableFlag\":\"Y\",\"clientId\":201,\"params\":{},\"clientEn\":\"mi÷\",\"createTime\":1764398927563,\"clientCode\":\"C00201\",\"clientNick\":\"米÷\"}','{\"msg\":\"操作成功\",\"code\":200,\"data\":201}',0,NULL,'2025-11-29 14:48:47'),(418,'客户',2,'com.ktg.mes.md.controller.MdClientController.edit()','PUT',1,'admin',NULL,'/mes/md/client','127.0.0.1','内网IP','{\"clientName\":\"米珈颉\",\"remark\":\"\",\"clientType\":\"PERSON\",\"updateBy\":\"\",\"enableFlag\":\"Y\",\"clientId\":201,\"updateTime\":1764398937869,\"params\":{},\"attr4\":0,\"attr3\":0,\"clientEn\":\"mi÷\",\"createBy\":\"\",\"createTime\":1764398928000,\"clientCode\":\"C00201\",\"clientNick\":\"米\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 14:48:57'),(419,'客户',3,'com.ktg.mes.md.controller.MdClientController.remove()','DELETE',1,'admin',NULL,'/mes/md/client/201','127.0.0.1','内网IP','{clientIds=201}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 14:49:03'),(420,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/VENDOR_CODE','127.0.0.1','内网IP','{ruleCode=VENDOR_CODE}','\"V00069\"',0,NULL,'2025-11-29 14:49:10'),(421,'供应商',1,'com.ktg.mes.md.controller.MdVendorController.add()','POST',1,'admin',NULL,'/mes/md/vendor','127.0.0.1','内网IP','{\"vendorId\":201,\"vendorCode\":\"V00069\",\"enableFlag\":\"Y\",\"vendorLevel\":\"B\",\"params\":{},\"vendorName\":\"mjj\",\"createTime\":1764398955130,\"vendorScore\":0}','{\"msg\":\"操作成功\",\"code\":200,\"data\":201}',0,NULL,'2025-11-29 14:49:15'),(422,'供应商',3,'com.ktg.mes.md.controller.MdVendorController.remove()','DELETE',1,'admin',NULL,'/mes/md/vendor/201','127.0.0.1','内网IP','{vendorIds=201}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 14:49:22'),(423,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/WORKSHOP_CODE','127.0.0.1','内网IP','{ruleCode=WORKSHOP_CODE}','\"WS084\"',0,NULL,'2025-11-29 14:49:32'),(424,'车间',1,'com.ktg.mes.md.controller.MdWorkshopController.add()','POST',1,'admin',NULL,'/mes/md/workshop','127.0.0.1','内网IP','{\"area\":0,\"workshopName\":\"mjj\",\"params\":{},\"createTime\":1764398976044,\"workshopId\":201,\"workshopCode\":\"WS084\",\"enableFlag\":\"Y\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 14:49:36'),(425,'车间',3,'com.ktg.mes.md.controller.MdWorkshopController.remove()','DELETE',1,'admin',NULL,'/mes/md/workshop/201','127.0.0.1','内网IP','{workshopIds=201}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 14:49:40'),(426,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/WORKSTATION_CODE','127.0.0.1','内网IP','{ruleCode=WORKSTATION_CODE}','\"WS0121\"',0,NULL,'2025-11-29 14:50:06'),(427,'工作站',1,'com.ktg.mes.md.controller.MdWorkstationController.add()','POST',1,'admin',NULL,'/mes/md/workstation','127.0.0.1','内网IP','{\"workshopName\":\"五金车间\",\"warehouseName\":\"线边库-虚拟\",\"warehouseCode\":\"XBK_VIRTUAL\",\"workstationCode\":\"WS0121\",\"areaName\":\"线边库库位-虚拟\",\"processId\":200,\"locationId\":200,\"workstationId\":201,\"enableFlag\":\"Y\",\"locationName\":\"线边库库区-虚拟\",\"workstationName\":\"mjj\",\"params\":{},\"areaCode\":\"XBKKW_VIRTUAL\",\"areaId\":200,\"createTime\":1764399012339,\"warehouseId\":200,\"workshopId\":200,\"workshopCode\":\"WS081\",\"locationCode\":\"XBKKQ_VIRTUAL\"}','{\"msg\":\"操作成功\",\"code\":200,\"data\":201}',0,NULL,'2025-11-29 14:50:12'),(428,'工作站',2,'com.ktg.mes.md.controller.MdWorkstationController.edit()','PUT',1,'admin',NULL,'/mes/md/workstation','127.0.0.1','内网IP','{\"workshopName\":\"五金车间\",\"remark\":\"\",\"warehouseName\":\"线边库-虚拟\",\"warehouseCode\":\"XBK_VIRTUAL\",\"workstationCode\":\"WS0121\",\"areaName\":\"线边库库位-虚拟\",\"processId\":200,\"updateBy\":\"\",\"locationId\":200,\"workstationId\":201,\"enableFlag\":\"Y\",\"workstationAddress\":\"123\",\"locationName\":\"线边库库区-虚拟\",\"workstationName\":\"mjj\",\"updateTime\":1764399022187,\"params\":{},\"attr4\":0,\"attr3\":0,\"areaCode\":\"XBKKW_VIRTUAL\",\"createBy\":\"\",\"areaId\":200,\"createTime\":1764399012000,\"warehouseId\":200,\"workshopId\":200,\"workshopCode\":\"WS081\",\"locationCode\":\"XBKKQ_VIRTUAL\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 14:50:22'),(429,'工作站',3,'com.ktg.mes.md.controller.MdWorkstationController.remove()','DELETE',1,'admin',NULL,'/mes/md/workstation/201','127.0.0.1','内网IP','{workstationIds=201}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 14:50:26'),(430,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/WAREHOUSE_CODE','127.0.0.1','内网IP','{ruleCode=WAREHOUSE_CODE}','\"WH161\"',0,NULL,'2025-11-29 14:50:32'),(431,'仓库设置',1,'com.ktg.mes.wm.controller.WmWarehouseController.add()','POST',1,'admin',NULL,'/mes/wm/warehouse','127.0.0.1','内网IP','{\"area\":10,\"params\":{},\"warehouseName\":\"test\",\"warehouseCode\":\"WH161\",\"createBy\":\"admin\",\"createTime\":1764399038019}',NULL,1,'Invalid bound statement (not found): com.ktg.mes.wm.mapper.WmWarehouseMapper.insertWmWarehouse','2025-11-29 14:50:38'),(432,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/ITEM_RECPT_CODE','127.0.0.1','内网IP','{ruleCode=ITEM_RECPT_CODE}',NULL,1,'未获取到指定类型:[ITEM_RECPT_CODE]的业务编码生成规则','2025-11-29 14:50:55'),(433,'物料入库单',1,'com.ktg.mes.wm.controller.WmItemRecptController.add()','POST',1,'admin',NULL,'/mes/wm/itemrecpt','127.0.0.1','内网IP','{\"recptName\":\"123123\",\"recptId\":202,\"recptDate\":1764345600000,\"recptCode\":\"213\",\"params\":{},\"createBy\":\"admin\",\"createTime\":1764399086459,\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 14:51:26'),(434,'物料入库单',2,'com.ktg.mes.wm.controller.WmItemRecptController.execute()','PUT',1,'admin',NULL,'/mes/wm/itemrecpt/202','127.0.0.1','内网IP','202','{\"msg\":\"请指定入库的物资\",\"code\":500}',0,NULL,'2025-11-29 14:51:31'),(435,'物料入库单',2,'com.ktg.mes.wm.controller.WmItemRecptController.execute()','PUT',1,'admin',NULL,'/mes/wm/itemrecpt/202','127.0.0.1','内网IP','202','{\"msg\":\"请指定入库的物资\",\"code\":500}',0,NULL,'2025-11-29 14:51:36'),(436,'物料入库单',3,'com.ktg.mes.wm.controller.WmItemRecptController.remove()','DELETE',1,'admin',NULL,'/mes/wm/itemrecpt/202','127.0.0.1','内网IP','{recptIds=202}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 15:00:28'),(437,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/RT_VENDOR_CODE','127.0.0.1','内网IP','{ruleCode=RT_VENDOR_CODE}',NULL,1,'未获取到指定类型:[RT_VENDOR_CODE]的业务编码生成规则','2025-11-29 15:00:33'),(438,'供应商退货单',1,'com.ktg.mes.wm.controller.WmRtVendorController.add()','POST',1,'admin',NULL,'/mes/wm/rtvendor','127.0.0.1','内网IP','{\"rtCode\":\"123\",\"params\":{},\"rtDate\":1764345600000,\"rtName\":\"123\",\"status\":\"PREPARE\"}','{\"msg\":\"退货单编号已存在\",\"code\":500}',0,NULL,'2025-11-29 15:00:38'),(439,'供应商退货单',1,'com.ktg.mes.wm.controller.WmRtVendorController.add()','POST',1,'admin',NULL,'/mes/wm/rtvendor','127.0.0.1','内网IP','{\"rtCode\":\"123321\",\"rtId\":202,\"params\":{},\"createBy\":\"admin\",\"createTime\":1764399641556,\"rtDate\":1764345600000,\"rtName\":\"123\",\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 15:00:41'),(440,'供应商退货单',3,'com.ktg.mes.wm.controller.WmRtVendorController.remove()','DELETE',1,'admin',NULL,'/mes/wm/rtvendor/202','127.0.0.1','内网IP','{rtIds=202}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 15:00:48'),(441,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/RT_ISSUE_CODE','127.0.0.1','内网IP','{ruleCode=RT_ISSUE_CODE}',NULL,1,'未获取到指定类型:[RT_ISSUE_CODE]的业务编码生成规则','2025-11-29 15:00:54'),(442,'生产退料单',1,'com.ktg.mes.wm.controller.WmRtIssueController.add()','POST',1,'admin',NULL,'/mes/wm/rtissue','127.0.0.1','内网IP','{\"rtCode\":\"123132\",\"rtId\":201,\"rtDate\":1764345600000,\"params\":{},\"createBy\":\"admin\",\"createTime\":1764399658036,\"rtName\":\"123123\",\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 15:00:58'),(443,'生产退料单',2,'com.ktg.mes.wm.controller.WmRtIssueController.edit()','PUT',1,'admin',NULL,'/mes/wm/rtissue','127.0.0.1','内网IP','{\"rtCode\":\"123132\",\"rtId\":201,\"remark\":\"\",\"updateBy\":\"admin\",\"rtDate\":1764345600000,\"updateTime\":1764399665111,\"params\":{},\"attr4\":0,\"attr3\":0,\"createBy\":\"admin\",\"workorderCode\":\"312\",\"createTime\":1764399658000,\"rtName\":\"123123\",\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 15:01:05'),(444,'生产退料单',2,'com.ktg.mes.wm.controller.WmRtIssueController.edit()','PUT',1,'admin',NULL,'/mes/wm/rtissue','127.0.0.1','内网IP','{\"rtCode\":\"123132\",\"rtId\":201,\"remark\":\"\",\"updateBy\":\"admin\",\"rtDate\":1764345600000,\"updateTime\":1764399682157,\"params\":{},\"attr4\":0,\"attr3\":0,\"createBy\":\"admin\",\"workorderCode\":\"312\",\"createTime\":1764399658000,\"rtName\":\"123123\",\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 15:01:22'),(445,'生产退料单',2,'com.ktg.mes.wm.controller.WmRtIssueController.execute()','PUT',1,'admin',NULL,'/mes/wm/rtissue/201','127.0.0.1','内网IP','201','{\"msg\":\"请指定退料的物资\",\"code\":500}',0,NULL,'2025-11-29 15:01:25'),(446,'生产退料单',2,'com.ktg.mes.wm.controller.WmRtIssueController.edit()','PUT',1,'admin',NULL,'/mes/wm/rtissue','127.0.0.1','内网IP','{\"rtCode\":\"123132\",\"rtId\":201,\"remark\":\"\",\"updateBy\":\"admin\",\"rtDate\":1764345600000,\"updateTime\":1764399693846,\"params\":{},\"attr4\":0,\"attr3\":0,\"createBy\":\"admin\",\"workorderCode\":\"312\",\"createTime\":1764399658000,\"rtName\":\"123123\",\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 15:01:33'),(447,'生产退料单',3,'com.ktg.mes.wm.controller.WmRtIssueController.remove()','DELETE',1,'admin',NULL,'/mes/wm/rtissue/201','127.0.0.1','内网IP','{rtIds=201}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 15:01:35'),(448,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/PRODUCT_RECPT_CODE','127.0.0.1','内网IP','{ruleCode=PRODUCT_RECPT_CODE}',NULL,1,'未获取到指定类型:[PRODUCT_RECPT_CODE]的业务编码生成规则','2025-11-29 15:01:51'),(449,'产品入库单',1,'com.ktg.mes.wm.controller.WmProductRecptController.add()','POST',1,'admin',NULL,'/mes/wm/productrecpt','127.0.0.1','内网IP','{\"recptName\":\"312\",\"recptDate\":1764345600000,\"recptCode\":\"123142\",\"params\":{},\"createBy\":\"admin\",\"createTime\":1764399719897,\"status\":\"PREPARE\"}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'item_id\' doesn\'t have a default value\r\n### The error may exist in file [D:\\programs\\MES\\backend\\ktg-mes-master\\ktg-mes\\target\\classes\\mapper\\wm\\WmProductRecptMapper.xml]\r\n### The error may involve com.ktg.mes.wm.mapper.WmProductRecptMapper.insertWmProductRecpt-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into wm_product_recpt          ( recpt_code,             recpt_name,                                                                                                                                                                                                                                          recpt_date,             status,                                                                              create_by,             create_time )           values ( ?,             ?,                                                                                                                                                                                                                                          ?,             ?,                                                                              ?,             ? )\r\n### Cause: java.sql.SQLException: Field \'item_id\' doesn\'t have a default value\n; Field \'item_id\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'item_id\' doesn\'t have a default value','2025-11-29 15:01:59'),(450,'产品入库单',1,'com.ktg.mes.wm.controller.WmProductRecptController.add()','POST',1,'admin',NULL,'/mes/wm/productrecpt','127.0.0.1','内网IP','{\"recptName\":\"12312312\",\"recptDate\":1764345600000,\"recptCode\":\"12312312\",\"params\":{},\"createBy\":\"admin\",\"createTime\":1764399741562,\"status\":\"PREPARE\"}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'item_id\' doesn\'t have a default value\r\n### The error may exist in file [D:\\programs\\MES\\backend\\ktg-mes-master\\ktg-mes\\target\\classes\\mapper\\wm\\WmProductRecptMapper.xml]\r\n### The error may involve com.ktg.mes.wm.mapper.WmProductRecptMapper.insertWmProductRecpt-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into wm_product_recpt          ( recpt_code,             recpt_name,                                                                                                                                                                                                                                          recpt_date,             status,                                                                              create_by,             create_time )           values ( ?,             ?,                                                                                                                                                                                                                                          ?,             ?,                                                                              ?,             ? )\r\n### Cause: java.sql.SQLException: Field \'item_id\' doesn\'t have a default value\n; Field \'item_id\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'item_id\' doesn\'t have a default value','2025-11-29 15:02:21'),(451,'销售出库单',1,'com.ktg.mes.wm.controller.WmProductSalseController.add()','POST',1,'admin',NULL,'/mes/wm/productsalse','127.0.0.1','内网IP','{\"salseCode\":\"123132\",\"salseDate\":1764345600000,\"params\":{},\"salseId\":201,\"createBy\":\"admin\",\"createTime\":1764399761176,\"salseName\":\"123123\",\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 15:02:41'),(452,'销售出库单',2,'com.ktg.mes.wm.controller.WmProductSalseController.edit()','PUT',1,'admin',NULL,'/mes/wm/productsalse','127.0.0.1','内网IP','{\"clientName\":\"张三\",\"remark\":\"\",\"soCode\":\"123\",\"updateBy\":\"admin\",\"salseCode\":\"123132\",\"clientId\":200,\"salseDate\":1764345600000,\"updateTime\":1764399772975,\"params\":{},\"attr4\":0,\"attr3\":0,\"salseId\":201,\"createBy\":\"admin\",\"createTime\":1764399761000,\"clientCode\":\"C00200\",\"salseName\":\"123123\",\"clientNick\":\"zs\",\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 15:02:53'),(453,'销售出库单',2,'com.ktg.mes.wm.controller.WmProductSalseController.execute()','PUT',1,'admin',NULL,'/mes/wm/productsalse/201','127.0.0.1','内网IP','201','{\"msg\":\"请指定出库的产品\",\"code\":500}',0,NULL,'2025-11-29 15:02:55'),(454,'销售出库单',2,'com.ktg.mes.wm.controller.WmProductSalseController.edit()','PUT',1,'admin',NULL,'/mes/wm/productsalse','127.0.0.1','内网IP','{\"clientName\":\"张三\",\"remark\":\"\",\"soCode\":\"123\",\"updateBy\":\"admin\",\"salseCode\":\"123132\",\"clientId\":200,\"salseDate\":1764345600000,\"updateTime\":1764399784074,\"params\":{},\"attr4\":0,\"attr3\":0,\"salseId\":201,\"createBy\":\"admin\",\"createTime\":1764399761000,\"clientCode\":\"C00200\",\"salseName\":\"123123\",\"clientNick\":\"zs\",\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 15:03:04'),(455,'销售出库单',2,'com.ktg.mes.wm.controller.WmProductSalseController.execute()','PUT',1,'admin',NULL,'/mes/wm/productsalse/201','127.0.0.1','内网IP','201','{\"msg\":\"请指定出库的产品\",\"code\":500}',0,NULL,'2025-11-29 15:03:06'),(456,'销售出库单',3,'com.ktg.mes.wm.controller.WmProductSalseController.remove()','DELETE',1,'admin',NULL,'/mes/wm/productsalse/201','127.0.0.1','内网IP','{salseIds=201}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 15:03:09'),(457,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/RT_SALSE_CODE','127.0.0.1','内网IP','{ruleCode=RT_SALSE_CODE}',NULL,1,'未获取到指定类型:[RT_SALSE_CODE]的业务编码生成规则','2025-11-29 15:03:13'),(458,'销售退货单',1,'com.ktg.mes.wm.controller.WmRtSalseController.add()','POST',1,'admin',NULL,'/mes/wm/rtsalse','127.0.0.1','内网IP','{\"rtCode\":\"123123\",\"rtId\":201,\"rtDate\":1764345600000,\"params\":{},\"createBy\":\"admin\",\"createTime\":1764399797127,\"rtName\":\"123123\",\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 15:03:17'),(459,'销售退货单',2,'com.ktg.mes.wm.controller.WmRtSalseController.edit()','PUT',1,'admin',NULL,'/mes/wm/rtsalse','127.0.0.1','内网IP','{\"rtCode\":\"123123\",\"rtId\":201,\"remark\":\"\",\"soCode\":\"123\",\"updateBy\":\"admin\",\"rtDate\":1764345600000,\"updateTime\":1764399805321,\"params\":{},\"attr4\":0,\"attr3\":0,\"createBy\":\"admin\",\"createTime\":1764399797000,\"rtName\":\"123123\",\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 15:03:25'),(460,'销售退货单',3,'com.ktg.mes.wm.controller.WmRtSalseController.remove()','DELETE',1,'admin',NULL,'/mes/wm/rtsalse/201','127.0.0.1','内网IP','{rtIds=201}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 15:03:27'),(461,'条码清单',1,'com.ktg.mes.wm.controller.WmBarcodeController.add()','POST',1,'admin',NULL,'/mes/wm/barcode','127.0.0.1','内网IP','{\"barcodeFormart\":\"QR_CODE\",\"barcodeType\":\"BOX_SMALL\",\"barcodeContent\":\"123123\",\"params\":{},\"createTime\":1764399819203,\"enableFlag\":\"Y\"}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'bussiness_id\' doesn\'t have a default value\r\n### The error may exist in file [D:\\programs\\MES\\backend\\ktg-mes-master\\ktg-mes\\target\\classes\\mapper\\wm\\WmBarcodeMapper.xml]\r\n### The error may involve com.ktg.mes.wm.mapper.WmBarcodeMapper.insertWmBarcode-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into wm_barcode          ( barcode_formart,             barcode_type,             barcode_content,                                                                 enable_flag,                                                                                           create_time )           values ( ?,             ?,             ?,                                                                 ?,                                                                                           ? )\r\n### Cause: java.sql.SQLException: Field \'bussiness_id\' doesn\'t have a default value\n; Field \'bussiness_id\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'bussiness_id\' doesn\'t have a default value','2025-11-29 15:03:39'),(462,'条码清单',3,'com.ktg.mes.wm.controller.WmBarcodeController.remove()','DELETE',1,'admin',NULL,'/mes/wm/barcode/200','127.0.0.1','内网IP','{barcodeIds=200}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 15:04:14'),(463,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/PACKAGE_CODE','127.0.0.1','内网IP','{ruleCode=PACKAGE_CODE}','\"PACK202511290001\"',0,NULL,'2025-11-29 15:04:20'),(464,'装箱单',1,'com.ktg.mes.wm.controller.WmPackageController.add()','POST',1,'admin',NULL,'/mes/wm/package','127.0.0.1','内网IP','{\"soCode\":\"123132\",\"enableFlag\":\"Y\",\"packageId\":201,\"barcodeContent\":\"PACKAGE-PACK202511290001\",\"updateTime\":1764399865518,\"params\":{},\"packageDate\":1764345600000,\"createTime\":1764399865470,\"packageCode\":\"PACK202511290001\",\"barcodeId\":204,\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 15:04:25'),(465,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/MACHINERY_CODE','127.0.0.1','内网IP','{ruleCode=MACHINERY_CODE}','\"M0057\"',0,NULL,'2025-11-29 15:04:48'),(466,'设备',1,'com.ktg.mes.dv.controller.DvMachineryController.add()','POST',1,'admin',NULL,'/mes/dv/machinery','127.0.0.1','内网IP','{\"machineryCode\":\"M0057\",\"machineryId\":201,\"machineryName\":\"123132\",\"params\":{},\"createTime\":1764399895240,\"machineryTypeId\":201,\"workshopId\":200,\"status\":\"STOP\"}','{\"msg\":\"操作成功\",\"code\":200,\"data\":201}',0,NULL,'2025-11-29 15:04:55'),(467,'设备',2,'com.ktg.mes.dv.controller.DvMachineryController.edit()','PUT',1,'admin',NULL,'/mes/dv/machinery','127.0.0.1','内网IP','{\"machineryCode\":\"M0057\",\"machineryId\":201,\"machineryName\":\"123132\",\"remark\":\"\",\"updateTime\":1764399967391,\"params\":{},\"attr4\":0,\"attr3\":0,\"createBy\":\"\",\"createTime\":1764399895000,\"updateBy\":\"\",\"machineryTypeId\":201,\"workshopId\":200,\"machineryBrand\":\"123\",\"status\":\"STOP\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 15:06:07'),(468,'设备',3,'com.ktg.mes.dv.controller.DvMachineryController.remove()','DELETE',1,'admin',NULL,'/mes/dv/machinery/201','127.0.0.1','内网IP','{machineryIds=201}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 15:06:10'),(469,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/SUBJECT_CODE','127.0.0.1','内网IP','{ruleCode=SUBJECT_CODE}','\"SUB050\"',0,NULL,'2025-11-29 15:06:15'),(470,'设备点检保养项目',1,'com.ktg.mes.dv.controller.DvSubjectController.add()','POST',1,'admin',NULL,'/mes/dv/dvsubject','127.0.0.1','内网IP','{\"params\":{},\"subjectType\":\"CHECK\",\"subjectId\":201,\"subjectContent\":\"123123123123\",\"createTime\":1764399981689,\"enableFlag\":\"Y\",\"subjectCode\":\"SUB050\",\"subjectName\":\"123123\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 15:06:21'),(471,'设备点检保养项目',2,'com.ktg.mes.dv.controller.DvSubjectController.edit()','PUT',1,'admin',NULL,'/mes/dv/dvsubject','127.0.0.1','内网IP','{\"remark\":\"\",\"params\":{},\"subjectType\":\"CHECK\",\"attr4\":0,\"subjectId\":201,\"attr3\":0,\"createBy\":\"\",\"subjectContent\":\"12312312312323131\",\"createTime\":1764399982000,\"updateBy\":\"\",\"subjectStandard\":\"12313\",\"enableFlag\":\"Y\",\"subjectCode\":\"SUB050\",\"subjectName\":\"123123\"}','{\"msg\":\"项目编码已存在！\",\"code\":500}',0,NULL,'2025-11-29 15:06:30'),(472,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/SUBJECT_CODE','127.0.0.1','内网IP','{ruleCode=SUBJECT_CODE}','\"SUB051\"',0,NULL,'2025-11-29 15:06:34'),(473,'设备点检保养项目',2,'com.ktg.mes.dv.controller.DvSubjectController.edit()','PUT',1,'admin',NULL,'/mes/dv/dvsubject','127.0.0.1','内网IP','{\"remark\":\"\",\"updateTime\":1764399995363,\"params\":{},\"subjectType\":\"CHECK\",\"attr4\":0,\"subjectId\":201,\"attr3\":0,\"createBy\":\"\",\"subjectContent\":\"12312312312323131\",\"createTime\":1764399982000,\"updateBy\":\"\",\"subjectStandard\":\"12313\",\"enableFlag\":\"Y\",\"subjectCode\":\"SUB051\",\"subjectName\":\"123123\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 15:06:35'),(474,'设备点检保养项目',2,'com.ktg.mes.dv.controller.DvSubjectController.edit()','PUT',1,'admin',NULL,'/mes/dv/dvsubject','127.0.0.1','内网IP','{\"remark\":\"\",\"updateTime\":1764399995000,\"params\":{},\"subjectType\":\"CHECK\",\"attr4\":0,\"subjectId\":201,\"attr3\":0,\"createBy\":\"\",\"subjectContent\":\"12312312312323131\",\"createTime\":1764399982000,\"updateBy\":\"\",\"subjectStandard\":\"12313\",\"enableFlag\":\"Y\",\"subjectCode\":\"SUB051\",\"subjectName\":\"123123\"}','{\"msg\":\"项目编码已存在！\",\"code\":500}',0,NULL,'2025-11-29 15:06:39'),(475,'设备点检保养项目',2,'com.ktg.mes.dv.controller.DvSubjectController.edit()','PUT',1,'admin',NULL,'/mes/dv/dvsubject','127.0.0.1','内网IP','{\"remark\":\"\",\"updateTime\":1764399995000,\"params\":{},\"subjectType\":\"CHECK\",\"attr4\":0,\"subjectId\":201,\"attr3\":0,\"createBy\":\"\",\"subjectContent\":\"12312312312323131\",\"createTime\":1764399982000,\"updateBy\":\"\",\"subjectStandard\":\"12313\",\"enableFlag\":\"Y\",\"subjectCode\":\"SUB051\",\"subjectName\":\"123123\"}','{\"msg\":\"项目编码已存在！\",\"code\":500}',0,NULL,'2025-11-29 15:07:08'),(476,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/CHECKPLAN_CODE','127.0.0.1','内网IP','{ruleCode=CHECKPLAN_CODE}','\"PLAN2025001\"',0,NULL,'2025-11-29 15:07:36'),(477,'设备点检计划头',1,'com.ktg.mes.dv.controller.DvCheckPlanController.add()','POST',1,'admin',NULL,'/mes/dv/checkplan','127.0.0.1','内网IP','{\"planType\":\"MAINTEN\",\"planName\":\"3123\",\"params\":{},\"planCode\":\"PLAN2025001\",\"cycleType\":\"QUARTER\",\"createTime\":1764400065718,\"planId\":201,\"cycleCount\":1,\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 15:07:45'),(478,'设备点检计划头',2,'com.ktg.mes.dv.controller.DvCheckPlanController.edit()','PUT',1,'admin',NULL,'/mes/dv/checkplan','127.0.0.1','内网IP','{\"planType\":\"MAINTEN\",\"planName\":\"3123\",\"remark\":\"123123\",\"updateTime\":1764400074391,\"params\":{},\"attr4\":0,\"planCode\":\"PLAN2025001\",\"attr3\":0,\"cycleType\":\"QUARTER\",\"createBy\":\"\",\"createTime\":1764400066000,\"updateBy\":\"\",\"planId\":201,\"cycleCount\":1,\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 15:07:54'),(479,'设备点检计划头',2,'com.ktg.mes.dv.controller.DvCheckPlanController.edit()','PUT',1,'admin',NULL,'/mes/dv/checkplan','127.0.0.1','内网IP','{\"planType\":\"MAINTEN\",\"planName\":\"3123\",\"remark\":\"123123\",\"updateTime\":1764400074000,\"params\":{},\"attr4\":0,\"planCode\":\"PLAN2025001\",\"attr3\":0,\"cycleType\":\"QUARTER\",\"createBy\":\"\",\"createTime\":1764400066000,\"updateBy\":\"\",\"planId\":201,\"cycleCount\":1,\"status\":\"FINISHED\"}','{\"msg\":\"请指定设备!\",\"code\":500}',0,NULL,'2025-11-29 15:07:59'),(480,'点检设备',1,'com.ktg.mes.dv.controller.DvCheckMachineryController.add()','POST',1,'admin',NULL,'/mes/dv/checkmachinery','127.0.0.1','内网IP','{\"machineryCode\":\"M0056\",\"machineryId\":200,\"machineryName\":\"设备11\",\"machinerySpec\":\"111\",\"remark\":\"\",\"params\":{},\"attr4\":0,\"attr3\":0,\"createBy\":\"\",\"createTime\":1731056362000,\"updateBy\":\"\",\"planId\":201,\"machineryBrand\":\"华为\"}','{\"msg\":\"设备已设置过点检计划！\",\"code\":500}',0,NULL,'2025-11-29 15:08:08'),(481,'点检项目',1,'com.ktg.mes.dv.controller.DvCheckSubjectController.add()','POST',1,'admin',NULL,'/mes/dv/checksubject','127.0.0.1','内网IP','{\"remark\":\"\",\"params\":{},\"subjectType\":\"CHECK\",\"attr4\":0,\"subjectId\":200,\"attr3\":0,\"recordId\":201,\"createBy\":\"\",\"subjectContent\":\"检查电路\",\"createTime\":1764400101520,\"updateBy\":\"\",\"planId\":201,\"subjectCode\":\"SUB049\",\"subjectName\":\"保养1\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 15:08:21'),(482,'设备点检计划头',2,'com.ktg.mes.dv.controller.DvCheckPlanController.edit()','PUT',1,'admin',NULL,'/mes/dv/checkplan','127.0.0.1','内网IP','{\"planType\":\"MAINTEN\",\"planName\":\"3123\",\"remark\":\"123123\",\"updateTime\":1764400074000,\"params\":{},\"attr4\":0,\"planCode\":\"PLAN2025001\",\"attr3\":0,\"cycleType\":\"QUARTER\",\"createBy\":\"\",\"createTime\":1764400066000,\"updateBy\":\"\",\"planId\":201,\"cycleCount\":1,\"status\":\"FINISHED\"}','{\"msg\":\"请指定设备!\",\"code\":500}',0,NULL,'2025-11-29 15:08:22'),(483,'设备点检计划头',2,'com.ktg.mes.dv.controller.DvCheckPlanController.edit()','PUT',1,'admin',NULL,'/mes/dv/checkplan','127.0.0.1','内网IP','{\"planType\":\"MAINTEN\",\"planName\":\"3123\",\"remark\":\"123123\",\"updateTime\":1764400074000,\"params\":{},\"attr4\":0,\"planCode\":\"PLAN2025001\",\"attr3\":0,\"cycleType\":\"QUARTER\",\"createBy\":\"\",\"createTime\":1764400066000,\"updateBy\":\"\",\"planId\":201,\"cycleCount\":1,\"status\":\"FINISHED\"}','{\"msg\":\"请指定设备!\",\"code\":500}',0,NULL,'2025-11-29 15:08:27'),(484,'设备点检计划头',2,'com.ktg.mes.dv.controller.DvCheckPlanController.edit()','PUT',1,'admin',NULL,'/mes/dv/checkplan','127.0.0.1','内网IP','{\"planType\":\"MAINTEN\",\"planName\":\"3123\",\"remark\":\"123123\",\"updateTime\":1764400074000,\"params\":{},\"attr4\":0,\"planCode\":\"PLAN2025001\",\"attr3\":0,\"cycleType\":\"QUARTER\",\"createBy\":\"\",\"createTime\":1764400066000,\"updateBy\":\"\",\"planId\":201,\"cycleCount\":1,\"status\":\"FINISHED\"}','{\"msg\":\"请指定设备!\",\"code\":500}',0,NULL,'2025-11-29 15:08:29'),(485,'设备点检计划头',3,'com.ktg.mes.dv.controller.DvCheckPlanController.remove()','DELETE',1,'admin',NULL,'/mes/dv/checkplan/201','127.0.0.1','内网IP','{planIds=201}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 15:08:33'),(486,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/REPAIR_CODE','127.0.0.1','内网IP','{ruleCode=REPAIR_CODE}','\"REP2025001\"',0,NULL,'2025-11-29 15:08:38'),(487,'设备维修单',1,'com.ktg.mes.dv.controller.DvRepairController.add()','POST',1,'admin',NULL,'/mes/dv/repair','127.0.0.1','内网IP','{\"machineryCode\":\"M0056\",\"machineryId\":200,\"repairId\":201,\"machineryTypeId\":201,\"repairCode\":\"REP2025001\",\"requireDate\":1762185600000,\"machineryName\":\"设备11\",\"params\":{},\"repairResult\":\"\",\"repairName\":\"12313\",\"createTime\":1764400128579,\"machineryBrand\":\"华为\",\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 15:08:48'),(488,'设备维修单',2,'com.ktg.mes.dv.controller.DvRepairController.edit()','PUT',1,'admin',NULL,'/mes/dv/repair','127.0.0.1','内网IP','{\"machineryCode\":\"M0056\",\"machineryId\":200,\"remark\":\"\",\"repairId\":201,\"updateBy\":\"\",\"machineryTypeId\":201,\"repairCode\":\"REP2025001\",\"requireDate\":1762963200000,\"machineryName\":\"设备11\",\"updateTime\":1764400135213,\"params\":{},\"attr4\":0,\"attr3\":0,\"repairResult\":\"\",\"createBy\":\"\",\"repairName\":\"12313\",\"createTime\":1764400129000,\"machineryBrand\":\"华为\",\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 15:08:55'),(489,'设备维修单',3,'com.ktg.mes.dv.controller.DvRepairController.remove()','DELETE',1,'admin',NULL,'/mes/dv/repair/201','127.0.0.1','内网IP','{repairIds=201}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 15:08:58'),(490,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/TOOL_TYPE_CODE','127.0.0.1','内网IP','{ruleCode=TOOL_TYPE_CODE}','\"TT059\"',0,NULL,'2025-11-29 15:09:16'),(491,'工装夹具类型',1,'com.ktg.mes.tm.controller.TmToolTypeController.add()','POST',1,'admin',NULL,'/mes/tm/tooltype','127.0.0.1','内网IP','{\"maintenPeriod\":123123,\"codeFlag\":\"Y\",\"toolTypeId\":200,\"remark\":\"12313\",\"params\":{},\"createTime\":1764400163263,\"maintenType\":\"REGULAR\",\"toolTypeName\":\"123123\",\"toolTypeCode\":\"TT059\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 15:09:23'),(492,'工装夹具类型',2,'com.ktg.mes.tm.controller.TmToolTypeController.edit()','PUT',1,'admin',NULL,'/mes/tm/tooltype','127.0.0.1','内网IP','{\"maintenPeriod\":123123,\"codeFlag\":\"Y\",\"toolTypeId\":200,\"remark\":\"12313\",\"updateTime\":1764400168797,\"params\":{},\"attr4\":0,\"attr3\":0,\"createBy\":\"\",\"createTime\":1764400163000,\"updateBy\":\"\",\"maintenType\":\"USAGE\",\"toolTypeName\":\"123123\",\"toolTypeCode\":\"TT059\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 15:09:28'),(493,'工装夹具类型',3,'com.ktg.mes.tm.controller.TmToolTypeController.remove()','DELETE',1,'admin',NULL,'/mes/tm/tooltype/200','127.0.0.1','内网IP','{toolTypeIds=200}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 15:09:30'),(494,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/TOOL_CODE','127.0.0.1','内网IP','{ruleCode=TOOL_CODE}','\"T00060\"',0,NULL,'2025-11-29 15:09:42'),(495,'工装夹具类型',1,'com.ktg.mes.tm.controller.TmToolTypeController.add()','POST',1,'admin',NULL,'/mes/tm/tooltype','127.0.0.1','内网IP','{\"maintenPeriod\":111,\"codeFlag\":\"Y\",\"toolTypeId\":201,\"params\":{},\"createTime\":1764400199923,\"maintenType\":\"REGULAR\",\"toolTypeName\":\"mjj\",\"toolTypeCode\":\"test\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 15:09:59'),(496,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/TOOL_TYPE_CODE','127.0.0.1','内网IP','{ruleCode=TOOL_TYPE_CODE}','\"TT060\"',0,NULL,'2025-11-29 15:10:18'),(497,'工装夹具类型',2,'com.ktg.mes.tm.controller.TmToolTypeController.edit()','PUT',1,'admin',NULL,'/mes/tm/tooltype','127.0.0.1','内网IP','{\"maintenPeriod\":111,\"codeFlag\":\"Y\",\"toolTypeId\":201,\"remark\":\"\",\"updateTime\":1764400219307,\"params\":{},\"attr4\":0,\"attr3\":0,\"createBy\":\"\",\"createTime\":1764400200000,\"updateBy\":\"\",\"maintenType\":\"REGULAR\",\"toolTypeName\":\"mjj\",\"toolTypeCode\":\"TT060\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 15:10:19'),(498,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/TOOL_TYPE_CODE','127.0.0.1','内网IP','{ruleCode=TOOL_TYPE_CODE}','\"TT061\"',0,NULL,'2025-11-29 15:10:33'),(499,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/TOOL_TYPE_CODE','127.0.0.1','内网IP','{ruleCode=TOOL_TYPE_CODE}','\"TT062\"',0,NULL,'2025-11-29 15:10:35'),(500,'工装夹具类型',1,'com.ktg.mes.tm.controller.TmToolTypeController.add()','POST',1,'admin',NULL,'/mes/tm/tooltype','127.0.0.1','内网IP','{\"maintenPeriod\":123,\"codeFlag\":\"Y\",\"toolTypeId\":202,\"remark\":\"123\",\"params\":{},\"createTime\":1764400244624,\"maintenType\":\"USAGE\",\"toolTypeName\":\"test02\",\"toolTypeCode\":\"TT062\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 15:10:44'),(501,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/QC_IQC_CODE','127.0.0.1','内网IP','{ruleCode=QC_IQC_CODE}','\"IQC20251129001\"',0,NULL,'2025-11-29 15:12:22'),(502,'来料检验单',1,'com.ktg.mes.qc.controller.QcIqcController.add()','POST',1,'admin',NULL,'/mes/qc/iqc','127.0.0.1','内网IP','{\"inspectDate\":1764345600000,\"itemCode\":\"1001\",\"vendorId\":200,\"iqcId\":201,\"templateId\":200,\"checkResult\":\"REJECT\",\"quantityRecived\":1,\"vendorCode\":\"V00059\",\"itemName\":\"测试物料\",\"reciveDate\":1764086400000,\"vendorNick\":\"BYD\",\"quantityUnqualified\":0,\"iqcCode\":\"IQC20251129001\",\"unitOfMeasure\":\"PCS\",\"specification\":\"200\",\"inspector\":\"admin\",\"params\":{},\"vendorName\":\"比亚迪\",\"itemId\":200,\"createTime\":1764400371229,\"quantityCheck\":123123,\"iqcName\":\"123123\",\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200,\"data\":201}',0,NULL,'2025-11-29 15:12:51'),(503,'来料检验单',2,'com.ktg.mes.qc.controller.QcIqcController.edit()','PUT',1,'admin',NULL,'/mes/qc/iqc','127.0.0.1','内网IP','{\"inspectDate\":1764345600000,\"itemCode\":\"1001\",\"vendorId\":200,\"iqcId\":201,\"templateId\":200,\"checkResult\":\"REJECT\",\"quantityRecived\":1,\"vendorCode\":\"V00059\",\"itemName\":\"测试物料\",\"reciveDate\":1764086400000,\"vendorNick\":\"BYD\",\"quantityUnqualified\":0,\"iqcCode\":\"IQC20251129001\",\"unitOfMeasure\":\"PCS\",\"specification\":\"200\",\"updateTime\":1764400380018,\"inspector\":\"admin\",\"params\":{},\"vendorName\":\"比亚迪\",\"itemId\":200,\"quantityCheck\":123123,\"iqcName\":\"123123\",\"status\":\"CONFIRMED\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 15:13:00'),(504,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/IPQC_CODE','127.0.0.1','内网IP','{ruleCode=IPQC_CODE}','\"IPQC202511290001\"',0,NULL,'2025-11-29 15:13:53'),(505,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/IPQC_CODE','127.0.0.1','内网IP','{ruleCode=IPQC_CODE}','\"IPQC202511290002\"',0,NULL,'2025-11-29 15:14:13'),(506,'过程检验单',2,'com.ktg.mes.qc.controller.QcIpqcController.edit()','PUT',1,'admin',NULL,'/mes/qc/ipqc','127.0.0.1','内网IP','{\"inspectDate\":1731600000000,\"itemCode\":\"1001\",\"templateId\":200,\"checkResult\":\"REJECT\",\"itemName\":\"测试物料\",\"workorderId\":202,\"workorderName\":\"测试工单\",\"workstationId\":200,\"ipqcName\":\"过程检验\",\"unitOfMeasure\":\"个\",\"params\":{},\"itemId\":200,\"crRate\":0,\"crQuantity\":0,\"minRate\":0,\"status\":\"PREPARE\",\"remark\":\"\",\"majQuantity\":0,\"workstationCode\":\"WS0120\",\"minQuantity\":0,\"updateBy\":\"\",\"ipqcType\":\"PATROL\",\"quantityUnqualified\":1,\"majRate\":0,\"quantityQualified\":9,\"specification\":\"200\",\"workstationName\":\"测试工作站\",\"updateTime\":1764400499864,\"attr4\":0,\"attr3\":0,\"createBy\":\"\",\"workorderCode\":\"MO202411150001\",\"createTime\":1731659506000,\"quantityCheck\":10,\"ipqcCode\":\"IPQC202411150001\",\"ipqcId\":200}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 15:14:59'),(507,'过程检验单',2,'com.ktg.mes.qc.controller.QcIpqcController.edit()','PUT',1,'admin',NULL,'/mes/qc/ipqc','127.0.0.1','内网IP','{\"inspectDate\":1731600000000,\"itemCode\":\"1001\",\"templateId\":200,\"checkResult\":\"REJECT\",\"itemName\":\"测试物料\",\"workorderId\":202,\"workorderName\":\"测试工单\",\"workstationId\":200,\"ipqcName\":\"过程检验\",\"unitOfMeasure\":\"个\",\"params\":{},\"itemId\":200,\"crRate\":0,\"crQuantity\":0,\"minRate\":0,\"status\":\"CONFIRMED\",\"remark\":\"\",\"majQuantity\":0,\"workstationCode\":\"WS0120\",\"minQuantity\":0,\"updateBy\":\"\",\"ipqcType\":\"PATROL\",\"quantityUnqualified\":1,\"majRate\":0,\"quantityQualified\":9,\"specification\":\"200\",\"workstationName\":\"测试工作站\",\"updateTime\":1764400502573,\"attr4\":0,\"attr3\":0,\"createBy\":\"\",\"workorderCode\":\"MO202411150001\",\"createTime\":1731659506000,\"quantityCheck\":10,\"ipqcCode\":\"IPQC202411150001\",\"ipqcId\":200}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 15:15:02'),(508,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/OQC_CODE','127.0.0.1','内网IP','{ruleCode=OQC_CODE}','\"OQC20251129001\"',0,NULL,'2025-11-29 15:15:10'),(509,'出货检验单',1,'com.ktg.mes.qc.controller.QcOqcController.add()','POST',1,'admin',NULL,'/mes/qc/oqc','127.0.0.1','内网IP','{\"clientName\":\"张三\",\"inspectDate\":1763913600000,\"itemCode\":\"1001\",\"templateId\":200,\"quantityOut\":3,\"itemName\":\"测试物料\",\"quantityUnqualified\":0,\"outDate\":1762617600000,\"clientId\":200,\"unitOfMeasure\":\"PCS\",\"specification\":\"200\",\"inspector\":\"admin\",\"params\":{},\"oqcId\":201,\"itemId\":200,\"oqcCode\":\"OQC20251129001\",\"createTime\":1764400524601,\"quantityCheck\":1,\"clientCode\":\"C00200\",\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200,\"data\":201}',0,NULL,'2025-11-29 15:15:24'),(510,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/WAREHOUSE_CODE','127.0.0.1','内网IP','{ruleCode=WAREHOUSE_CODE}','\"WH162\"',0,NULL,'2025-11-29 15:15:57'),(511,'仓库设置',1,'com.ktg.mes.wm.controller.WmWarehouseController.add()','POST',1,'admin',NULL,'/mes/wm/warehouse','127.0.0.1','内网IP','{\"area\":0,\"params\":{},\"warehouseName\":\"123213\",\"warehouseCode\":\"WH162\",\"createBy\":\"admin\",\"createTime\":1764400560095}',NULL,1,'Invalid bound statement (not found): com.ktg.mes.wm.mapper.WmWarehouseMapper.insertWmWarehouse','2025-11-29 15:16:00'),(512,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/WAREHOUSE_CODE','127.0.0.1','内网IP','{ruleCode=WAREHOUSE_CODE}','\"WH163\"',0,NULL,'2025-11-29 15:25:39'),(513,'仓库设置',1,'com.ktg.mes.wm.controller.WmWarehouseController.add()','POST',1,'admin',NULL,'/mes/wm/warehouse','127.0.0.1','内网IP','{\"area\":0,\"params\":{},\"warehouseName\":\"213123\",\"warehouseCode\":\"WH163\",\"createBy\":\"admin\",\"createTime\":1764401142319,\"warehouseId\":205}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 15:25:42'),(514,'仓库设置',2,'com.ktg.mes.wm.controller.WmWarehouseController.edit()','PUT',1,'admin',NULL,'/mes/wm/warehouse','127.0.0.1','内网IP','{\"area\":0,\"charge\":\"mjj\",\"remark\":\"\",\"params\":{},\"warehouseName\":\"213123\",\"attr4\":0,\"warehouseCode\":\"WH163\",\"attr3\":0,\"createBy\":\"admin\",\"children\":[{\"area\":0,\"params\":{},\"children\":[{\"area\":0,\"params\":{}}],\"warehouseId\":205}],\"createTime\":1764401189082,\"updateBy\":\"admin\",\"warehouseId\":205}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLIntegrityConstraintViolationException: Duplicate entry \'WH163\' for key \'wm_warehouse.warehouse_code\'\r\n### The error may exist in file [D:\\programs\\MES\\backend\\ktg-mes-master\\ktg-mes\\target\\classes\\mapper\\wm\\WmWarehouseMapper.xml]\r\n### The error may involve com.ktg.mes.wm.mapper.WmWarehouseMapper.insertWmWarehouse-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into wm_warehouse          ( warehouse_code,             warehouse_name,                          area,             charge,             remark,                                       attr3,             attr4,             create_by,             create_time )           values ( ?,             ?,                          ?,             ?,             ?,                                       ?,             ?,             ?,             ? )\r\n### Cause: java.sql.SQLIntegrityConstraintViolationException: Duplicate entry \'WH163\' for key \'wm_warehouse.warehouse_code\'\n; Duplicate entry \'WH163\' for key \'wm_warehouse.warehouse_code\'; nested exception is java.sql.SQLIntegrityConstraintViolationException: Duplicate entry \'WH163\' for key \'wm_warehouse.warehouse_code\'','2025-11-29 15:26:29'),(515,'仓库设置',2,'com.ktg.mes.wm.controller.WmWarehouseController.edit()','PUT',1,'admin',NULL,'/mes/wm/warehouse','127.0.0.1','内网IP','{\"area\":0,\"charge\":\"mjj\",\"remark\":\"\",\"params\":{},\"warehouseName\":\"213123\",\"attr4\":0,\"warehouseCode\":\"WH163\",\"attr3\":0,\"createBy\":\"admin\",\"children\":[{\"area\":0,\"params\":{},\"children\":[{\"area\":0,\"params\":{}}],\"warehouseId\":205}],\"createTime\":1764401194200,\"updateBy\":\"admin\",\"warehouseId\":205}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLIntegrityConstraintViolationException: Duplicate entry \'WH163\' for key \'wm_warehouse.warehouse_code\'\r\n### The error may exist in file [D:\\programs\\MES\\backend\\ktg-mes-master\\ktg-mes\\target\\classes\\mapper\\wm\\WmWarehouseMapper.xml]\r\n### The error may involve com.ktg.mes.wm.mapper.WmWarehouseMapper.insertWmWarehouse-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into wm_warehouse          ( warehouse_code,             warehouse_name,                          area,             charge,             remark,                                       attr3,             attr4,             create_by,             create_time )           values ( ?,             ?,                          ?,             ?,             ?,                                       ?,             ?,             ?,             ? )\r\n### Cause: java.sql.SQLIntegrityConstraintViolationException: Duplicate entry \'WH163\' for key \'wm_warehouse.warehouse_code\'\n; Duplicate entry \'WH163\' for key \'wm_warehouse.warehouse_code\'; nested exception is java.sql.SQLIntegrityConstraintViolationException: Duplicate entry \'WH163\' for key \'wm_warehouse.warehouse_code\'','2025-11-29 15:26:34'),(516,'仓库设置',3,'com.ktg.mes.wm.controller.WmWarehouseController.remove()','DELETE',1,'admin',NULL,'/mes/wm/warehouse/205','127.0.0.1','内网IP','{warehouseIds=205}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 15:26:57'),(517,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/ITEM_RECPT_CODE','127.0.0.1','内网IP','{ruleCode=ITEM_RECPT_CODE}',NULL,1,'未获取到指定类型:[ITEM_RECPT_CODE]的业务编码生成规则','2025-11-29 15:27:36'),(518,'物料入库单',1,'com.ktg.mes.wm.controller.WmItemRecptController.add()','POST',1,'admin',NULL,'/mes/wm/itemrecpt','127.0.0.1','内网IP','{\"recptName\":\"13123\",\"recptId\":203,\"recptDate\":1764345600000,\"recptCode\":\"13213\",\"params\":{},\"createBy\":\"admin\",\"createTime\":1764401261880,\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 15:27:41'),(519,'产品入库单',1,'com.ktg.mes.wm.controller.WmProductRecptController.add()','POST',1,'admin',NULL,'/mes/wm/productrecpt','127.0.0.1','内网IP','{\"recptName\":\"123123\",\"recptDate\":1764345600000,\"recptCode\":\"123132\",\"params\":{},\"createBy\":\"admin\",\"createTime\":1764401303892,\"status\":\"PREPARE\"}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'item_id\' doesn\'t have a default value\r\n### The error may exist in file [D:\\programs\\MES\\backend\\ktg-mes-master\\ktg-mes\\target\\classes\\mapper\\wm\\WmProductRecptMapper.xml]\r\n### The error may involve com.ktg.mes.wm.mapper.WmProductRecptMapper.insertWmProductRecpt-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into wm_product_recpt          ( recpt_code,             recpt_name,                                                                                                                                                                                                                                          recpt_date,             status,                                                                              create_by,             create_time )           values ( ?,             ?,                                                                                                                                                                                                                                          ?,             ?,                                                                              ?,             ? )\r\n### Cause: java.sql.SQLException: Field \'item_id\' doesn\'t have a default value\n; Field \'item_id\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'item_id\' doesn\'t have a default value','2025-11-29 15:28:23'),(520,'物料入库单',2,'com.ktg.mes.wm.controller.WmItemRecptController.edit()','PUT',1,'admin',NULL,'/mes/wm/itemrecpt','127.0.0.1','内网IP','{\"recptName\":\"13123\",\"recptId\":203,\"remark\":\"\",\"updateBy\":\"admin\",\"poCode\":\"123123\",\"recptDate\":1764345600000,\"recptCode\":\"13213\",\"updateTime\":1764401334713,\"params\":{},\"attr4\":0,\"attr3\":0,\"createBy\":\"admin\",\"createTime\":1764401262000,\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 15:28:54'),(521,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/RT_ISSUE_CODE','127.0.0.1','内网IP','{ruleCode=RT_ISSUE_CODE}',NULL,1,'未获取到指定类型:[RT_ISSUE_CODE]的业务编码生成规则','2025-11-29 15:29:12'),(522,'生产退料单',1,'com.ktg.mes.wm.controller.WmRtIssueController.add()','POST',1,'admin',NULL,'/mes/wm/rtissue','127.0.0.1','内网IP','{\"rtCode\":\"123123\",\"rtId\":202,\"rtDate\":1764345600000,\"params\":{},\"createBy\":\"admin\",\"createTime\":1764401357451,\"rtName\":\"123123\",\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 15:29:17'),(523,'产品入库单',1,'com.ktg.mes.wm.controller.WmProductRecptController.add()','POST',1,'admin',NULL,'/mes/wm/productrecpt','127.0.0.1','内网IP','{\"recptName\":\"123123\",\"recptDate\":1764345600000,\"recptCode\":\"123123132\",\"params\":{},\"createBy\":\"admin\",\"createTime\":1764401363993,\"status\":\"PREPARE\"}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'item_id\' doesn\'t have a default value\r\n### The error may exist in file [D:\\programs\\MES\\backend\\ktg-mes-master\\ktg-mes\\target\\classes\\mapper\\wm\\WmProductRecptMapper.xml]\r\n### The error may involve com.ktg.mes.wm.mapper.WmProductRecptMapper.insertWmProductRecpt-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into wm_product_recpt          ( recpt_code,             recpt_name,                                                                                                                                                                                                                                          recpt_date,             status,                                                                              create_by,             create_time )           values ( ?,             ?,                                                                                                                                                                                                                                          ?,             ?,                                                                              ?,             ? )\r\n### Cause: java.sql.SQLException: Field \'item_id\' doesn\'t have a default value\n; Field \'item_id\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'item_id\' doesn\'t have a default value','2025-11-29 15:29:24'),(524,'产品入库单',1,'com.ktg.mes.wm.controller.WmProductRecptController.add()','POST',1,'admin',NULL,'/mes/wm/productrecpt','127.0.0.1','内网IP','{\"recptName\":\"123123\",\"recptDate\":1764345600000,\"recptCode\":\"12313\",\"params\":{},\"createBy\":\"admin\",\"createTime\":1764401394887,\"status\":\"PREPARE\"}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'item_id\' doesn\'t have a default value\r\n### The error may exist in file [D:\\programs\\MES\\backend\\ktg-mes-master\\ktg-mes\\target\\classes\\mapper\\wm\\WmProductRecptMapper.xml]\r\n### The error may involve com.ktg.mes.wm.mapper.WmProductRecptMapper.insertWmProductRecpt-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into wm_product_recpt          ( recpt_code,             recpt_name,                                                                                                                                                                                                                                          recpt_date,             status,                                                                              create_by,             create_time )           values ( ?,             ?,                                                                                                                                                                                                                                          ?,             ?,                                                                              ?,             ? )\r\n### Cause: java.sql.SQLException: Field \'item_id\' doesn\'t have a default value\n; Field \'item_id\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'item_id\' doesn\'t have a default value','2025-11-29 15:29:54'),(525,'产品入库单',1,'com.ktg.mes.wm.controller.WmProductRecptController.add()','POST',1,'admin',NULL,'/mes/wm/productrecpt','127.0.0.1','内网IP','{\"recptName\":\"123123\",\"recptDate\":1764345600000,\"recptCode\":\"12313\",\"params\":{},\"createBy\":\"admin\",\"createTime\":1764401503790,\"status\":\"PREPARE\"}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'item_id\' doesn\'t have a default value\r\n### The error may exist in file [D:\\programs\\MES\\backend\\ktg-mes-master\\ktg-mes\\target\\classes\\mapper\\wm\\WmProductRecptMapper.xml]\r\n### The error may involve com.ktg.mes.wm.mapper.WmProductRecptMapper.insertWmProductRecpt-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into wm_product_recpt          ( recpt_code,             recpt_name,                                                                                                                                                                                                                                          recpt_date,             status,                                                                              create_by,             create_time )           values ( ?,             ?,                                                                                                                                                                                                                                          ?,             ?,                                                                              ?,             ? )\r\n### Cause: java.sql.SQLException: Field \'item_id\' doesn\'t have a default value\n; Field \'item_id\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'item_id\' doesn\'t have a default value','2025-11-29 15:31:43'),(526,'产品入库单',2,'com.ktg.mes.wm.controller.WmProductRecptController.edit()','PUT',1,'admin',NULL,'/mes/wm/productrecpt','127.0.0.1','内网IP','{\"recptName\":\"测试2\",\"itemCode\":\"1001\",\"recptId\":200,\"remark\":\"测试\",\"itemName\":\"测试物料\",\"workorderId\":200,\"updateBy\":\"admin\",\"workorderName\":\"生产PVC\",\"recptDate\":1731600000000,\"recptCode\":\"PR20241115001\",\"unitOfMeasure\":\"千克\",\"updateTime\":1764401509186,\"params\":{},\"attr4\":0,\"attr3\":0,\"itemId\":200,\"createBy\":\"admin\",\"workorderCode\":\"MO202411070001\",\"createTime\":1731652907000,\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 15:31:49'),(527,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/PRODUCT_SALSE_CODE','127.0.0.1','内网IP','{ruleCode=PRODUCT_SALSE_CODE}',NULL,1,'未获取到指定类型:[PRODUCT_SALSE_CODE]的业务编码生成规则','2025-11-29 15:31:55'),(528,'销售出库单',1,'com.ktg.mes.wm.controller.WmProductSalseController.add()','POST',1,'admin',NULL,'/mes/wm/productsalse','127.0.0.1','内网IP','{\"salseCode\":\"12313212\",\"salseDate\":1764345600000,\"params\":{},\"salseId\":202,\"createBy\":\"admin\",\"createTime\":1764401518681,\"salseName\":\"123123\",\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 15:31:58'),(529,'设备点检保养项目',1,'com.ktg.mes.dv.controller.DvSubjectController.add()','POST',1,'admin',NULL,'/mes/dv/dvsubject','127.0.0.1','内网IP','{\"params\":{},\"subjectType\":\"CHECK\",\"subjectId\":202,\"subjectContent\":\"132\",\"createTime\":1764401556986,\"enableFlag\":\"Y\",\"subjectCode\":\"qwe\",\"subjectName\":\"qeq123\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 15:32:37'),(530,'设备点检保养项目',2,'com.ktg.mes.dv.controller.DvSubjectController.edit()','PUT',1,'admin',NULL,'/mes/dv/dvsubject','127.0.0.1','内网IP','{\"remark\":\"\",\"updateTime\":1764401567033,\"params\":{},\"subjectType\":\"CHECK\",\"attr4\":0,\"subjectId\":202,\"attr3\":0,\"createBy\":\"\",\"subjectContent\":\"132123213\",\"createTime\":1764401557000,\"updateBy\":\"\",\"enableFlag\":\"Y\",\"subjectCode\":\"qwe\",\"subjectName\":\"qeq123\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 15:32:47'),(531,'设备点检保养项目',2,'com.ktg.mes.dv.controller.DvSubjectController.edit()','PUT',1,'admin',NULL,'/mes/dv/dvsubject','127.0.0.1','内网IP','{\"remark\":\"\",\"updateTime\":1764401765450,\"params\":{},\"subjectType\":\"CHECK\",\"attr4\":0,\"subjectId\":202,\"attr3\":0,\"createBy\":\"\",\"subjectContent\":\"132123213\",\"createTime\":1764401557000,\"updateBy\":\"\",\"enableFlag\":\"Y\",\"subjectCode\":\"qwe\",\"subjectName\":\"qeq123\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 15:36:05'),(532,'产品入库单',1,'com.ktg.mes.wm.controller.WmProductRecptController.add()','POST',1,'admin',NULL,'/mes/wm/productrecpt','127.0.0.1','内网IP','{\"recptName\":\"123\",\"recptDate\":1764345600000,\"recptCode\":\"213\",\"params\":{},\"createBy\":\"admin\",\"createTime\":1764401890453,\"status\":\"PREPARE\"}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'item_id\' doesn\'t have a default value\r\n### The error may exist in file [D:\\programs\\MES\\backend\\ktg-mes-master\\ktg-mes\\target\\classes\\mapper\\wm\\WmProductRecptMapper.xml]\r\n### The error may involve com.ktg.mes.wm.mapper.WmProductRecptMapper.insertWmProductRecpt-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into wm_product_recpt          ( recpt_code,             recpt_name,                                                                                                                                                                                                                                          recpt_date,             status,                                                                              create_by,             create_time )           values ( ?,             ?,                                                                                                                                                                                                                                          ?,             ?,                                                                              ?,             ? )\r\n### Cause: java.sql.SQLException: Field \'item_id\' doesn\'t have a default value\n; Field \'item_id\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'item_id\' doesn\'t have a default value','2025-11-29 15:38:10'),(533,'条码清单',1,'com.ktg.mes.wm.controller.WmBarcodeController.add()','POST',1,'admin',NULL,'/mes/wm/barcode','127.0.0.1','内网IP','{\"barcodeFormart\":\"QR_CODE\",\"barcodeType\":\"BOX_SMALL\",\"params\":{},\"enableFlag\":\"Y\"}',NULL,1,'生成条码发生错误：条码内容不能为空！','2025-11-29 15:38:26'),(534,'条码清单',1,'com.ktg.mes.wm.controller.WmBarcodeController.add()','POST',1,'admin',NULL,'/mes/wm/barcode','127.0.0.1','内网IP','{\"barcodeFormart\":\"QR_CODE\",\"barcodeType\":\"BOX_SMALL\",\"barcodeContent\":\"qweqwe\",\"params\":{},\"createTime\":1764401909698,\"enableFlag\":\"Y\"}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'bussiness_id\' doesn\'t have a default value\r\n### The error may exist in file [D:\\programs\\MES\\backend\\ktg-mes-master\\ktg-mes\\target\\classes\\mapper\\wm\\WmBarcodeMapper.xml]\r\n### The error may involve com.ktg.mes.wm.mapper.WmBarcodeMapper.insertWmBarcode-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into wm_barcode          ( barcode_formart,             barcode_type,             barcode_content,                                                                 enable_flag,                                                                                           create_time )           values ( ?,             ?,             ?,                                                                 ?,                                                                                           ? )\r\n### Cause: java.sql.SQLException: Field \'bussiness_id\' doesn\'t have a default value\n; Field \'bussiness_id\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'bussiness_id\' doesn\'t have a default value','2025-11-29 15:38:29'),(535,'条码清单',1,'com.ktg.mes.wm.controller.WmBarcodeController.add()','POST',1,'admin',NULL,'/mes/wm/barcode','127.0.0.1','内网IP','{\"barcodeFormart\":\"EAN_CODE\",\"barcodeType\":\"BOX_SMALL\",\"barcodeContent\":\"321213\",\"params\":{},\"enableFlag\":\"Y\"}',NULL,1,'生成条码发生错误：Message must be 11 or 12 characters long. Message: 321213','2025-11-29 15:39:04'),(536,'条码清单',1,'com.ktg.mes.wm.controller.WmBarcodeController.add()','POST',1,'admin',NULL,'/mes/wm/barcode','127.0.0.1','内网IP','{\"barcodeFormart\":\"QR_CODE\",\"barcodeType\":\"BOX_SMALL\",\"barcodeContent\":\"1234132\",\"params\":{},\"createTime\":1764401954869,\"enableFlag\":\"Y\"}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'bussiness_id\' doesn\'t have a default value\r\n### The error may exist in file [D:\\programs\\MES\\backend\\ktg-mes-master\\ktg-mes\\target\\classes\\mapper\\wm\\WmBarcodeMapper.xml]\r\n### The error may involve com.ktg.mes.wm.mapper.WmBarcodeMapper.insertWmBarcode-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into wm_barcode          ( barcode_formart,             barcode_type,             barcode_content,                                                                 enable_flag,                                                                                           create_time )           values ( ?,             ?,             ?,                                                                 ?,                                                                                           ? )\r\n### Cause: java.sql.SQLException: Field \'bussiness_id\' doesn\'t have a default value\n; Field \'bussiness_id\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'bussiness_id\' doesn\'t have a default value','2025-11-29 15:39:14'),(537,'条码清单',2,'com.ktg.mes.wm.controller.WmBarcodeController.edit()','PUT',1,'admin',NULL,'/mes/wm/barcode','127.0.0.1','内网IP','{\"bussinessId\":201,\"barcodeFormart\":\"QR_CODE\",\"barcodeType\":\"PACKAGE\",\"barcodeContent\":\"PACKAGE-PACK202511290001\",\"remark\":\"\",\"updateTime\":1764401963031,\"params\":{},\"attr4\":0,\"attr3\":0,\"createBy\":\"admin\",\"createTime\":1764399866000,\"updateBy\":\"\",\"bussinessCode\":\"PACK202511290001\",\"enableFlag\":\"Y\",\"barcodeId\":204}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 15:39:23'),(538,'条码清单',1,'com.ktg.mes.wm.controller.WmBarcodeController.add()','POST',1,'admin',NULL,'/mes/wm/barcode','127.0.0.1','内网IP','{\"barcodeFormart\":\"QR_CODE\",\"barcodeType\":\"BOX_SMALL\",\"barcodeContent\":\"PACKAGE-PACK202511290001\",\"params\":{},\"createTime\":1764401972248,\"enableFlag\":\"Y\"}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'bussiness_id\' doesn\'t have a default value\r\n### The error may exist in file [D:\\programs\\MES\\backend\\ktg-mes-master\\ktg-mes\\target\\classes\\mapper\\wm\\WmBarcodeMapper.xml]\r\n### The error may involve com.ktg.mes.wm.mapper.WmBarcodeMapper.insertWmBarcode-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into wm_barcode          ( barcode_formart,             barcode_type,             barcode_content,                                                                 enable_flag,                                                                                           create_time )           values ( ?,             ?,             ?,                                                                 ?,                                                                                           ? )\r\n### Cause: java.sql.SQLException: Field \'bussiness_id\' doesn\'t have a default value\n; Field \'bussiness_id\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'bussiness_id\' doesn\'t have a default value','2025-11-29 15:39:32'),(539,'条码清单',2,'com.ktg.mes.wm.controller.WmBarcodeController.edit()','PUT',1,'admin',NULL,'/mes/wm/barcode','127.0.0.1','内网IP','{\"bussinessId\":200,\"barcodeFormart\":\"UPC_CODE\",\"barcodeType\":\"BOX_SMALL\",\"barcodeContent\":\"12345678901\",\"bussinessName\":\"测试物料|null|比亚迪|101\",\"remark\":\"\",\"updateTime\":1764402006532,\"params\":{},\"attr4\":0,\"attr3\":0,\"createBy\":\"\",\"createTime\":1731055457000,\"updateBy\":\"\",\"bussinessCode\":\"1001\",\"enableFlag\":\"Y\",\"barcodeId\":201}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 15:40:06'),(540,'条码清单',1,'com.ktg.mes.wm.controller.WmBarcodeController.add()','POST',1,'admin',NULL,'/mes/wm/barcode','127.0.0.1','内网IP','{\"barcodeFormart\":\"UPC_CODE\",\"barcodeType\":\"BOX_SMALL\",\"barcodeContent\":\"12345678901123\",\"params\":{},\"enableFlag\":\"Y\"}',NULL,1,'生成条码发生错误：Message must be 11 or 12 characters long. Message: 12345678901123','2025-11-29 15:40:13'),(541,'条码清单',1,'com.ktg.mes.wm.controller.WmBarcodeController.add()','POST',1,'admin',NULL,'/mes/wm/barcode','127.0.0.1','内网IP','{\"barcodeFormart\":\"UPC_CODE\",\"barcodeType\":\"BOX_SMALL\",\"barcodeContent\":\"12345678901\",\"params\":{},\"createTime\":1764402017905,\"enableFlag\":\"Y\"}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'bussiness_id\' doesn\'t have a default value\r\n### The error may exist in file [D:\\programs\\MES\\backend\\ktg-mes-master\\ktg-mes\\target\\classes\\mapper\\wm\\WmBarcodeMapper.xml]\r\n### The error may involve com.ktg.mes.wm.mapper.WmBarcodeMapper.insertWmBarcode-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into wm_barcode          ( barcode_formart,             barcode_type,             barcode_content,                                                                 enable_flag,                                                                                           create_time )           values ( ?,             ?,             ?,                                                                 ?,                                                                                           ? )\r\n### Cause: java.sql.SQLException: Field \'bussiness_id\' doesn\'t have a default value\n; Field \'bussiness_id\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'bussiness_id\' doesn\'t have a default value','2025-11-29 15:40:17'),(542,'条码清单',1,'com.ktg.mes.wm.controller.WmBarcodeController.add()','POST',1,'admin',NULL,'/mes/wm/barcode','127.0.0.1','内网IP','{\"barcodeFormart\":\"UPC_CODE\",\"barcodeType\":\"BOX_SMALL\",\"barcodeContent\":\"12345678901123\",\"params\":{},\"enableFlag\":\"Y\"}',NULL,1,'生成条码发生错误：Message must be 11 or 12 characters long. Message: 12345678901123','2025-11-29 15:40:25'),(543,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/WAREHOUSE_CODE','127.0.0.1','内网IP','{ruleCode=WAREHOUSE_CODE}','\"WH164\"',0,NULL,'2025-11-29 15:45:31'),(544,'仓库设置',1,'com.ktg.mes.wm.controller.WmWarehouseController.add()','POST',1,'admin',NULL,'/mes/wm/warehouse','127.0.0.1','内网IP','{\"area\":0,\"charge\":\"123123\",\"params\":{},\"warehouseName\":\"123123\",\"warehouseCode\":\"WH164\",\"createBy\":\"admin\",\"createTime\":1764402334444,\"warehouseId\":208}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 15:45:34'),(545,'仓库设置',2,'com.ktg.mes.wm.controller.WmWarehouseController.edit()','PUT',1,'admin',NULL,'/mes/wm/warehouse','127.0.0.1','内网IP','{\"area\":0,\"charge\":\"123123123132\",\"remark\":\"\",\"updateTime\":1764402338301,\"params\":{},\"warehouseName\":\"123123\",\"attr4\":0,\"warehouseCode\":\"WH164\",\"attr3\":0,\"createBy\":\"admin\",\"children\":[{\"area\":0,\"params\":{},\"children\":[{\"area\":0,\"params\":{}}],\"warehouseId\":208}],\"createTime\":1764402334000,\"updateBy\":\"admin\",\"warehouseId\":208}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 15:45:38'),(546,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/PRODUCT_RECPT_CODE','127.0.0.1','内网IP','{ruleCode=PRODUCT_RECPT_CODE}',NULL,1,'未获取到指定类型:[PRODUCT_RECPT_CODE]的业务编码生成规则','2025-11-29 15:46:17'),(547,'产品入库单',1,'com.ktg.mes.wm.controller.WmProductRecptController.add()','POST',1,'admin',NULL,'/mes/wm/productrecpt','127.0.0.1','内网IP','{\"recptName\":\"123123\",\"recptDate\":1764345600000,\"recptCode\":\"12313\",\"params\":{},\"createBy\":\"admin\",\"workorderCode\":\"12313\",\"createTime\":1764402382030,\"status\":\"PREPARE\"}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'item_id\' doesn\'t have a default value\r\n### The error may exist in file [D:\\programs\\MES\\backend\\ktg-mes-master\\ktg-mes\\target\\classes\\mapper\\wm\\WmProductRecptMapper.xml]\r\n### The error may involve com.ktg.mes.wm.mapper.WmProductRecptMapper.insertWmProductRecpt-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into wm_product_recpt          ( recpt_code,             recpt_name,                          workorder_code,                                                                                                                                                                                                                recpt_date,             status,                                                                              create_by,             create_time )           values ( ?,             ?,                          ?,                                                                                                                                                                                                                ?,             ?,                                                                              ?,             ? )\r\n### Cause: java.sql.SQLException: Field \'item_id\' doesn\'t have a default value\n; Field \'item_id\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'item_id\' doesn\'t have a default value','2025-11-29 15:46:22'),(548,'产品入库单',1,'com.ktg.mes.wm.controller.WmProductRecptController.add()','POST',1,'admin',NULL,'/mes/wm/productrecpt','127.0.0.1','内网IP','{\"recptName\":\"123123\",\"recptDate\":1764345600000,\"recptCode\":\"12313\",\"params\":{},\"createBy\":\"admin\",\"workorderCode\":\"12313\",\"createTime\":1764402386440,\"status\":\"PREPARE\"}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'item_id\' doesn\'t have a default value\r\n### The error may exist in file [D:\\programs\\MES\\backend\\ktg-mes-master\\ktg-mes\\target\\classes\\mapper\\wm\\WmProductRecptMapper.xml]\r\n### The error may involve com.ktg.mes.wm.mapper.WmProductRecptMapper.insertWmProductRecpt-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into wm_product_recpt          ( recpt_code,             recpt_name,                          workorder_code,                                                                                                                                                                                                                recpt_date,             status,                                                                              create_by,             create_time )           values ( ?,             ?,                          ?,                                                                                                                                                                                                                ?,             ?,                                                                              ?,             ? )\r\n### Cause: java.sql.SQLException: Field \'item_id\' doesn\'t have a default value\n; Field \'item_id\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'item_id\' doesn\'t have a default value','2025-11-29 15:46:26'),(549,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/PRODUCT_RECPT_CODE','127.0.0.1','内网IP','{ruleCode=PRODUCT_RECPT_CODE}',NULL,1,'未获取到指定类型:[PRODUCT_RECPT_CODE]的业务编码生成规则','2025-11-29 15:54:41'),(550,'产品入库单',1,'com.ktg.mes.wm.controller.WmProductRecptController.add()','POST',1,'admin',NULL,'/mes/wm/productrecpt','127.0.0.1','内网IP','{\"recptName\":\"123132\",\"remark\":\"123\",\"recptDate\":1764345600000,\"recptCode\":\"231321\",\"params\":{},\"createBy\":\"admin\",\"createTime\":1764402886274,\"status\":\"PREPARE\"}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'item_id\' doesn\'t have a default value\r\n### The error may exist in file [D:\\programs\\MES\\backend\\ktg-mes-master\\ktg-mes\\target\\classes\\mapper\\wm\\WmProductRecptMapper.xml]\r\n### The error may involve com.ktg.mes.wm.mapper.WmProductRecptMapper.insertWmProductRecpt-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into wm_product_recpt          ( recpt_code,             recpt_name,                                                                                                                                                                                                                                          recpt_date,             status,             remark,                                                                 create_by,             create_time )           values ( ?,             ?,                                                                                                                                                                                                                                          ?,             ?,             ?,                                                                 ?,             ? )\r\n### Cause: java.sql.SQLException: Field \'item_id\' doesn\'t have a default value\n; Field \'item_id\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'item_id\' doesn\'t have a default value','2025-11-29 15:54:46'),(551,'产品入库单',1,'com.ktg.mes.wm.controller.WmProductRecptController.add()','POST',1,'admin',NULL,'/mes/wm/productrecpt','127.0.0.1','内网IP','{\"recptName\":\"123132\",\"recptId\":201,\"remark\":\"123\",\"recptDate\":1764345600000,\"recptCode\":\"231321\",\"params\":{},\"createBy\":\"admin\",\"createTime\":1764403349976,\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 16:02:30'),(552,'条码清单',1,'com.ktg.mes.wm.controller.WmBarcodeController.add()','POST',1,'admin',NULL,'/mes/wm/barcode','127.0.0.1','内网IP','{\"barcodeFormart\":\"QR_CODE\",\"barcodeType\":\"BOX_SMALL\",\"barcodeContent\":\"123\",\"params\":{},\"createTime\":1764403469161,\"enableFlag\":\"Y\"}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'bussiness_id\' doesn\'t have a default value\r\n### The error may exist in file [D:\\programs\\MES\\backend\\ktg-mes-master\\ktg-mes\\target\\classes\\mapper\\wm\\WmBarcodeMapper.xml]\r\n### The error may involve com.ktg.mes.wm.mapper.WmBarcodeMapper.insertWmBarcode-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into wm_barcode          ( barcode_formart,             barcode_type,             barcode_content,                                                                 enable_flag,                                                                                           create_time )           values ( ?,             ?,             ?,                                                                 ?,                                                                                           ? )\r\n### Cause: java.sql.SQLException: Field \'bussiness_id\' doesn\'t have a default value\n; Field \'bussiness_id\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'bussiness_id\' doesn\'t have a default value','2025-11-29 16:04:29'),(553,'条码清单',1,'com.ktg.mes.wm.controller.WmBarcodeController.add()','POST',1,'admin',NULL,'/mes/wm/barcode','127.0.0.1','内网IP','{\"barcodeFormart\":\"QR_CODE\",\"barcodeType\":\"BOX_SMALL\",\"barcodeContent\":\"123\",\"params\":{},\"createTime\":1764403502119,\"enableFlag\":\"Y\"}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'bussiness_id\' doesn\'t have a default value\r\n### The error may exist in file [D:\\programs\\MES\\backend\\ktg-mes-master\\ktg-mes\\target\\classes\\mapper\\wm\\WmBarcodeMapper.xml]\r\n### The error may involve com.ktg.mes.wm.mapper.WmBarcodeMapper.insertWmBarcode-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into wm_barcode          ( barcode_formart,             barcode_type,             barcode_content,                                                                 enable_flag,                                                                                           create_time )           values ( ?,             ?,             ?,                                                                 ?,                                                                                           ? )\r\n### Cause: java.sql.SQLException: Field \'bussiness_id\' doesn\'t have a default value\n; Field \'bussiness_id\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'bussiness_id\' doesn\'t have a default value','2025-11-29 16:05:02'),(554,'条码清单',1,'com.ktg.mes.wm.controller.WmBarcodeController.add()','POST',1,'admin',NULL,'/mes/wm/barcode','127.0.0.1','内网IP','{\"barcodeFormart\":\"QR_CODE\",\"barcodeType\":\"BOX_SMALL\",\"barcodeContent\":\"123\",\"params\":{},\"createTime\":1764404449340,\"enableFlag\":\"Y\",\"barcodeId\":205}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 16:20:49'),(555,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/PRODUCT_RECPT_CODE','127.0.0.1','内网IP','{ruleCode=PRODUCT_RECPT_CODE}',NULL,1,'未获取到指定类型:[PRODUCT_RECPT_CODE]的业务编码生成规则','2025-11-29 16:22:01'),(556,'产品入库单',1,'com.ktg.mes.wm.controller.WmProductRecptController.add()','POST',1,'admin',NULL,'/mes/wm/productrecpt','127.0.0.1','内网IP','{\"recptName\":\"123123\",\"recptId\":202,\"remark\":\"123\",\"recptDate\":1764345600000,\"recptCode\":\"123123\",\"params\":{},\"createBy\":\"admin\",\"workorderCode\":\"123\",\"createTime\":1764404526019,\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 16:22:06'),(557,'产品入库单',2,'com.ktg.mes.wm.controller.WmProductRecptController.edit()','PUT',1,'admin',NULL,'/mes/wm/productrecpt','127.0.0.1','内网IP','{\"recptName\":\"123123\",\"recptId\":202,\"remark\":\"123123123\",\"updateBy\":\"admin\",\"recptDate\":1764345600000,\"recptCode\":\"123123\",\"updateTime\":1764404530573,\"params\":{},\"attr4\":0,\"attr3\":0,\"itemId\":0,\"createBy\":\"admin\",\"workorderCode\":\"123\",\"createTime\":1764404526000,\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 16:22:10'),(558,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/ITEM_RECPT_CODE','127.0.0.1','内网IP','{ruleCode=ITEM_RECPT_CODE}',NULL,1,'未获取到指定类型:[ITEM_RECPT_CODE]的业务编码生成规则','2025-11-29 16:26:35'),(559,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/RT_VENDOR_CODE','127.0.0.1','内网IP','{ruleCode=RT_VENDOR_CODE}',NULL,1,'未获取到指定类型:[RT_VENDOR_CODE]的业务编码生成规则','2025-11-29 16:26:50'),(560,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/RT_ISSUE_CODE','127.0.0.1','内网IP','{ruleCode=RT_ISSUE_CODE}',NULL,1,'未获取到指定类型:[RT_ISSUE_CODE]的业务编码生成规则','2025-11-29 16:27:08'),(561,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/PRODUCT_RECPT_CODE','127.0.0.1','内网IP','{ruleCode=PRODUCT_RECPT_CODE}',NULL,1,'未获取到指定类型:[PRODUCT_RECPT_CODE]的业务编码生成规则','2025-11-29 16:27:21'),(562,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/PRODUCT_SALSE_CODE','127.0.0.1','内网IP','{ruleCode=PRODUCT_SALSE_CODE}',NULL,1,'未获取到指定类型:[PRODUCT_SALSE_CODE]的业务编码生成规则','2025-11-29 16:27:34'),(563,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/RT_SALSE_CODE','127.0.0.1','内网IP','{ruleCode=RT_SALSE_CODE}',NULL,1,'未获取到指定类型:[RT_SALSE_CODE]的业务编码生成规则','2025-11-29 16:27:49'),(564,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/PACKAGE_CODE','127.0.0.1','内网IP','{ruleCode=PACKAGE_CODE}','\"PACK202511290002\"',0,NULL,'2025-11-29 16:28:07'),(565,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/QC_IQC_CODE','127.0.0.1','内网IP','{ruleCode=QC_IQC_CODE}','\"IQC20251129002\"',0,NULL,'2025-11-29 16:29:36'),(566,'来料检验单',1,'com.ktg.mes.qc.controller.QcIqcController.add()','POST',1,'admin',NULL,'/mes/qc/iqc','127.0.0.1','内网IP','{\"inspectDate\":1764259200000,\"itemCode\":\"IF2024110635\",\"vendorId\":200,\"quantityRecived\":1,\"vendorCode\":\"V00059\",\"itemName\":\"铁板\",\"reciveDate\":1763308800000,\"vendorNick\":\"BYD\",\"quantityUnqualified\":2,\"iqcCode\":\"IQC20251129002\",\"unitOfMeasure\":\"mm\",\"specification\":\"100\",\"params\":{},\"vendorName\":\"比亚迪\",\"itemId\":201,\"quantityCheck\":123123,\"iqcName\":\"mjj\",\"status\":\"PREPARE\"}','{\"msg\":\"当前产品未配置检测模板！\",\"code\":500}',0,NULL,'2025-11-29 16:30:01'),(567,'来料检验单',1,'com.ktg.mes.qc.controller.QcIqcController.add()','POST',1,'admin',NULL,'/mes/qc/iqc','127.0.0.1','内网IP','{\"inspectDate\":1764259200000,\"itemCode\":\"IF2024110635\",\"vendorId\":200,\"checkResult\":\"ACCEPT\",\"quantityRecived\":1,\"vendorCode\":\"V00059\",\"itemName\":\"铁板\",\"reciveDate\":1763308800000,\"vendorNick\":\"BYD\",\"quantityUnqualified\":2,\"iqcCode\":\"IQC20251129002\",\"unitOfMeasure\":\"mm\",\"specification\":\"100\",\"params\":{},\"vendorName\":\"比亚迪\",\"itemId\":201,\"quantityCheck\":123123,\"iqcName\":\"mjj\",\"status\":\"PREPARE\"}','{\"msg\":\"当前产品未配置检测模板！\",\"code\":500}',0,NULL,'2025-11-29 16:30:11'),(568,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/IPQC_CODE','127.0.0.1','内网IP','{ruleCode=IPQC_CODE}','\"IPQC202511290003\"',0,NULL,'2025-11-29 16:34:20'),(569,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/ITEM_RECPT_CODE','127.0.0.1','内网IP','{ruleCode=ITEM_RECPT_CODE}',NULL,1,'规则：[ITEM_RECPT_CODE]生成的编码为空！','2025-11-29 16:40:56'),(570,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/ITEM_RECPT_CODE','127.0.0.1','内网IP','{ruleCode=ITEM_RECPT_CODE}',NULL,1,'规则：[ITEM_RECPT_CODE]生成的编码为空！','2025-11-29 16:41:08'),(571,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/ITEM_RECPT_CODE','127.0.0.1','内网IP','{ruleCode=ITEM_RECPT_CODE}',NULL,1,'规则：[ITEM_RECPT_CODE]生成的编码为空！','2025-11-29 16:41:59'),(572,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/ITEM_RECPT_CODE','127.0.0.1','内网IP','{ruleCode=ITEM_RECPT_CODE}',NULL,1,'规则：[ITEM_RECPT_CODE]生成的编码为空！','2025-11-29 16:45:44'),(573,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/RT_VENDOR_CODE','127.0.0.1','内网IP','{ruleCode=RT_VENDOR_CODE}',NULL,1,'规则：[RT_VENDOR_CODE]生成的编码为空！','2025-11-29 16:45:51'),(574,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/IPQC_CODE','127.0.0.1','内网IP','{ruleCode=IPQC_CODE}','\"IPQC202511290004\"',0,NULL,'2025-11-29 16:47:40'),(575,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/ITEM_RECPT_CODE','127.0.0.1','内网IP','{ruleCode=ITEM_RECPT_CODE}','\"IR20251129001\"',0,NULL,'2025-11-29 17:01:08'),(576,'物料入库单',1,'com.ktg.mes.wm.controller.WmItemRecptController.add()','POST',1,'admin',NULL,'/mes/wm/itemrecpt','127.0.0.1','内网IP','{\"recptName\":\"qeqeqeq\",\"recptId\":204,\"recptDate\":1764345600000,\"recptCode\":\"IR20251129001\",\"params\":{},\"createBy\":\"admin\",\"createTime\":1764406873200,\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 17:01:13'),(577,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/RT_ISSUE_CODE','127.0.0.1','内网IP','{ruleCode=RT_ISSUE_CODE}','\"RI20251129001\"',0,NULL,'2025-11-29 17:01:18'),(578,'生产退料单',1,'com.ktg.mes.wm.controller.WmRtIssueController.add()','POST',1,'admin',NULL,'/mes/wm/rtissue','127.0.0.1','内网IP','{\"rtCode\":\"RI20251129001\",\"rtId\":203,\"remark\":\"123\",\"rtDate\":1764345600000,\"params\":{},\"createBy\":\"admin\",\"workorderCode\":\"1321\",\"createTime\":1764406883330,\"rtName\":\"123123\",\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 17:01:23'),(579,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/PRODUCT_SALSE_CODE','127.0.0.1','内网IP','{ruleCode=PRODUCT_SALSE_CODE}','\"PS20251129001\"',0,NULL,'2025-11-29 17:01:30'),(580,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/PRODUCT_SALSE_CODE','127.0.0.1','内网IP','{ruleCode=PRODUCT_SALSE_CODE}','\"PS20251129002\"',0,NULL,'2025-11-29 17:01:31'),(581,'销售出库单',1,'com.ktg.mes.wm.controller.WmProductSalseController.add()','POST',1,'admin',NULL,'/mes/wm/productsalse','127.0.0.1','内网IP','{\"clientName\":\"123\",\"salseCode\":\"PS20251129002\",\"salseDate\":1764345600000,\"params\":{},\"salseId\":203,\"createBy\":\"admin\",\"createTime\":1764406894464,\"salseName\":\"123\",\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 17:01:34'),(582,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/ITEM_CODE','127.0.0.1','内网IP','{ruleCode=ITEM_CODE}',NULL,1,'Cannot parse null string','2025-11-29 17:02:42'),(583,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/ITEM_CODE','127.0.0.1','内网IP','{ruleCode=ITEM_CODE}',NULL,1,'Cannot parse null string','2025-11-29 17:02:49'),(584,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/ITEM_CODE','127.0.0.1','内网IP','{ruleCode=ITEM_CODE}','\"IF2025112916161\"',0,NULL,'2025-11-29 17:11:16'),(585,'物料管理',1,'com.ktg.mes.md.controller.MdItemController.add()','POST',1,'admin',NULL,'/mes/md/mditem','127.0.0.1','内网IP','{\"itemCode\":\"IF2025112916161\",\"safeStockFlag\":\"N\",\"itemName\":\"13232\",\"itemTypeId\":207,\"enableFlag\":\"Y\",\"itemOrProduct\":\"PRODUCT\",\"unitName\":\"米\",\"unitOfMeasure\":\"m\",\"itemTypeCode\":\"ITEM_TYPE_0102\",\"params\":{},\"minStock\":0.0,\"itemId\":207,\"createBy\":\"admin\",\"maxStock\":0.0,\"itemTypeName\":\"半成品\"}','{\"msg\":\"操作成功\",\"code\":200,\"data\":207}',0,NULL,'2025-11-29 17:11:29'),(586,'物料管理',2,'com.ktg.mes.md.controller.MdItemController.edit()','PUT',1,'admin',NULL,'/mes/md/mditem','127.0.0.1','内网IP','{\"highValue\":\"N\",\"itemCode\":\"IF2025112916161\",\"remark\":\"\",\"safeStockFlag\":\"N\",\"itemName\":\"test\",\"updateBy\":\"admin\",\"itemTypeId\":207,\"enableFlag\":\"Y\",\"itemOrProduct\":\"PRODUCT\",\"unitName\":\"米\",\"unitOfMeasure\":\"m\",\"itemTypeCode\":\"ITEM_TYPE_0102\",\"params\":{},\"minStock\":0.0,\"itemId\":207,\"createBy\":\"admin\",\"createTime\":1764407489000,\"maxStock\":0.0,\"itemTypeName\":\"半成品\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 17:11:46'),(587,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/CLIENT_CODE','127.0.0.1','内网IP','{ruleCode=CLIENT_CODE}','\"C00202\"',0,NULL,'2025-11-29 17:12:22'),(588,'客户',1,'com.ktg.mes.md.controller.MdClientController.add()','POST',1,'admin',NULL,'/mes/md/client','127.0.0.1','内网IP','{\"clientName\":\"李四\",\"enableFlag\":\"Y\",\"clientId\":202,\"params\":{},\"createTime\":1764407556841,\"clientCode\":\"C00202\"}','{\"msg\":\"操作成功\",\"code\":200,\"data\":202}',0,NULL,'2025-11-29 17:12:36'),(589,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/VENDOR_CODE','127.0.0.1','内网IP','{ruleCode=VENDOR_CODE}','\"V00070\"',0,NULL,'2025-11-29 17:12:43'),(590,'供应商',1,'com.ktg.mes.md.controller.MdVendorController.add()','POST',1,'admin',NULL,'/mes/md/vendor','127.0.0.1','内网IP','{\"vendorId\":202,\"vendorCode\":\"V00070\",\"enableFlag\":\"Y\",\"vendorLevel\":\"B\",\"params\":{},\"vendorName\":\"test\",\"createTime\":1764407569104,\"vendorScore\":0}','{\"msg\":\"操作成功\",\"code\":200,\"data\":202}',0,NULL,'2025-11-29 17:12:49'),(591,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/WORKSHOP_CODE','127.0.0.1','内网IP','{ruleCode=WORKSHOP_CODE}','\"WS085\"',0,NULL,'2025-11-29 17:12:54'),(592,'车间',1,'com.ktg.mes.md.controller.MdWorkshopController.add()','POST',1,'admin',NULL,'/mes/md/workshop','127.0.0.1','内网IP','{\"area\":0,\"workshopName\":\"mjj\",\"params\":{},\"createTime\":1764407607576,\"workshopId\":202,\"workshopCode\":\"WS085\",\"enableFlag\":\"Y\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 17:13:27'),(593,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/WORKSTATION_CODE','127.0.0.1','内网IP','{ruleCode=WORKSTATION_CODE}','\"WS0122\"',0,NULL,'2025-11-29 17:13:51'),(594,'工作站',1,'com.ktg.mes.md.controller.MdWorkstationController.add()','POST',1,'admin',NULL,'/mes/md/workstation','127.0.0.1','内网IP','{\"workshopName\":\"五金车间\",\"warehouseName\":\"线边库-虚拟\",\"warehouseCode\":\"XBK_VIRTUAL\",\"workstationCode\":\"WS0122\",\"areaName\":\"线边库库位-虚拟\",\"processId\":201,\"locationId\":200,\"workstationId\":202,\"enableFlag\":\"Y\",\"workstationAddress\":\"123\",\"locationName\":\"线边库库区-虚拟\",\"workstationName\":\"132123\",\"params\":{},\"areaCode\":\"XBKKW_VIRTUAL\",\"areaId\":200,\"createTime\":1764407636540,\"warehouseId\":200,\"workshopId\":200,\"workshopCode\":\"WS081\",\"locationCode\":\"XBKKQ_VIRTUAL\"}','{\"msg\":\"操作成功\",\"code\":200,\"data\":202}',0,NULL,'2025-11-29 17:13:56'),(595,'工作站',2,'com.ktg.mes.md.controller.MdWorkstationController.edit()','PUT',1,'admin',NULL,'/mes/md/workstation','127.0.0.1','内网IP','{\"workshopName\":\"mjj\",\"remark\":\"\",\"warehouseName\":\"线边库-虚拟\",\"warehouseCode\":\"XBK_VIRTUAL\",\"workstationCode\":\"WS0120\",\"areaName\":\"线边库库位-虚拟\",\"processId\":200,\"processName\":\"注塑\",\"updateBy\":\"\",\"locationId\":200,\"workstationId\":200,\"enableFlag\":\"Y\",\"locationName\":\"线边库库区-虚拟\",\"workstationName\":\"测试工作站\",\"updateTime\":1764407641148,\"params\":{},\"attr4\":0,\"attr3\":0,\"areaCode\":\"XBKKW_VIRTUAL\",\"createBy\":\"\",\"areaId\":200,\"createTime\":1730988806000,\"warehouseId\":200,\"processCode\":\"PROCESS195\",\"workshopId\":202,\"workshopCode\":\"WS085\",\"locationCode\":\"XBKKQ_VIRTUAL\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 17:14:01'),(596,'仓库设置',2,'com.ktg.mes.wm.controller.WmWarehouseController.edit()','PUT',1,'admin',NULL,'/mes/wm/warehouse','127.0.0.1','内网IP','{\"updateTime\":1764407649134,\"frozenFlag\":\"Y\",\"params\":{},\"updateBy\":\"admin\",\"warehouseId\":208}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 17:14:09'),(597,'仓库设置',2,'com.ktg.mes.wm.controller.WmWarehouseController.edit()','PUT',1,'admin',NULL,'/mes/wm/warehouse','127.0.0.1','内网IP','{\"updateTime\":1764407835559,\"frozenFlag\":\"N\",\"params\":{},\"updateBy\":\"admin\",\"warehouseId\":208}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 17:17:15'),(598,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/ITEM_RECPT_CODE','127.0.0.1','内网IP','{ruleCode=ITEM_RECPT_CODE}','\"IR20251129002\"',0,NULL,'2025-11-29 17:17:22'),(599,'物料入库单',1,'com.ktg.mes.wm.controller.WmItemRecptController.add()','POST',1,'admin',NULL,'/mes/wm/itemrecpt','127.0.0.1','内网IP','{\"recptName\":\"test-1\",\"recptId\":205,\"recptDate\":1764345600000,\"recptCode\":\"IR20251129002\",\"params\":{},\"createBy\":\"admin\",\"createTime\":1764407848748,\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 17:17:28'),(600,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/RT_VENDOR_CODE','127.0.0.1','内网IP','{ruleCode=RT_VENDOR_CODE}','\"RV20251129001\"',0,NULL,'2025-11-29 17:17:33'),(601,'供应商退货单',1,'com.ktg.mes.wm.controller.WmRtVendorController.add()','POST',1,'admin',NULL,'/mes/wm/rtvendor','127.0.0.1','内网IP','{\"rtCode\":\"RV20251129001\",\"rtId\":203,\"params\":{},\"createBy\":\"admin\",\"createTime\":1764407856702,\"rtDate\":1764345600000,\"rtName\":\"123123\",\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 17:17:36'),(602,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/RT_ISSUE_CODE','127.0.0.1','内网IP','{ruleCode=RT_ISSUE_CODE}','\"RI20251129002\"',0,NULL,'2025-11-29 17:17:51'),(603,'生产退料单',1,'com.ktg.mes.wm.controller.WmRtIssueController.add()','POST',1,'admin',NULL,'/mes/wm/rtissue','127.0.0.1','内网IP','{\"rtCode\":\"RI20251129002\",\"rtId\":204,\"rtDate\":1764345600000,\"params\":{},\"createBy\":\"admin\",\"workorderCode\":\"123\",\"createTime\":1764407877940,\"rtName\":\"132\",\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 17:17:57'),(604,'生产退料单',2,'com.ktg.mes.wm.controller.WmRtIssueController.execute()','PUT',1,'admin',NULL,'/mes/wm/rtissue/204','127.0.0.1','内网IP','204','{\"msg\":\"请指定退料的物资\",\"code\":500}',0,NULL,'2025-11-29 17:18:01'),(605,'生产退料单行',1,'com.ktg.mes.wm.controller.WmRtIssueLineController.add()','POST',1,'admin',NULL,'/mes/wm/rtissueline','127.0.0.1','内网IP','{\"itemCode\":\"IF2024110635\",\"rtId\":204,\"quantityRt\":0.01,\"itemName\":\"铁板\",\"unitOfMeasure\":\"mm\",\"specification\":\"100\",\"params\":{},\"itemId\":201,\"warehouseId\":208}','{\"msg\":\"请从库存现有量中选择退料的物资！\",\"code\":500}',0,NULL,'2025-11-29 17:18:18'),(606,'生产退料单行',1,'com.ktg.mes.wm.controller.WmRtIssueLineController.add()','POST',1,'admin',NULL,'/mes/wm/rtissueline','127.0.0.1','内网IP','{\"itemCode\":\"IF2024110635\",\"rtId\":204,\"quantityRt\":0.01,\"itemName\":\"铁板\",\"unitOfMeasure\":\"mm\",\"specification\":\"100\",\"params\":{},\"itemId\":201,\"warehouseId\":208}','{\"msg\":\"请从库存现有量中选择退料的物资！\",\"code\":500}',0,NULL,'2025-11-29 17:18:25'),(607,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/LOCATION_CODE','127.0.0.1','内网IP','{ruleCode=LOCATION_CODE}','\"L047\"',0,NULL,'2025-11-29 17:18:44'),(608,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/LOCATION_CODE','127.0.0.1','内网IP','{ruleCode=LOCATION_CODE}','\"L048\"',0,NULL,'2025-11-29 17:18:45'),(609,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/LOCATION_CODE','127.0.0.1','内网IP','{ruleCode=LOCATION_CODE}','\"L049\"',0,NULL,'2025-11-29 17:18:46'),(610,'库区设置',1,'com.ktg.mes.wm.controller.WmStorageLocationController.add()','POST',1,'admin',NULL,'/mes/wm/location','127.0.0.1','内网IP','{\"area\":5,\"locationName\":\"库区1\",\"params\":{},\"createTime\":1764407936132,\"warehouseId\":208,\"locationId\":204,\"locationCode\":\"L049\"}','{\"msg\":\"操作成功\",\"code\":200,\"data\":204}',0,NULL,'2025-11-29 17:18:56'),(611,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/AREA_CODE','127.0.0.1','内网IP','{ruleCode=AREA_CODE}','\"A0037\"',0,NULL,'2025-11-29 17:19:01'),(612,'库位设置',1,'com.ktg.mes.wm.controller.WmStorageAreaController.add()','POST',1,'admin',NULL,'/mes/wm/area','127.0.0.1','内网IP','{\"area\":2,\"params\":{},\"positionX\":3,\"positionY\":5,\"positionZ\":0,\"areaCode\":\"A0037\",\"areaId\":205,\"maxLoa\":2,\"areaName\":\"库位1\",\"createTime\":1764407959029,\"locationId\":204,\"enableFlag\":\"Y\"}','{\"msg\":\"操作成功\",\"code\":200,\"data\":205}',0,NULL,'2025-11-29 17:19:19'),(613,'生产退料单',2,'com.ktg.mes.wm.controller.WmRtIssueController.execute()','PUT',1,'admin',NULL,'/mes/wm/rtissue/202','127.0.0.1','内网IP','202','{\"msg\":\"请指定退料的物资\",\"code\":500}',0,NULL,'2025-11-29 17:19:35'),(614,'生产退料单行',1,'com.ktg.mes.wm.controller.WmRtIssueLineController.add()','POST',1,'admin',NULL,'/mes/wm/rtissueline','127.0.0.1','内网IP','{\"itemCode\":\"IF2024110635\",\"rtId\":202,\"quantityRt\":0.01,\"itemName\":\"铁板\",\"locationId\":204,\"unitOfMeasure\":\"mm\",\"specification\":\"100\",\"params\":{},\"itemId\":201,\"areaId\":205,\"warehouseId\":208}','{\"msg\":\"请从库存现有量中选择退料的物资！\",\"code\":500}',0,NULL,'2025-11-29 17:19:47'),(615,'生产退料单行',1,'com.ktg.mes.wm.controller.WmRtIssueLineController.add()','POST',1,'admin',NULL,'/mes/wm/rtissueline','127.0.0.1','内网IP','{\"itemCode\":\"IF2024110635\",\"rtId\":202,\"remark\":\"123\",\"quantityRt\":0.01,\"itemName\":\"铁板\",\"locationId\":204,\"unitOfMeasure\":\"mm\",\"batchCode\":\"123\",\"specification\":\"100\",\"params\":{},\"itemId\":201,\"areaId\":205,\"warehouseId\":208}','{\"msg\":\"请从库存现有量中选择退料的物资！\",\"code\":500}',0,NULL,'2025-11-29 17:19:58'),(616,'生产退料单行',1,'com.ktg.mes.wm.controller.WmRtIssueLineController.add()','POST',1,'admin',NULL,'/mes/wm/rtissueline','127.0.0.1','内网IP','{\"itemCode\":\"1001\",\"rtId\":202,\"quantityRt\":0.01,\"itemName\":\"测试物料\",\"locationId\":204,\"unitOfMeasure\":\"PCS\",\"specification\":\"200\",\"params\":{},\"itemId\":200,\"areaId\":205,\"warehouseId\":208}','{\"msg\":\"请从库存现有量中选择退料的物资！\",\"code\":500}',0,NULL,'2025-11-29 17:20:23'),(617,'生产退料单',2,'com.ktg.mes.wm.controller.WmRtIssueController.edit()','PUT',1,'admin',NULL,'/mes/wm/rtissue','127.0.0.1','内网IP','{\"rtCode\":\"123123\",\"rtId\":202,\"remark\":\"\",\"updateBy\":\"admin\",\"rtDate\":1764345600000,\"updateTime\":1764408031000,\"params\":{},\"attr4\":0,\"attr3\":0,\"createBy\":\"admin\",\"createTime\":1764401357000,\"rtName\":\"123123\",\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 17:20:31'),(618,'产品入库单',2,'com.ktg.mes.wm.controller.WmProductRecptController.execute()','PUT',1,'admin',NULL,'/mes/wm/productrecpt/202','127.0.0.1','内网IP','202','{\"msg\":\"请指定入库的产品\",\"code\":500}',0,NULL,'2025-11-29 17:20:37'),(619,'产品入库记录行',1,'com.ktg.mes.wm.controller.WmProductRecptLineController.add()','POST',1,'admin',NULL,'/mes/wm/productrecptline','127.0.0.1','内网IP','{\"itemCode\":\"1001\",\"recptId\":202,\"warehouseName\":\"123123\",\"quantityRecived\":0.01,\"warehouseCode\":\"WH164\",\"itemName\":\"测试物料\",\"areaName\":\"库位1\",\"locationId\":204,\"locationName\":\"库区1\",\"unitOfMeasure\":\"PCS\",\"lineId\":200,\"specification\":\"200\",\"params\":{},\"itemId\":200,\"areaCode\":\"A0037\",\"createBy\":\"admin\",\"areaId\":205,\"createTime\":1764408046812,\"warehouseId\":208,\"locationCode\":\"L049\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 17:20:46'),(620,'产品入库单',2,'com.ktg.mes.wm.controller.WmProductRecptController.edit()','PUT',1,'admin',NULL,'/mes/wm/productrecpt','127.0.0.1','内网IP','{\"recptName\":\"123123\",\"recptId\":202,\"remark\":\"123123123\",\"updateBy\":\"admin\",\"recptDate\":1764345600000,\"recptCode\":\"123123\",\"updateTime\":1764408048204,\"params\":{},\"attr4\":0,\"attr3\":0,\"itemId\":0,\"createBy\":\"admin\",\"workorderCode\":\"123\",\"createTime\":1764404526000,\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 17:20:48'),(621,'生产退料单',2,'com.ktg.mes.wm.controller.WmRtIssueController.execute()','PUT',1,'admin',NULL,'/mes/wm/rtissue/204','127.0.0.1','内网IP','204','{\"msg\":\"请指定退料的物资\",\"code\":500}',0,NULL,'2025-11-29 17:20:59'),(622,'生产退料单行',1,'com.ktg.mes.wm.controller.WmRtIssueLineController.add()','POST',1,'admin',NULL,'/mes/wm/rtissueline','127.0.0.1','内网IP','{\"itemCode\":\"1001\",\"rtId\":203,\"quantityRt\":0.01,\"itemName\":\"测试物料\",\"locationId\":204,\"unitOfMeasure\":\"PCS\",\"specification\":\"200\",\"params\":{},\"itemId\":200,\"areaId\":205,\"warehouseId\":208}','{\"msg\":\"请从库存现有量中选择退料的物资！\",\"code\":500}',0,NULL,'2025-11-29 17:21:13'),(623,'生产退料单行',1,'com.ktg.mes.wm.controller.WmRtIssueLineController.add()','POST',1,'admin',NULL,'/mes/wm/rtissueline','127.0.0.1','内网IP','{\"itemCode\":\"IF2024110635\",\"rtId\":203,\"quantityRt\":0.01,\"itemName\":\"铁板\",\"locationId\":204,\"unitOfMeasure\":\"mm\",\"specification\":\"100\",\"params\":{},\"itemId\":201,\"areaId\":205,\"warehouseId\":208}','{\"msg\":\"请从库存现有量中选择退料的物资！\",\"code\":500}',0,NULL,'2025-11-29 17:21:17'),(624,'生产退料单',2,'com.ktg.mes.wm.controller.WmRtIssueController.execute()','PUT',1,'admin',NULL,'/mes/wm/rtissue/204','127.0.0.1','内网IP','204','{\"msg\":\"请指定退料的物资\",\"code\":500}',0,NULL,'2025-11-29 17:21:34'),(625,'生产退料单行',1,'com.ktg.mes.wm.controller.WmRtIssueLineController.add()','POST',1,'admin',NULL,'/mes/wm/rtissueline','127.0.0.1','内网IP','{\"itemCode\":\"1001\",\"rtId\":204,\"quantityRt\":4.01,\"itemName\":\"测试物料\",\"locationId\":204,\"unitOfMeasure\":\"PCS\",\"specification\":\"200\",\"params\":{},\"itemId\":200,\"areaId\":205,\"warehouseId\":208}','{\"msg\":\"请从库存现有量中选择退料的物资！\",\"code\":500}',0,NULL,'2025-11-29 17:21:48'),(626,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/RT_ISSUE_CODE','127.0.0.1','内网IP','{ruleCode=RT_ISSUE_CODE}','\"RI20251129003\"',0,NULL,'2025-11-29 17:21:56'),(627,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/RT_ISSUE_CODE','127.0.0.1','内网IP','{ruleCode=RT_ISSUE_CODE}','\"RI20251129004\"',0,NULL,'2025-11-29 17:21:57'),(628,'生产退料单行',1,'com.ktg.mes.wm.controller.WmRtIssueLineController.add()','POST',1,'admin',NULL,'/mes/wm/rtissueline','127.0.0.1','内网IP','{\"itemCode\":\"1001\",\"rtId\":204,\"quantityRt\":0.01,\"itemName\":\"测试物料\",\"locationId\":204,\"unitOfMeasure\":\"PCS\",\"specification\":\"200\",\"params\":{},\"itemId\":200,\"areaId\":205,\"warehouseId\":208}','{\"msg\":\"请从库存现有量中选择退料的物资！\",\"code\":500}',0,NULL,'2025-11-29 17:22:06'),(629,'产品入库单',2,'com.ktg.mes.wm.controller.WmProductRecptController.execute()','PUT',1,'admin',NULL,'/mes/wm/productrecpt/202','127.0.0.1','内网IP','202',NULL,1,'事务数量不能为空','2025-11-29 17:22:19'),(630,'产品入库单',2,'com.ktg.mes.wm.controller.WmProductRecptController.execute()','PUT',1,'admin',NULL,'/mes/wm/productrecpt/201','127.0.0.1','内网IP','201','{\"msg\":\"请指定入库的产品\",\"code\":500}',0,NULL,'2025-11-29 17:22:22'),(631,'产品入库单',2,'com.ktg.mes.wm.controller.WmProductRecptController.execute()','PUT',1,'admin',NULL,'/mes/wm/productrecpt/200','127.0.0.1','内网IP','200','{\"msg\":\"请指定入库的产品\",\"code\":500}',0,NULL,'2025-11-29 17:22:24'),(632,'产品入库单',2,'com.ktg.mes.wm.controller.WmProductRecptController.execute()','PUT',1,'admin',NULL,'/mes/wm/productrecpt/202','127.0.0.1','内网IP','202',NULL,1,'事务数量不能为空','2025-11-29 17:22:26'),(633,'产品入库单',2,'com.ktg.mes.wm.controller.WmProductRecptController.edit()','PUT',1,'admin',NULL,'/mes/wm/productrecpt','127.0.0.1','内网IP','{\"recptName\":\"123123\",\"recptId\":202,\"remark\":\"123123123\",\"updateBy\":\"admin\",\"recptDate\":1764345600000,\"recptCode\":\"123123\",\"updateTime\":1764408153005,\"params\":{},\"attr4\":0,\"attr3\":0,\"itemId\":0,\"createBy\":\"admin\",\"workorderCode\":\"123\",\"createTime\":1764404526000,\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 17:22:33'),(634,'产品入库单',2,'com.ktg.mes.wm.controller.WmProductRecptController.execute()','PUT',1,'admin',NULL,'/mes/wm/productrecpt/202','127.0.0.1','内网IP','202',NULL,1,'事务数量不能为空','2025-11-29 17:22:35'),(635,'产品入库记录行',2,'com.ktg.mes.wm.controller.WmProductRecptLineController.edit()','PUT',1,'admin',NULL,'/mes/wm/productrecptline','127.0.0.1','内网IP','{\"itemCode\":\"1001\",\"recptId\":202,\"remark\":\"\",\"warehouseName\":\"123123\",\"quantityRecived\":7.01,\"warehouseCode\":\"WH164\",\"itemName\":\"测试物料\",\"areaName\":\"库位1\",\"updateBy\":\"\",\"locationId\":204,\"locationName\":\"库区1\",\"unitOfMeasure\":\"PCS\",\"lineId\":200,\"specification\":\"200\",\"updateTime\":1764408172022,\"params\":{},\"attr4\":0,\"attr3\":0,\"itemId\":200,\"areaCode\":\"A0037\",\"createBy\":\"admin\",\"areaId\":205,\"createTime\":1764408047000,\"warehouseId\":208,\"locationCode\":\"L049\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 17:22:52'),(636,'产品入库单',2,'com.ktg.mes.wm.controller.WmProductRecptController.edit()','PUT',1,'admin',NULL,'/mes/wm/productrecpt','127.0.0.1','内网IP','{\"recptName\":\"123123\",\"recptId\":202,\"remark\":\"123123123\",\"updateBy\":\"admin\",\"recptDate\":1764345600000,\"recptCode\":\"123123\",\"updateTime\":1764408172771,\"params\":{},\"attr4\":0,\"attr3\":0,\"itemId\":0,\"createBy\":\"admin\",\"workorderCode\":\"123\",\"createTime\":1764404526000,\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 17:22:52'),(637,'产品入库单',2,'com.ktg.mes.wm.controller.WmProductRecptController.execute()','PUT',1,'admin',NULL,'/mes/wm/productrecpt/202','127.0.0.1','内网IP','202',NULL,1,'事务数量不能为空','2025-11-29 17:22:54'),(638,'产品入库单',2,'com.ktg.mes.wm.controller.WmProductRecptController.edit()','PUT',1,'admin',NULL,'/mes/wm/productrecpt','127.0.0.1','内网IP','{\"recptName\":\"123123\",\"recptId\":202,\"remark\":\"123123123\",\"updateBy\":\"admin\",\"recptDate\":1764345600000,\"recptCode\":\"test\",\"updateTime\":1764408180810,\"params\":{},\"attr4\":0,\"attr3\":0,\"itemId\":0,\"createBy\":\"admin\",\"workorderCode\":\"123\",\"createTime\":1764404526000,\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 17:23:00'),(639,'产品入库单',2,'com.ktg.mes.wm.controller.WmProductRecptController.execute()','PUT',1,'admin',NULL,'/mes/wm/productrecpt/202','127.0.0.1','内网IP','202',NULL,1,'事务数量不能为空','2025-11-29 17:23:04'),(640,'产品入库单',2,'com.ktg.mes.wm.controller.WmProductRecptController.edit()','PUT',1,'admin',NULL,'/mes/wm/productrecpt','127.0.0.1','内网IP','{\"recptName\":\"123123\",\"itemCode\":\"1001\",\"recptId\":202,\"remark\":\"123123123\",\"itemName\":\"测试物料\",\"workorderId\":202,\"updateBy\":\"admin\",\"workorderName\":\"测试工单\",\"recptDate\":1764345600000,\"recptCode\":\"test\",\"unitOfMeasure\":\"个\",\"specification\":\"200\",\"updateTime\":1764408200284,\"params\":{},\"attr4\":0,\"attr3\":0,\"itemId\":200,\"createBy\":\"admin\",\"workorderCode\":\"MO202411150001\",\"createTime\":1764404526000,\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 17:23:20'),(641,'产品入库单',2,'com.ktg.mes.wm.controller.WmProductRecptController.execute()','PUT',1,'admin',NULL,'/mes/wm/productrecpt/202','127.0.0.1','内网IP','202',NULL,1,'事务数量不能为空','2025-11-29 17:23:22'),(642,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/WAREHOUSE_CODE','127.0.0.1','内网IP','{ruleCode=WAREHOUSE_CODE}','\"WH165\"',0,NULL,'2025-11-29 17:23:43'),(643,'仓库设置',1,'com.ktg.mes.wm.controller.WmWarehouseController.add()','POST',1,'admin',NULL,'/mes/wm/warehouse','127.0.0.1','内网IP','{\"area\":5,\"params\":{},\"warehouseName\":\"入库仓库\",\"warehouseCode\":\"WH165\",\"createBy\":\"admin\",\"createTime\":1764408231327,\"warehouseId\":209}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 17:23:51'),(644,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/LOCATION_CODE','127.0.0.1','内网IP','{ruleCode=LOCATION_CODE}','\"L050\"',0,NULL,'2025-11-29 17:23:57'),(645,'库区设置',1,'com.ktg.mes.wm.controller.WmStorageLocationController.add()','POST',1,'admin',NULL,'/mes/wm/location','127.0.0.1','内网IP','{\"area\":0,\"locationName\":\"入库\",\"params\":{},\"createTime\":1764408242512,\"warehouseId\":209,\"locationId\":205,\"locationCode\":\"L050\"}','{\"msg\":\"操作成功\",\"code\":200,\"data\":205}',0,NULL,'2025-11-29 17:24:02'),(646,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/AREA_CODE','127.0.0.1','内网IP','{ruleCode=AREA_CODE}','\"A0038\"',0,NULL,'2025-11-29 17:24:07'),(647,'库位设置',1,'com.ktg.mes.wm.controller.WmStorageAreaController.add()','POST',1,'admin',NULL,'/mes/wm/area','127.0.0.1','内网IP','{\"area\":2,\"params\":{},\"positionX\":0,\"positionY\":0,\"positionZ\":0,\"areaCode\":\"A0038\",\"areaId\":206,\"maxLoa\":0,\"areaName\":\"入库库位\",\"createTime\":1764408256946,\"locationId\":205,\"enableFlag\":\"Y\"}','{\"msg\":\"操作成功\",\"code\":200,\"data\":206}',0,NULL,'2025-11-29 17:24:16'),(648,'产品入库单',2,'com.ktg.mes.wm.controller.WmProductRecptController.execute()','PUT',1,'admin',NULL,'/mes/wm/productrecpt/202','127.0.0.1','内网IP','202',NULL,1,'事务数量不能为空','2025-11-29 17:24:24'),(649,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/PRODUCT_SALSE_CODE','127.0.0.1','内网IP','{ruleCode=PRODUCT_SALSE_CODE}','\"PS20251129003\"',0,NULL,'2025-11-29 17:24:49'),(650,'销售出库单',1,'com.ktg.mes.wm.controller.WmProductSalseController.add()','POST',1,'admin',NULL,'/mes/wm/productsalse','127.0.0.1','内网IP','{\"clientName\":\"李四\",\"salseCode\":\"PS20251129003\",\"clientId\":202,\"salseDate\":1764345600000,\"params\":{},\"salseId\":204,\"createBy\":\"admin\",\"createTime\":1764408296794,\"clientCode\":\"C00202\",\"salseName\":\"1234567\",\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 17:24:56'),(651,'销售出库单',2,'com.ktg.mes.wm.controller.WmProductSalseController.execute()','PUT',1,'admin',NULL,'/mes/wm/productsalse/204','127.0.0.1','内网IP','204','{\"msg\":\"请指定出库的产品\",\"code\":500}',0,NULL,'2025-11-29 17:24:59'),(652,'产品销售出库行',1,'com.ktg.mes.wm.controller.WmProductSalseLineController.add()','POST',1,'admin',NULL,'/mes/wm/productsalseline','127.0.0.1','内网IP','{\"quantitySalse\":5.01,\"itemCode\":\"1001\",\"itemName\":\"测试物料\",\"locationId\":204,\"unitOfMeasure\":\"PCS\",\"lineId\":201,\"specification\":\"200\",\"params\":{},\"itemId\":200,\"salseId\":204,\"createBy\":\"admin\",\"areaId\":205,\"createTime\":1764408311084,\"warehouseId\":208}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 17:25:11'),(653,'销售出库单',2,'com.ktg.mes.wm.controller.WmProductSalseController.edit()','PUT',1,'admin',NULL,'/mes/wm/productsalse','127.0.0.1','内网IP','{\"clientName\":\"李四\",\"remark\":\"\",\"updateBy\":\"admin\",\"salseCode\":\"PS20251129003\",\"clientId\":202,\"salseDate\":1764345600000,\"updateTime\":1764408312568,\"params\":{},\"attr4\":0,\"attr3\":0,\"salseId\":204,\"createBy\":\"admin\",\"createTime\":1764408297000,\"clientCode\":\"C00202\",\"salseName\":\"1234567\",\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 17:25:12'),(654,'销售出库单',2,'com.ktg.mes.wm.controller.WmProductSalseController.execute()','PUT',1,'admin',NULL,'/mes/wm/productsalse/204','127.0.0.1','内网IP','204',NULL,1,'事务数量不能为空','2025-11-29 17:25:15'),(655,'销售出库单',2,'com.ktg.mes.wm.controller.WmProductSalseController.edit()','PUT',1,'admin',NULL,'/mes/wm/productsalse','127.0.0.1','内网IP','{\"clientName\":\"李四\",\"remark\":\"\",\"soCode\":\"12345678\",\"updateBy\":\"admin\",\"salseCode\":\"PS20251129003\",\"clientId\":202,\"salseDate\":1764345600000,\"updateTime\":1764408325594,\"params\":{},\"attr4\":0,\"attr3\":0,\"salseId\":204,\"createBy\":\"admin\",\"createTime\":1764408297000,\"clientCode\":\"C00202\",\"salseName\":\"1234567\",\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 17:25:25'),(656,'销售出库单',2,'com.ktg.mes.wm.controller.WmProductSalseController.execute()','PUT',1,'admin',NULL,'/mes/wm/productsalse/204','127.0.0.1','内网IP','204',NULL,1,'事务数量不能为空','2025-11-29 17:25:27'),(657,'销售退货单',2,'com.ktg.mes.wm.controller.WmRtSalseController.execute()','PUT',1,'admin',NULL,'/mes/wm/rtsalse/200','127.0.0.1','内网IP','200','{\"msg\":\"请指定退货的产品\",\"code\":500}',0,NULL,'2025-11-29 17:25:32'),(658,'产品销售退货行',1,'com.ktg.mes.wm.controller.WmRtSalseLineController.add()','POST',1,'admin',NULL,'/mes/wm/rtsalseline','127.0.0.1','内网IP','{\"itemCode\":\"1001\",\"rtId\":200,\"warehouseName\":\"123123\",\"warehouseCode\":\"WH164\",\"itemName\":\"测试物料\",\"areaName\":\"库位1\",\"locationId\":204,\"locationName\":\"库区1\",\"unitOfMeasure\":\"PCS\",\"specification\":\"200\",\"params\":{},\"itemId\":200,\"areaCode\":\"A0037\",\"createBy\":\"admin\",\"areaId\":205,\"createTime\":1764408345468,\"warehouseId\":208,\"locationCode\":\"L049\"}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'quantity_rted\' doesn\'t have a default value\r\n### The error may exist in file [D:\\programs\\MES\\backend\\ktg-mes-master\\ktg-mes\\target\\classes\\mapper\\wm\\WmRtSalseLineMapper.xml]\r\n### The error may involve com.ktg.mes.wm.mapper.WmRtSalseLineMapper.insertWmRtSalseLine-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into wm_rt_salse_line          ( rt_id,             item_id,             item_code,             item_name,             specification,             unit_of_measure,                                       warehouse_id,             warehouse_code,             warehouse_name,             location_id,             location_code,             location_name,             area_id,             area_code,             area_name,                                                                                           create_by,             create_time )           values ( ?,             ?,             ?,             ?,             ?,             ?,                                       ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,                                                                                           ?,             ? )\r\n### Cause: java.sql.SQLException: Field \'quantity_rted\' doesn\'t have a default value\n; Field \'quantity_rted\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'quantity_rted\' doesn\'t have a default value','2025-11-29 17:25:45'),(659,'销售退货单',2,'com.ktg.mes.wm.controller.WmRtSalseController.edit()','PUT',1,'admin',NULL,'/mes/wm/rtsalse','127.0.0.1','内网IP','{\"rtCode\":\"RS20241115001\",\"clientName\":\"张三\",\"rtId\":200,\"remark\":\"\",\"warehouseName\":\"测试仓库\",\"warehouseCode\":\"WH158\",\"soCode\":\"1002\",\"areaName\":\"1原料位\",\"updateBy\":\"admin\",\"locationId\":201,\"rtDate\":1731600000000,\"clientId\":200,\"locationName\":\"1库区\",\"rtReason\":\"不需要了\",\"updateTime\":1764408383028,\"params\":{},\"attr4\":0,\"attr3\":0,\"areaCode\":\"A0036\",\"createBy\":\"admin\",\"areaId\":202,\"createTime\":1731653109000,\"warehouseId\":201,\"clientCode\":\"C00200\",\"locationCode\":\"L046\",\"rtName\":\"测试2\",\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 17:26:23'),(660,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/PACKAGE_CODE','127.0.0.1','内网IP','{ruleCode=PACKAGE_CODE}','\"PACK202511290003\"',0,NULL,'2025-11-29 17:26:32'),(661,'装箱单',1,'com.ktg.mes.wm.controller.WmPackageController.add()','POST',1,'admin',NULL,'/mes/wm/package','127.0.0.1','内网IP','{\"enableFlag\":\"Y\",\"packageId\":202,\"barcodeContent\":\"PACKAGE-PACK202511290003\",\"updateTime\":1764408395679,\"params\":{},\"packageDate\":1764345600000,\"createTime\":1764408395072,\"packageCode\":\"PACK202511290003\",\"barcodeId\":206,\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 17:26:35'),(662,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/MACHINERY_CODE','127.0.0.1','内网IP','{ruleCode=MACHINERY_CODE}','\"M0058\"',0,NULL,'2025-11-29 17:26:45'),(663,'设备',1,'com.ktg.mes.dv.controller.DvMachineryController.add()','POST',1,'admin',NULL,'/mes/dv/machinery','127.0.0.1','内网IP','{\"machineryCode\":\"M0058\",\"params\":{},\"createTime\":1764408410673,\"machineryTypeId\":201,\"workshopId\":200,\"status\":\"STOP\"}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'machinery_name\' doesn\'t have a default value\r\n### The error may exist in file [D:\\programs\\MES\\backend\\ktg-mes-master\\ktg-mes\\target\\classes\\mapper\\dv\\DvMachineryMapper.xml]\r\n### The error may involve com.ktg.mes.dv.mapper.DvMachineryMapper.insertDvMachinery-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into dv_machinery          ( machinery_code,                                                    machinery_type_id,                                       workshop_id,                                       status,                                                                                           create_time )           values ( ?,                                                    ?,                                       ?,                                       ?,                                                                                           ? )\r\n### Cause: java.sql.SQLException: Field \'machinery_name\' doesn\'t have a default value\n; Field \'machinery_name\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'machinery_name\' doesn\'t have a default value','2025-11-29 17:26:50'),(664,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/SUBJECT_CODE','127.0.0.1','内网IP','{ruleCode=SUBJECT_CODE}','\"SUB052\"',0,NULL,'2025-11-29 17:27:24'),(665,'设备点检保养项目',1,'com.ktg.mes.dv.controller.DvSubjectController.add()','POST',1,'admin',NULL,'/mes/dv/dvsubject','127.0.0.1','内网IP','{\"params\":{},\"subjectType\":\"CHECK\",\"subjectId\":203,\"subjectContent\":\"123123\",\"createTime\":1764408448529,\"enableFlag\":\"Y\",\"subjectCode\":\"SUB052\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 17:27:28'),(666,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/REPAIR_CODE','127.0.0.1','内网IP','{ruleCode=REPAIR_CODE}','\"REP2025002\"',0,NULL,'2025-11-29 17:27:33'),(667,'设备维修单',1,'com.ktg.mes.dv.controller.DvRepairController.add()','POST',1,'admin',NULL,'/mes/dv/repair','127.0.0.1','内网IP','{\"machineryCode\":\"M0056\",\"machineryId\":200,\"repairId\":202,\"machineryTypeId\":201,\"repairCode\":\"REP2025002\",\"requireDate\":1762099200000,\"machineryName\":\"设备11\",\"params\":{},\"repairResult\":\"\",\"createTime\":1764408459879,\"machineryBrand\":\"华为\",\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 17:27:39'),(668,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/CHECKPLAN_CODE','127.0.0.1','内网IP','{ruleCode=CHECKPLAN_CODE}','\"PLAN2025002\"',0,NULL,'2025-11-29 17:27:43'),(669,'设备点检计划头',1,'com.ktg.mes.dv.controller.DvCheckPlanController.add()','POST',1,'admin',NULL,'/mes/dv/checkplan','127.0.0.1','内网IP','{\"planType\":\"CHECK\",\"endDate\":1762963200000,\"planName\":\"test\",\"params\":{},\"planCode\":\"PLAN2025002\",\"cycleType\":\"WEEK\",\"createTime\":1764408515549,\"planId\":202,\"cycleCount\":1,\"startDate\":1762790400000,\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 17:28:35'),(670,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/CHECKPLAN_CODE','127.0.0.1','内网IP','{ruleCode=CHECKPLAN_CODE}','\"PLAN2025003\"',0,NULL,'2025-11-29 17:28:40'),(671,'设备点检计划头',1,'com.ktg.mes.dv.controller.DvCheckPlanController.add()','POST',1,'admin',NULL,'/mes/dv/checkplan','127.0.0.1','内网IP','{\"planType\":\"CHECK\",\"planName\":\"123\",\"params\":{},\"planCode\":\"PLAN2025003\",\"cycleType\":\"DAY\",\"createTime\":1764408527027,\"planId\":203,\"cycleCount\":2,\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 17:28:47'),(672,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/TOOL_TYPE_CODE','127.0.0.1','内网IP','{ruleCode=TOOL_TYPE_CODE}','\"TT063\"',0,NULL,'2025-11-29 17:28:53'),(673,'工装夹具类型',1,'com.ktg.mes.tm.controller.TmToolTypeController.add()','POST',1,'admin',NULL,'/mes/tm/tooltype','127.0.0.1','内网IP','{\"codeFlag\":\"Y\",\"toolTypeId\":203,\"params\":{},\"createTime\":1764408537702,\"toolTypeName\":\"test01\",\"toolTypeCode\":\"TT063\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 17:28:57'),(674,'工装夹具清单',1,'com.ktg.mes.tm.controller.TmToolController.add()','POST',1,'admin',NULL,'/mes/tm/tool','127.0.0.1','内网IP','{\"codeFlag\":\"Y\",\"toolTypeId\":201,\"toolId\":200,\"quantityAvail\":1,\"toolTypeCode\":\"TT060\",\"toolName\":\"123\",\"quantity\":1,\"params\":{},\"createTime\":1764408551383,\"maintenType\":\"REGULAR\",\"toolTypeName\":\"mjj\",\"status\":\"STORE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 17:29:11'),(675,'工装夹具清单',2,'com.ktg.mes.tm.controller.TmToolController.edit()','PUT',1,'admin',NULL,'/mes/tm/tool','127.0.0.1','内网IP','{\"codeFlag\":\"Y\",\"toolTypeId\":201,\"remark\":\"\",\"spec\":\"123\",\"toolId\":200,\"updateBy\":\"\",\"quantityAvail\":1,\"toolTypeCode\":\"TT060\",\"toolName\":\"123\",\"quantity\":1,\"updateTime\":1764408560490,\"params\":{},\"attr4\":0,\"attr3\":0,\"createBy\":\"\",\"createTime\":1764408551000,\"maintenType\":\"REGULAR\",\"toolTypeName\":\"mjj\",\"status\":\"STORE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 17:29:20'),(676,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/TOOL_CODE','127.0.0.1','内网IP','{ruleCode=TOOL_CODE}','\"T00061\"',0,NULL,'2025-11-29 17:29:27'),(677,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/TOOL_CODE','127.0.0.1','内网IP','{ruleCode=TOOL_CODE}','\"T00062\"',0,NULL,'2025-11-29 17:29:28'),(678,'工装夹具清单',2,'com.ktg.mes.tm.controller.TmToolController.edit()','PUT',1,'admin',NULL,'/mes/tm/tool','127.0.0.1','内网IP','{\"codeFlag\":\"Y\",\"toolTypeId\":201,\"remark\":\"\",\"spec\":\"123\",\"toolId\":200,\"updateBy\":\"\",\"quantityAvail\":1,\"toolTypeCode\":\"TT060\",\"toolName\":\"123\",\"quantity\":1,\"updateTime\":1764408570013,\"params\":{},\"attr4\":0,\"attr3\":0,\"createBy\":\"\",\"toolCode\":\"T00062\",\"createTime\":1764408551000,\"maintenType\":\"REGULAR\",\"toolTypeName\":\"mjj\",\"status\":\"STORE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 17:29:30'),(679,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/QC_IQC_CODE','127.0.0.1','内网IP','{ruleCode=QC_IQC_CODE}','\"IQC20251129003\"',0,NULL,'2025-11-29 17:29:56'),(680,'来料检验单',1,'com.ktg.mes.qc.controller.QcIqcController.add()','POST',1,'admin',NULL,'/mes/qc/iqc','127.0.0.1','内网IP','{\"inspectDate\":1764864000000,\"itemCode\":\"IF2024110635\",\"vendorId\":200,\"checkResult\":\"ACCEPT\",\"quantityRecived\":1,\"vendorCode\":\"V00059\",\"itemName\":\"铁板\",\"reciveDate\":1764086400000,\"vendorNick\":\"BYD\",\"quantityUnqualified\":0,\"iqcCode\":\"IQC20251129003\",\"unitOfMeasure\":\"mm\",\"specification\":\"100\",\"params\":{},\"vendorName\":\"比亚迪\",\"itemId\":201,\"quantityCheck\":123,\"iqcName\":\"123\",\"status\":\"PREPARE\"}','{\"msg\":\"当前产品未配置检测模板！\",\"code\":500}',0,NULL,'2025-11-29 17:30:11'),(681,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/IPQC_CODE','127.0.0.1','内网IP','{ruleCode=IPQC_CODE}','\"IPQC202511290005\"',0,NULL,'2025-11-29 17:30:26'),(682,'过程检验单',1,'com.ktg.mes.qc.controller.QcIpqcController.add()','POST',1,'admin',NULL,'/mes/qc/ipqc','127.0.0.1','内网IP','{\"inspectDate\":1764345600000,\"itemCode\":\"1001\",\"templateId\":200,\"itemName\":\"测试物料\",\"workorderId\":202,\"workorderName\":\"测试工单\",\"workstationId\":200,\"unitOfMeasure\":\"个\",\"params\":{},\"itemId\":200,\"status\":\"PREPARE\",\"workstationCode\":\"WS0120\",\"ipqcType\":\"FINAL\",\"specification\":\"200\",\"workstationName\":\"测试工作站\",\"workorderCode\":\"MO202411150001\",\"createTime\":1764408639569,\"quantityCheck\":123,\"ipqcCode\":\"IPQC202511290005\",\"ipqcId\":201}','{\"msg\":\"操作成功\",\"code\":200,\"data\":201}',0,NULL,'2025-11-29 17:30:39'),(683,'过程检验单',2,'com.ktg.mes.qc.controller.QcIpqcController.edit()','PUT',1,'admin',NULL,'/mes/qc/ipqc','127.0.0.1','内网IP','{\"inspectDate\":1764345600000,\"itemCode\":\"1001\",\"templateId\":200,\"itemName\":\"测试物料\",\"workorderId\":202,\"workorderName\":\"测试工单\",\"workstationId\":200,\"unitOfMeasure\":\"个\",\"params\":{},\"itemId\":200,\"status\":\"PREPARE\",\"workstationCode\":\"WS0120\",\"ipqcType\":\"FINAL\",\"specification\":\"200\",\"workstationName\":\"测试工作站\",\"updateTime\":1764408644887,\"workorderCode\":\"MO202411150001\",\"quantityCheck\":123,\"ipqcCode\":\"IPQC202511290005\",\"ipqcId\":201}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 17:30:44'),(684,'过程检验单',2,'com.ktg.mes.qc.controller.QcIpqcController.edit()','PUT',1,'admin',NULL,'/mes/qc/ipqc','127.0.0.1','内网IP','{\"inspectDate\":1764345600000,\"itemCode\":\"1001\",\"templateId\":200,\"checkResult\":\"ACCEPT\",\"itemName\":\"测试物料\",\"workorderId\":202,\"workorderName\":\"测试工单\",\"workstationId\":200,\"unitOfMeasure\":\"个\",\"params\":{},\"itemId\":200,\"status\":\"CONFIRMED\",\"workstationCode\":\"WS0120\",\"ipqcType\":\"FINAL\",\"specification\":\"200\",\"workstationName\":\"测试工作站\",\"updateTime\":1764408651378,\"workorderCode\":\"MO202411150001\",\"quantityCheck\":123,\"ipqcCode\":\"IPQC202511290005\",\"ipqcId\":201}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 17:30:51'),(685,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/OQC_CODE','127.0.0.1','内网IP','{ruleCode=OQC_CODE}','\"OQC20251129002\"',0,NULL,'2025-11-29 17:30:55'),(686,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/OQC_CODE','127.0.0.1','内网IP','{ruleCode=OQC_CODE}','\"OQC20251129003\"',0,NULL,'2025-11-29 17:30:56'),(687,'出货检验单',1,'com.ktg.mes.qc.controller.QcOqcController.add()','POST',1,'admin',NULL,'/mes/qc/oqc','127.0.0.1','内网IP','{\"clientName\":\"张三\",\"inspectDate\":1761494400000,\"itemCode\":\"IF2024110635\",\"quantityOut\":2,\"itemName\":\"铁板\",\"quantityUnqualified\":0,\"outDate\":1762704000000,\"clientId\":200,\"unitOfMeasure\":\"mm\",\"specification\":\"100\",\"params\":{},\"itemId\":201,\"oqcCode\":\"OQC20251129003\",\"quantityCheck\":1,\"clientCode\":\"C00200\",\"status\":\"PREPARE\"}','{\"msg\":\"当前产品未配置检测模板！\",\"code\":500}',0,NULL,'2025-11-29 17:31:11'),(688,'出货检验单',1,'com.ktg.mes.qc.controller.QcOqcController.add()','POST',1,'admin',NULL,'/mes/qc/oqc','127.0.0.1','内网IP','{\"clientName\":\"张三\",\"inspectDate\":1761494400000,\"itemCode\":\"IF2024110635\",\"checkResult\":\"ACCEPT\",\"quantityOut\":2,\"itemName\":\"铁板\",\"quantityUnqualified\":0,\"outDate\":1762704000000,\"clientId\":200,\"unitOfMeasure\":\"mm\",\"specification\":\"100\",\"params\":{},\"itemId\":201,\"oqcCode\":\"OQC20251129003\",\"quantityCheck\":1,\"clientCode\":\"C00200\",\"status\":\"PREPARE\"}','{\"msg\":\"当前产品未配置检测模板！\",\"code\":500}',0,NULL,'2025-11-29 17:31:14'),(689,'出货检验单',1,'com.ktg.mes.qc.controller.QcOqcController.add()','POST',1,'admin',NULL,'/mes/qc/oqc','127.0.0.1','内网IP','{\"clientName\":\"张三\",\"inspectDate\":1763654400000,\"itemCode\":\"IF2024110635\",\"checkResult\":\"ACCEPT\",\"quantityOut\":2,\"itemName\":\"铁板\",\"quantityUnqualified\":0,\"outDate\":1762704000000,\"clientId\":200,\"unitOfMeasure\":\"mm\",\"specification\":\"100\",\"params\":{},\"itemId\":201,\"oqcCode\":\"OQC20251129003\",\"quantityCheck\":1,\"clientCode\":\"C00200\",\"status\":\"PREPARE\"}','{\"msg\":\"当前产品未配置检测模板！\",\"code\":500}',0,NULL,'2025-11-29 17:31:18'),(690,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/PRODUCT_RECPT_CODE','127.0.0.1','内网IP','{ruleCode=PRODUCT_RECPT_CODE}','\"PR20251129001\"',0,NULL,'2025-11-29 17:35:53'),(691,'产品入库单',1,'com.ktg.mes.wm.controller.WmProductRecptController.add()','POST',1,'admin',NULL,'/mes/wm/productrecpt','127.0.0.1','内网IP','{\"recptName\":\"请问\",\"recptId\":203,\"recptDate\":1764345600000,\"recptCode\":\"PR20251129001\",\"params\":{},\"createBy\":\"admin\",\"createTime\":1764408956616,\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 17:35:56'),(692,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/RT_SALSE_CODE','127.0.0.1','内网IP','{ruleCode=RT_SALSE_CODE}','\"RS20251129001\"',0,NULL,'2025-11-29 17:36:09'),(693,'销售退货单',1,'com.ktg.mes.wm.controller.WmRtSalseController.add()','POST',1,'admin',NULL,'/mes/wm/rtsalse','127.0.0.1','内网IP','{\"rtCode\":\"RS20251129001\",\"rtId\":202,\"rtDate\":1764345600000,\"params\":{},\"createBy\":\"admin\",\"createTime\":1764408972723,\"rtName\":\"1231233\",\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 17:36:12'),(694,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/MACHINERY_CODE','127.0.0.1','内网IP','{ruleCode=MACHINERY_CODE}','\"M0059\"',0,NULL,'2025-11-29 18:14:22'),(695,'设备',1,'com.ktg.mes.dv.controller.DvMachineryController.add()','POST',1,'admin',NULL,'/mes/dv/machinery','127.0.0.1','内网IP','{\"machineryCode\":\"M0059\",\"params\":{},\"createTime\":1764411268023,\"machineryTypeId\":201,\"workshopId\":200,\"status\":\"STOP\"}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'machinery_name\' doesn\'t have a default value\r\n### The error may exist in file [D:\\programs\\MES\\backend\\ktg-mes-master\\ktg-mes\\target\\classes\\mapper\\dv\\DvMachineryMapper.xml]\r\n### The error may involve com.ktg.mes.dv.mapper.DvMachineryMapper.insertDvMachinery-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into dv_machinery          ( machinery_code,                                                    machinery_type_id,                                       workshop_id,                                       status,                                                                                           create_time )           values ( ?,                                                    ?,                                       ?,                                       ?,                                                                                           ? )\r\n### Cause: java.sql.SQLException: Field \'machinery_name\' doesn\'t have a default value\n; Field \'machinery_name\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'machinery_name\' doesn\'t have a default value','2025-11-29 18:14:28'),(696,'设备',1,'com.ktg.mes.dv.controller.DvMachineryController.add()','POST',1,'admin',NULL,'/mes/dv/machinery','127.0.0.1','内网IP','{\"machineryCode\":\"M0059\",\"params\":{},\"createTime\":1764412241427,\"machineryTypeId\":201,\"workshopId\":200,\"status\":\"STOP\"}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'machinery_name\' doesn\'t have a default value\r\n### The error may exist in file [D:\\programs\\MES\\backend\\ktg-mes-master\\ktg-mes\\target\\classes\\mapper\\dv\\DvMachineryMapper.xml]\r\n### The error may involve com.ktg.mes.dv.mapper.DvMachineryMapper.insertDvMachinery-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into dv_machinery          ( machinery_code,                                                    machinery_type_id,                                       workshop_id,                                       status,                                                                                           create_time )           values ( ?,                                                    ?,                                       ?,                                       ?,                                                                                           ? )\r\n### Cause: java.sql.SQLException: Field \'machinery_name\' doesn\'t have a default value\n; Field \'machinery_name\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'machinery_name\' doesn\'t have a default value','2025-11-29 18:30:41'),(697,'设备',2,'com.ktg.mes.dv.controller.DvMachineryController.edit()','PUT',1,'admin',NULL,'/mes/dv/machinery','127.0.0.1','内网IP','{\"machineryCode\":\"M0056\",\"machineryId\":200,\"machineryName\":\"设备11\",\"machinerySpec\":\"111\",\"remark\":\"\",\"updateTime\":1764412248739,\"params\":{},\"attr4\":0,\"attr3\":0,\"createBy\":\"\",\"createTime\":1731056362000,\"updateBy\":\"\",\"machineryTypeId\":201,\"workshopId\":200,\"machineryBrand\":\"华为\",\"status\":\"STOP\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 18:30:48'),(698,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/MACHINERY_CODE','127.0.0.1','内网IP','{ruleCode=MACHINERY_CODE}','\"M0060\"',0,NULL,'2025-11-29 18:30:52'),(699,'设备',1,'com.ktg.mes.dv.controller.DvMachineryController.add()','POST',1,'admin',NULL,'/mes/dv/machinery','127.0.0.1','内网IP','{\"machineryCode\":\"M0060\",\"params\":{},\"createTime\":1764412255926,\"machineryTypeId\":201,\"workshopId\":202,\"status\":\"STOP\"}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'machinery_name\' doesn\'t have a default value\r\n### The error may exist in file [D:\\programs\\MES\\backend\\ktg-mes-master\\ktg-mes\\target\\classes\\mapper\\dv\\DvMachineryMapper.xml]\r\n### The error may involve com.ktg.mes.dv.mapper.DvMachineryMapper.insertDvMachinery-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into dv_machinery          ( machinery_code,                                                    machinery_type_id,                                       workshop_id,                                       status,                                                                                           create_time )           values ( ?,                                                    ?,                                       ?,                                       ?,                                                                                           ? )\r\n### Cause: java.sql.SQLException: Field \'machinery_name\' doesn\'t have a default value\n; Field \'machinery_name\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'machinery_name\' doesn\'t have a default value','2025-11-29 18:30:55'),(700,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/MACHINERY_CODE','127.0.0.1','内网IP','{ruleCode=MACHINERY_CODE}','\"M0061\"',0,NULL,'2025-11-29 19:23:39'),(701,'设备',1,'com.ktg.mes.dv.controller.DvMachineryController.add()','POST',1,'admin',NULL,'/mes/dv/machinery','127.0.0.1','内网IP','{\"machineryCode\":\"M0061\",\"machineryId\":202,\"machineryName\":\"213\",\"params\":{},\"createTime\":1764415427646,\"machineryTypeId\":201,\"workshopId\":200,\"status\":\"STOP\"}','{\"msg\":\"操作成功\",\"code\":200,\"data\":202}',0,NULL,'2025-11-29 19:23:47'),(702,'设备',2,'com.ktg.mes.dv.controller.DvMachineryController.edit()','PUT',1,'admin',NULL,'/mes/dv/machinery','127.0.0.1','内网IP','{\"machineryCode\":\"M0056\",\"machineryId\":200,\"machineryName\":\"设备11\",\"machinerySpec\":\"111\",\"remark\":\"\",\"updateTime\":1764415434316,\"params\":{},\"attr4\":0,\"attr3\":0,\"createBy\":\"\",\"createTime\":1731056362000,\"updateBy\":\"\",\"machineryTypeId\":202,\"workshopId\":200,\"machineryBrand\":\"华为\",\"status\":\"STOP\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-29 19:23:54'),(703,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/ISSUE_CODE','127.0.0.1','内网IP','{ruleCode=ISSUE_CODE}','\"ISSUE20251130001\"',0,NULL,'2025-11-30 10:11:21'),(704,'生产领料单头',2,'com.ktg.mes.wm.controller.WmIssueHeaderController.execute()','PUT',1,'admin',NULL,'/mes/wm/issueheader/200','127.0.0.1','内网IP','200','{\"msg\":\"请指定领出的物资\",\"code\":500}',0,NULL,'2025-11-30 10:18:11'),(705,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/WORKORDER_CODE','127.0.0.1','内网IP','{ruleCode=WORKORDER_CODE}','\"MO202511300001\"',0,NULL,'2025-11-30 11:13:39'),(706,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/WORKORDER_CODE','127.0.0.1','内网IP','{ruleCode=WORKORDER_CODE}','\"MO202511300002\"',0,NULL,'2025-11-30 11:13:40'),(707,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/WORKORDER_CODE','127.0.0.1','内网IP','{ruleCode=WORKORDER_CODE}','\"MO202511300003\"',0,NULL,'2025-11-30 11:13:52'),(708,'生产工单',3,'com.ktg.mes.pro.controller.ProWorkorderController.remove()','DELETE',1,'admin',NULL,'/mes/pro/workorder/202','127.0.0.1','内网IP','{workorderIds=202}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-30 11:18:01'),(709,'完成生产工单',2,'com.ktg.mes.pro.controller.ProWorkorderController.finish()','PUT',1,'admin',NULL,'/mes/pro/workorder/201','127.0.0.1','内网IP','201','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-30 11:30:25'),(710,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/WORKORDER_CODE','127.0.0.1','内网IP','{ruleCode=WORKORDER_CODE}','\"MO202511300004\"',0,NULL,'2025-11-30 11:37:24'),(711,'生产工单',1,'com.ktg.mes.pro.controller.ProWorkorderController.add()','POST',1,'admin',NULL,'/mes/pro/workorder','127.0.0.1','内网IP','{\"productSpc\":\"100\",\"productName\":\"铁板\",\"workorderName\":\"123\",\"requestDate\":1762185600000,\"orderSource\":\"客户订单\",\"quantity\":1.0,\"productId\":201,\"unitOfMeasure\":\"mm\",\"params\":{},\"productCode\":\"IF2024110635\",\"workorderCode\":\"MO202511300004\",\"createTime\":1764473852401,\"status\":\"PREPARE\"}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'ancestors\' doesn\'t have a default value\r\n### The error may exist in file [D:\\programs\\MES\\backend\\ktg-mes-master\\ktg-mes\\target\\classes\\mapper\\pro\\ProWorkorderMapper.xml]\r\n### The error may involve com.ktg.mes.pro.mapper.ProWorkorderMapper.insertProWorkorder-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into pro_workorder          ( workorder_code,             workorder_name,                          order_source,                          product_id,             product_code,             product_name,             product_spc,             unit_of_measure,             quantity,                                                                                                                                               request_date,                                                    status,                                                                                           create_time )           values ( ?,             ?,                          ?,                          ?,             ?,             ?,             ?,             ?,             ?,                                                                                                                                               ?,                                                    ?,                                                                                           ? )\r\n### Cause: java.sql.SQLException: Field \'ancestors\' doesn\'t have a default value\n; Field \'ancestors\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'ancestors\' doesn\'t have a default value','2025-11-30 11:37:32'),(712,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/WORKORDER_CODE','127.0.0.1','内网IP','{ruleCode=WORKORDER_CODE}','\"MO202511300005\"',0,NULL,'2025-11-30 11:44:00'),(713,'生产工单',1,'com.ktg.mes.pro.controller.ProWorkorderController.add()','POST',1,'admin',NULL,'/mes/pro/workorder','127.0.0.1','内网IP','{\"productSpc\":\"10\",\"productName\":\"螺丝刀刀柄\",\"workorderId\":203,\"workorderName\":\"21312\",\"requestDate\":1762185600000,\"ancestors\":\"0\",\"orderSource\":\"客户订单\",\"quantity\":1.0,\"productId\":202,\"unitOfMeasure\":\"PCS\",\"params\":{},\"parentId\":0,\"createBy\":\"admin\",\"productCode\":\"IF2024110625\",\"workorderCode\":\"MO202511300005\",\"createTime\":1764474254167,\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-30 11:44:14'),(714,'完成生产工单',2,'com.ktg.mes.pro.controller.ProWorkorderController.finish()','PUT',1,'admin',NULL,'/mes/pro/workorder/200','127.0.0.1','内网IP','200','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-30 11:44:22'),(715,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/WORKORDER_CODE','127.0.0.1','内网IP','{ruleCode=WORKORDER_CODE}','\"MO202511300006\"',0,NULL,'2025-11-30 11:51:45'),(716,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/WORKORDER_CODE','127.0.0.1','内网IP','{ruleCode=WORKORDER_CODE}','\"MO202511300007\"',0,NULL,'2025-11-30 11:51:47'),(717,'生产工单',2,'com.ktg.mes.pro.controller.ProWorkorderController.edit()','PUT',1,'admin',NULL,'/mes/pro/workorder','127.0.0.1','内网IP','{\"remark\":\"\",\"productSpc\":\"10\",\"productName\":\"螺丝刀刀柄\",\"quantityChanged\":0.0,\"workorderId\":203,\"updateBy\":\"\",\"workorderName\":\"21312\",\"workorderType\":\"SELF\",\"requestDate\":1762185600000,\"ancestors\":\"0\",\"quantityProduced\":0.0,\"orderSource\":\"客户订单\",\"quantity\":1.0,\"productId\":202,\"quantityScheduled\":0.0,\"unitOfMeasure\":\"PCS\",\"updateTime\":1764474759173,\"params\":{},\"attr4\":0,\"parentId\":0,\"attr3\":0,\"createBy\":\"admin\",\"productCode\":\"IF2024110625\",\"workorderCode\":\"MO202511300005\",\"createTime\":1764474254000,\"status\":\"CONFIRMED\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-30 11:52:39'),(718,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/WORKORDER_CODE','127.0.0.1','内网IP','{ruleCode=WORKORDER_CODE}','\"MO202511300008\"',0,NULL,'2025-11-30 11:53:55'),(719,'生产工单',1,'com.ktg.mes.pro.controller.ProWorkorderController.add()','POST',1,'admin',NULL,'/mes/pro/workorder','127.0.0.1','内网IP','{\"productSpc\":\"10\",\"productName\":\"螺丝刀刀柄\",\"workorderId\":204,\"workorderName\":\"23123\",\"requestDate\":1764259200000,\"ancestors\":\"0\",\"orderSource\":\"客户订单\",\"quantity\":1.0,\"productId\":202,\"unitOfMeasure\":\"PCS\",\"params\":{},\"parentId\":0,\"createBy\":\"admin\",\"productCode\":\"IF2024110625\",\"workorderCode\":\"MO202511300008\",\"createTime\":1764474845998,\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-30 11:54:06'),(720,'生产工单',2,'com.ktg.mes.pro.controller.ProWorkorderController.edit()','PUT',1,'admin',NULL,'/mes/pro/workorder','127.0.0.1','内网IP','{\"remark\":\"\",\"productSpc\":\"10\",\"productName\":\"螺丝刀刀柄\",\"quantityChanged\":0.0,\"workorderId\":204,\"updateBy\":\"\",\"workorderName\":\"23123\",\"workorderType\":\"SELF\",\"requestDate\":1764259200000,\"ancestors\":\"0\",\"quantityProduced\":0.0,\"orderSource\":\"客户订单\",\"quantity\":1.0,\"productId\":202,\"quantityScheduled\":0.0,\"unitOfMeasure\":\"PCS\",\"updateTime\":1764475178111,\"params\":{},\"attr4\":0,\"parentId\":0,\"attr3\":0,\"createBy\":\"admin\",\"productCode\":\"IF2024110625\",\"workorderCode\":\"MO202511300008\",\"createTime\":1764474846000,\"status\":\"CONFIRMED\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-30 11:59:38'),(721,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/PROCESS_CODE','127.0.0.1','内网IP','{ruleCode=PROCESS_CODE}','\"PROCESS197\"',0,NULL,'2025-11-30 13:32:01'),(722,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/PROCESS_CODE','127.0.0.1','内网IP','{ruleCode=PROCESS_CODE}','\"PROCESS198\"',0,NULL,'2025-11-30 13:35:39'),(723,'工序设置',1,'com.ktg.mes.pro.controller.ProProcessController.add()','POST',1,'admin',NULL,'/mes/pro/process','127.0.0.1','内网IP','{\"params\":{},\"createBy\":\"admin\",\"processId\":202,\"processName\":\"test\",\"processCode\":\"PROCESS198\",\"attention\":\"123\",\"enableFlag\":\"Y\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-30 13:35:50'),(724,'生产工序内容',1,'com.ktg.mes.pro.controller.ProProcessContentController.add()','POST',1,'admin',NULL,'/mes/pro/processcontent','127.0.0.1','内网IP','{\"contentId\":202,\"contentText\":\"步骤1\",\"orderNum\":5,\"params\":{},\"createBy\":\"admin\",\"createTime\":1764481443725,\"processId\":202}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-30 13:44:03'),(725,'工序设置',2,'com.ktg.mes.pro.controller.ProProcessController.edit()','PUT',1,'admin',NULL,'/mes/pro/process','127.0.0.1','内网IP','{\"remark\":\"\",\"params\":{},\"attr4\":0,\"attr3\":0,\"createBy\":\"admin\",\"createTime\":1764480950000,\"processId\":202,\"processName\":\"test\",\"updateBy\":\"admin\",\"processCode\":\"PROCESS198\",\"attention\":\"123\",\"enableFlag\":\"Y\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-30 13:44:07'),(726,'生产工序内容',3,'com.ktg.mes.pro.controller.ProProcessContentController.remove()','DELETE',1,'admin',NULL,'/mes/pro/processcontent/202','127.0.0.1','内网IP','{contentIds=202}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-30 13:47:52'),(727,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/PROCESS_CODE','127.0.0.1','内网IP','{ruleCode=PROCESS_CODE}','\"PROCESS199\"',0,NULL,'2025-11-30 15:10:13'),(728,'工序设置',1,'com.ktg.mes.pro.controller.ProProcessController.add()','POST',1,'admin',NULL,'/mes/pro/process','127.0.0.1','内网IP','{\"remark\":\"测试工序\",\"params\":{},\"createBy\":\"admin\",\"processId\":203,\"processName\":\"test-1\",\"processCode\":\"PROCESS199\",\"attention\":\"test工序\",\"enableFlag\":\"Y\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-30 15:10:35'),(729,'生产工序内容',1,'com.ktg.mes.pro.controller.ProProcessContentController.add()','POST',1,'admin',NULL,'/mes/pro/processcontent','127.0.0.1','内网IP','{\"contentId\":203,\"contentText\":\"这是一个测试步骤\",\"orderNum\":5,\"params\":{},\"createBy\":\"admin\",\"createTime\":1764486685281,\"processId\":203}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-30 15:11:25'),(730,'工序设置',2,'com.ktg.mes.pro.controller.ProProcessController.edit()','PUT',1,'admin',NULL,'/mes/pro/process','127.0.0.1','内网IP','{\"remark\":\"测试工序\",\"params\":{},\"attr4\":0,\"attr3\":0,\"createBy\":\"admin\",\"createTime\":1764486635000,\"processId\":203,\"processName\":\"test-1\",\"updateBy\":\"admin\",\"processCode\":\"PROCESS199\",\"attention\":\"test工序\",\"enableFlag\":\"Y\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-30 15:11:28'),(731,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/WORKORDER_CODE','127.0.0.1','内网IP','{ruleCode=WORKORDER_CODE}','\"MO202511300009\"',0,NULL,'2025-11-30 15:13:02'),(732,'生产工单',1,'com.ktg.mes.pro.controller.ProWorkorderController.add()','POST',1,'admin',NULL,'/mes/pro/workorder','127.0.0.1','内网IP','{\"clientName\":\"张三\",\"productSpc\":\"200\",\"productName\":\"测试物料\",\"sourceCode\":\"1\",\"workorderId\":205,\"workorderName\":\"test工单\",\"requestDate\":1764777600000,\"ancestors\":\"0\",\"orderSource\":\"客户订单\",\"clientId\":200,\"quantity\":1.0,\"productId\":200,\"unitOfMeasure\":\"PCS\",\"batchCode\":\"1\",\"params\":{},\"parentId\":0,\"createBy\":\"admin\",\"productCode\":\"1001\",\"workorderCode\":\"MO202511300009\",\"createTime\":1764486811551,\"clientCode\":\"C00200\",\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-30 15:13:31'),(733,'生产工单',2,'com.ktg.mes.pro.controller.ProWorkorderController.edit()','PUT',1,'admin',NULL,'/mes/pro/workorder','127.0.0.1','内网IP','{\"clientName\":\"张三\",\"remark\":\"\",\"productSpc\":\"200\",\"productName\":\"测试物料\",\"quantityChanged\":0.0,\"sourceCode\":\"1\",\"workorderId\":205,\"updateBy\":\"\",\"workorderName\":\"test工单\",\"workorderType\":\"SELF\",\"requestDate\":1764777600000,\"ancestors\":\"0\",\"quantityProduced\":0.0,\"orderSource\":\"客户订单\",\"clientId\":200,\"quantity\":1.0,\"productId\":200,\"quantityScheduled\":0.0,\"unitOfMeasure\":\"PCS\",\"batchCode\":\"1\",\"updateTime\":1764486824198,\"params\":{},\"attr4\":0,\"parentId\":0,\"attr3\":0,\"createBy\":\"admin\",\"productCode\":\"1001\",\"workorderCode\":\"MO202511300009\",\"createTime\":1764486812000,\"clientCode\":\"C00200\",\"status\":\"CONFIRMED\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-30 15:13:44'),(734,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/pro_route_code','127.0.0.1','内网IP','{ruleCode=pro_route_code}',NULL,1,'未获取到指定类型:[pro_route_code]的业务编码生成规则','2025-11-30 15:56:23'),(735,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/pro_route_code','127.0.0.1','内网IP','{ruleCode=pro_route_code}',NULL,1,'未获取到指定类型:[pro_route_code]的业务编码生成规则','2025-11-30 15:56:27'),(736,'工艺路线工序',2,'com.ktg.mes.pro.controller.ProRouteProcessController.edit()','PUT',1,'admin',NULL,'/mes/pro/routeprocess','127.0.0.1','内网IP','{\"orderNum\":2,\"remark\":\"\",\"nextProcessName\":\"无\",\"recordId\":202,\"routeId\":201,\"processId\":201,\"processName\":\"半成品\",\"updateBy\":\"admin\",\"defaultPreTime\":4,\"updateTime\":1764489449846,\"params\":{},\"attr4\":0,\"attr3\":0,\"createBy\":\"\",\"isCheck\":\"N\",\"createTime\":1731057696000,\"keyFlag\":\"Y\",\"processCode\":\"PROCESS196\",\"nextProcessId\":0,\"colorCode\":\"#00AEF3\",\"linkType\":\"SF\",\"defaultSufTime\":1}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-30 15:57:29'),(737,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/ROUTE_CODE','127.0.0.1','内网IP','{ruleCode=ROUTE_CODE}','\"R1125\"',0,NULL,'2025-11-30 16:03:26'),(738,'工艺路线',1,'com.ktg.mes.pro.controller.ProRouteController.add()','POST',1,'admin',NULL,'/mes/pro/proroute','127.0.0.1','内网IP','{\"routeCode\":\"R1125\",\"remark\":\"测试路线1\",\"params\":{},\"routeDesc\":\"测试路线1\",\"routeName\":\"test-1\",\"createBy\":\"admin\",\"routeId\":202,\"enableFlag\":\"Y\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-30 16:03:42'),(739,'工艺路线工序',1,'com.ktg.mes.pro.controller.ProRouteProcessController.add()','POST',1,'admin',NULL,'/mes/pro/routeprocess','127.0.0.1','内网IP','{\"orderNum\":1,\"routeId\":202,\"processId\":202,\"processName\":\"test\",\"defaultPreTime\":0,\"params\":{},\"createBy\":\"admin\",\"isCheck\":\"N\",\"createTime\":1764490646255,\"keyFlag\":\"N\",\"processCode\":\"PROCESS198\",\"colorCode\":\"#409EFF\",\"defaultSufTime\":0}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'next_process_id\' doesn\'t have a default value\r\n### The error may exist in file [D:\\programs\\MES\\backend\\ktg-mes-master\\ktg-mes\\target\\classes\\mapper\\pro\\ProRouteProcessMapper.xml]\r\n### The error may involve com.ktg.mes.pro.mapper.ProRouteProcessMapper.insertProRouteProcess-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into pro_route_process          ( route_id,             process_id,             process_code,             process_name,             order_num,                                                                 default_pre_time,             default_suf_time,             color_code,             key_flag,             is_check,                                                                              create_by,             create_time )           values ( ?,             ?,             ?,             ?,             ?,                                                                 ?,             ?,             ?,             ?,             ?,                                                                              ?,             ? )\r\n### Cause: java.sql.SQLException: Field \'next_process_id\' doesn\'t have a default value\n; Field \'next_process_id\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'next_process_id\' doesn\'t have a default value','2025-11-30 16:17:26'),(740,'工艺路线工序',1,'com.ktg.mes.pro.controller.ProRouteProcessController.add()','POST',1,'admin',NULL,'/mes/pro/routeprocess','127.0.0.1','内网IP','{\"orderNum\":1,\"nextProcessName\":\"test-1\",\"recordId\":203,\"routeId\":202,\"processId\":203,\"processName\":\"test-1\",\"defaultPreTime\":2,\"params\":{},\"nextProcessCode\":\"PROCESS199\",\"createBy\":\"admin\",\"isCheck\":\"N\",\"createTime\":1764491054794,\"keyFlag\":\"N\",\"processCode\":\"PROCESS199\",\"nextProcessId\":203,\"colorCode\":\"#409EFF\",\"defaultSufTime\":0}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-30 16:24:14'),(741,'工艺路线工序',1,'com.ktg.mes.pro.controller.ProRouteProcessController.add()','POST',1,'admin',NULL,'/mes/pro/routeprocess','127.0.0.1','内网IP','{\"orderNum\":2,\"nextProcessName\":\"半成品\",\"routeId\":202,\"processId\":201,\"processName\":\"半成品\",\"defaultPreTime\":5,\"params\":{},\"nextProcessCode\":\"PROCESS196\",\"createBy\":\"admin\",\"isCheck\":\"N\",\"createTime\":1764491073310,\"keyFlag\":\"N\",\"processCode\":\"PROCESS196\",\"nextProcessId\":201,\"colorCode\":\"rgba(64, 255, 99, 1)\",\"defaultSufTime\":0}',NULL,1,'\r\n### Error updating database.  Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'color_code\' at row 1\r\n### The error may exist in file [D:\\programs\\MES\\backend\\ktg-mes-master\\ktg-mes\\target\\classes\\mapper\\pro\\ProRouteProcessMapper.xml]\r\n### The error may involve com.ktg.mes.pro.mapper.ProRouteProcessMapper.insertProRouteProcess-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into pro_route_process          ( route_id,             process_id,             process_code,             process_name,             order_num,             next_process_id,             next_process_code,             next_process_name,                          default_pre_time,             default_suf_time,             color_code,             key_flag,             is_check,                                                                              create_by,             create_time )           values ( ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,                          ?,             ?,             ?,             ?,             ?,                                                                              ?,             ? )\r\n### Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'color_code\' at row 1\n; Data truncation: Data too long for column \'color_code\' at row 1; nested exception is com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'color_code\' at row 1','2025-11-30 16:24:33'),(742,'工艺路线工序',1,'com.ktg.mes.pro.controller.ProRouteProcessController.add()','POST',1,'admin',NULL,'/mes/pro/routeprocess','127.0.0.1','内网IP','{\"orderNum\":2,\"nextProcessName\":\"半成品\",\"routeId\":202,\"processId\":201,\"processName\":\"半成品\",\"defaultPreTime\":5,\"params\":{},\"nextProcessCode\":\"PROCESS196\",\"createBy\":\"admin\",\"isCheck\":\"N\",\"createTime\":1764491075457,\"keyFlag\":\"N\",\"processCode\":\"PROCESS196\",\"nextProcessId\":201,\"colorCode\":\"rgba(64, 255, 99, 1)\",\"defaultSufTime\":0}',NULL,1,'\r\n### Error updating database.  Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'color_code\' at row 1\r\n### The error may exist in file [D:\\programs\\MES\\backend\\ktg-mes-master\\ktg-mes\\target\\classes\\mapper\\pro\\ProRouteProcessMapper.xml]\r\n### The error may involve com.ktg.mes.pro.mapper.ProRouteProcessMapper.insertProRouteProcess-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into pro_route_process          ( route_id,             process_id,             process_code,             process_name,             order_num,             next_process_id,             next_process_code,             next_process_name,                          default_pre_time,             default_suf_time,             color_code,             key_flag,             is_check,                                                                              create_by,             create_time )           values ( ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,                          ?,             ?,             ?,             ?,             ?,                                                                              ?,             ? )\r\n### Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'color_code\' at row 1\n; Data truncation: Data too long for column \'color_code\' at row 1; nested exception is com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'color_code\' at row 1','2025-11-30 16:24:35'),(743,'工艺路线工序',1,'com.ktg.mes.pro.controller.ProRouteProcessController.add()','POST',1,'admin',NULL,'/mes/pro/routeprocess','127.0.0.1','内网IP','{\"orderNum\":2,\"nextProcessName\":\"半成品\",\"routeId\":202,\"processId\":202,\"processName\":\"test\",\"defaultPreTime\":5,\"params\":{},\"nextProcessCode\":\"PROCESS196\",\"createBy\":\"admin\",\"isCheck\":\"N\",\"createTime\":1764491091799,\"keyFlag\":\"N\",\"processCode\":\"PROCESS198\",\"nextProcessId\":201,\"colorCode\":\"rgba(64, 255, 99, 1)\",\"defaultSufTime\":0}',NULL,1,'\r\n### Error updating database.  Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'color_code\' at row 1\r\n### The error may exist in file [D:\\programs\\MES\\backend\\ktg-mes-master\\ktg-mes\\target\\classes\\mapper\\pro\\ProRouteProcessMapper.xml]\r\n### The error may involve com.ktg.mes.pro.mapper.ProRouteProcessMapper.insertProRouteProcess-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into pro_route_process          ( route_id,             process_id,             process_code,             process_name,             order_num,             next_process_id,             next_process_code,             next_process_name,                          default_pre_time,             default_suf_time,             color_code,             key_flag,             is_check,                                                                              create_by,             create_time )           values ( ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,                          ?,             ?,             ?,             ?,             ?,                                                                              ?,             ? )\r\n### Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'color_code\' at row 1\n; Data truncation: Data too long for column \'color_code\' at row 1; nested exception is com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'color_code\' at row 1','2025-11-30 16:24:51'),(744,'工艺路线工序',1,'com.ktg.mes.pro.controller.ProRouteProcessController.add()','POST',1,'admin',NULL,'/mes/pro/routeprocess','127.0.0.1','内网IP','{\"orderNum\":2,\"nextProcessName\":\"半成品\",\"routeId\":202,\"processId\":202,\"processName\":\"test\",\"defaultPreTime\":5,\"params\":{},\"nextProcessCode\":\"PROCESS196\",\"createBy\":\"admin\",\"isCheck\":\"N\",\"createTime\":1764491258629,\"keyFlag\":\"N\",\"processCode\":\"PROCESS198\",\"nextProcessId\":201,\"colorCode\":\"rgba(64, 255, 99, 1)\",\"defaultSufTime\":0}',NULL,1,'\r\n### Error updating database.  Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'color_code\' at row 1\r\n### The error may exist in file [D:\\programs\\MES\\backend\\ktg-mes-master\\ktg-mes\\target\\classes\\mapper\\pro\\ProRouteProcessMapper.xml]\r\n### The error may involve com.ktg.mes.pro.mapper.ProRouteProcessMapper.insertProRouteProcess-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into pro_route_process          ( route_id,             process_id,             process_code,             process_name,             order_num,             next_process_id,             next_process_code,             next_process_name,                          default_pre_time,             default_suf_time,             color_code,             key_flag,             is_check,                                                                              create_by,             create_time )           values ( ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,                          ?,             ?,             ?,             ?,             ?,                                                                              ?,             ? )\r\n### Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'color_code\' at row 1\n; Data truncation: Data too long for column \'color_code\' at row 1; nested exception is com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'color_code\' at row 1','2025-11-30 16:27:38'),(745,'工艺路线工序',1,'com.ktg.mes.pro.controller.ProRouteProcessController.add()','POST',1,'admin',NULL,'/mes/pro/routeprocess','127.0.0.1','内网IP','{\"orderNum\":2,\"routeId\":202,\"processId\":202,\"processName\":\"test\",\"defaultPreTime\":0,\"params\":{},\"createBy\":\"admin\",\"isCheck\":\"N\",\"createTime\":1764491277623,\"keyFlag\":\"N\",\"processCode\":\"PROCESS198\",\"colorCode\":\"#427846\",\"defaultSufTime\":0}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'next_process_id\' doesn\'t have a default value\r\n### The error may exist in file [D:\\programs\\MES\\backend\\ktg-mes-master\\ktg-mes\\target\\classes\\mapper\\pro\\ProRouteProcessMapper.xml]\r\n### The error may involve com.ktg.mes.pro.mapper.ProRouteProcessMapper.insertProRouteProcess-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into pro_route_process          ( route_id,             process_id,             process_code,             process_name,             order_num,                                                                 default_pre_time,             default_suf_time,             color_code,             key_flag,             is_check,                                                                              create_by,             create_time )           values ( ?,             ?,             ?,             ?,             ?,                                                                 ?,             ?,             ?,             ?,             ?,                                                                              ?,             ? )\r\n### Cause: java.sql.SQLException: Field \'next_process_id\' doesn\'t have a default value\n; Field \'next_process_id\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'next_process_id\' doesn\'t have a default value','2025-11-30 16:27:57'),(746,'工艺路线工序',2,'com.ktg.mes.pro.controller.ProRouteProcessController.edit()','PUT',1,'admin',NULL,'/mes/pro/routeprocess','127.0.0.1','内网IP','{\"orderNum\":1,\"remark\":\"\",\"nextProcessName\":\"test-1\",\"recordId\":203,\"routeId\":202,\"processId\":203,\"processName\":\"test-1\",\"updateBy\":\"admin\",\"defaultPreTime\":2,\"updateTime\":1764491333421,\"params\":{},\"attr4\":0,\"attr3\":0,\"nextProcessCode\":\"PROCESS199\",\"createBy\":\"admin\",\"isCheck\":\"N\",\"createTime\":1764491055000,\"keyFlag\":\"N\",\"processCode\":\"PROCESS199\",\"nextProcessId\":203,\"colorCode\":\"#40FF50\",\"linkType\":\"SS\",\"defaultSufTime\":0}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-30 16:28:53'),(747,'工艺路线工序',1,'com.ktg.mes.pro.controller.ProRouteProcessController.add()','POST',1,'admin',NULL,'/mes/pro/routeprocess','127.0.0.1','内网IP','{\"orderNum\":2,\"routeId\":202,\"processId\":202,\"processName\":\"test\",\"defaultPreTime\":0,\"params\":{},\"createBy\":\"admin\",\"isCheck\":\"N\",\"createTime\":1764491347251,\"keyFlag\":\"N\",\"processCode\":\"PROCESS198\",\"colorCode\":\"#B7C913\",\"defaultSufTime\":0}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'next_process_id\' doesn\'t have a default value\r\n### The error may exist in file [D:\\programs\\MES\\backend\\ktg-mes-master\\ktg-mes\\target\\classes\\mapper\\pro\\ProRouteProcessMapper.xml]\r\n### The error may involve com.ktg.mes.pro.mapper.ProRouteProcessMapper.insertProRouteProcess-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into pro_route_process          ( route_id,             process_id,             process_code,             process_name,             order_num,                                                                 default_pre_time,             default_suf_time,             color_code,             key_flag,             is_check,                                                                              create_by,             create_time )           values ( ?,             ?,             ?,             ?,             ?,                                                                 ?,             ?,             ?,             ?,             ?,                                                                              ?,             ? )\r\n### Cause: java.sql.SQLException: Field \'next_process_id\' doesn\'t have a default value\n; Field \'next_process_id\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'next_process_id\' doesn\'t have a default value','2025-11-30 16:29:07'),(748,'工艺路线工序',1,'com.ktg.mes.pro.controller.ProRouteProcessController.add()','POST',1,'admin',NULL,'/mes/pro/routeprocess','127.0.0.1','内网IP','{\"orderNum\":2,\"routeId\":202,\"processId\":202,\"processName\":\"test\",\"defaultPreTime\":0,\"params\":{},\"createBy\":\"admin\",\"isCheck\":\"N\",\"createTime\":1764491363027,\"keyFlag\":\"N\",\"processCode\":\"PROCESS198\",\"colorCode\":\"#B7C913\",\"defaultSufTime\":0}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'next_process_id\' doesn\'t have a default value\r\n### The error may exist in file [D:\\programs\\MES\\backend\\ktg-mes-master\\ktg-mes\\target\\classes\\mapper\\pro\\ProRouteProcessMapper.xml]\r\n### The error may involve com.ktg.mes.pro.mapper.ProRouteProcessMapper.insertProRouteProcess-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into pro_route_process          ( route_id,             process_id,             process_code,             process_name,             order_num,                                                                 default_pre_time,             default_suf_time,             color_code,             key_flag,             is_check,                                                                              create_by,             create_time )           values ( ?,             ?,             ?,             ?,             ?,                                                                 ?,             ?,             ?,             ?,             ?,                                                                              ?,             ? )\r\n### Cause: java.sql.SQLException: Field \'next_process_id\' doesn\'t have a default value\n; Field \'next_process_id\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'next_process_id\' doesn\'t have a default value','2025-11-30 16:29:23'),(749,'工艺路线工序',1,'com.ktg.mes.pro.controller.ProRouteProcessController.add()','POST',1,'admin',NULL,'/mes/pro/routeprocess','127.0.0.1','内网IP','{\"orderNum\":2,\"recordId\":204,\"routeId\":202,\"processId\":202,\"processName\":\"test\",\"defaultPreTime\":0,\"params\":{},\"createBy\":\"admin\",\"isCheck\":\"N\",\"createTime\":1764492601950,\"keyFlag\":\"N\",\"processCode\":\"PROCESS198\",\"colorCode\":\"#4EC527\",\"defaultSufTime\":0}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-30 16:50:02'),(750,'工艺路线',2,'com.ktg.mes.pro.controller.ProRouteController.edit()','PUT',1,'admin',NULL,'/mes/pro/proroute','127.0.0.1','内网IP','{\"routeCode\":\"R1125\",\"remark\":\"测试路线1\",\"params\":{},\"routeDesc\":\"测试路线1\",\"attr4\":0,\"attr3\":0,\"routeName\":\"test-1\",\"createBy\":\"admin\",\"routeId\":202,\"createTime\":1764489822000,\"updateBy\":\"admin\",\"enableFlag\":\"Y\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-30 16:50:04'),(751,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/WORKORDER_CODE','127.0.0.1','内网IP','{ruleCode=WORKORDER_CODE}','\"MO202511300010\"',0,NULL,'2025-11-30 18:57:38'),(752,'生产工单',1,'com.ktg.mes.pro.controller.ProWorkorderController.add()','POST',1,'admin',NULL,'/mes/pro/workorder','127.0.0.1','内网IP','{\"clientName\":\"张三\",\"productSpc\":\"200\",\"productName\":\"测试物料\",\"workorderId\":206,\"workorderName\":\"test-2\",\"requestDate\":1762272000000,\"ancestors\":\"0\",\"orderSource\":\"客户订单\",\"clientId\":200,\"quantity\":5.0,\"productId\":200,\"unitOfMeasure\":\"PCS\",\"batchCode\":\"2\",\"params\":{},\"parentId\":0,\"createBy\":\"admin\",\"productCode\":\"1001\",\"workorderCode\":\"MO202511300010\",\"createTime\":1764500280239,\"clientCode\":\"C00200\",\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-30 18:58:00'),(753,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/WORKORDER_CODE','127.0.0.1','内网IP','{ruleCode=WORKORDER_CODE}','\"MO202511300011\"',0,NULL,'2025-11-30 18:58:03'),(754,'生产工单',1,'com.ktg.mes.pro.controller.ProWorkorderController.add()','POST',1,'admin',NULL,'/mes/pro/workorder','127.0.0.1','内网IP','{\"clientName\":\"张三\",\"productSpc\":\"100\",\"productName\":\"铁板\",\"workorderId\":207,\"workorderName\":\"test-2\",\"workorderType\":\"SELF\",\"requestDate\":1762272000000,\"ancestors\":\"0\",\"orderSource\":\"客户订单\",\"clientId\":200,\"quantity\":1.0,\"productId\":201,\"unitOfMeasure\":\"mm\",\"batchCode\":\"1\",\"params\":{},\"parentId\":206,\"createBy\":\"admin\",\"productCode\":\"IF2024110635\",\"workorderCode\":\"MO202511300011\",\"createTime\":1764500314249,\"clientCode\":\"C00200\",\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-30 18:58:34'),(755,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/WORKORDER_CODE','127.0.0.1','内网IP','{ruleCode=WORKORDER_CODE}','\"MO202511300012\"',0,NULL,'2025-11-30 19:02:13'),(756,'生产工单',1,'com.ktg.mes.pro.controller.ProWorkorderController.add()','POST',1,'admin',NULL,'/mes/pro/workorder','127.0.0.1','内网IP','{\"clientName\":\"张三\",\"productSpc\":\"100\",\"productName\":\"铁板\",\"workorderId\":208,\"workorderName\":\"123\",\"workorderType\":\"SELF\",\"requestDate\":1762272000000,\"ancestors\":\"0\",\"orderSource\":\"客户订单\",\"clientId\":200,\"quantity\":1.0,\"productId\":201,\"unitOfMeasure\":\"mm\",\"params\":{},\"parentId\":207,\"createBy\":\"admin\",\"productCode\":\"IF2024110635\",\"workorderCode\":\"MO202511300012\",\"createTime\":1764500544319,\"clientCode\":\"C00200\",\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-30 19:02:24'),(757,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/WORKORDER_CODE','127.0.0.1','内网IP','{ruleCode=WORKORDER_CODE}','\"MO202511300013\"',0,NULL,'2025-11-30 19:05:03'),(758,'生产工单',1,'com.ktg.mes.pro.controller.ProWorkorderController.add()','POST',1,'admin',NULL,'/mes/pro/workorder','127.0.0.1','内网IP','{\"clientName\":\"张三\",\"productSpc\":\"100\",\"productName\":\"铁板\",\"workorderId\":209,\"workorderName\":\"215\",\"workorderType\":\"SELF\",\"requestDate\":1762272000000,\"ancestors\":\"0\",\"orderSource\":\"客户订单\",\"clientId\":200,\"quantity\":1.0,\"productId\":201,\"unitOfMeasure\":\"mm\",\"params\":{},\"parentId\":208,\"createBy\":\"admin\",\"productCode\":\"IF2024110635\",\"workorderCode\":\"MO202511300013\",\"createTime\":1764500712729,\"clientCode\":\"C00200\",\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-30 19:05:12'),(759,'生产工单',3,'com.ktg.mes.pro.controller.ProWorkorderController.remove()','DELETE',1,'admin',NULL,'/mes/pro/workorder/208','127.0.0.1','内网IP','{workorderIds=208}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-30 19:06:06'),(760,'生产工单',3,'com.ktg.mes.pro.controller.ProWorkorderController.remove()','DELETE',1,'admin',NULL,'/mes/pro/workorder/206','127.0.0.1','内网IP','{workorderIds=206}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-30 19:06:12'),(761,'生产工单',3,'com.ktg.mes.pro.controller.ProWorkorderController.remove()','DELETE',1,'admin',NULL,'/mes/pro/workorder/207','127.0.0.1','内网IP','{workorderIds=207}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-30 19:06:14'),(762,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/WORKORDER_CODE','127.0.0.1','内网IP','{ruleCode=WORKORDER_CODE}','\"MO202511300014\"',0,NULL,'2025-11-30 19:06:17'),(763,'生产工单',1,'com.ktg.mes.pro.controller.ProWorkorderController.add()','POST',1,'admin',NULL,'/mes/pro/workorder','127.0.0.1','内网IP','{\"clientName\":\"张三\",\"productSpc\":\"100\",\"productName\":\"铁板\",\"workorderId\":210,\"workorderName\":\"4656\",\"workorderType\":\"SELF\",\"requestDate\":1762185600000,\"ancestors\":\"0\",\"orderSource\":\"客户订单\",\"clientId\":200,\"quantity\":1.0,\"productId\":201,\"unitOfMeasure\":\"mm\",\"params\":{},\"parentId\":209,\"createBy\":\"admin\",\"productCode\":\"IF2024110635\",\"workorderCode\":\"MO202511300014\",\"createTime\":1764500786906,\"clientCode\":\"C00200\",\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-30 19:06:26'),(764,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/WORKORDER_CODE','127.0.0.1','内网IP','{ruleCode=WORKORDER_CODE}','\"MO202511300015\"',0,NULL,'2025-11-30 19:06:33'),(765,'生产工单',1,'com.ktg.mes.pro.controller.ProWorkorderController.add()','POST',1,'admin',NULL,'/mes/pro/workorder','127.0.0.1','内网IP','{\"clientName\":\"张三\",\"productSpc\":\"10\",\"productName\":\"螺丝刀刀柄\",\"workorderId\":211,\"workorderName\":\"56\",\"workorderType\":\"SELF\",\"requestDate\":1762185600000,\"ancestors\":\"0\",\"orderSource\":\"客户订单\",\"clientId\":200,\"quantity\":1.0,\"productId\":202,\"unitOfMeasure\":\"PCS\",\"params\":{},\"parentId\":210,\"createBy\":\"admin\",\"productCode\":\"IF2024110625\",\"workorderCode\":\"MO202511300015\",\"createTime\":1764500810332,\"clientCode\":\"C00200\",\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-30 19:06:50'),(766,'生产工单',3,'com.ktg.mes.pro.controller.ProWorkorderController.remove()','DELETE',1,'admin',NULL,'/mes/pro/workorder/211','127.0.0.1','内网IP','{workorderIds=211}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-30 19:09:30'),(767,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/WORKORDER_CODE','127.0.0.1','内网IP','{ruleCode=WORKORDER_CODE}','\"MO202511300016\"',0,NULL,'2025-11-30 19:09:33'),(768,'生产工单',1,'com.ktg.mes.pro.controller.ProWorkorderController.add()','POST',1,'admin',NULL,'/mes/pro/workorder','127.0.0.1','内网IP','{\"clientName\":\"张三\",\"productSpc\":\"10\",\"productName\":\"螺丝刀刀柄\",\"workorderId\":212,\"workorderName\":\"4895\",\"workorderType\":\"SELF\",\"requestDate\":1762185600000,\"ancestors\":\"0\",\"orderSource\":\"客户订单\",\"clientId\":200,\"quantity\":1.0,\"productId\":202,\"unitOfMeasure\":\"PCS\",\"params\":{},\"parentId\":210,\"createBy\":\"admin\",\"productCode\":\"IF2024110625\",\"workorderCode\":\"MO202511300016\",\"createTime\":1764500982042,\"clientCode\":\"C00200\",\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-30 19:09:42'),(769,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/WORKORDER_CODE','127.0.0.1','内网IP','{ruleCode=WORKORDER_CODE}','\"MO202511300017\"',0,NULL,'2025-11-30 19:09:50'),(770,'生产工单',1,'com.ktg.mes.pro.controller.ProWorkorderController.add()','POST',1,'admin',NULL,'/mes/pro/workorder','127.0.0.1','内网IP','{\"clientName\":\"张三\",\"productSpc\":\"100\",\"productName\":\"铁板\",\"workorderId\":213,\"workorderName\":\"0501\",\"workorderType\":\"SELF\",\"requestDate\":1762099200000,\"ancestors\":\"0\",\"orderSource\":\"客户订单\",\"clientId\":200,\"quantity\":1.0,\"productId\":201,\"unitOfMeasure\":\"mm\",\"params\":{},\"parentId\":209,\"createBy\":\"admin\",\"productCode\":\"IF2024110635\",\"workorderCode\":\"MO202511300017\",\"createTime\":1764500998305,\"clientCode\":\"C00200\",\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-30 19:09:58'),(771,'生产工单',3,'com.ktg.mes.pro.controller.ProWorkorderController.remove()','DELETE',1,'admin',NULL,'/mes/pro/workorder/212','127.0.0.1','内网IP','{workorderIds=212}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-30 19:10:05'),(772,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/WORKORDER_CODE','127.0.0.1','内网IP','{ruleCode=WORKORDER_CODE}','\"MO202511300018\"',0,NULL,'2025-11-30 19:12:09'),(773,'生产工单',1,'com.ktg.mes.pro.controller.ProWorkorderController.add()','POST',1,'admin',NULL,'/mes/pro/workorder','127.0.0.1','内网IP','{\"productSpc\":\"100\",\"productName\":\"铁板\",\"workorderId\":214,\"workorderName\":\"841\",\"requestDate\":1762272000000,\"ancestors\":\"0\",\"orderSource\":\"客户订单\",\"quantity\":1.0,\"productId\":201,\"unitOfMeasure\":\"mm\",\"params\":{},\"parentId\":0,\"createBy\":\"admin\",\"productCode\":\"IF2024110635\",\"workorderCode\":\"MO202511300018\",\"createTime\":1764501139267,\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-30 19:12:19'),(774,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/WORKORDER_CODE','127.0.0.1','内网IP','{ruleCode=WORKORDER_CODE}','\"MO202511300019\"',0,NULL,'2025-11-30 19:12:23'),(775,'生产工单',1,'com.ktg.mes.pro.controller.ProWorkorderController.add()','POST',1,'admin',NULL,'/mes/pro/workorder','127.0.0.1','内网IP','{\"productSpc\":\"100\",\"productName\":\"铁板\",\"workorderId\":215,\"workorderName\":\"481\",\"requestDate\":1763049600000,\"ancestors\":\"0\",\"orderSource\":\"客户订单\",\"quantity\":1.0,\"productId\":201,\"unitOfMeasure\":\"mm\",\"params\":{},\"parentId\":0,\"createBy\":\"admin\",\"productCode\":\"IF2024110635\",\"workorderCode\":\"MO202511300019\",\"createTime\":1764501151058,\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-30 19:12:31'),(776,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/WORKORDER_CODE','127.0.0.1','内网IP','{ruleCode=WORKORDER_CODE}','\"MO202511300020\"',0,NULL,'2025-11-30 19:12:35'),(777,'生产工单',1,'com.ktg.mes.pro.controller.ProWorkorderController.add()','POST',1,'admin',NULL,'/mes/pro/workorder','127.0.0.1','内网IP','{\"productSpc\":\"100\",\"productName\":\"铁板\",\"workorderId\":216,\"workorderName\":\"741\",\"requestDate\":1762185600000,\"ancestors\":\"0\",\"orderSource\":\"客户订单\",\"quantity\":1.0,\"productId\":201,\"unitOfMeasure\":\"mm\",\"params\":{},\"parentId\":0,\"createBy\":\"admin\",\"productCode\":\"IF2024110635\",\"workorderCode\":\"MO202511300020\",\"createTime\":1764501163406,\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-30 19:12:43'),(778,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/WORKORDER_CODE','127.0.0.1','内网IP','{ruleCode=WORKORDER_CODE}','\"MO202511300021\"',0,NULL,'2025-11-30 19:13:20'),(779,'生产工单',1,'com.ktg.mes.pro.controller.ProWorkorderController.add()','POST',1,'admin',NULL,'/mes/pro/workorder','127.0.0.1','内网IP','{\"clientName\":\"张三\",\"productSpc\":\"100\",\"productName\":\"铁板\",\"workorderId\":217,\"workorderName\":\"第3层\",\"workorderType\":\"SELF\",\"requestDate\":1762963200000,\"ancestors\":\"0\",\"orderSource\":\"客户订单\",\"clientId\":200,\"quantity\":1.0,\"productId\":201,\"unitOfMeasure\":\"mm\",\"params\":{},\"parentId\":210,\"createBy\":\"admin\",\"productCode\":\"IF2024110635\",\"workorderCode\":\"MO202511300021\",\"createTime\":1764501215678,\"clientCode\":\"C00200\",\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-30 19:13:35'),(780,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/WORKORDER_CODE','127.0.0.1','内网IP','{ruleCode=WORKORDER_CODE}','\"MO202511300022\"',0,NULL,'2025-11-30 19:13:39'),(781,'生产工单',1,'com.ktg.mes.pro.controller.ProWorkorderController.add()','POST',1,'admin',NULL,'/mes/pro/workorder','127.0.0.1','内网IP','{\"clientName\":\"张三\",\"productSpc\":\"100\",\"productName\":\"铁板\",\"workorderId\":218,\"workorderName\":\"第4层\",\"workorderType\":\"SELF\",\"requestDate\":1762963200000,\"ancestors\":\"0\",\"orderSource\":\"客户订单\",\"clientId\":200,\"quantity\":1.0,\"productId\":201,\"unitOfMeasure\":\"mm\",\"params\":{},\"parentId\":217,\"createBy\":\"admin\",\"productCode\":\"IF2024110635\",\"workorderCode\":\"MO202511300022\",\"createTime\":1764501231210,\"clientCode\":\"C00200\",\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-30 19:13:51'),(782,'生产工单',2,'com.ktg.mes.pro.controller.ProWorkorderController.edit()','PUT',1,'admin',NULL,'/mes/pro/workorder','127.0.0.1','内网IP','{\"clientName\":\"张三\",\"remark\":\"\",\"productSpc\":\"100\",\"productName\":\"铁板\",\"quantityChanged\":0.0,\"workorderId\":210,\"updateBy\":\"\",\"workorderName\":\"第2层\",\"workorderType\":\"SELF\",\"requestDate\":1762185600000,\"ancestors\":\"0\",\"quantityProduced\":0.0,\"orderSource\":\"客户订单\",\"clientId\":200,\"quantity\":1.0,\"productId\":201,\"quantityScheduled\":0.0,\"unitOfMeasure\":\"mm\",\"updateTime\":1764501266874,\"params\":{},\"attr4\":0,\"parentId\":209,\"attr3\":0,\"createBy\":\"admin\",\"productCode\":\"IF2024110635\",\"workorderCode\":\"MO202511300014\",\"createTime\":1764500787000,\"clientCode\":\"C00200\",\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-30 19:14:26'),(783,'生产工单',3,'com.ktg.mes.pro.controller.ProWorkorderController.remove()','DELETE',1,'admin',NULL,'/mes/pro/workorder/213','127.0.0.1','内网IP','{workorderIds=213}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-30 19:14:31'),(784,'生产工单',3,'com.ktg.mes.pro.controller.ProWorkorderController.remove()','DELETE',1,'admin',NULL,'/mes/pro/workorder/218','127.0.0.1','内网IP','{workorderIds=218}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-30 19:21:13'),(785,'生产工单',2,'com.ktg.mes.pro.controller.ProWorkorderController.edit()','PUT',1,'admin',NULL,'/mes/pro/workorder','127.0.0.1','内网IP','{\"clientName\":\"张三\",\"remark\":\"\",\"productSpc\":\"100\",\"productName\":\"铁板\",\"quantityChanged\":0.0,\"workorderId\":209,\"updateBy\":\"\",\"workorderName\":\"215\",\"workorderType\":\"SELF\",\"requestDate\":1762272000000,\"ancestors\":\"0\",\"quantityProduced\":0.0,\"orderSource\":\"客户订单\",\"clientId\":200,\"quantity\":1.0,\"productId\":201,\"quantityScheduled\":0.0,\"unitOfMeasure\":\"mm\",\"updateTime\":1764505795948,\"params\":{},\"attr4\":0,\"parentId\":0,\"attr3\":0,\"createBy\":\"admin\",\"productCode\":\"IF2024110635\",\"workorderCode\":\"MO202511300013\",\"createTime\":1764500713000,\"clientCode\":\"C00200\",\"status\":\"CONFIRMED\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-30 20:29:55'),(786,'生产工单',2,'com.ktg.mes.pro.controller.ProWorkorderController.edit()','PUT',1,'admin',NULL,'/mes/pro/workorder','127.0.0.1','内网IP','{\"clientName\":\"张三\",\"remark\":\"\",\"productSpc\":\"100\",\"productName\":\"铁板\",\"quantityChanged\":0.0,\"workorderId\":210,\"updateBy\":\"\",\"workorderName\":\"第2层\",\"workorderType\":\"SELF\",\"requestDate\":1762185600000,\"ancestors\":\"0\",\"quantityProduced\":0.0,\"orderSource\":\"客户订单\",\"clientId\":200,\"quantity\":1.0,\"productId\":201,\"quantityScheduled\":0.0,\"unitOfMeasure\":\"mm\",\"updateTime\":1764505798062,\"params\":{},\"attr4\":0,\"parentId\":209,\"attr3\":0,\"createBy\":\"admin\",\"productCode\":\"IF2024110635\",\"workorderCode\":\"MO202511300014\",\"createTime\":1764500787000,\"clientCode\":\"C00200\",\"status\":\"CONFIRMED\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-30 20:29:58'),(787,'生产工单',2,'com.ktg.mes.pro.controller.ProWorkorderController.edit()','PUT',1,'admin',NULL,'/mes/pro/workorder','127.0.0.1','内网IP','{\"clientName\":\"张三\",\"remark\":\"\",\"productSpc\":\"100\",\"productName\":\"铁板\",\"quantityChanged\":0.0,\"workorderId\":217,\"updateBy\":\"\",\"workorderName\":\"第3层\",\"workorderType\":\"SELF\",\"requestDate\":1762963200000,\"ancestors\":\"0\",\"quantityProduced\":0.0,\"orderSource\":\"客户订单\",\"clientId\":200,\"quantity\":1.0,\"productId\":201,\"quantityScheduled\":0.0,\"unitOfMeasure\":\"mm\",\"updateTime\":1764505800110,\"params\":{},\"attr4\":0,\"parentId\":210,\"attr3\":0,\"createBy\":\"admin\",\"productCode\":\"IF2024110635\",\"workorderCode\":\"MO202511300021\",\"createTime\":1764501216000,\"clientCode\":\"C00200\",\"status\":\"CONFIRMED\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-30 20:30:00'),(788,'生产任务',1,'com.ktg.mes.pro.controller.ProTaskController.add()','POST',1,'admin',NULL,'/mes/pro/protask','127.0.0.1','内网IP','{\"duration\":16,\"workstationCode\":\"WS0120\",\"routeId\":200,\"workorderId\":209,\"processId\":200,\"workstationId\":200,\"quantity\":1,\"params\":{},\"createBy\":\"admin\",\"createTime\":1764505837847}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'task_code\' doesn\'t have a default value\r\n### The error may exist in file [D:\\programs\\MES\\backend\\ktg-mes-master\\ktg-mes\\target\\classes\\mapper\\pro\\ProTaskMapper.xml]\r\n### The error may involve com.ktg.mes.pro.mapper.ProTaskMapper.insertProTask-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into pro_task          ( workorder_id,                                       workstation_id,             workstation_code,                          route_id,                          process_id,                                                                                                        quantity,                                                                                                                                  duration,                                                                                                                                  create_by,             create_time )           values ( ?,                                       ?,             ?,                          ?,                          ?,                                                                                                        ?,                                                                                                                                  ?,                                                                                                                                  ?,             ? )\r\n### Cause: java.sql.SQLException: Field \'task_code\' doesn\'t have a default value\n; Field \'task_code\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'task_code\' doesn\'t have a default value','2025-11-30 20:30:37'),(789,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','POST',1,'admin',NULL,'/mes/pro/protask','127.0.0.1','内网IP','TASK_CODE','\"TASK20250001\"',0,NULL,'2025-11-30 20:36:32'),(790,'生产任务',1,'com.ktg.mes.pro.controller.ProTaskController.add()','POST',1,'admin',NULL,'/mes/pro/protask','127.0.0.1','内网IP','{\"duration\":16,\"workstationCode\":\"WS0120\",\"routeId\":200,\"workorderId\":209,\"taskCode\":\"TASK20250001\",\"processId\":200,\"workstationId\":200,\"quantity\":1,\"params\":{},\"createBy\":\"admin\",\"createTime\":1764506192097}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'task_name\' doesn\'t have a default value\r\n### The error may exist in file [D:\\programs\\MES\\backend\\ktg-mes-master\\ktg-mes\\target\\classes\\mapper\\pro\\ProTaskMapper.xml]\r\n### The error may involve com.ktg.mes.pro.mapper.ProTaskMapper.insertProTask-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into pro_task          ( task_code,                          workorder_id,                                       workstation_id,             workstation_code,                          route_id,                          process_id,                                                                                                        quantity,                                                                                                                                  duration,                                                                                                                                  create_by,             create_time )           values ( ?,                          ?,                                       ?,             ?,                          ?,                          ?,                                                                                                        ?,                                                                                                                                  ?,                                                                                                                                  ?,             ? )\r\n### Cause: java.sql.SQLException: Field \'task_name\' doesn\'t have a default value\n; Field \'task_name\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'task_name\' doesn\'t have a default value','2025-11-30 20:36:32'),(791,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','POST',1,'admin',NULL,'/mes/pro/protask','127.0.0.1','内网IP','TASK_CODE','\"TASK20250002\"',0,NULL,'2025-11-30 20:39:11'),(792,'生产任务',1,'com.ktg.mes.pro.controller.ProTaskController.add()','POST',1,'admin',NULL,'/mes/pro/protask','127.0.0.1','内网IP','{\"duration\":12,\"workstationCode\":\"WS0120\",\"routeId\":200,\"workorderId\":209,\"taskCode\":\"TASK20250002\",\"processId\":200,\"workstationId\":200,\"quantity\":1,\"params\":{},\"createBy\":\"admin\",\"createTime\":1764506351468}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'task_name\' doesn\'t have a default value\r\n### The error may exist in file [D:\\programs\\MES\\backend\\ktg-mes-master\\ktg-mes\\target\\classes\\mapper\\pro\\ProTaskMapper.xml]\r\n### The error may involve com.ktg.mes.pro.mapper.ProTaskMapper.insertProTask-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into pro_task          ( task_code,                          workorder_id,                                       workstation_id,             workstation_code,                          route_id,                          process_id,                                                                                                        quantity,                                                                                                                                  duration,                                                                                                                                  create_by,             create_time )           values ( ?,                          ?,                                       ?,             ?,                          ?,                          ?,                                                                                                        ?,                                                                                                                                  ?,                                                                                                                                  ?,             ? )\r\n### Cause: java.sql.SQLException: Field \'task_name\' doesn\'t have a default value\n; Field \'task_name\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'task_name\' doesn\'t have a default value','2025-11-30 20:39:11'),(793,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','POST',1,'admin',NULL,'/mes/pro/protask','127.0.0.1','内网IP','TASK_CODE','\"TASK20250003\"',0,NULL,'2025-11-30 20:39:26'),(794,'生产任务',1,'com.ktg.mes.pro.controller.ProTaskController.add()','POST',1,'admin',NULL,'/mes/pro/protask','127.0.0.1','内网IP','{\"duration\":12,\"workstationCode\":\"WS0120\",\"routeId\":200,\"workorderId\":209,\"taskCode\":\"TASK20250003\",\"processId\":200,\"workstationId\":200,\"quantity\":1,\"params\":{},\"createBy\":\"admin\",\"createTime\":1764506366751}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'task_name\' doesn\'t have a default value\r\n### The error may exist in file [D:\\programs\\MES\\backend\\ktg-mes-master\\ktg-mes\\target\\classes\\mapper\\pro\\ProTaskMapper.xml]\r\n### The error may involve com.ktg.mes.pro.mapper.ProTaskMapper.insertProTask-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into pro_task          ( task_code,                          workorder_id,                                       workstation_id,             workstation_code,                          route_id,                          process_id,                                                                                                        quantity,                                                                                                                                  duration,                                                                                                                                  create_by,             create_time )           values ( ?,                          ?,                                       ?,             ?,                          ?,                          ?,                                                                                                        ?,                                                                                                                                  ?,                                                                                                                                  ?,             ? )\r\n### Cause: java.sql.SQLException: Field \'task_name\' doesn\'t have a default value\n; Field \'task_name\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'task_name\' doesn\'t have a default value','2025-11-30 20:39:26'),(795,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','POST',1,'admin',NULL,'/mes/pro/protask','127.0.0.1','内网IP','TASK_CODE','\"TASK20250004\"',0,NULL,'2025-11-30 20:39:37'),(796,'生产任务',1,'com.ktg.mes.pro.controller.ProTaskController.add()','POST',1,'admin',NULL,'/mes/pro/protask','127.0.0.1','内网IP','{\"duration\":12,\"workstationCode\":\"WS0120\",\"routeId\":200,\"workorderId\":209,\"taskCode\":\"TASK20250004\",\"processId\":200,\"workstationId\":200,\"quantity\":1,\"params\":{},\"createBy\":\"admin\",\"createTime\":1764506377739}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'task_name\' doesn\'t have a default value\r\n### The error may exist in file [D:\\programs\\MES\\backend\\ktg-mes-master\\ktg-mes\\target\\classes\\mapper\\pro\\ProTaskMapper.xml]\r\n### The error may involve com.ktg.mes.pro.mapper.ProTaskMapper.insertProTask-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into pro_task          ( task_code,                          workorder_id,                                       workstation_id,             workstation_code,                          route_id,                          process_id,                                                                                                        quantity,                                                                                                                                  duration,                                                                                                                                  create_by,             create_time )           values ( ?,                          ?,                                       ?,             ?,                          ?,                          ?,                                                                                                        ?,                                                                                                                                  ?,                                                                                                                                  ?,             ? )\r\n### Cause: java.sql.SQLException: Field \'task_name\' doesn\'t have a default value\n; Field \'task_name\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'task_name\' doesn\'t have a default value','2025-11-30 20:39:37'),(797,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','POST',1,'admin',NULL,'/mes/pro/protask','127.0.0.1','内网IP','TASK_CODE','\"TASK20250005\"',0,NULL,'2025-11-30 20:42:04'),(798,'生产任务',1,'com.ktg.mes.pro.controller.ProTaskController.add()','POST',1,'admin',NULL,'/mes/pro/protask','127.0.0.1','内网IP','{\"duration\":12,\"workstationCode\":\"WS0120\",\"routeId\":200,\"workorderId\":209,\"taskCode\":\"TASK20250005\",\"processId\":200,\"workstationId\":200,\"quantity\":1,\"params\":{},\"createBy\":\"admin\",\"createTime\":1764506524296,\"taskName\":\"生产任务-TASK20250005\"}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'workorder_code\' doesn\'t have a default value\r\n### The error may exist in file [D:\\programs\\MES\\backend\\ktg-mes-master\\ktg-mes\\target\\classes\\mapper\\pro\\ProTaskMapper.xml]\r\n### The error may involve com.ktg.mes.pro.mapper.ProTaskMapper.insertProTask-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into pro_task          ( task_code,             task_name,             workorder_id,                                       workstation_id,             workstation_code,                          route_id,                          process_id,                                                                                                        quantity,                                                                                                                                  duration,                                                                                                                                  create_by,             create_time )           values ( ?,             ?,             ?,                                       ?,             ?,                          ?,                          ?,                                                                                                        ?,                                                                                                                                  ?,                                                                                                                                  ?,             ? )\r\n### Cause: java.sql.SQLException: Field \'workorder_code\' doesn\'t have a default value\n; Field \'workorder_code\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'workorder_code\' doesn\'t have a default value','2025-11-30 20:42:04'),(799,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','POST',1,'admin',NULL,'/mes/pro/protask','127.0.0.1','内网IP','TASK_CODE','\"TASK20250006\"',0,NULL,'2025-11-30 20:42:22'),(800,'生产任务',1,'com.ktg.mes.pro.controller.ProTaskController.add()','POST',1,'admin',NULL,'/mes/pro/protask','127.0.0.1','内网IP','{\"duration\":1,\"workstationCode\":\"WS0120\",\"routeId\":200,\"workorderId\":209,\"taskCode\":\"TASK20250006\",\"processId\":200,\"workstationId\":200,\"quantity\":1,\"params\":{},\"createBy\":\"admin\",\"createTime\":1764506542284,\"taskName\":\"生产任务-TASK20250006\"}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'workorder_code\' doesn\'t have a default value\r\n### The error may exist in file [D:\\programs\\MES\\backend\\ktg-mes-master\\ktg-mes\\target\\classes\\mapper\\pro\\ProTaskMapper.xml]\r\n### The error may involve com.ktg.mes.pro.mapper.ProTaskMapper.insertProTask-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into pro_task          ( task_code,             task_name,             workorder_id,                                       workstation_id,             workstation_code,                          route_id,                          process_id,                                                                                                        quantity,                                                                                                                                  duration,                                                                                                                                  create_by,             create_time )           values ( ?,             ?,             ?,                                       ?,             ?,                          ?,                          ?,                                                                                                        ?,                                                                                                                                  ?,                                                                                                                                  ?,             ? )\r\n### Cause: java.sql.SQLException: Field \'workorder_code\' doesn\'t have a default value\n; Field \'workorder_code\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'workorder_code\' doesn\'t have a default value','2025-11-30 20:42:22'),(801,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','POST',1,'admin',NULL,'/mes/pro/protask','127.0.0.1','内网IP','TASK_CODE','\"TASK20250007\"',0,NULL,'2025-11-30 20:43:23'),(802,'生产任务',1,'com.ktg.mes.pro.controller.ProTaskController.add()','POST',1,'admin',NULL,'/mes/pro/protask','127.0.0.1','内网IP','{\"duration\":6,\"workstationCode\":\"WS0120\",\"routeId\":200,\"workorderId\":217,\"taskCode\":\"TASK20250007\",\"processId\":200,\"workstationId\":200,\"quantity\":1,\"params\":{},\"createBy\":\"admin\",\"createTime\":1764506603094,\"taskName\":\"生产任务-TASK20250007\"}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'workorder_code\' doesn\'t have a default value\r\n### The error may exist in file [D:\\programs\\MES\\backend\\ktg-mes-master\\ktg-mes\\target\\classes\\mapper\\pro\\ProTaskMapper.xml]\r\n### The error may involve com.ktg.mes.pro.mapper.ProTaskMapper.insertProTask-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into pro_task          ( task_code,             task_name,             workorder_id,                                       workstation_id,             workstation_code,                          route_id,                          process_id,                                                                                                        quantity,                                                                                                                                  duration,                                                                                                                                  create_by,             create_time )           values ( ?,             ?,             ?,                                       ?,             ?,                          ?,                          ?,                                                                                                        ?,                                                                                                                                  ?,                                                                                                                                  ?,             ? )\r\n### Cause: java.sql.SQLException: Field \'workorder_code\' doesn\'t have a default value\n; Field \'workorder_code\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'workorder_code\' doesn\'t have a default value','2025-11-30 20:43:23'),(803,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','POST',1,'admin',NULL,'/mes/pro/protask','127.0.0.1','内网IP','TASK_CODE','\"TASK20250008\"',0,NULL,'2025-11-30 20:50:42'),(804,'生产任务',1,'com.ktg.mes.pro.controller.ProTaskController.add()','POST',1,'admin',NULL,'/mes/pro/protask','127.0.0.1','内网IP','{\"itemCode\":\"IF2024110635\",\"duration\":1,\"itemName\":\"铁板\",\"workstationCode\":\"WS0120\",\"routeId\":200,\"workorderId\":209,\"taskCode\":\"TASK20250008\",\"processId\":200,\"processName\":\"注塑\",\"workorderName\":\"215\",\"workstationId\":200,\"quantity\":1,\"unitOfMeasure\":\"mm\",\"workstationName\":\"测试工作站\",\"params\":{},\"itemId\":201,\"createBy\":\"admin\",\"workorderCode\":\"MO202511300013\",\"createTime\":1764507042449,\"processCode\":\"PROCESS195\",\"taskName\":\"注塑-任务\",\"taskId\":201}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-30 20:50:42'),(805,'生产任务',5,'com.ktg.mes.pro.controller.ProTaskController.export()','POST',1,'admin',NULL,'/mes/pro/protask/export','127.0.0.1','内网IP','{\"routeId\":200,\"workorderId\":209,\"processId\":200,\"params\":{}}',NULL,0,NULL,'2025-11-30 20:51:06'),(806,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','POST',1,'admin',NULL,'/mes/pro/protask','127.0.0.1','内网IP','TASK_CODE','\"TASK20250009\"',0,NULL,'2025-11-30 21:07:16'),(807,'生产任务',1,'com.ktg.mes.pro.controller.ProTaskController.add()','POST',1,'admin',NULL,'/mes/pro/protask','127.0.0.1','内网IP','{\"itemCode\":\"IF2024110635\",\"duration\":11,\"itemName\":\"铁板\",\"workstationCode\":\"WS0120\",\"routeId\":200,\"workorderId\":209,\"taskCode\":\"TASK20250009\",\"processId\":200,\"processName\":\"注塑\",\"workorderName\":\"215\",\"workstationId\":200,\"quantity\":2,\"unitOfMeasure\":\"mm\",\"workstationName\":\"测试工作站\",\"params\":{},\"itemId\":201,\"createBy\":\"admin\",\"workorderCode\":\"MO202511300013\",\"createTime\":1764508036400,\"processCode\":\"PROCESS195\",\"taskName\":\"注塑-任务\",\"taskId\":202}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-30 21:07:16'),(808,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','POST',1,'admin',NULL,'/mes/pro/protask','127.0.0.1','内网IP','TASK_CODE','\"TASK20250010\"',0,NULL,'2025-11-30 22:05:30'),(809,'生产任务',1,'com.ktg.mes.pro.controller.ProTaskController.add()','POST',1,'admin',NULL,'/mes/pro/protask','127.0.0.1','内网IP','{\"itemCode\":\"IF2024110635\",\"duration\":5,\"itemName\":\"铁板\",\"workstationCode\":\"WS0120\",\"routeId\":200,\"workorderId\":217,\"taskCode\":\"TASK20250010\",\"processId\":200,\"processName\":\"注塑\",\"workorderName\":\"第3层\",\"workstationId\":200,\"quantity\":1,\"unitOfMeasure\":\"mm\",\"workstationName\":\"测试工作站\",\"params\":{},\"itemId\":201,\"createBy\":\"admin\",\"workorderCode\":\"MO202511300021\",\"createTime\":1764511530701,\"processCode\":\"PROCESS195\",\"taskName\":\"注塑-任务\",\"taskId\":203}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-30 22:05:30'),(810,'生产任务',3,'com.ktg.mes.pro.controller.ProTaskController.remove()','DELETE',1,'admin',NULL,'/mes/pro/protask/201','127.0.0.1','内网IP','{taskIds=201}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-30 22:24:42'),(811,'生产报工记录',2,'com.ktg.mes.pro.controller.ProFeedbackController.edit()','PUT',1,'admin',NULL,'/mes/pro/profeedback','127.0.0.1','内网IP','{\"itemCode\":\"IF2024110635\",\"feedbackCode\":\"54b12f21-9023-468a-a17e-e0254cd20f9f\",\"remark\":\"\",\"feedbackTime\":1731600000000,\"recordId\":200,\"itemName\":\"铁板\",\"workstationCode\":\"WS0120\",\"routeId\":200,\"workorderId\":201,\"taskCode\":\"TASK20240001\",\"processId\":200,\"processName\":\"注塑\",\"updateBy\":\"admin\",\"workorderName\":\"工单2\",\"workstationId\":200,\"routeCode\":\"R1123\",\"quantity\":0.0,\"unitOfMeasure\":\"毫米\",\"nickName\":\"系统管理员\",\"quantityQualified\":10.0,\"quantityUncheck\":0.0,\"specification\":\"100\",\"workstationName\":\"测试工作站\",\"updateTime\":1764514393832,\"params\":{},\"quantityFeedback\":10.0,\"userName\":\"xt\",\"attr4\":0,\"attr3\":0,\"itemId\":201,\"createBy\":\"admin\",\"workorderCode\":\"MO202411080001\",\"createTime\":1731658535000,\"processCode\":\"PROCESS195\",\"feedbackType\":\"STORAGE\",\"taskId\":200,\"quantityUnquanlified\":0.0,\"status\":\"FINISHED\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-30 22:53:13'),(812,'生产报工记录',2,'com.ktg.mes.pro.controller.ProFeedbackController.confirm()','PUT',1,'admin',NULL,'/mes/pro/profeedback/confirm/200','127.0.0.1','内网IP','200','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-30 23:01:08'),(813,'生产报工记录',1,'com.ktg.mes.pro.controller.ProFeedbackController.add()','POST',1,'admin',NULL,'/mes/pro/profeedback','127.0.0.1','内网IP','{\"feedbackTime\":1764516014000,\"workorderId\":209,\"taskCode\":\"TASK20250009\",\"workorderName\":\"215\",\"recordNick\":\"系统管理员\",\"quantity\":1.0,\"unitOfMeasure\":\"mm\",\"nickName\":\"超级管理员\",\"quantityQualified\":0.0,\"quantityUncheck\":0.0,\"params\":{},\"quantityFeedback\":5.0,\"userName\":\"admin\",\"createBy\":\"admin\",\"recordUser\":\"xt\",\"workorderCode\":\"MO202511300013\",\"createTime\":1764516015747,\"feedbackType\":\"STORAGE\",\"taskId\":202,\"quantityUnquanlified\":0.0}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'workstation_id\' doesn\'t have a default value\r\n### The error may exist in file [D:\\programs\\MES\\backend\\ktg-mes-master\\ktg-mes\\target\\classes\\mapper\\pro\\ProFeedbackMapper.xml]\r\n### The error may involve com.ktg.mes.pro.mapper.ProFeedbackMapper.insertProFeedback-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into pro_feedback          ( feedback_type,                                                                 workorder_id,             workorder_code,             workorder_name,                                                                              task_id,             task_code,                                                    unit_of_measure,                          quantity,             quantity_feedback,             quantity_qualified,             quantity_unquanlified,             quantity_uncheck,             user_name,             nick_name,                          feedback_time,             record_user,             record_nick,                                                                                           create_by,             create_time )           values ( ?,                                                                 ?,             ?,             ?,                                                                              ?,             ?,                                                    ?,                          ?,             ?,             ?,             ?,             ?,             ?,             ?,                          ?,             ?,             ?,                                                                                           ?,             ? )\r\n### Cause: java.sql.SQLException: Field \'workstation_id\' doesn\'t have a default value\n; Field \'workstation_id\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'workstation_id\' doesn\'t have a default value','2025-11-30 23:20:16'),(814,'生产报工记录',1,'com.ktg.mes.pro.controller.ProFeedbackController.add()','POST',1,'admin',NULL,'/mes/pro/profeedback','127.0.0.1','内网IP','{\"feedbackTime\":1764516139000,\"workstationCode\":\"WS0120\",\"workorderId\":209,\"taskCode\":\"TASK20250009\",\"processId\":200,\"workorderName\":\"215\",\"workstationId\":200,\"recordNick\":\"系统管理员\",\"quantity\":1.0,\"unitOfMeasure\":\"mm\",\"nickName\":\"超级管理员\",\"quantityQualified\":0.0,\"quantityUncheck\":0.0,\"params\":{},\"quantityFeedback\":0.0,\"userName\":\"admin\",\"createBy\":\"admin\",\"recordUser\":\"xt\",\"workorderCode\":\"MO202511300013\",\"createTime\":1764516140654,\"processCode\":\"PROCESS195\",\"feedbackType\":\"STORAGE\",\"taskId\":202,\"quantityUnquanlified\":0.0}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'route_id\' doesn\'t have a default value\r\n### The error may exist in file [D:\\programs\\MES\\backend\\ktg-mes-master\\ktg-mes\\target\\classes\\mapper\\pro\\ProFeedbackMapper.xml]\r\n### The error may involve com.ktg.mes.pro.mapper.ProFeedbackMapper.insertProFeedback-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into pro_feedback          ( feedback_type,                          workstation_id,             workstation_code,                          workorder_id,             workorder_code,             workorder_name,                                       process_id,             process_code,                          task_id,             task_code,                                                    unit_of_measure,                          quantity,             quantity_feedback,             quantity_qualified,             quantity_unquanlified,             quantity_uncheck,             user_name,             nick_name,                          feedback_time,             record_user,             record_nick,                                                                                           create_by,             create_time )           values ( ?,                          ?,             ?,                          ?,             ?,             ?,                                       ?,             ?,                          ?,             ?,                                                    ?,                          ?,             ?,             ?,             ?,             ?,             ?,             ?,                          ?,             ?,             ?,                                                                                           ?,             ? )\r\n### Cause: java.sql.SQLException: Field \'route_id\' doesn\'t have a default value\n; Field \'route_id\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'route_id\' doesn\'t have a ','2025-11-30 23:22:20'),(815,'生产报工记录',1,'com.ktg.mes.pro.controller.ProFeedbackController.add()','POST',1,'admin',NULL,'/mes/pro/profeedback','127.0.0.1','内网IP','{\"feedbackTime\":1762358400000,\"workstationCode\":\"WS0120\",\"workorderId\":209,\"taskCode\":\"TASK20250009\",\"processId\":200,\"workorderName\":\"215\",\"workstationId\":200,\"recordNick\":\"系统管理员\",\"quantity\":1.0,\"unitOfMeasure\":\"mm\",\"nickName\":\"超级管理员\",\"quantityQualified\":0.0,\"quantityUncheck\":0.0,\"params\":{},\"quantityFeedback\":0.0,\"userName\":\"admin\",\"createBy\":\"admin\",\"recordUser\":\"xt\",\"workorderCode\":\"MO202511300013\",\"createTime\":1764516272755,\"processCode\":\"PROCESS195\",\"feedbackType\":\"PRODUCTION\",\"taskId\":202,\"quantityUnquanlified\":0.0}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'route_id\' doesn\'t have a default value\r\n### The error may exist in file [D:\\programs\\MES\\backend\\ktg-mes-master\\ktg-mes\\target\\classes\\mapper\\pro\\ProFeedbackMapper.xml]\r\n### The error may involve com.ktg.mes.pro.mapper.ProFeedbackMapper.insertProFeedback-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into pro_feedback          ( feedback_type,                          workstation_id,             workstation_code,                          workorder_id,             workorder_code,             workorder_name,                                       process_id,             process_code,                          task_id,             task_code,                                                    unit_of_measure,                          quantity,             quantity_feedback,             quantity_qualified,             quantity_unquanlified,             quantity_uncheck,             user_name,             nick_name,                          feedback_time,             record_user,             record_nick,                                                                                           create_by,             create_time )           values ( ?,                          ?,             ?,                          ?,             ?,             ?,                                       ?,             ?,                          ?,             ?,                                                    ?,                          ?,             ?,             ?,             ?,             ?,             ?,             ?,                          ?,             ?,             ?,                                                                                           ?,             ? )\r\n### Cause: java.sql.SQLException: Field \'route_id\' doesn\'t have a default value\n; Field \'route_id\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'route_id\' doesn\'t have a ','2025-11-30 23:24:32'),(816,'生产报工记录',1,'com.ktg.mes.pro.controller.ProFeedbackController.add()','POST',1,'admin',NULL,'/mes/pro/profeedback','127.0.0.1','内网IP','{\"feedbackTime\":1764516345000,\"workstationCode\":\"WS0120\",\"routeId\":200,\"workorderId\":209,\"taskCode\":\"TASK20250009\",\"processId\":200,\"workorderName\":\"215\",\"workstationId\":200,\"recordNick\":\"系统管理员\",\"quantity\":1.0,\"unitOfMeasure\":\"mm\",\"nickName\":\"超级管理员\",\"quantityQualified\":0.0,\"quantityUncheck\":0.0,\"params\":{},\"quantityFeedback\":1.0,\"userName\":\"admin\",\"createBy\":\"admin\",\"recordUser\":\"xt\",\"workorderCode\":\"MO202511300013\",\"createTime\":1764516345797,\"processCode\":\"PROCESS195\",\"feedbackType\":\"PRODUCTION\",\"taskId\":202,\"quantityUnquanlified\":0.0}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'item_id\' doesn\'t have a default value\r\n### The error may exist in file [D:\\programs\\MES\\backend\\ktg-mes-master\\ktg-mes\\target\\classes\\mapper\\pro\\ProFeedbackMapper.xml]\r\n### The error may involve com.ktg.mes.pro.mapper.ProFeedbackMapper.insertProFeedback-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into pro_feedback          ( feedback_type,                          workstation_id,             workstation_code,                          workorder_id,             workorder_code,             workorder_name,             route_id,                          process_id,             process_code,                          task_id,             task_code,                                                    unit_of_measure,                          quantity,             quantity_feedback,             quantity_qualified,             quantity_unquanlified,             quantity_uncheck,             user_name,             nick_name,                          feedback_time,             record_user,             record_nick,                                                                                           create_by,             create_time )           values ( ?,                          ?,             ?,                          ?,             ?,             ?,             ?,                          ?,             ?,                          ?,             ?,                                                    ?,                          ?,             ?,             ?,             ?,             ?,             ?,             ?,                          ?,             ?,             ?,                                                                                           ?,             ? )\r\n### Cause: java.sql.SQLException: Field \'item_id\' doesn\'t have a default value\n; Field \'item_id\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'item_id\' doesn\'t ','2025-11-30 23:25:45'),(817,'生产报工记录',1,'com.ktg.mes.pro.controller.ProFeedbackController.add()','POST',1,'admin',NULL,'/mes/pro/profeedback','127.0.0.1','内网IP','{\"itemCode\":\"IF2024110635\",\"feedbackTime\":1762185600000,\"recordId\":201,\"itemName\":\"铁板\",\"workstationCode\":\"WS0120\",\"routeId\":200,\"workorderId\":209,\"taskCode\":\"TASK20250009\",\"processId\":200,\"workorderName\":\"215\",\"workstationId\":200,\"recordNick\":\"超级管理员\",\"quantity\":1.0,\"unitOfMeasure\":\"mm\",\"nickName\":\"超级管理员\",\"quantityQualified\":0.0,\"quantityUncheck\":0.0,\"params\":{},\"quantityFeedback\":0.0,\"userName\":\"admin\",\"itemId\":201,\"createBy\":\"admin\",\"recordUser\":\"admin\",\"workorderCode\":\"MO202511300013\",\"createTime\":1764516466531,\"processCode\":\"PROCESS195\",\"feedbackType\":\"PRODUCTION\",\"taskId\":202,\"quantityUnquanlified\":0.0}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-30 23:27:46'),(818,'生产报工记录',2,'com.ktg.mes.pro.controller.ProFeedbackController.edit()','PUT',1,'admin',NULL,'/mes/pro/profeedback','127.0.0.1','内网IP','{\"itemCode\":\"IF2024110635\",\"remark\":\"\",\"feedbackTime\":1762185600000,\"recordId\":201,\"itemName\":\"铁板\",\"workstationCode\":\"WS0120\",\"routeId\":200,\"workorderId\":209,\"taskCode\":\"TASK20250009\",\"processId\":200,\"updateBy\":\"admin\",\"workorderName\":\"215\",\"workstationId\":200,\"recordNick\":\"超级管理员\",\"quantity\":1.0,\"unitOfMeasure\":\"mm\",\"nickName\":\"超级管理员\",\"quantityQualified\":0.0,\"quantityUncheck\":0.0,\"updateTime\":1764516477089,\"params\":{},\"quantityFeedback\":5.0,\"userName\":\"admin\",\"attr4\":0,\"attr3\":0,\"itemId\":201,\"createBy\":\"admin\",\"recordUser\":\"admin\",\"workorderCode\":\"MO202511300013\",\"createTime\":1764516467000,\"processCode\":\"PROCESS195\",\"feedbackType\":\"PRODUCTION\",\"taskId\":202,\"quantityUnquanlified\":0.0,\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-30 23:27:57'),(819,'生产报工记录',2,'com.ktg.mes.pro.controller.ProFeedbackController.confirm()','PUT',1,'admin',NULL,'/mes/pro/profeedback/confirm/201','127.0.0.1','内网IP','201','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-30 23:30:31'),(820,'生产报工记录',3,'com.ktg.mes.pro.controller.ProFeedbackController.remove()','DELETE',1,'admin',NULL,'/mes/pro/profeedback/201','127.0.0.1','内网IP','{recordIds=201}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-30 23:30:33'),(821,'常见缺陷',2,'com.ktg.mes.qc.controller.QcDefectController.edit()','PUT',1,'admin',NULL,'/mes/qc/qcdefect','127.0.0.1','内网IP','{\"defectName\":\"零件有瑕疵\",\"remark\":\"\",\"updateTime\":1764517124676,\"params\":{},\"attr4\":0,\"attr3\":0,\"defectCode\":\"DF009\",\"createBy\":\"\",\"indexType\":\"尺寸\",\"createTime\":1731658855000,\"updateBy\":\"admin\",\"defectLevel\":\"致命缺陷\",\"defectId\":200}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-30 23:38:44'),(822,'常见缺陷',1,'com.ktg.mes.qc.controller.QcDefectController.add()','POST',1,'admin',NULL,'/mes/qc/qcdefect','127.0.0.1','内网IP','{\"defectName\":\"1321\",\"params\":{},\"defectCode\":\"DF009\",\"createBy\":\"admin\",\"indexType\":\"尺寸\",\"createTime\":1764517160085,\"defectLevel\":\"严重缺陷\",\"defectId\":201}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-30 23:39:20'),(823,'常见缺陷',3,'com.ktg.mes.qc.controller.QcDefectController.remove()','DELETE',1,'admin',NULL,'/mes/qc/qcdefect/201','127.0.0.1','内网IP','{defectIds=201}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-30 23:39:24'),(824,'常见缺陷',1,'com.ktg.mes.qc.controller.QcDefectController.add()','POST',1,'admin',NULL,'/mes/qc/qcdefect','127.0.0.1','内网IP','{\"defectName\":\"fashengzhongda \",\"params\":{},\"createBy\":\"admin\",\"indexType\":\"外观\",\"createTime\":1764517369589,\"defectLevel\":\"致命缺陷\"}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'defect_code\' doesn\'t have a default value\r\n### The error may exist in file [D:\\programs\\MES\\backend\\ktg-mes-master\\ktg-mes\\target\\classes\\mapper\\qc\\QcDefectMapper.xml]\r\n### The error may involve com.ktg.mes.qc.mapper.QcDefectMapper.insertQcDefect-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into qc_defect          ( defect_name,             index_type,             defect_level,                                                                              create_by,             create_time )           values ( ?,             ?,             ?,                                                                              ?,             ? )\r\n### Cause: java.sql.SQLException: Field \'defect_code\' doesn\'t have a default value\n; Field \'defect_code\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'defect_code\' doesn\'t have a default value','2025-11-30 23:42:49'),(825,'常见缺陷',1,'com.ktg.mes.qc.controller.QcDefectController.add()','POST',1,'admin',NULL,'/mes/qc/qcdefect','127.0.0.1','内网IP','{\"defectName\":\"1234\",\"params\":{},\"createBy\":\"admin\",\"indexType\":\"尺寸\",\"createTime\":1764517827572,\"defectLevel\":\"致命缺陷\"}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'defect_code\' doesn\'t have a default value\r\n### The error may exist in file [D:\\programs\\MES\\backend\\ktg-mes-master\\ktg-mes\\target\\classes\\mapper\\qc\\QcDefectMapper.xml]\r\n### The error may involve com.ktg.mes.qc.mapper.QcDefectMapper.insertQcDefect-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into qc_defect          ( defect_name,             index_type,             defect_level,                                                                              create_by,             create_time )           values ( ?,             ?,             ?,                                                                              ?,             ? )\r\n### Cause: java.sql.SQLException: Field \'defect_code\' doesn\'t have a default value\n; Field \'defect_code\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'defect_code\' doesn\'t have a default value','2025-11-30 23:50:27'),(826,'常见缺陷',1,'com.ktg.mes.qc.controller.QcDefectController.add()','POST',1,'admin',NULL,'/mes/qc/qcdefect','127.0.0.1','内网IP','{\"defectName\":\"1234\",\"params\":{},\"defectCode\":\"213\",\"createBy\":\"admin\",\"indexType\":\"尺寸\",\"createTime\":1764517830915,\"defectLevel\":\"致命缺陷\",\"defectId\":202}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-30 23:50:30'),(827,'常见缺陷',1,'com.ktg.mes.qc.controller.QcDefectController.add()','POST',1,'admin',NULL,'/mes/qc/qcdefect','127.0.0.1','内网IP','{\"defectName\":\"123\",\"params\":{},\"createBy\":\"admin\",\"indexType\":\"外观\",\"createTime\":1764517884951,\"defectLevel\":\"致命缺陷\"}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'defect_code\' doesn\'t have a default value\r\n### The error may exist in file [D:\\programs\\MES\\backend\\ktg-mes-master\\ktg-mes\\target\\classes\\mapper\\qc\\QcDefectMapper.xml]\r\n### The error may involve com.ktg.mes.qc.mapper.QcDefectMapper.insertQcDefect-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into qc_defect          ( defect_name,             index_type,             defect_level,                                                                              create_by,             create_time )           values ( ?,             ?,             ?,                                                                              ?,             ? )\r\n### Cause: java.sql.SQLException: Field \'defect_code\' doesn\'t have a default value\n; Field \'defect_code\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'defect_code\' doesn\'t have a default value','2025-11-30 23:51:24'),(828,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/QC_DEFECT_CODE','127.0.0.1','内网IP','{ruleCode=QC_DEFECT_CODE}',NULL,1,'未获取到指定类型:[QC_DEFECT_CODE]的业务编码生成规则','2025-11-30 23:57:50'),(829,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/QC_DEFECT_CODE','127.0.0.1','内网IP','{ruleCode=QC_DEFECT_CODE}',NULL,1,'未获取到指定类型:[QC_DEFECT_CODE]的业务编码生成规则','2025-11-30 23:57:51'),(830,'常见缺陷',1,'com.ktg.mes.qc.controller.QcDefectController.add()','POST',1,'admin',NULL,'/mes/qc/qcdefect','127.0.0.1','内网IP','{\"defectName\":\"213\",\"params\":{},\"defectCode\":\"1\",\"createBy\":\"admin\",\"indexType\":\"外观\",\"createTime\":1764518279614,\"defectLevel\":\"致命缺陷\",\"defectId\":203}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-11-30 23:57:59'),(831,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/QC_DEFECT_CODE','127.0.0.1','内网IP','{ruleCode=QC_DEFECT_CODE}',NULL,1,'未获取到指定类型:[QC_DEFECT_CODE]的业务编码生成规则','2025-11-30 23:58:01'),(832,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/QC_DEFECT_CODE','127.0.0.1','内网IP','{ruleCode=QC_DEFECT_CODE}',NULL,1,'未获取到指定类型:[QC_DEFECT_CODE]的业务编码生成规则','2025-11-30 23:58:13'),(833,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/QC_DEFECT_CODE','127.0.0.1','内网IP','{ruleCode=QC_DEFECT_CODE}',NULL,1,'Index 99 out of bounds for length 4','2025-12-01 00:07:34'),(834,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/QC_DEFECT_CODE','127.0.0.1','内网IP','{ruleCode=QC_DEFECT_CODE}','\"QD20251201001\"',0,NULL,'2025-12-01 00:09:20'),(835,'常见缺陷',1,'com.ktg.mes.qc.controller.QcDefectController.add()','POST',1,'admin',NULL,'/mes/qc/qcdefect','127.0.0.1','内网IP','{\"defectName\":\"4156\",\"params\":{},\"defectCode\":\"QD20251201001\",\"createBy\":\"admin\",\"indexType\":\"外观\",\"createTime\":1764518967055,\"defectLevel\":\"致命缺陷\",\"defectId\":204}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-01 00:09:27'),(836,'常见缺陷',3,'com.ktg.mes.qc.controller.QcDefectController.remove()','DELETE',1,'admin',NULL,'/mes/qc/qcdefect/204,203,202,200','127.0.0.1','内网IP','{defectIds=204,203,202,200}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-01 00:09:32'),(837,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/QC_DEFECT_CODE','127.0.0.1','内网IP','{ruleCode=QC_DEFECT_CODE}','\"QD20251201002\"',0,NULL,'2025-12-01 00:09:35'),(838,'常见缺陷',1,'com.ktg.mes.qc.controller.QcDefectController.add()','POST',1,'admin',NULL,'/mes/qc/qcdefect','127.0.0.1','内网IP','{\"defectName\":\"test-1\",\"params\":{},\"defectCode\":\"QD20251201002\",\"createBy\":\"admin\",\"indexType\":\"尺寸\",\"createTime\":1764518991381,\"defectLevel\":\"致命缺陷\",\"defectId\":205}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-01 00:09:51'),(839,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/QC_INDEX_CODE','127.0.0.1','内网IP','{ruleCode=QC_INDEX_CODE}','\"I0036\"',0,NULL,'2025-12-01 08:23:36'),(840,'检测项',2,'com.ktg.mes.qc.controller.QcIndexController.edit()','PUT',1,'admin',NULL,'/mes/qc/qcindex','127.0.0.1','内网IP','{\"qcTool\":\"测试\",\"indexName\":\"弹性怎样\",\"indexCode\":\"I0036\",\"remark\":\"\",\"updateTime\":1764548617480,\"params\":{},\"attr4\":0,\"attr3\":0,\"createBy\":\"\",\"indexType\":\"PERFORMANCE\",\"createTime\":1731658964000,\"updateBy\":\"admin\",\"indexId\":200}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-01 08:23:37'),(841,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/QC_INDEX_CODE','127.0.0.1','内网IP','{ruleCode=QC_INDEX_CODE}','\"I0037\"',0,NULL,'2025-12-01 08:23:39'),(842,'检测项',1,'com.ktg.mes.qc.controller.QcIndexController.add()','POST',1,'admin',NULL,'/mes/qc/qcindex','127.0.0.1','内网IP','{\"qcTool\":\"测试\",\"indexName\":\"test\",\"indexCode\":\"I0037\",\"remark\":\"测试\",\"params\":{},\"createBy\":\"admin\",\"indexType\":\"尺寸\",\"createTime\":1764548639048,\"indexId\":201}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-01 08:23:59'),(843,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/QC_INDEX_CODE','127.0.0.1','内网IP','{ruleCode=QC_INDEX_CODE}','\"I0038\"',0,NULL,'2025-12-01 08:24:03'),(844,'检测项',1,'com.ktg.mes.qc.controller.QcIndexController.add()','POST',1,'admin',NULL,'/mes/qc/qcindex','127.0.0.1','内网IP','{\"qcTool\":\"123\",\"indexName\":\"123\",\"indexCode\":\"I0038\",\"remark\":\"213\",\"params\":{},\"createBy\":\"admin\",\"indexType\":\"外观\",\"createTime\":1764548646955,\"indexId\":202}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-01 08:24:06'),(845,'检测项',3,'com.ktg.mes.qc.controller.QcIndexController.remove()','DELETE',1,'admin',NULL,'/mes/qc/qcindex/202','127.0.0.1','内网IP','{indexIds=202}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-01 08:24:08'),(846,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/QC_INDEX_CODE','127.0.0.1','内网IP','{ruleCode=QC_INDEX_CODE}','\"I0039\"',0,NULL,'2025-12-01 08:24:14'),(847,'检测项',2,'com.ktg.mes.qc.controller.QcIndexController.edit()','PUT',1,'admin',NULL,'/mes/qc/qcindex','127.0.0.1','内网IP','{\"qcTool\":\"测试\",\"indexName\":\"test\",\"indexCode\":\"I0039\",\"remark\":\"测试\",\"updateTime\":1764548654834,\"params\":{},\"attr4\":0,\"attr3\":0,\"createBy\":\"admin\",\"indexType\":\"尺寸\",\"createTime\":1764548639000,\"updateBy\":\"admin\",\"indexId\":201}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-01 08:24:14'),(848,'检测项',5,'com.ktg.mes.qc.controller.QcIndexController.export()','POST',1,'admin',NULL,'/mes/qc/qcindex/export','127.0.0.1','内网IP','{\"params\":{}}',NULL,0,NULL,'2025-12-01 08:24:17'),(849,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/QC_INDEX_CODE','127.0.0.1','内网IP','{ruleCode=QC_INDEX_CODE}','\"I0040\"',0,NULL,'2025-12-01 08:24:59'),(850,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/QC_INDEX_CODE','127.0.0.1','内网IP','{ruleCode=QC_INDEX_CODE}','\"I0041\"',0,NULL,'2025-12-01 08:25:00'),(851,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/QC_INDEX_CODE','127.0.0.1','内网IP','{ruleCode=QC_INDEX_CODE}',NULL,1,'未获取到指定类型:[QC_INDEX_CODE]的业务编码生成规则','2025-12-01 08:25:55'),(852,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/QC_INDEX_CODE','127.0.0.1','内网IP','{ruleCode=QC_INDEX_CODE}',NULL,1,'未获取到指定类型:[QC_INDEX_CODE]的业务编码生成规则','2025-12-01 08:25:56'),(853,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/QC_INDEX_CODE','127.0.0.1','内网IP','{ruleCode=QC_INDEX_CODE}',NULL,1,'规则：[QC_INDEX_CODE]生成的编码为空！','2025-12-01 08:26:33'),(854,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/QC_INDEX_CODE','127.0.0.1','内网IP','{ruleCode=QC_INDEX_CODE}','\"QI20251201042\"',0,NULL,'2025-12-01 08:26:51'),(855,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/QC_TEMPLATE_CODE','127.0.0.1','内网IP','{ruleCode=QC_TEMPLATE_CODE}','\"QCT2025001\"',0,NULL,'2025-12-01 09:00:58'),(856,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/QC_TEMPLATE_CODE','127.0.0.1','内网IP','{ruleCode=QC_TEMPLATE_CODE}','\"QCT2025002\"',0,NULL,'2025-12-01 09:05:57'),(857,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/QC_TEMPLATE_CODE','127.0.0.1','内网IP','{ruleCode=QC_TEMPLATE_CODE}','\"QCT2025003\"',0,NULL,'2025-12-01 09:12:37'),(858,'检测模板',2,'com.ktg.mes.qc.controller.QcTemplateController.edit()','PUT',1,'admin',NULL,'/mes/qc/qctemplate','127.0.0.1','内网IP','{\"remark\":\"\",\"updateTime\":1764551909053,\"templateCode\":\"QCT2024001\",\"params\":{},\"templateId\":200,\"attr4\":0,\"attr3\":0,\"qcTypes\":\"FIRST,FINAL,PATROL,FQC,OQC\",\"createBy\":\"\",\"createTime\":1731659025000,\"templateName\":\"模板1\",\"updateBy\":\"admin\",\"enableFlag\":\"Y\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-01 09:18:29'),(859,'检测模板',2,'com.ktg.mes.qc.controller.QcTemplateController.edit()','PUT',1,'admin',NULL,'/mes/qc/qctemplate','127.0.0.1','内网IP','{\"remark\":\"\",\"updateTime\":1764552509383,\"templateCode\":\"QCT2024001\",\"params\":{},\"templateId\":200,\"attr4\":0,\"attr3\":0,\"qcTypes\":\"FIRST,FINAL,PATROL,FQC,OQC\",\"createBy\":\"\",\"createTime\":1731659025000,\"templateName\":\"模板1\",\"updateBy\":\"admin\",\"enableFlag\":\"Y\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-01 09:28:29'),(860,'检测模板',2,'com.ktg.mes.qc.controller.QcTemplateController.edit()','PUT',1,'admin',NULL,'/mes/qc/qctemplate','127.0.0.1','内网IP','{\"remark\":\"\",\"updateTime\":1764552524290,\"templateCode\":\"QCT2024001\",\"params\":{},\"templateId\":200,\"attr4\":0,\"attr3\":0,\"qcTypes\":\"FIRST,FINAL,PATROL,FQC,OQC\",\"createBy\":\"\",\"createTime\":1731659025000,\"templateName\":\"模板1\",\"updateBy\":\"admin\",\"enableFlag\":\"Y\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-01 09:28:44'),(861,'检测模板',2,'com.ktg.mes.qc.controller.QcTemplateController.edit()','PUT',1,'admin',NULL,'/mes/qc/qctemplate','127.0.0.1','内网IP','{\"indexList\":[],\"remark\":\"\",\"updateTime\":1764553190756,\"templateCode\":\"QCT2024001\",\"params\":{},\"templateId\":200,\"attr4\":0,\"attr3\":0,\"qcTypes\":\"FIRST,FINAL,PATROL,FQC,OQC\",\"createBy\":\"\",\"createTime\":1731659025000,\"templateName\":\"模板1\",\"updateBy\":\"admin\",\"enableFlag\":\"Y\",\"productList\":[{\"unitOfMeasure\":\"PCS\",\"itemCode\":\"1001\",\"specification\":\"200\",\"remark\":\"\",\"params\":{},\"templateId\":200,\"attr4\":0,\"attr3\":0,\"recordId\":201,\"itemId\":200,\"createBy\":\"\",\"itemName\":\"测试物料\",\"crRate\":2,\"createTime\":1731659275000,\"quantityCheck\":6,\"updateBy\":\"\",\"quantityUnqualified\":1,\"minRate\":100,\"majRate\":2}]}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-01 09:39:51'),(862,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/CLIENT_CODE','127.0.0.1','内网IP','{ruleCode=CLIENT_CODE}','\"C00203\"',0,NULL,'2025-12-01 14:40:10'),(863,'检测模板',2,'com.ktg.mes.qc.controller.QcTemplateController.edit()','PUT',1,'admin',NULL,'/mes/qc/qctemplate','127.0.0.1','内网IP','{\"indexList\":[{\"unitOfMeasure\":\"cm\",\"indexName\":\"test\",\"indexCode\":\"I0039\",\"params\":{},\"templateId\":200,\"recordId\":201,\"indexType\":\"尺寸\",\"indexId\":201}],\"remark\":\"\",\"updateTime\":1764572321190,\"templateCode\":\"QCT2024001\",\"params\":{},\"templateId\":200,\"attr4\":0,\"attr3\":0,\"qcTypes\":\"FIRST,FINAL,PATROL,FQC,OQC\",\"createBy\":\"\",\"createTime\":1731659025000,\"templateName\":\"模板1\",\"updateBy\":\"admin\",\"enableFlag\":\"Y\",\"productList\":[{\"unitOfMeasure\":\"PCS\",\"itemCode\":\"1001\",\"specification\":\"200\",\"remark\":\"\",\"params\":{},\"templateId\":200,\"attr4\":0,\"attr3\":0,\"recordId\":202,\"itemId\":200,\"createBy\":\"\",\"itemName\":\"测试物料\",\"crRate\":2,\"createTime\":1731659275000,\"quantityCheck\":6,\"updateBy\":\"\",\"quantityUnqualified\":1,\"minRate\":100,\"majRate\":2},{\"unitOfMeasure\":\"mm\",\"itemCode\":\"IF2024110635\",\"specification\":\"100\",\"params\":{},\"templateId\":200,\"recordId\":203,\"itemId\":201,\"itemName\":\"铁板\",\"crRate\":0,\"minRate\":0,\"majRate\":0}]}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-01 14:58:41'),(864,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/QC_TEMPLATE_CODE','127.0.0.1','内网IP','{ruleCode=QC_TEMPLATE_CODE}','\"QCT2025004\"',0,NULL,'2025-12-01 14:58:44'),(865,'检测模板',1,'com.ktg.mes.qc.controller.QcTemplateController.add()','POST',1,'admin',NULL,'/mes/qc/qctemplate','127.0.0.1','内网IP','{\"indexList\":[{\"indexName\":\"弹性怎样\",\"indexCode\":\"I0036\",\"params\":{},\"indexType\":\"PERFORMANCE\",\"indexId\":200}],\"remark\":\"123\",\"templateCode\":\"QCT2025004\",\"params\":{},\"createBy\":\"admin\",\"createTime\":1764572338723,\"templateName\":\"23\",\"enableFlag\":\"Y\",\"productList\":[{\"unitOfMeasure\":\"PCS\",\"itemCode\":\"IF2024110838\",\"specification\":\"100\",\"params\":{},\"itemId\":203,\"itemName\":\"测试物料2\",\"crRate\":0,\"minRate\":0,\"majRate\":0}]}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'qc_types\' doesn\'t have a default value\r\n### The error may exist in file [D:\\programs\\MES\\backend\\ktg-mes-master\\ktg-mes\\target\\classes\\mapper\\qc\\QcTemplateMapper.xml]\r\n### The error may involve com.ktg.mes.qc.mapper.QcTemplateMapper.insertQcTemplate-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into qc_template          ( template_code,             template_name,                          enable_flag,             remark,                                                                 create_by,             create_time )           values ( ?,             ?,                          ?,             ?,                                                                 ?,             ? )\r\n### Cause: java.sql.SQLException: Field \'qc_types\' doesn\'t have a default value\n; Field \'qc_types\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'qc_types\' doesn\'t have a default value','2025-12-01 14:58:58'),(866,'检测模板',1,'com.ktg.mes.qc.controller.QcTemplateController.add()','POST',1,'admin',NULL,'/mes/qc/qctemplate','127.0.0.1','内网IP','{\"indexList\":[{\"indexName\":\"弹性怎样\",\"indexCode\":\"I0036\",\"params\":{},\"indexType\":\"PERFORMANCE\",\"indexId\":200}],\"remark\":\"123\",\"templateCode\":\"QCT2025004\",\"params\":{},\"createBy\":\"admin\",\"createTime\":1764572731221,\"templateName\":\"23\",\"enableFlag\":\"Y\",\"productList\":[{\"unitOfMeasure\":\"PCS\",\"itemCode\":\"IF2024110838\",\"specification\":\"100\",\"params\":{},\"itemId\":203,\"itemName\":\"测试物料2\",\"crRate\":0,\"minRate\":0,\"majRate\":0}]}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'qc_types\' doesn\'t have a default value\r\n### The error may exist in file [D:\\programs\\MES\\backend\\ktg-mes-master\\ktg-mes\\target\\classes\\mapper\\qc\\QcTemplateMapper.xml]\r\n### The error may involve com.ktg.mes.qc.mapper.QcTemplateMapper.insertQcTemplate-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into qc_template          ( template_code,             template_name,                          enable_flag,             remark,                                                                 create_by,             create_time )           values ( ?,             ?,                          ?,             ?,                                                                 ?,             ? )\r\n### Cause: java.sql.SQLException: Field \'qc_types\' doesn\'t have a default value\n; Field \'qc_types\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'qc_types\' doesn\'t have a default value','2025-12-01 15:05:31'),(867,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/QC_TEMPLATE_CODE','127.0.0.1','内网IP','{ruleCode=QC_TEMPLATE_CODE}','\"QCT2025005\"',0,NULL,'2025-12-01 15:05:39'),(868,'检测模板',1,'com.ktg.mes.qc.controller.QcTemplateController.add()','POST',1,'admin',NULL,'/mes/qc/qctemplate','127.0.0.1','内网IP','{\"indexList\":[],\"templateCode\":\"QCT2025005\",\"params\":{},\"createBy\":\"admin\",\"createTime\":1764572742465,\"templateName\":\"1·3123\",\"enableFlag\":\"Y\",\"productList\":[]}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'qc_types\' doesn\'t have a default value\r\n### The error may exist in file [D:\\programs\\MES\\backend\\ktg-mes-master\\ktg-mes\\target\\classes\\mapper\\qc\\QcTemplateMapper.xml]\r\n### The error may involve com.ktg.mes.qc.mapper.QcTemplateMapper.insertQcTemplate-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into qc_template          ( template_code,             template_name,                          enable_flag,                                                                              create_by,             create_time )           values ( ?,             ?,                          ?,                                                                              ?,             ? )\r\n### Cause: java.sql.SQLException: Field \'qc_types\' doesn\'t have a default value\n; Field \'qc_types\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'qc_types\' doesn\'t have a default value','2025-12-01 15:05:42'),(869,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/QC_TEMPLATE_CODE','127.0.0.1','内网IP','{ruleCode=QC_TEMPLATE_CODE}','\"QCT2025006\"',0,NULL,'2025-12-01 15:10:11'),(870,'检测模板',1,'com.ktg.mes.qc.controller.QcTemplateController.add()','POST',1,'admin',NULL,'/mes/qc/qctemplate','127.0.0.1','内网IP','{\"indexList\":[],\"templateCode\":\"QCT2025006\",\"params\":{},\"createBy\":\"admin\",\"createTime\":1764573014451,\"templateName\":\"ea\",\"enableFlag\":\"Y\",\"productList\":[]}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'qc_types\' doesn\'t have a default value\r\n### The error may exist in file [D:\\programs\\MES\\backend\\ktg-mes-master\\ktg-mes\\target\\classes\\mapper\\qc\\QcTemplateMapper.xml]\r\n### The error may involve com.ktg.mes.qc.mapper.QcTemplateMapper.insertQcTemplate-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into qc_template          ( template_code,             template_name,                          enable_flag,                                                                              create_by,             create_time )           values ( ?,             ?,                          ?,                                                                              ?,             ? )\r\n### Cause: java.sql.SQLException: Field \'qc_types\' doesn\'t have a default value\n; Field \'qc_types\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'qc_types\' doesn\'t have a default value','2025-12-01 15:10:14'),(871,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/QC_TEMPLATE_CODE','127.0.0.1','内网IP','{ruleCode=QC_TEMPLATE_CODE}','\"QCT2025007\"',0,NULL,'2025-12-01 15:10:59'),(872,'检测模板',1,'com.ktg.mes.qc.controller.QcTemplateController.add()','POST',1,'admin',NULL,'/mes/qc/qctemplate','127.0.0.1','内网IP','{\"indexList\":[],\"templateCode\":\"QCT2025007\",\"params\":{},\"createBy\":\"admin\",\"createTime\":1764573061052,\"templateName\":\"123\",\"enableFlag\":\"Y\",\"productList\":[]}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'qc_types\' doesn\'t have a default value\r\n### The error may exist in file [D:\\programs\\MES\\backend\\ktg-mes-master\\ktg-mes\\target\\classes\\mapper\\qc\\QcTemplateMapper.xml]\r\n### The error may involve com.ktg.mes.qc.mapper.QcTemplateMapper.insertQcTemplate-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into qc_template          ( template_code,             template_name,                          enable_flag,                                                                              create_by,             create_time )           values ( ?,             ?,                          ?,                                                                              ?,             ? )\r\n### Cause: java.sql.SQLException: Field \'qc_types\' doesn\'t have a default value\n; Field \'qc_types\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'qc_types\' doesn\'t have a default value','2025-12-01 15:11:01'),(873,'检测模板',1,'com.ktg.mes.qc.controller.QcTemplateController.add()','POST',1,'admin',NULL,'/mes/qc/qctemplate','127.0.0.1','内网IP','{\"indexList\":[],\"templateCode\":\"QCT2025007\",\"params\":{},\"createBy\":\"admin\",\"createTime\":1764573465743,\"templateName\":\"123\",\"enableFlag\":\"Y\",\"productList\":[]}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'qc_types\' doesn\'t have a default value\r\n### The error may exist in file [D:\\programs\\MES\\backend\\ktg-mes-master\\ktg-mes\\target\\classes\\mapper\\qc\\QcTemplateMapper.xml]\r\n### The error may involve com.ktg.mes.qc.mapper.QcTemplateMapper.insertQcTemplate-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into qc_template          ( template_code,             template_name,                          enable_flag,                                                                              create_by,             create_time )           values ( ?,             ?,                          ?,                                                                              ?,             ? )\r\n### Cause: java.sql.SQLException: Field \'qc_types\' doesn\'t have a default value\n; Field \'qc_types\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'qc_types\' doesn\'t have a default value','2025-12-01 15:17:45'),(874,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/QC_TEMPLATE_CODE','127.0.0.1','内网IP','{ruleCode=QC_TEMPLATE_CODE}','\"QCT2025008\"',0,NULL,'2025-12-01 15:20:48'),(875,'检测模板',1,'com.ktg.mes.qc.controller.QcTemplateController.add()','POST',1,'admin',NULL,'/mes/qc/qctemplate','127.0.0.1','内网IP','{\"indexList\":[],\"templateCode\":\"QCT2025008\",\"params\":{},\"templateId\":201,\"qcTypes\":\"\",\"createBy\":\"admin\",\"createTime\":1764573649829,\"templateName\":\"213\",\"enableFlag\":\"Y\",\"productList\":[]}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-01 15:20:49'),(876,'检测模板',2,'com.ktg.mes.qc.controller.QcTemplateController.edit()','PUT',1,'admin',NULL,'/mes/qc/qctemplate','127.0.0.1','内网IP','{\"indexList\":[{\"qcTool\":\"测试\",\"indexName\":\"弹性怎样\",\"indexCode\":\"I0036\",\"params\":{},\"templateId\":201,\"recordId\":202,\"indexType\":\"PERFORMANCE\",\"indexId\":200}],\"remark\":\"\",\"updateTime\":1764573665816,\"templateCode\":\"QCT2025008\",\"params\":{},\"templateId\":201,\"attr4\":0,\"attr3\":0,\"qcTypes\":\"\",\"createBy\":\"admin\",\"createTime\":1764573650000,\"templateName\":\"213\",\"updateBy\":\"admin\",\"enableFlag\":\"Y\",\"productList\":[{\"unitOfMeasure\":\"mm\",\"itemCode\":\"IF2024110635\",\"specification\":\"100\",\"params\":{},\"templateId\":201,\"recordId\":204,\"itemId\":201,\"itemName\":\"铁板\",\"crRate\":0,\"minRate\":0,\"majRate\":0}]}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-01 15:21:05'),(877,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/QC_IQC_CODE','127.0.0.1','内网IP','{ruleCode=QC_IQC_CODE}','\"IQC20251201001\"',0,NULL,'2025-12-01 15:21:12'),(878,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/cal_team_code','127.0.0.1','内网IP','{ruleCode=cal_team_code}','\"T120\"',0,NULL,'2025-12-01 19:20:59'),(879,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/cal_team_code','127.0.0.1','内网IP','{ruleCode=cal_team_code}','\"T121\"',0,NULL,'2025-12-01 19:21:00'),(880,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/cal_team_code','127.0.0.1','内网IP','{ruleCode=cal_team_code}','\"T122\"',0,NULL,'2025-12-01 19:22:58'),(881,'班组',1,'com.ktg.mes.cal.controller.CalTeamController.add()','POST',1,'admin',NULL,'/mes/cal/calteam','127.0.0.1','内网IP','{\"teamName\":\"12\",\"calendarType\":\"TWO_SHIFT\",\"teamCode\":\"12\",\"params\":{},\"createBy\":\"admin\",\"createTime\":1764588186124,\"members\":[{\"nickName\":\"超级管理员\",\"params\":{},\"userName\":\"admin\",\"userId\":1,\"teamId\":202,\"tel\":\"15888888888\",\"memberId\":202}],\"teamId\":202}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-01 19:23:06'),(882,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/cal_team_code','127.0.0.1','内网IP','{ruleCode=cal_team_code}','\"T123\"',0,NULL,'2025-12-01 19:37:28'),(883,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/cal_team_code','127.0.0.1','内网IP','{ruleCode=cal_team_code}','\"T124\"',0,NULL,'2025-12-01 19:37:30'),(884,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/cal_team_code','127.0.0.1','内网IP','{ruleCode=cal_team_code}','\"T125\"',0,NULL,'2025-12-01 19:37:36'),(885,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/cal_team_code','127.0.0.1','内网IP','{ruleCode=cal_team_code}','\"T126\"',0,NULL,'2025-12-01 19:37:37'),(886,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/cal_team_code','127.0.0.1','内网IP','{ruleCode=cal_team_code}','\"T127\"',0,NULL,'2025-12-01 19:37:39'),(887,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/cal_team_code','127.0.0.1','内网IP','{ruleCode=cal_team_code}','\"T128\"',0,NULL,'2025-12-01 19:37:40'),(888,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/cal_team_code','127.0.0.1','内网IP','{ruleCode=cal_team_code}','\"T129\"',0,NULL,'2025-12-01 19:37:45'),(889,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/cal_team_code','127.0.0.1','内网IP','{ruleCode=cal_team_code}','\"T130\"',0,NULL,'2025-12-01 19:37:50'),(890,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/cal_team_code','127.0.0.1','内网IP','{ruleCode=cal_team_code}','\"T131\"',0,NULL,'2025-12-01 19:37:51'),(891,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/cal_team_code','127.0.0.1','内网IP','{ruleCode=cal_team_code}','\"T132\"',0,NULL,'2025-12-01 19:48:41'),(892,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/cal_team_code','127.0.0.1','内网IP','{ruleCode=cal_team_code}','\"T133\"',0,NULL,'2025-12-01 19:48:43'),(893,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/CAL_TEAM_CODE','127.0.0.1','内网IP','{ruleCode=CAL_TEAM_CODE}','\"T134\"',0,NULL,'2025-12-01 19:48:50'),(894,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/CAL_TEAM_CODE','127.0.0.1','内网IP','{ruleCode=CAL_TEAM_CODE}','\"T135\"',0,NULL,'2025-12-01 19:48:55'),(895,'班组',1,'com.ktg.mes.cal.controller.CalTeamController.add()','POST',1,'admin',NULL,'/mes/cal/calteam','127.0.0.1','内网IP','{\"teamName\":\"132\",\"calendarType\":\"INJECTION\",\"teamCode\":\"T135\",\"params\":{},\"createBy\":\"admin\",\"createTime\":1764589745263,\"members\":[{\"nickName\":\"超级管理员\",\"params\":{},\"userName\":\"admin\",\"userId\":1,\"teamId\":203,\"tel\":\"15888888888\",\"memberId\":203}],\"teamId\":203}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-01 19:49:05'),(896,'班组',2,'com.ktg.mes.cal.controller.CalTeamController.edit()','PUT',1,'admin',NULL,'/mes/cal/calteam','127.0.0.1','内网IP','{\"teamName\":\"132\",\"calendarType\":\"INJECTION\",\"teamCode\":\"T135\",\"remark\":\"\",\"updateTime\":1764590033059,\"params\":{},\"attr4\":0,\"attr3\":0,\"createBy\":\"admin\",\"createTime\":1764589745000,\"updateBy\":\"admin\",\"members\":[{\"nickName\":\"超级管理员\",\"remark\":\"\",\"params\":{},\"userName\":\"admin\",\"userId\":1,\"attr4\":0,\"attr3\":0,\"createBy\":\"\",\"updateBy\":\"\",\"teamId\":203,\"tel\":\"15888888888\",\"memberId\":204},{\"nickName\":\"系统管理员\",\"params\":{},\"userName\":\"xt\",\"userId\":2,\"teamId\":203,\"tel\":\"15666666666\",\"memberId\":205}],\"teamId\":203}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-01 19:53:53'),(897,'班组',3,'com.ktg.mes.cal.controller.CalTeamController.remove()','DELETE',1,'admin',NULL,'/mes/cal/calteam/203','127.0.0.1','内网IP','{teamIds=203}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-01 19:53:56'),(898,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/CAL_PLAN_CODE','127.0.0.1','内网IP','{ruleCode=CAL_PLAN_CODE}','\"PLAN2025001\"',0,NULL,'2025-12-01 20:33:36'),(899,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/CAL_PLAN_CODE','127.0.0.1','内网IP','{ruleCode=CAL_PLAN_CODE}','\"PLAN2025002\"',0,NULL,'2025-12-01 20:33:52'),(900,'排班计划',1,'com.ktg.mes.cal.controller.CalPlanController.add()','POST',1,'admin',NULL,'/mes/cal/calplan','127.0.0.1','内网IP','{\"calendarType\":\"INJECTION\",\"shiftType\":\"TWO_SHIFT\",\"teams\":[],\"endDate\":1765900800000,\"planName\":\"test\",\"params\":{},\"planCode\":\"PLAN2025002\",\"createBy\":\"admin\",\"createTime\":1764592449435,\"shifts\":[],\"planId\":202,\"startDate\":1764518400000,\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-01 20:34:09'),(901,'排班计划',2,'com.ktg.mes.cal.controller.CalPlanController.edit()','PUT',1,'admin',NULL,'/mes/cal/calplan','127.0.0.1','内网IP','{\"calendarType\":\"INJECTION\",\"shiftType\":\"DAY_SHIFT\",\"teams\":[],\"endDate\":1765900800000,\"planName\":\"test\",\"remark\":\"\",\"updateTime\":1764592455838,\"params\":{},\"attr4\":0,\"planCode\":\"PLAN2025002\",\"attr3\":0,\"createBy\":\"admin\",\"createTime\":1764592449000,\"updateBy\":\"admin\",\"shifts\":[],\"planId\":202,\"startDate\":1764518400000,\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-01 20:34:15'),(902,'排班计划',3,'com.ktg.mes.cal.controller.CalPlanController.remove()','DELETE',1,'admin',NULL,'/mes/cal/calplan/200','127.0.0.1','内网IP','{planIds=200}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-01 20:34:20'),(903,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/CAL_PLAN_CODE','127.0.0.1','内网IP','{ruleCode=CAL_PLAN_CODE}','\"PLAN2025003\"',0,NULL,'2025-12-01 20:37:01'),(904,'排班计划',1,'com.ktg.mes.cal.controller.CalPlanController.add()','POST',1,'admin',NULL,'/mes/cal/calplan','127.0.0.1','内网IP','{\"calendarType\":\"INJECTION\",\"shiftType\":\"TWO_SHIFT\",\"teams\":[{\"teamName\":\"12\",\"teamCode\":\"12\",\"params\":{},\"teamId\":202}],\"endDate\":1765728000000,\"planName\":\"test-2\",\"params\":{},\"planCode\":\"PLAN2025003\",\"createBy\":\"admin\",\"createTime\":1764592634681,\"shifts\":[{\"remark\":\"\",\"params\":{},\"shiftName\":\"白板\",\"planId\":203,\"startTime\":\"09:30:29\",\"endTime\":\"17:40:30\"},{\"remark\":\"\",\"params\":{},\"shiftName\":\"夜班\",\"startTime\":\"23:36:46\",\"endTime\":\"06:36:51\"}],\"planId\":203,\"startDate\":1764518400000,\"status\":\"PREPARE\"}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'order_num\' doesn\'t have a default value\r\n### The error may exist in file [D:\\programs\\MES\\backend\\ktg-mes-master\\ktg-mes\\target\\classes\\mapper\\cal\\CalShiftMapper.xml]\r\n### The error may involve com.ktg.mes.cal.mapper.CalShiftMapper.insertCalShift-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into cal_shift          ( plan_id,                          shift_name,             start_time,             end_time,             remark )           values ( ?,                          ?,             ?,             ?,             ? )\r\n### Cause: java.sql.SQLException: Field \'order_num\' doesn\'t have a default value\n; Field \'order_num\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'order_num\' doesn\'t have a default value','2025-12-01 20:37:14'),(905,'排班计划',1,'com.ktg.mes.cal.controller.CalPlanController.add()','POST',1,'admin',NULL,'/mes/cal/calplan','127.0.0.1','内网IP','{\"calendarType\":\"INJECTION\",\"shiftType\":\"TWO_SHIFT\",\"teams\":[{\"teamName\":\"12\",\"teamCode\":\"12\",\"params\":{},\"teamId\":202}],\"endDate\":1765728000000,\"planName\":\"test-2\",\"params\":{},\"planCode\":\"PLAN2025003\",\"createBy\":\"admin\",\"createTime\":1764592801385,\"shifts\":[{\"remark\":\"\",\"params\":{},\"shiftName\":\"白板\",\"planId\":204,\"startTime\":\"09:30:29\",\"endTime\":\"17:40:30\"},{\"remark\":\"\",\"params\":{},\"shiftName\":\"夜班\",\"startTime\":\"23:36:46\",\"endTime\":\"06:36:51\"}],\"planId\":204,\"startDate\":1764518400000,\"status\":\"PREPARE\"}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'order_num\' doesn\'t have a default value\r\n### The error may exist in file [D:\\programs\\MES\\backend\\ktg-mes-master\\ktg-mes\\target\\classes\\mapper\\cal\\CalShiftMapper.xml]\r\n### The error may involve com.ktg.mes.cal.mapper.CalShiftMapper.insertCalShift-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into cal_shift          ( plan_id,                          shift_name,             start_time,             end_time,             remark )           values ( ?,                          ?,             ?,             ?,             ? )\r\n### Cause: java.sql.SQLException: Field \'order_num\' doesn\'t have a default value\n; Field \'order_num\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'order_num\' doesn\'t have a default value','2025-12-01 20:40:01'),(906,'排班计划',1,'com.ktg.mes.cal.controller.CalPlanController.add()','POST',1,'admin',NULL,'/mes/cal/calplan','127.0.0.1','内网IP','{\"calendarType\":\"INJECTION\",\"shiftType\":\"TWO_SHIFT\",\"teams\":[{\"teamName\":\"12\",\"teamCode\":\"12\",\"params\":{},\"teamId\":202}],\"endDate\":1765728000000,\"planName\":\"test-2\",\"params\":{},\"planCode\":\"PLAN2025003\",\"createBy\":\"admin\",\"createTime\":1764592807379,\"shifts\":[{\"remark\":\"\",\"params\":{},\"shiftName\":\"白板\",\"planId\":205,\"startTime\":\"09:30:29\",\"endTime\":\"17:40:30\"},{\"remark\":\"\",\"params\":{},\"shiftName\":\"夜班\",\"startTime\":\"23:36:46\",\"endTime\":\"06:36:51\"}],\"planId\":205,\"startDate\":1764518400000,\"status\":\"PREPARE\"}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'order_num\' doesn\'t have a default value\r\n### The error may exist in file [D:\\programs\\MES\\backend\\ktg-mes-master\\ktg-mes\\target\\classes\\mapper\\cal\\CalShiftMapper.xml]\r\n### The error may involve com.ktg.mes.cal.mapper.CalShiftMapper.insertCalShift-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into cal_shift          ( plan_id,                          shift_name,             start_time,             end_time,             remark )           values ( ?,                          ?,             ?,             ?,             ? )\r\n### Cause: java.sql.SQLException: Field \'order_num\' doesn\'t have a default value\n; Field \'order_num\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'order_num\' doesn\'t have a default value','2025-12-01 20:40:07'),(907,'排班计划',1,'com.ktg.mes.cal.controller.CalPlanController.add()','POST',1,'admin',NULL,'/mes/cal/calplan','127.0.0.1','内网IP','{\"calendarType\":\"INJECTION\",\"shiftType\":\"TWO_SHIFT\",\"teams\":[{\"teamName\":\"12\",\"teamCode\":\"12\",\"params\":{},\"teamId\":202}],\"endDate\":1765728000000,\"planName\":\"test-2\",\"params\":{},\"planCode\":\"PLAN2025003\",\"createBy\":\"admin\",\"createTime\":1764592838726,\"shifts\":[{\"remark\":\"\",\"params\":{},\"shiftName\":\"白板\",\"planId\":206,\"startTime\":\"09:30:29\",\"endTime\":\"17:40:30\"},{\"remark\":\"\",\"params\":{},\"shiftName\":\"夜班\",\"startTime\":\"23:36:46\",\"endTime\":\"06:36:51\"}],\"planId\":206,\"startDate\":1764518400000,\"status\":\"PREPARE\"}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'order_num\' doesn\'t have a default value\r\n### The error may exist in file [D:\\programs\\MES\\backend\\ktg-mes-master\\ktg-mes\\target\\classes\\mapper\\cal\\CalShiftMapper.xml]\r\n### The error may involve com.ktg.mes.cal.mapper.CalShiftMapper.insertCalShift-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into cal_shift          ( plan_id,                          shift_name,             start_time,             end_time,             remark )           values ( ?,                          ?,             ?,             ?,             ? )\r\n### Cause: java.sql.SQLException: Field \'order_num\' doesn\'t have a default value\n; Field \'order_num\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'order_num\' doesn\'t have a default value','2025-12-01 20:40:38'),(908,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/CAL_PLAN_CODE','127.0.0.1','内网IP','{ruleCode=CAL_PLAN_CODE}','\"PLAN2025004\"',0,NULL,'2025-12-01 20:54:36'),(909,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/CAL_PLAN_CODE','127.0.0.1','内网IP','{ruleCode=CAL_PLAN_CODE}','\"PLAN2025005\"',0,NULL,'2025-12-01 20:54:51'),(910,'排班计划',1,'com.ktg.mes.cal.controller.CalPlanController.add()','POST',1,'admin',NULL,'/mes/cal/calplan','127.0.0.1','内网IP','{\"calendarType\":\"MACHINING\",\"shiftType\":\"TWO_SHIFT\",\"teams\":[{\"teamName\":\"12\",\"teamCode\":\"12\",\"params\":{},\"recordId\":204,\"members\":[],\"teamId\":202,\"planId\":207}],\"endDate\":1765641600000,\"planName\":\"test-2\",\"params\":{},\"planCode\":\"PLAN2025005\",\"createBy\":\"admin\",\"createTime\":1764593791957,\"shifts\":[{\"shiftId\":204,\"orderNum\":1,\"remark\":\"\",\"params\":{},\"shiftName\":\"白班\",\"planId\":207,\"startTime\":\"08:30:00\",\"endTime\":\"17:00:00\"},{\"shiftId\":205,\"orderNum\":2,\"remark\":\"\",\"params\":{},\"shiftName\":\"夜班\",\"planId\":207,\"startTime\":\"21:30:00\",\"endTime\":\"06:00:00\"}],\"planId\":207,\"shiftMethod\":\"WEEKLY\",\"startDate\":1764518400000,\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-01 20:56:32'),(911,'排班计划',2,'com.ktg.mes.cal.controller.CalPlanController.edit()','PUT',1,'admin',NULL,'/mes/cal/calplan','127.0.0.1','内网IP','{\"calendarType\":\"MACHINING\",\"shiftType\":\"TWO_SHIFT\",\"teams\":[{\"teamName\":\"12\",\"teamCode\":\"12\",\"params\":{},\"recordId\":205,\"members\":[],\"teamId\":202,\"planId\":207}],\"endDate\":1765641600000,\"planName\":\"test-2\",\"remark\":\"\",\"updateTime\":1764594225559,\"params\":{},\"attr4\":0,\"planCode\":\"PLAN2025005\",\"attr3\":0,\"createBy\":\"admin\",\"createTime\":1764593792000,\"updateBy\":\"admin\",\"shifts\":[],\"planId\":207,\"shiftMethod\":\"WEEKLY\",\"startDate\":1764518400000,\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-01 21:03:45'),(912,'排班计划',2,'com.ktg.mes.cal.controller.CalPlanController.edit()','PUT',1,'admin',NULL,'/mes/cal/calplan','127.0.0.1','内网IP','{\"calendarType\":\"MACHINING\",\"shiftType\":\"TWO_SHIFT\",\"teams\":[{\"teamName\":\"12\",\"teamCode\":\"12\",\"params\":{},\"recordId\":206,\"members\":[],\"teamId\":202,\"planId\":207}],\"endDate\":1765641600000,\"planName\":\"test-2\",\"remark\":\"\",\"updateTime\":1764594238798,\"params\":{},\"attr4\":0,\"planCode\":\"PLAN2025005\",\"attr3\":0,\"createBy\":\"admin\",\"createTime\":1764593792000,\"updateBy\":\"admin\",\"shifts\":[],\"planId\":207,\"shiftMethod\":\"WEEKLY\",\"startDate\":1764518400000,\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-01 21:03:58'),(913,'排班计划',2,'com.ktg.mes.cal.controller.CalPlanController.edit()','PUT',1,'admin',NULL,'/mes/cal/calplan','127.0.0.1','内网IP','{\"calendarType\":\"MACHINING\",\"shiftType\":\"TWO_SHIFT\",\"teams\":[{\"teamName\":\"12\",\"teamCode\":\"12\",\"params\":{},\"recordId\":207,\"members\":[],\"teamId\":202,\"planId\":207}],\"endDate\":1765641600000,\"planName\":\"test-2\",\"remark\":\"\",\"updateTime\":1764594249041,\"params\":{},\"attr4\":0,\"planCode\":\"PLAN2025005\",\"attr3\":0,\"createBy\":\"admin\",\"createTime\":1764593792000,\"updateBy\":\"admin\",\"shifts\":[],\"planId\":207,\"shiftMethod\":\"WEEKLY\",\"startDate\":1764518400000,\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-01 21:04:09'),(914,'排班计划',2,'com.ktg.mes.cal.controller.CalPlanController.edit()','PUT',1,'admin',NULL,'/mes/cal/calplan','127.0.0.1','内网IP','{\"calendarType\":\"MACHINING\",\"shiftType\":\"TWO_SHIFT\",\"teams\":[{\"teamName\":\"12\",\"teamCode\":\"12\",\"params\":{},\"recordId\":208,\"members\":[],\"teamId\":202,\"planId\":207},{\"teamName\":\"班组2\",\"teamCode\":\"T119\",\"params\":{},\"recordId\":209,\"members\":[],\"teamId\":201,\"planId\":207},{\"teamName\":\"班组1\",\"teamCode\":\"T118\",\"params\":{},\"recordId\":210,\"members\":[],\"teamId\":200,\"planId\":207}],\"endDate\":1765641600000,\"planName\":\"test-2\",\"remark\":\"\",\"updateTime\":1764594719260,\"params\":{},\"attr4\":0,\"planCode\":\"PLAN2025005\",\"attr3\":0,\"createBy\":\"admin\",\"createTime\":1764593792000,\"updateBy\":\"admin\",\"shifts\":[],\"planId\":207,\"shiftMethod\":\"WEEKLY\",\"startDate\":1764518400000,\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-01 21:11:59'),(915,'排班计划',2,'com.ktg.mes.cal.controller.CalPlanController.edit()','PUT',1,'admin',NULL,'/mes/cal/calplan','127.0.0.1','内网IP','{\"calendarType\":\"MACHINING\",\"shiftType\":\"TWO_SHIFT\",\"teams\":[],\"endDate\":1765641600000,\"planName\":\"test-2\",\"remark\":\"\",\"updateTime\":1764594766874,\"params\":{},\"attr4\":0,\"planCode\":\"PLAN2025005\",\"attr3\":0,\"createBy\":\"admin\",\"createTime\":1764593792000,\"updateBy\":\"admin\",\"shifts\":[{\"shiftId\":206,\"orderNum\":1,\"remark\":\"\",\"params\":{},\"shiftName\":\"123\",\"planId\":207,\"startTime\":\"\",\"endTime\":\"\"}],\"planId\":207,\"shiftMethod\":\"WEEKLY\",\"startDate\":1764518400000,\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-01 21:12:47'),(916,'排班计划',2,'com.ktg.mes.cal.controller.CalPlanController.edit()','PUT',1,'admin',NULL,'/mes/cal/calplan','127.0.0.1','内网IP','{\"calendarType\":\"MACHINING\",\"shiftType\":\"TWO_SHIFT\",\"teams\":[{\"teamName\":\"12\",\"teamCode\":\"12\",\"params\":{},\"recordId\":211,\"members\":[],\"teamId\":202,\"planId\":207}],\"endDate\":1765641600000,\"planName\":\"test-2\",\"remark\":\"\",\"updateTime\":1764594967546,\"params\":{},\"attr4\":0,\"planCode\":\"PLAN2025005\",\"attr3\":0,\"createBy\":\"admin\",\"createTime\":1764593792000,\"updateBy\":\"admin\",\"shifts\":[],\"planId\":207,\"shiftMethod\":\"WEEKLY\",\"startDate\":1764518400000,\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-01 21:16:07'),(917,'排班计划',2,'com.ktg.mes.cal.controller.CalPlanController.edit()','PUT',1,'admin',NULL,'/mes/cal/calplan','127.0.0.1','内网IP','{\"calendarType\":\"MACHINING\",\"shiftType\":\"TWO_SHIFT\",\"teams\":[],\"endDate\":1765641600000,\"planName\":\"test-2\",\"remark\":\"\",\"updateTime\":1764594971564,\"params\":{},\"attr4\":0,\"planCode\":\"PLAN2025005\",\"attr3\":0,\"createBy\":\"admin\",\"createTime\":1764593792000,\"updateBy\":\"admin\",\"shifts\":[],\"planId\":207,\"shiftMethod\":\"WEEKLY\",\"startDate\":1764518400000,\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-01 21:16:11'),(918,'排班计划',2,'com.ktg.mes.cal.controller.CalPlanController.edit()','PUT',1,'admin',NULL,'/mes/cal/calplan','127.0.0.1','内网IP','{\"calendarType\":\"MACHINING\",\"shiftType\":\"TWO_SHIFT\",\"teams\":[{\"teamName\":\"12\",\"teamCode\":\"12\",\"params\":{},\"recordId\":212,\"members\":[],\"teamId\":202,\"planId\":207}],\"endDate\":1765641600000,\"planName\":\"test-2\",\"remark\":\"\",\"updateTime\":1764597662220,\"params\":{},\"attr4\":0,\"planCode\":\"PLAN2025005\",\"attr3\":0,\"createBy\":\"admin\",\"createTime\":1764593792000,\"updateBy\":\"admin\",\"shifts\":[{\"shiftId\":207,\"orderNum\":1,\"remark\":\"\",\"params\":{},\"shiftName\":\"test\",\"planId\":207,\"startTime\":\"\",\"endTime\":\"\"}],\"planId\":207,\"shiftMethod\":\"WEEKLY\",\"startDate\":1764518400000,\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-01 22:01:02'),(919,'排班计划',2,'com.ktg.mes.cal.controller.CalPlanController.edit()','PUT',1,'admin',NULL,'/mes/cal/calplan','127.0.0.1','内网IP','{\"calendarType\":\"MACHINING\",\"shiftType\":\"TWO_SHIFT\",\"teams\":[{\"teamName\":\"12\",\"teamCode\":\"12\",\"remark\":\"\",\"params\":{},\"attr4\":0,\"attr3\":0,\"recordId\":213,\"createBy\":\"\",\"updateBy\":\"\",\"members\":[\"超级管理员\"],\"teamId\":202,\"planId\":207}],\"endDate\":1765641600000,\"planName\":\"test-2\",\"remark\":\"\",\"updateTime\":1764597678329,\"params\":{},\"attr4\":0,\"planCode\":\"PLAN2025005\",\"attr3\":0,\"createBy\":\"admin\",\"createTime\":1764593792000,\"updateBy\":\"admin\",\"shifts\":[{\"shiftId\":208,\"orderNum\":1,\"remark\":\"\",\"params\":{},\"attr4\":0,\"attr3\":0,\"shiftName\":\"test\",\"createBy\":\"\",\"updateBy\":\"\",\"planId\":207,\"startTime\":\"\",\"endTime\":\"\"}],\"planId\":207,\"shiftMethod\":\"WEEKLY\",\"startDate\":1764518400000,\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-01 22:01:18'),(920,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/CAL_PLAN_CODE','127.0.0.1','内网IP','{ruleCode=CAL_PLAN_CODE}','\"PLAN2025006\"',0,NULL,'2025-12-01 22:04:35'),(921,'排班计划',1,'com.ktg.mes.cal.controller.CalPlanController.add()','POST',1,'admin',NULL,'/mes/cal/calplan','127.0.0.1','内网IP','{\"calendarType\":\"INJECTION\",\"shiftType\":\"TWO_SHIFT\",\"teams\":[],\"endDate\":1765123200000,\"planName\":\"123\",\"params\":{},\"planCode\":\"PLAN2025006\",\"createBy\":\"admin\",\"createTime\":1764597884096,\"shifts\":[],\"planId\":208,\"shiftMethod\":\"WEEKLY\",\"startDate\":1764691200000,\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-01 22:04:44'),(922,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/CAL_PLAN_CODE','127.0.0.1','内网IP','{ruleCode=CAL_PLAN_CODE}','\"PLAN2025007\"',0,NULL,'2025-12-01 22:06:31'),(923,'排班计划',1,'com.ktg.mes.cal.controller.CalPlanController.add()','POST',1,'admin',NULL,'/mes/cal/calplan','127.0.0.1','内网IP','{\"calendarType\":\"MACHINING\",\"teams\":[],\"endDate\":1765987200000,\"planName\":\"12313\",\"params\":{},\"planCode\":\"PLAN2025007\",\"createBy\":\"admin\",\"createTime\":1764597998878,\"shifts\":[],\"planId\":209,\"startDate\":1764432000000,\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-01 22:06:38'),(924,'排班计划',2,'com.ktg.mes.cal.controller.CalPlanController.edit()','PUT',1,'admin',NULL,'/mes/cal/calplan','127.0.0.1','内网IP','{\"calendarType\":\"MACHINING\",\"shiftType\":\"THREE_SHIFT\",\"teams\":[],\"endDate\":1765987200000,\"planName\":\"12313\",\"remark\":\"\",\"updateTime\":1764598004727,\"params\":{},\"attr4\":0,\"planCode\":\"PLAN2025007\",\"attr3\":0,\"createBy\":\"admin\",\"createTime\":1764597999000,\"updateBy\":\"admin\",\"shifts\":[],\"planId\":209,\"shiftMethod\":\"WEEKLY\",\"startDate\":1764432000000,\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-01 22:06:44'),(925,'排班计划',2,'com.ktg.mes.cal.controller.CalPlanController.edit()','PUT',1,'admin',NULL,'/mes/cal/calplan','127.0.0.1','内网IP','{\"calendarType\":\"MACHINING\",\"shiftType\":\"THREE_SHIFT\",\"teams\":[{\"teamName\":\"12\",\"teamCode\":\"12\",\"params\":{},\"recordId\":214,\"members\":[],\"teamId\":202,\"planId\":209},{\"teamName\":\"班组2\",\"teamCode\":\"T119\",\"params\":{},\"recordId\":215,\"members\":[],\"teamId\":201,\"planId\":209},{\"teamName\":\"班组1\",\"teamCode\":\"T118\",\"params\":{},\"recordId\":216,\"members\":[],\"teamId\":200,\"planId\":209}],\"endDate\":1765987200000,\"planName\":\"12313\",\"remark\":\"\",\"updateTime\":1764598010736,\"params\":{},\"attr4\":0,\"planCode\":\"PLAN2025007\",\"attr3\":0,\"createBy\":\"admin\",\"createTime\":1764597999000,\"updateBy\":\"admin\",\"shifts\":[],\"planId\":209,\"shiftMethod\":\"WEEKLY\",\"startDate\":1764432000000,\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-01 22:06:50'),(926,'排班计划',2,'com.ktg.mes.cal.controller.CalPlanController.edit()','PUT',1,'admin',NULL,'/mes/cal/calplan','127.0.0.1','内网IP','{\"calendarType\":\"MACHINING\",\"shiftType\":\"THREE_SHIFT\",\"teams\":[{\"teamName\":\"12\",\"teamCode\":\"12\",\"remark\":\"\",\"params\":{},\"attr4\":0,\"attr3\":0,\"recordId\":217,\"createBy\":\"\",\"updateBy\":\"\",\"members\":[\"超级管理员\"],\"teamId\":202,\"planId\":209},{\"teamName\":\"班组2\",\"teamCode\":\"T119\",\"remark\":\"\",\"params\":{},\"attr4\":0,\"attr3\":0,\"recordId\":218,\"createBy\":\"\",\"updateBy\":\"\",\"members\":[\"超级管理员\"],\"teamId\":201,\"planId\":209},{\"teamName\":\"班组1\",\"teamCode\":\"T118\",\"remark\":\"\",\"params\":{},\"attr4\":0,\"attr3\":0,\"recordId\":219,\"createBy\":\"\",\"updateBy\":\"\",\"members\":[\"系统管理员\"],\"teamId\":200,\"planId\":209}],\"endDate\":1765987200000,\"planName\":\"12313\",\"remark\":\"\",\"updateTime\":1764598017213,\"params\":{},\"attr4\":0,\"planCode\":\"PLAN2025007\",\"attr3\":0,\"createBy\":\"admin\",\"createTime\":1764597999000,\"updateBy\":\"admin\",\"shifts\":[{\"shiftId\":209,\"orderNum\":1,\"remark\":\"\",\"params\":{},\"shiftName\":\"123\",\"planId\":209,\"startTime\":\"\",\"endTime\":\"\"}],\"planId\":209,\"shiftMethod\":\"WEEKLY\",\"startDate\":1764432000000,\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-01 22:06:57'),(927,'排班计划',2,'com.ktg.mes.cal.controller.CalPlanController.edit()','PUT',1,'admin',NULL,'/mes/cal/calplan','127.0.0.1','内网IP','{\"calendarType\":\"MACHINING\",\"shiftType\":\"THREE_SHIFT\",\"teams\":[{\"teamName\":\"班组2\",\"teamCode\":\"T119\",\"remark\":\"\",\"params\":{},\"attr4\":0,\"attr3\":0,\"recordId\":220,\"createBy\":\"\",\"updateBy\":\"\",\"members\":[\"超级管理员\"],\"teamId\":201,\"planId\":209},{\"teamName\":\"班组1\",\"teamCode\":\"T118\",\"remark\":\"\",\"params\":{},\"attr4\":0,\"attr3\":0,\"recordId\":221,\"createBy\":\"\",\"updateBy\":\"\",\"members\":[\"系统管理员\"],\"teamId\":200,\"planId\":209},{\"teamName\":\"12\",\"teamCode\":\"12\",\"params\":{},\"recordId\":222,\"members\":[],\"teamId\":202,\"planId\":209}],\"endDate\":1765987200000,\"planName\":\"12313\",\"remark\":\"\",\"updateTime\":1764605277697,\"params\":{},\"attr4\":0,\"planCode\":\"PLAN2025007\",\"attr3\":0,\"createBy\":\"admin\",\"createTime\":1764597999000,\"updateBy\":\"admin\",\"shifts\":[{\"shiftId\":210,\"orderNum\":1,\"remark\":\"\",\"params\":{},\"attr4\":0,\"attr3\":0,\"shiftName\":\"123\",\"createBy\":\"\",\"updateBy\":\"\",\"planId\":209,\"startTime\":\"\",\"endTime\":\"\"}],\"planId\":209,\"shiftMethod\":\"WEEKLY\",\"startDate\":1764432000000,\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-02 00:07:57'),(928,'排班计划',2,'com.ktg.mes.cal.controller.CalPlanController.edit()','PUT',1,'admin',NULL,'/mes/cal/calplan','127.0.0.1','内网IP','{\"calendarType\":\"MACHINING\",\"shiftType\":\"THREE_SHIFT\",\"teams\":[{\"teamName\":\"班组2\",\"teamCode\":\"T119\",\"remark\":\"\",\"params\":{},\"attr4\":0,\"attr3\":0,\"recordId\":223,\"createBy\":\"\",\"updateBy\":\"\",\"members\":[\"超级管理员\"],\"teamId\":201,\"planId\":209},{\"teamName\":\"班组1\",\"teamCode\":\"T118\",\"remark\":\"\",\"params\":{},\"attr4\":0,\"attr3\":0,\"recordId\":224,\"createBy\":\"\",\"updateBy\":\"\",\"members\":[\"系统管理员\"],\"teamId\":200,\"planId\":209},{\"teamName\":\"12\",\"teamCode\":\"12\",\"remark\":\"\",\"params\":{},\"attr4\":0,\"attr3\":0,\"recordId\":225,\"createBy\":\"\",\"updateBy\":\"\",\"members\":[\"超级管理员\"],\"teamId\":202,\"planId\":209}],\"endDate\":1765987200000,\"planName\":\"12313\",\"remark\":\"\",\"updateTime\":1764605282049,\"params\":{},\"attr4\":0,\"planCode\":\"PLAN2025007\",\"attr3\":0,\"createBy\":\"admin\",\"createTime\":1764597999000,\"updateBy\":\"admin\",\"shifts\":[{\"shiftId\":211,\"orderNum\":1,\"remark\":\"\",\"params\":{},\"attr4\":0,\"attr3\":0,\"shiftName\":\"123\",\"createBy\":\"\",\"updateBy\":\"\",\"planId\":209,\"startTime\":\"\",\"endTime\":\"\"}],\"planId\":209,\"shiftMethod\":\"WEEKLY\",\"startDate\":1764432000000,\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-02 00:08:02'),(929,'节假日设置',1,'com.ktg.mes.cal.controller.CalHolidayController.add()','POST',1,'admin',NULL,'/mes/cal/calholiday','127.0.0.1','内网IP','{\"remark\":\"\",\"params\":{},\"theDay\":1765814400000,\"createBy\":\"admin\",\"holidayType\":\"WORKDAY\",\"createTime\":1764605955953,\"startTime\":1765814400000,\"endTime\":1765900799000,\"holidayId\":202}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-02 00:19:16'),(930,'节假日设置',1,'com.ktg.mes.cal.controller.CalHolidayController.add()','POST',1,'admin',NULL,'/mes/cal/calholiday','127.0.0.1','内网IP','{\"remark\":\"\",\"params\":{},\"theDay\":1764691200000,\"createBy\":\"admin\",\"holidayType\":\"WORKDAY\",\"createTime\":1764605959804,\"startTime\":1764691200000,\"endTime\":1764777599000,\"holidayId\":203}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-02 00:19:19'),(931,'节假日设置',1,'com.ktg.mes.cal.controller.CalHolidayController.add()','POST',1,'admin',NULL,'/mes/cal/calholiday','127.0.0.1','内网IP','{\"remark\":\"\",\"params\":{},\"theDay\":1765209600000,\"createBy\":\"admin\",\"holidayType\":\"HOLIDAY\",\"createTime\":1764605963823,\"startTime\":1765209600000,\"endTime\":1765295999000,\"holidayId\":204}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-02 00:19:23'),(932,'节假日设置',2,'com.ktg.mes.cal.controller.CalHolidayController.edit()','PUT',1,'admin',NULL,'/mes/cal/calholiday','127.0.0.1','内网IP','{\"remark\":\"\",\"updateTime\":1764607327294,\"params\":{},\"theDay\":1764691200000,\"holidayType\":\"HOLIDAY\",\"updateBy\":\"admin\",\"startTime\":1764691200000,\"endTime\":1764777599000,\"holidayId\":203}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-02 00:42:07'),(933,'节假日设置',1,'com.ktg.mes.cal.controller.CalHolidayController.add()','POST',1,'admin',NULL,'/mes/cal/calholiday','127.0.0.1','内网IP','{\"remark\":\"\",\"params\":{},\"theDay\":1764604800000,\"createBy\":\"admin\",\"holidayType\":\"WORKDAY\",\"createTime\":1764607330234,\"startTime\":1764604800000,\"endTime\":1764691199000,\"holidayId\":205}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-02 00:42:10'),(934,'节假日设置',2,'com.ktg.mes.cal.controller.CalHolidayController.edit()','PUT',1,'admin',NULL,'/mes/cal/calholiday','127.0.0.1','内网IP','{\"remark\":\"\",\"updateTime\":1764607333966,\"params\":{},\"theDay\":1765209600000,\"holidayType\":\"WORKDAY\",\"updateBy\":\"admin\",\"startTime\":1765209600000,\"endTime\":1765295999000,\"holidayId\":204}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-02 00:42:14'),(935,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/CAL_TEAM_CODE','127.0.0.1','内网IP','{ruleCode=CAL_TEAM_CODE}','\"T136\"',0,NULL,'2025-12-02 00:54:21'),(936,'班组',1,'com.ktg.mes.cal.controller.CalTeamController.add()','POST',1,'admin',NULL,'/mes/cal/calteam','127.0.0.1','内网IP','{\"teamName\":\"123\",\"calendarType\":\"INJECTION\",\"teamCode\":\"T136\",\"params\":{},\"createBy\":\"admin\",\"createTime\":1764608065419,\"members\":[],\"teamId\":204}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-02 00:54:25'),(937,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/CAL_TEAM_CODE','127.0.0.1','内网IP','{ruleCode=CAL_TEAM_CODE}','\"T137\"',0,NULL,'2025-12-02 00:54:27'),(938,'班组',1,'com.ktg.mes.cal.controller.CalTeamController.add()','POST',1,'admin',NULL,'/mes/cal/calteam','127.0.0.1','内网IP','{\"teamName\":\"123\",\"calendarType\":\"MACHINING\",\"teamCode\":\"T137\",\"params\":{},\"createBy\":\"admin\",\"createTime\":1764608070546,\"members\":[],\"teamId\":205}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-02 00:54:30'),(939,'生成业务编号',1,'com.ktg.system.strategy.AutoCodeUtil.genSerialCode()','GET',1,'admin',NULL,'/system/autocode/get/CAL_TEAM_CODE','127.0.0.1','内网IP','{ruleCode=CAL_TEAM_CODE}','\"T138\"',0,NULL,'2025-12-02 00:54:33'),(940,'班组',1,'com.ktg.mes.cal.controller.CalTeamController.add()','POST',1,'admin',NULL,'/mes/cal/calteam','127.0.0.1','内网IP','{\"teamName\":\"阿瓦达\",\"calendarType\":\"MACHINING\",\"teamCode\":\"T138\",\"params\":{},\"createBy\":\"admin\",\"createTime\":1764608076974,\"members\":[],\"teamId\":206}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-02 00:54:36'),(941,'排班计划',2,'com.ktg.mes.cal.controller.CalPlanController.edit()','PUT',1,'admin',NULL,'/mes/cal/calplan','127.0.0.1','内网IP','{\"calendarType\":\"MACHINING\",\"shiftType\":\"TWO_SHIFT\",\"teams\":[{\"teamName\":\"12\",\"teamCode\":\"12\",\"remark\":\"\",\"params\":{},\"attr4\":0,\"attr3\":0,\"recordId\":226,\"createBy\":\"\",\"updateBy\":\"\",\"members\":[\"超级管理员\"],\"teamId\":202,\"planId\":207}],\"endDate\":1765641600000,\"planName\":\"test-2\",\"remark\":\"\",\"updateTime\":1764608116729,\"params\":{},\"attr4\":0,\"planCode\":\"PLAN2025005\",\"attr3\":0,\"createBy\":\"admin\",\"createTime\":1764593792000,\"updateBy\":\"admin\",\"shifts\":[{\"shiftId\":212,\"orderNum\":1,\"remark\":\"\",\"params\":{},\"attr4\":0,\"attr3\":0,\"shiftName\":\"test\",\"createBy\":\"\",\"updateBy\":\"\",\"planId\":207,\"startTime\":\"06:55:01\",\"endTime\":\"15:55:09\"}],\"planId\":207,\"shiftMethod\":\"WEEKLY\",\"startDate\":1764518400000,\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-02 00:55:16'),(942,'排班计划',2,'com.ktg.mes.cal.controller.CalPlanController.edit()','PUT',1,'admin',NULL,'/mes/cal/calplan','127.0.0.1','内网IP','{\"calendarType\":\"MACHINING\",\"shiftType\":\"TWO_SHIFT\",\"teams\":[{\"teamName\":\"12\",\"teamCode\":\"12\",\"remark\":\"\",\"params\":{},\"attr4\":0,\"attr3\":0,\"recordId\":227,\"createBy\":\"\",\"updateBy\":\"\",\"members\":[\"超级管理员\"],\"teamId\":202,\"planId\":207},{\"teamName\":\"阿瓦达\",\"teamCode\":\"T138\",\"params\":{},\"recordId\":228,\"members\":[],\"teamId\":206,\"planId\":207},{\"teamName\":\"123\",\"teamCode\":\"T137\",\"params\":{},\"recordId\":229,\"members\":[],\"teamId\":205,\"planId\":207},{\"teamName\":\"123\",\"teamCode\":\"T136\",\"params\":{},\"recordId\":230,\"members\":[],\"teamId\":204,\"planId\":207},{\"teamName\":\"班组2\",\"teamCode\":\"T119\",\"params\":{},\"recordId\":231,\"members\":[],\"teamId\":201,\"planId\":207},{\"teamName\":\"班组1\",\"teamCode\":\"T118\",\"params\":{},\"recordId\":232,\"members\":[],\"teamId\":200,\"planId\":207}],\"endDate\":1765641600000,\"planName\":\"test-2\",\"remark\":\"\",\"updateTime\":1764608149298,\"params\":{},\"attr4\":0,\"planCode\":\"PLAN2025005\",\"attr3\":0,\"createBy\":\"admin\",\"createTime\":1764593792000,\"updateBy\":\"admin\",\"shifts\":[{\"shiftId\":213,\"orderNum\":1,\"remark\":\"\",\"params\":{},\"attr4\":0,\"attr3\":0,\"shiftName\":\"test\",\"createBy\":\"\",\"updateBy\":\"\",\"planId\":207,\"startTime\":\"06:55:01\",\"endTime\":\"15:55:09\"}],\"planId\":207,\"shiftMethod\":\"WEEKLY\",\"startDate\":1764518400000,\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-02 00:55:49'),(943,'排班计划',2,'com.ktg.mes.cal.controller.CalPlanController.edit()','PUT',1,'admin',NULL,'/mes/cal/calplan','127.0.0.1','内网IP','{\"calendarType\":\"MACHINING\",\"shiftType\":\"TWO_SHIFT\",\"teams\":[{\"teamName\":\"12\",\"teamCode\":\"12\",\"remark\":\"\",\"params\":{},\"attr4\":0,\"attr3\":0,\"recordId\":233,\"createBy\":\"\",\"updateBy\":\"\",\"members\":[\"超级管理员\"],\"teamId\":202,\"planId\":207},{\"teamName\":\"阿瓦达\",\"teamCode\":\"T138\",\"remark\":\"\",\"params\":{},\"attr4\":0,\"attr3\":0,\"recordId\":234,\"createBy\":\"\",\"updateBy\":\"\",\"members\":[],\"teamId\":206,\"planId\":207},{\"teamName\":\"123\",\"teamCode\":\"T137\",\"remark\":\"\",\"params\":{},\"attr4\":0,\"attr3\":0,\"recordId\":235,\"createBy\":\"\",\"updateBy\":\"\",\"members\":[],\"teamId\":205,\"planId\":207},{\"teamName\":\"123\",\"teamCode\":\"T136\",\"remark\":\"\",\"params\":{},\"attr4\":0,\"attr3\":0,\"recordId\":236,\"createBy\":\"\",\"updateBy\":\"\",\"members\":[],\"teamId\":204,\"planId\":207},{\"teamName\":\"班组2\",\"teamCode\":\"T119\",\"remark\":\"\",\"params\":{},\"attr4\":0,\"attr3\":0,\"recordId\":237,\"createBy\":\"\",\"updateBy\":\"\",\"members\":[\"超级管理员\"],\"teamId\":201,\"planId\":207},{\"teamName\":\"班组1\",\"teamCode\":\"T118\",\"remark\":\"\",\"params\":{},\"attr4\":0,\"attr3\":0,\"recordId\":238,\"createBy\":\"\",\"updateBy\":\"\",\"members\":[\"系统管理员\"],\"teamId\":200,\"planId\":207}],\"endDate\":1765641600000,\"planName\":\"test-2\",\"remark\":\"\",\"updateTime\":1764608168994,\"params\":{},\"attr4\":0,\"planCode\":\"PLAN2025005\",\"attr3\":0,\"createBy\":\"admin\",\"createTime\":1764593792000,\"updateBy\":\"admin\",\"shifts\":[{\"shiftId\":214,\"orderNum\":1,\"remark\":\"\",\"params\":{},\"attr4\":0,\"attr3\":0,\"shiftName\":\"test\",\"createBy\":\"\",\"updateBy\":\"\",\"planId\":207,\"startTime\":\"06:55:01\",\"endTime\":\"15:55:09\"}],\"planId\":207,\"shiftMethod\":\"WEEKLY\",\"startDate\":1764518400000,\"status\":\"PREPARE\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-02 00:56:09');
/*!40000 ALTER TABLE `sys_oper_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_post`
--

DROP TABLE IF EXISTS `sys_post`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_post` (
  `post_id` bigint NOT NULL AUTO_INCREMENT COMMENT '岗位ID',
  `post_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '岗位编码',
  `post_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '岗位名称',
  `post_sort` int NOT NULL COMMENT '显示顺序',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`post_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='岗位信息表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_post`
--

LOCK TABLES `sys_post` WRITE;
/*!40000 ALTER TABLE `sys_post` DISABLE KEYS */;
INSERT INTO `sys_post` VALUES (1,'ceo','董事长',1,'0','admin','2024-11-01 09:39:13','',NULL,''),(2,'se','项目经理',2,'0','admin','2024-11-01 09:39:13','',NULL,''),(3,'hr','人力资源',3,'0','admin','2024-11-01 09:39:13','',NULL,''),(4,'user','普通员工',4,'0','admin','2024-11-01 09:39:13','',NULL,'');
/*!40000 ALTER TABLE `sys_post` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_role`
--

DROP TABLE IF EXISTS `sys_role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_role` (
  `role_id` bigint NOT NULL AUTO_INCREMENT COMMENT '角色ID',
  `role_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '角色名称',
  `role_key` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '角色权限字符串',
  `role_sort` int NOT NULL COMMENT '显示顺序',
  `data_scope` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '1' COMMENT '数据范围（1：全部数据权限 2：自定数据权限 3：本部门数据权限 4：本部门及以下数据权限）',
  `menu_check_strictly` tinyint(1) DEFAULT '1' COMMENT '菜单树选择项是否关联显示',
  `dept_check_strictly` tinyint(1) DEFAULT '1' COMMENT '部门树选择项是否关联显示',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '角色状态（0正常 1停用）',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`role_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=100 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='角色信息表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_role`
--

LOCK TABLES `sys_role` WRITE;
/*!40000 ALTER TABLE `sys_role` DISABLE KEYS */;
INSERT INTO `sys_role` VALUES (1,'超级管理员','admin',1,'1',1,1,'0','0','admin','2024-11-01 09:39:13','',NULL,'超级管理员'),(2,'系统管理员角色','common',2,'2',1,1,'0','0','admin','2024-11-01 09:39:13','admin','2024-11-06 17:49:51','普通角色');
/*!40000 ALTER TABLE `sys_role` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_role_dept`
--

DROP TABLE IF EXISTS `sys_role_dept`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_role_dept` (
  `role_id` bigint NOT NULL COMMENT '角色ID',
  `dept_id` bigint NOT NULL COMMENT '部门ID',
  PRIMARY KEY (`role_id`,`dept_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='角色和部门关联表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_role_dept`
--

LOCK TABLES `sys_role_dept` WRITE;
/*!40000 ALTER TABLE `sys_role_dept` DISABLE KEYS */;
INSERT INTO `sys_role_dept` VALUES (2,100),(2,101),(2,105);
/*!40000 ALTER TABLE `sys_role_dept` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_role_menu`
--

DROP TABLE IF EXISTS `sys_role_menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_role_menu` (
  `role_id` bigint NOT NULL COMMENT '角色ID',
  `menu_id` bigint NOT NULL COMMENT '菜单ID',
  PRIMARY KEY (`role_id`,`menu_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='角色和菜单关联表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_role_menu`
--

LOCK TABLES `sys_role_menu` WRITE;
/*!40000 ALTER TABLE `sys_role_menu` DISABLE KEYS */;
INSERT INTO `sys_role_menu` VALUES (2,1),(2,2),(2,3),(2,100),(2,101),(2,102),(2,103),(2,104),(2,105),(2,106),(2,107),(2,108),(2,109),(2,110),(2,111),(2,112),(2,113),(2,114),(2,115),(2,116),(2,500),(2,501),(2,1001),(2,1002),(2,1003),(2,1004),(2,1005),(2,1006),(2,1007),(2,1008),(2,1009),(2,1010),(2,1011),(2,1012),(2,1013),(2,1014),(2,1015),(2,1016),(2,1017),(2,1018),(2,1019),(2,1020),(2,1021),(2,1022),(2,1023),(2,1024),(2,1025),(2,1026),(2,1027),(2,1028),(2,1029),(2,1030),(2,1031),(2,1032),(2,1033),(2,1034),(2,1035),(2,1036),(2,1037),(2,1038),(2,1039),(2,1040),(2,1041),(2,1042),(2,1043),(2,1044),(2,1045),(2,1046),(2,1047),(2,1048),(2,1049),(2,1050),(2,1051),(2,1052),(2,1053),(2,1054),(2,1055),(2,1056),(2,1057),(2,1058),(2,1059),(2,1060),(2,2210);
/*!40000 ALTER TABLE `sys_role_menu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_user`
--

DROP TABLE IF EXISTS `sys_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_user` (
  `user_id` bigint NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `dept_id` bigint DEFAULT NULL COMMENT '部门ID',
  `user_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '用户账号',
  `nick_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '用户昵称',
  `user_type` varchar(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '00' COMMENT '用户类型（00系统用户）',
  `email` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '用户邮箱',
  `phonenumber` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '手机号码',
  `sex` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '0' COMMENT '用户性别（0男 1女 2未知）',
  `avatar` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '头像地址',
  `password` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '密码',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '0' COMMENT '帐号状态（0正常 1停用）',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `login_ip` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '最后登录IP',
  `login_date` datetime DEFAULT NULL COMMENT '最后登录时间',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`user_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=100 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='用户信息表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_user`
--

LOCK TABLES `sys_user` WRITE;
/*!40000 ALTER TABLE `sys_user` DISABLE KEYS */;
INSERT INTO `sys_user` VALUES (1,103,'admin','超级管理员','00','admin@163.com','15888888888','1','/profile/avatar/2025/11/29/blob_20251129140115A001.jpeg','$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2','0','0','127.0.0.1','2025-12-02 00:04:59','admin','2024-11-01 09:39:13','','2025-12-02 00:04:58','管理员'),(2,105,'xt','系统管理员','00','xt@qq.com','15666666666','1','','$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2','0','0','127.0.0.1','2024-11-06 17:52:07','admin','2024-11-01 09:39:13','admin','2024-11-06 17:52:07','测试员');
/*!40000 ALTER TABLE `sys_user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_user_post`
--

DROP TABLE IF EXISTS `sys_user_post`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_user_post` (
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `post_id` bigint NOT NULL COMMENT '岗位ID',
  PRIMARY KEY (`user_id`,`post_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='用户与岗位关联表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_user_post`
--

LOCK TABLES `sys_user_post` WRITE;
/*!40000 ALTER TABLE `sys_user_post` DISABLE KEYS */;
INSERT INTO `sys_user_post` VALUES (1,1),(2,2);
/*!40000 ALTER TABLE `sys_user_post` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_user_role`
--

DROP TABLE IF EXISTS `sys_user_role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_user_role` (
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `role_id` bigint NOT NULL COMMENT '角色ID',
  PRIMARY KEY (`user_id`,`role_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='用户和角色关联表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_user_role`
--

LOCK TABLES `sys_user_role` WRITE;
/*!40000 ALTER TABLE `sys_user_role` DISABLE KEYS */;
INSERT INTO `sys_user_role` VALUES (1,1),(2,2);
/*!40000 ALTER TABLE `sys_user_role` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tm_tool`
--

DROP TABLE IF EXISTS `tm_tool`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tm_tool` (
  `tool_id` bigint NOT NULL AUTO_INCREMENT COMMENT '工装夹具ID',
  `tool_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '工装夹具编码',
  `tool_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '工装夹具名称',
  `brand` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '品牌',
  `spec` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '型号',
  `tool_type_id` bigint NOT NULL COMMENT '工装夹具类型ID',
  `tool_type_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '工装夹具类型编码',
  `tool_type_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '工装夹具类型名称',
  `code_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'Y' COMMENT '是否单独编码管理',
  `quantity` int NOT NULL DEFAULT '1' COMMENT '数量',
  `quantity_avail` int DEFAULT '1' COMMENT '可用数量',
  `mainten_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '保养维护类型',
  `next_mainten_period` int DEFAULT NULL COMMENT '下一次保养周期',
  `next_mainten_date` datetime DEFAULT NULL COMMENT '下一次保养日期',
  `status` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT 'STORE' COMMENT '状态[MES_TOOL_STATUS]',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`tool_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=201 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='工装夹具清单表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tm_tool`
--

LOCK TABLES `tm_tool` WRITE;
/*!40000 ALTER TABLE `tm_tool` DISABLE KEYS */;
INSERT INTO `tm_tool` VALUES (200,'T00062','123',NULL,'123',201,'TT060','mjj','Y',1,1,'REGULAR',NULL,NULL,'STORE','',NULL,NULL,0,0,'','2025-11-29 17:29:11','','2025-11-29 17:29:30');
/*!40000 ALTER TABLE `tm_tool` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tm_tool_type`
--

DROP TABLE IF EXISTS `tm_tool_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tm_tool_type` (
  `tool_type_id` bigint NOT NULL AUTO_INCREMENT COMMENT '工装夹具类型ID',
  `tool_type_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '类型编码',
  `tool_type_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '类型名称',
  `code_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'Y' COMMENT '是否编码管理',
  `mainten_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '保养维护类型',
  `mainten_period` int DEFAULT NULL COMMENT '保养周期',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`tool_type_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=204 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='工装夹具类型表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tm_tool_type`
--

LOCK TABLES `tm_tool_type` WRITE;
/*!40000 ALTER TABLE `tm_tool_type` DISABLE KEYS */;
INSERT INTO `tm_tool_type` VALUES (201,'TT060','mjj','Y','REGULAR',111,'',NULL,NULL,0,0,'','2025-11-29 15:10:00','','2025-11-29 15:10:19'),(202,'TT062','test02','Y','USAGE',123,'123',NULL,NULL,0,0,'','2025-11-29 15:10:45','',NULL),(203,'TT063','test01','Y',NULL,NULL,'',NULL,NULL,0,0,'','2025-11-29 17:28:58','',NULL);
/*!40000 ALTER TABLE `tm_tool_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ureport_file_tbl`
--

DROP TABLE IF EXISTS `ureport_file_tbl`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ureport_file_tbl` (
  `id_` int NOT NULL AUTO_INCREMENT,
  `name_` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `content_` mediumblob,
  `create_time_` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time_` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ureport_file_tbl`
--

LOCK TABLES `ureport_file_tbl` WRITE;
/*!40000 ALTER TABLE `ureport_file_tbl` DISABLE KEYS */;
/*!40000 ALTER TABLE `ureport_file_tbl` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wm_barcode`
--

DROP TABLE IF EXISTS `wm_barcode`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wm_barcode` (
  `barcode_id` bigint NOT NULL AUTO_INCREMENT COMMENT '条码ID',
  `barcode_formart` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '条码格式',
  `barcode_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '条码类型',
  `barcode_content` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '条码内容',
  `bussiness_id` bigint NOT NULL COMMENT '业务ID',
  `bussiness_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '业务编码',
  `bussiness_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '业务名称',
  `barcode_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '条码地址',
  `enable_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT 'Y' COMMENT '是否生效',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`barcode_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=207 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='条码清单表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wm_barcode`
--

LOCK TABLES `wm_barcode` WRITE;
/*!40000 ALTER TABLE `wm_barcode` DISABLE KEYS */;
INSERT INTO `wm_barcode` VALUES (201,'UPC_CODE','BOX_SMALL','12345678901',200,'1001','测试物料|null|比亚迪|101','http://127.0.0.1:9000/public-bucket-mes/2024/11/08/12345678901_20241108164417A004.png','Y','',NULL,NULL,0,0,'','2024-11-08 16:44:17','','2025-11-29 15:40:07'),(202,'QR_CODE','PACKAGE','PACKAGE-PACK202411080001',200,'PACK202411080001','张三','http://127.0.0.1:9000/public-bucket-mes/2024/11/08/PACKAGE-PACK202411080001_20241108164440A005.png','Y','',NULL,NULL,0,0,'admin','2024-11-08 16:44:41','',NULL),(204,'QR_CODE','PACKAGE','PACKAGE-PACK202511290001',201,'PACK202511290001',NULL,NULL,'Y','',NULL,NULL,0,0,'admin','2025-11-29 15:04:26','','2025-11-29 15:39:23'),(205,'QR_CODE','BOX_SMALL','123',0,NULL,NULL,NULL,'Y','',NULL,NULL,0,0,'','2025-11-29 16:20:49','',NULL),(206,'QR_CODE','PACKAGE','PACKAGE-PACK202511290003',202,'PACK202511290003',NULL,NULL,'Y','',NULL,NULL,0,0,'admin','2025-11-29 17:26:36','',NULL);
/*!40000 ALTER TABLE `wm_barcode` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wm_barcode_config`
--

DROP TABLE IF EXISTS `wm_barcode_config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wm_barcode_config` (
  `config_id` bigint NOT NULL AUTO_INCREMENT COMMENT '配置ID',
  `barcode_formart` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '条码格式',
  `barcode_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '条码类型',
  `content_formart` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '内容格式',
  `content_example` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '内容样例',
  `auto_gen_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT 'Y' COMMENT '是否自动生成',
  `default_template` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '默认的打印模板',
  `enable_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT 'Y' COMMENT '是否生效',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`config_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=200 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='条码配置';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wm_barcode_config`
--

LOCK TABLES `wm_barcode_config` WRITE;
/*!40000 ALTER TABLE `wm_barcode_config` DISABLE KEYS */;
/*!40000 ALTER TABLE `wm_barcode_config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wm_issue_header`
--

DROP TABLE IF EXISTS `wm_issue_header`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wm_issue_header` (
  `issue_id` bigint NOT NULL AUTO_INCREMENT COMMENT '领料单ID',
  `issue_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '领料单编号',
  `issue_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '领料单名称',
  `workstation_id` bigint DEFAULT NULL COMMENT '工作站ID',
  `workstation_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '工作站编号',
  `workstation_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '工作站名称',
  `workorder_id` bigint DEFAULT NULL COMMENT '生产工单ID',
  `workorder_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '生产工单编码',
  `task_id` bigint DEFAULT NULL COMMENT '生产任务ID',
  `task_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '生产任务编码',
  `client_id` bigint DEFAULT NULL COMMENT '客户ID',
  `client_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '客户编码',
  `client_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '客户名称',
  `client_nick` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '客户简称',
  `warehouse_id` bigint DEFAULT NULL COMMENT '仓库ID',
  `warehouse_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '仓库编码',
  `warehouse_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '仓库名称',
  `location_id` bigint DEFAULT NULL COMMENT '库区ID',
  `location_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库区编码',
  `location_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库区名称',
  `area_id` bigint DEFAULT NULL COMMENT '库位ID',
  `area_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库位编码',
  `area_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库位名称',
  `issue_date` datetime DEFAULT NULL COMMENT '领料日期',
  `status` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT 'PREPARE' COMMENT '单据状态',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`issue_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=201 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='生产领料单头表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wm_issue_header`
--

LOCK TABLES `wm_issue_header` WRITE;
/*!40000 ALTER TABLE `wm_issue_header` DISABLE KEYS */;
INSERT INTO `wm_issue_header` VALUES (200,'ISSUE20241107004','领料',200,'WS0120','测试工作站',200,'MO202411070001',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2024-11-08 23:00:00','PREPARE','',NULL,NULL,0,0,'admin','2024-11-07 23:01:39','',NULL);
/*!40000 ALTER TABLE `wm_issue_header` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wm_issue_line`
--

DROP TABLE IF EXISTS `wm_issue_line`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wm_issue_line` (
  `line_id` bigint NOT NULL AUTO_INCREMENT COMMENT '行ID',
  `issue_id` bigint DEFAULT NULL COMMENT '领料单ID',
  `material_stock_id` bigint DEFAULT NULL COMMENT '库存ID',
  `item_id` bigint NOT NULL COMMENT '产品物料ID',
  `item_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '产品物料编码',
  `item_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '产品物料名称',
  `specification` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '规格型号',
  `unit_of_measure` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '单位',
  `quantity_issued` double(12,2) NOT NULL COMMENT '领料数量',
  `batch_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '领料批次号',
  `warehouse_id` bigint DEFAULT NULL COMMENT '仓库ID',
  `warehouse_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '仓库编码',
  `warehouse_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '仓库名称',
  `location_id` bigint DEFAULT NULL COMMENT '库区ID',
  `location_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库区编码',
  `location_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库区名称',
  `area_id` bigint DEFAULT NULL COMMENT '库位ID',
  `area_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库位编码',
  `area_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库位名称',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`line_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=200 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='生产领料单行表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wm_issue_line`
--

LOCK TABLES `wm_issue_line` WRITE;
/*!40000 ALTER TABLE `wm_issue_line` DISABLE KEYS */;
/*!40000 ALTER TABLE `wm_issue_line` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wm_item_consume`
--

DROP TABLE IF EXISTS `wm_item_consume`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wm_item_consume` (
  `record_id` bigint NOT NULL AUTO_INCREMENT COMMENT '记录ID',
  `workorder_id` bigint DEFAULT NULL COMMENT '生产工单ID',
  `workorder_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '生产工单编码',
  `workorder_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '生产工单名称',
  `task_id` bigint DEFAULT NULL COMMENT '生产任务ID',
  `task_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '生产任务编号',
  `task_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '生产任务名称',
  `workstation_id` bigint DEFAULT NULL COMMENT '工作站ID',
  `workstation_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '工作站编号',
  `workstation_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '工作站名称',
  `process_id` bigint DEFAULT NULL COMMENT '工序ID',
  `process_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '工序编号',
  `process_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '工序名称',
  `consume_date` datetime DEFAULT NULL COMMENT '消耗日期',
  `status` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT 'PREPARE' COMMENT '单据状态',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`record_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=201 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='物料消耗记录表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wm_item_consume`
--

LOCK TABLES `wm_item_consume` WRITE;
/*!40000 ALTER TABLE `wm_item_consume` DISABLE KEYS */;
INSERT INTO `wm_item_consume` VALUES (200,201,'MO202411080001','工单2',200,'TASK20240001','铁板【5】毫米',200,'WS0120','测试工作站',200,'PROCESS195','注塑','2024-11-15 16:17:26','PREPARE','',NULL,NULL,0,0,'',NULL,'',NULL);
/*!40000 ALTER TABLE `wm_item_consume` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wm_item_consume_line`
--

DROP TABLE IF EXISTS `wm_item_consume_line`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wm_item_consume_line` (
  `line_id` bigint NOT NULL AUTO_INCREMENT COMMENT '行ID',
  `record_id` bigint DEFAULT NULL COMMENT '消耗记录ID',
  `material_stock_id` bigint DEFAULT NULL COMMENT '库存ID',
  `item_id` bigint NOT NULL COMMENT '产品物料ID',
  `item_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '产品物料编码',
  `item_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '产品物料名称',
  `specification` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '规格型号',
  `unit_of_measure` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '单位',
  `quantity_consume` double(12,2) NOT NULL COMMENT '消耗数量',
  `batch_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '领料批次号',
  `warehouse_id` bigint DEFAULT NULL COMMENT '仓库ID',
  `warehouse_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '仓库编码',
  `warehouse_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '仓库名称',
  `location_id` bigint DEFAULT NULL COMMENT '库区ID',
  `location_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库区编码',
  `location_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库区名称',
  `area_id` bigint DEFAULT NULL COMMENT '库位ID',
  `area_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库位编码',
  `area_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库位名称',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`line_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=200 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='物料消耗记录行表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wm_item_consume_line`
--

LOCK TABLES `wm_item_consume_line` WRITE;
/*!40000 ALTER TABLE `wm_item_consume_line` DISABLE KEYS */;
/*!40000 ALTER TABLE `wm_item_consume_line` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wm_item_recpt`
--

DROP TABLE IF EXISTS `wm_item_recpt`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wm_item_recpt` (
  `recpt_id` bigint NOT NULL AUTO_INCREMENT COMMENT '入库单ID',
  `recpt_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '入库单编号',
  `recpt_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '入库单名称',
  `iqc_id` bigint DEFAULT NULL COMMENT '来料检验单ID',
  `iqc_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '来料检验单编号',
  `po_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '采购订单编号',
  `vendor_id` bigint DEFAULT NULL COMMENT '供应商ID',
  `vendor_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '供应商编码',
  `vendor_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '供应商名称',
  `vendor_nick` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '供应商简称',
  `warehouse_id` bigint DEFAULT NULL COMMENT '仓库ID',
  `warehouse_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '仓库编码',
  `warehouse_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '仓库名称',
  `location_id` bigint DEFAULT NULL COMMENT '库区ID',
  `location_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库区编码',
  `location_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库区名称',
  `area_id` bigint DEFAULT NULL COMMENT '库位ID',
  `area_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库位编码',
  `area_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库位名称',
  `recpt_date` datetime DEFAULT NULL COMMENT '入库日期',
  `status` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT 'PREPARE' COMMENT '单据状态',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`recpt_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=206 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='物料入库单表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wm_item_recpt`
--

LOCK TABLES `wm_item_recpt` WRITE;
/*!40000 ALTER TABLE `wm_item_recpt` DISABLE KEYS */;
INSERT INTO `wm_item_recpt` VALUES (200,'R20241107001','PVC颗粒采购',NULL,NULL,'100·',200,'V00059','比亚迪','BYD',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2024-11-07 00:00:00','FINISHED','',NULL,NULL,0,0,'admin','2024-11-07 22:09:13','','2024-11-08 15:42:41'),(201,'R20241115002','测试2',NULL,NULL,'1002',200,'V00059','比亚迪','BYD',201,'WH158','测试仓库',201,'L046','1库区',202,'A0036','1原料位','2024-11-12 00:00:00','PREPARE','测试测试',NULL,NULL,0,0,'admin','2024-11-15 14:35:29','',NULL),(203,'13213','13123',NULL,NULL,'123123',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2025-11-29 00:00:00','PREPARE','',NULL,NULL,0,0,'admin','2025-11-29 15:27:42','admin','2025-11-29 15:28:55'),(204,'IR20251129001','qeqeqeq',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2025-11-29 00:00:00','PREPARE','',NULL,NULL,0,0,'admin','2025-11-29 17:01:13','',NULL),(205,'IR20251129002','test-1',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2025-11-29 00:00:00','PREPARE','',NULL,NULL,0,0,'admin','2025-11-29 17:17:29','',NULL);
/*!40000 ALTER TABLE `wm_item_recpt` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wm_item_recpt_line`
--

DROP TABLE IF EXISTS `wm_item_recpt_line`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wm_item_recpt_line` (
  `line_id` bigint NOT NULL AUTO_INCREMENT COMMENT '行ID',
  `recpt_id` bigint DEFAULT NULL COMMENT '入库单ID',
  `item_id` bigint NOT NULL COMMENT '产品物料ID',
  `item_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '产品物料编码',
  `item_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '产品物料名称',
  `specification` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '规格型号',
  `unit_of_measure` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '单位',
  `quantity_recived` double(12,2) NOT NULL COMMENT '入库数量',
  `batch_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '入库批次号',
  `warehouse_id` bigint DEFAULT NULL COMMENT '仓库ID',
  `warehouse_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '仓库编码',
  `warehouse_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '仓库名称',
  `location_id` bigint DEFAULT NULL COMMENT '库区ID',
  `location_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库区编码',
  `location_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库区名称',
  `area_id` bigint DEFAULT NULL COMMENT '库位ID',
  `area_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库位编码',
  `area_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库位名称',
  `expire_date` datetime DEFAULT NULL COMMENT '有效期',
  `iqc_check` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '是否来料检验',
  `iqc_id` bigint DEFAULT NULL COMMENT '来料检验单ID',
  `iqc_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '来料检验单编号',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`line_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=202 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='物料入库单行表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wm_item_recpt_line`
--

LOCK TABLES `wm_item_recpt_line` WRITE;
/*!40000 ALTER TABLE `wm_item_recpt_line` DISABLE KEYS */;
INSERT INTO `wm_item_recpt_line` VALUES (200,200,200,'1001','测试物料',NULL,'11',1.00,'101',201,'WH158','测试仓库',201,'L046','1库区',202,'A0036','1原料位','2024-11-16 00:00:00','N',NULL,NULL,'',NULL,NULL,0,0,'admin','2024-11-08 15:34:36','',NULL),(201,201,200,'1001','测试物料','200','PCS',1.00,'1002',201,'WH158','测试仓库',201,'L046','1库区',202,'A0036','1原料位','2024-11-30 00:00:00','N',NULL,NULL,'',NULL,NULL,0,0,'admin','2024-11-15 14:37:20','',NULL);
/*!40000 ALTER TABLE `wm_item_recpt_line` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wm_material_stock`
--

DROP TABLE IF EXISTS `wm_material_stock`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wm_material_stock` (
  `material_stock_id` bigint NOT NULL AUTO_INCREMENT COMMENT '事务ID',
  `item_type_id` bigint DEFAULT NULL COMMENT '物料类型ID',
  `item_id` bigint NOT NULL COMMENT '产品物料ID',
  `item_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '产品物料编码',
  `item_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '产品物料名称',
  `specification` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '规格型号',
  `unit_of_measure` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '单位',
  `batch_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '批次号',
  `workorder_id` bigint DEFAULT NULL COMMENT '生产工单ID',
  `workorder_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '生产工单编号',
  `vendor_id` bigint DEFAULT NULL COMMENT '供应商ID',
  `vendor_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '供应商编号',
  `vendor_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '供应商名称',
  `vendor_nick` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '供应商简称',
  `client_id` bigint DEFAULT NULL COMMENT '客户ID',
  `client_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '客户编码',
  `client_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '客户名称',
  `client_nick` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '客户简称',
  `warehouse_id` bigint NOT NULL COMMENT '仓库ID',
  `warehouse_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '仓库编码',
  `warehouse_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '仓库名称',
  `location_id` bigint DEFAULT NULL COMMENT '库区ID',
  `location_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库区编码',
  `location_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库区名称',
  `area_id` bigint DEFAULT NULL COMMENT '库位ID',
  `area_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库位编码',
  `area_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库位名称',
  `package_id` bigint DEFAULT NULL COMMENT '容器ID',
  `package_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '容器编号',
  `quantity_onhand` double(12,2) DEFAULT NULL COMMENT '在库数量',
  `quantity_reserved` double(12,2) DEFAULT NULL COMMENT '保留数量',
  `recpt_date` datetime DEFAULT NULL COMMENT '入库时间',
  `expire_date` datetime DEFAULT NULL COMMENT '库存有效期',
  `production_date` datetime DEFAULT NULL,
  `frozen_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'N' COMMENT '是否冻结',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`material_stock_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=202 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='库存记录表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wm_material_stock`
--

LOCK TABLES `wm_material_stock` WRITE;
/*!40000 ALTER TABLE `wm_material_stock` DISABLE KEYS */;
INSERT INTO `wm_material_stock` VALUES (200,200,200,'1001','测试物料',NULL,'11','101',NULL,NULL,200,'V00059','比亚迪','BYD',NULL,NULL,NULL,NULL,201,'WH158','测试仓库',201,'L046','1库区',202,'A0036','1原料位',NULL,NULL,1.00,NULL,'2024-11-07 00:00:00','2024-11-16 00:00:00',NULL,'N',NULL,NULL,0,0,'',NULL,'',NULL),(201,202,201,'IF2024110635','铁板','100','毫米','2',201,'MO202411080001',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,200,'XBK_VIRTUAL','线边库-虚拟',200,'XBKKQ_VIRTUAL','线边库库区-虚拟',200,'XBKKW_VIRTUAL','线边库库位-虚拟',NULL,NULL,10.00,NULL,'2024-11-15 16:17:26',NULL,NULL,'N',NULL,NULL,0,0,'',NULL,'',NULL);
/*!40000 ALTER TABLE `wm_material_stock` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wm_outsource_issue`
--

DROP TABLE IF EXISTS `wm_outsource_issue`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wm_outsource_issue` (
  `issue_id` bigint NOT NULL AUTO_INCREMENT COMMENT '领料单ID',
  `issue_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '领料单编号',
  `issue_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '领料单名称',
  `workorder_id` bigint DEFAULT NULL COMMENT '生产工单ID',
  `workorder_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '生产工单编码',
  `vendor_id` bigint DEFAULT NULL COMMENT '供应商ID',
  `vendor_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '供应商编码',
  `vendor_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '供应商名称',
  `vendor_nick` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '供应商简称',
  `warehouse_id` bigint DEFAULT NULL COMMENT '仓库ID',
  `warehouse_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '仓库编码',
  `warehouse_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '仓库名称',
  `location_id` bigint DEFAULT NULL COMMENT '库区ID',
  `location_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库区编码',
  `location_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库区名称',
  `area_id` bigint DEFAULT NULL COMMENT '库位ID',
  `area_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库位编码',
  `area_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库位名称',
  `issue_date` datetime DEFAULT NULL COMMENT '领料日期',
  `status` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT 'PREPARE' COMMENT '单据状态',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`issue_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=200 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='外协领料单头表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wm_outsource_issue`
--

LOCK TABLES `wm_outsource_issue` WRITE;
/*!40000 ALTER TABLE `wm_outsource_issue` DISABLE KEYS */;
/*!40000 ALTER TABLE `wm_outsource_issue` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wm_outsource_issue_line`
--

DROP TABLE IF EXISTS `wm_outsource_issue_line`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wm_outsource_issue_line` (
  `line_id` bigint NOT NULL AUTO_INCREMENT COMMENT '行ID',
  `issue_id` bigint DEFAULT NULL COMMENT '领料单ID',
  `material_stock_id` bigint DEFAULT NULL COMMENT '库存ID',
  `item_id` bigint NOT NULL COMMENT '产品物料ID',
  `item_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '产品物料编码',
  `item_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '产品物料名称',
  `specification` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '规格型号',
  `unit_of_measure` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '单位',
  `quantity_issued` double(12,2) NOT NULL COMMENT '领料数量',
  `batch_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '领料批次号',
  `warehouse_id` bigint DEFAULT NULL COMMENT '仓库ID',
  `warehouse_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '仓库编码',
  `warehouse_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '仓库名称',
  `location_id` bigint DEFAULT NULL COMMENT '库区ID',
  `location_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库区编码',
  `location_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库区名称',
  `area_id` bigint DEFAULT NULL COMMENT '库位ID',
  `area_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库位编码',
  `area_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库位名称',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`line_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=200 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='外协领料单行表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wm_outsource_issue_line`
--

LOCK TABLES `wm_outsource_issue_line` WRITE;
/*!40000 ALTER TABLE `wm_outsource_issue_line` DISABLE KEYS */;
/*!40000 ALTER TABLE `wm_outsource_issue_line` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wm_outsource_recpt`
--

DROP TABLE IF EXISTS `wm_outsource_recpt`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wm_outsource_recpt` (
  `recpt_id` bigint NOT NULL AUTO_INCREMENT COMMENT '入库单ID',
  `recpt_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '入库单编号',
  `recpt_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '入库单名称',
  `iqc_id` bigint DEFAULT NULL COMMENT '来料检验单ID',
  `iqc_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '来料检验单编号',
  `workorder_id` bigint DEFAULT NULL COMMENT '外协工单ID',
  `workorder_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '外协工单编号',
  `vendor_id` bigint DEFAULT NULL COMMENT '供应商ID',
  `vendor_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '供应商编码',
  `vendor_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '供应商名称',
  `vendor_nick` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '供应商简称',
  `warehouse_id` bigint DEFAULT NULL COMMENT '仓库ID',
  `warehouse_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '仓库编码',
  `warehouse_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '仓库名称',
  `location_id` bigint DEFAULT NULL COMMENT '库区ID',
  `location_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库区编码',
  `location_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库区名称',
  `area_id` bigint DEFAULT NULL COMMENT '库位ID',
  `area_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库位编码',
  `area_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库位名称',
  `recpt_date` datetime DEFAULT NULL COMMENT '入库日期',
  `status` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT 'PREPARE' COMMENT '单据状态',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`recpt_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=200 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='外协入库单表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wm_outsource_recpt`
--

LOCK TABLES `wm_outsource_recpt` WRITE;
/*!40000 ALTER TABLE `wm_outsource_recpt` DISABLE KEYS */;
/*!40000 ALTER TABLE `wm_outsource_recpt` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wm_outsource_recpt_line`
--

DROP TABLE IF EXISTS `wm_outsource_recpt_line`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wm_outsource_recpt_line` (
  `line_id` bigint NOT NULL AUTO_INCREMENT COMMENT '行ID',
  `recpt_id` bigint DEFAULT NULL COMMENT '入库单ID',
  `item_id` bigint NOT NULL COMMENT '产品物料ID',
  `item_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '产品物料编码',
  `item_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '产品物料名称',
  `specification` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '规格型号',
  `unit_of_measure` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '单位',
  `quantity_recived` double(12,2) NOT NULL COMMENT '入库数量',
  `batch_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '入库批次号',
  `warehouse_id` bigint DEFAULT NULL COMMENT '仓库ID',
  `warehouse_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '仓库编码',
  `warehouse_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '仓库名称',
  `location_id` bigint DEFAULT NULL COMMENT '库区ID',
  `location_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库区编码',
  `location_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库区名称',
  `area_id` bigint DEFAULT NULL COMMENT '库位ID',
  `area_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库位编码',
  `area_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库位名称',
  `expire_date` datetime DEFAULT NULL COMMENT '有效期',
  `iqc_check` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '是否来料检验',
  `iqc_id` bigint DEFAULT NULL COMMENT '来料检验单ID',
  `iqc_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '来料检验单编号',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`line_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=200 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='外协入库单行表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wm_outsource_recpt_line`
--

LOCK TABLES `wm_outsource_recpt_line` WRITE;
/*!40000 ALTER TABLE `wm_outsource_recpt_line` DISABLE KEYS */;
/*!40000 ALTER TABLE `wm_outsource_recpt_line` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wm_package`
--

DROP TABLE IF EXISTS `wm_package`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wm_package` (
  `package_id` bigint NOT NULL AUTO_INCREMENT COMMENT '装箱单ID',
  `parent_id` bigint NOT NULL DEFAULT '0' COMMENT '父箱ID',
  `ancestors` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '0' COMMENT '所有父节点ID',
  `package_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '装箱单编号',
  `barcode_id` bigint DEFAULT NULL COMMENT '条码ID',
  `barcode_content` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '条码内容',
  `barcode_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '条码地址',
  `package_date` datetime NOT NULL COMMENT '装箱日期',
  `so_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '销售订单编号',
  `invoice_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '发票编号',
  `client_id` bigint DEFAULT NULL COMMENT '客户ID',
  `client_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '客户编码',
  `client_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '客户名称',
  `client_nick` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '客户简称',
  `package_length` double(12,4) DEFAULT NULL COMMENT '箱长度',
  `package_width` double(12,4) DEFAULT NULL COMMENT '箱宽度',
  `package_height` double(12,4) DEFAULT NULL COMMENT '箱高度',
  `size_unit` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '尺寸单位',
  `net_weight` double(12,4) DEFAULT NULL COMMENT '净重',
  `cross_weight` double(12,4) DEFAULT NULL COMMENT '毛重',
  `weight_unit` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '重量单位',
  `inspector` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '检查员用户名',
  `inspector_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '检查员名称',
  `status` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT 'PREPARE' COMMENT '状态',
  `enable_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT 'Y' COMMENT '是否生效',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`package_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=203 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='装箱单表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wm_package`
--

LOCK TABLES `wm_package` WRITE;
/*!40000 ALTER TABLE `wm_package` DISABLE KEYS */;
INSERT INTO `wm_package` VALUES (200,0,'0','PACK202411080001',202,'PACKAGE-PACK202411080001','http://127.0.0.1:9000/public-bucket-mes/2024/11/08/PACKAGE-PACK202411080001_20241108164440A005.png','2024-11-08 00:00:00','101',NULL,NULL,'101','张三',NULL,11.0000,11.0000,11.0000,NULL,10.0000,15.0000,NULL,NULL,'张三','PREPARE','Y','',NULL,NULL,0,0,'','2024-11-08 16:44:41','','2024-11-08 16:51:31'),(201,0,'0','PACK202511290001',204,'PACKAGE-PACK202511290001',NULL,'2025-11-29 00:00:00','123132',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'PREPARE','Y','',NULL,NULL,0,0,'','2025-11-29 15:04:25','','2025-11-29 15:04:26'),(202,0,'0','PACK202511290003',206,'PACKAGE-PACK202511290003',NULL,'2025-11-29 00:00:00',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'PREPARE','Y','',NULL,NULL,0,0,'','2025-11-29 17:26:35','','2025-11-29 17:26:36');
/*!40000 ALTER TABLE `wm_package` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wm_package_line`
--

DROP TABLE IF EXISTS `wm_package_line`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wm_package_line` (
  `line_id` bigint NOT NULL AUTO_INCREMENT COMMENT '明细行ID',
  `package_id` bigint NOT NULL COMMENT '装箱单ID',
  `material_stock_id` bigint DEFAULT NULL COMMENT '库存记录ID',
  `item_id` bigint NOT NULL COMMENT '产品物料ID',
  `item_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '产品物料编码',
  `item_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '产品物料名称',
  `specification` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '规格型号',
  `unit_of_measure` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '单位',
  `quantity_package` double(12,2) NOT NULL COMMENT '装箱数量',
  `workorder_id` bigint DEFAULT NULL COMMENT '生产工单ID',
  `workorder_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '生产工单编号',
  `batch_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '批次号',
  `warehouse_id` bigint DEFAULT NULL COMMENT '仓库ID',
  `warehouse_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '仓库编码',
  `warehouse_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '仓库名称',
  `location_id` bigint DEFAULT NULL COMMENT '库区ID',
  `location_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库区编码',
  `location_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库区名称',
  `area_id` bigint DEFAULT NULL COMMENT '库位ID',
  `area_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库位编码',
  `area_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库位名称',
  `expire_date` datetime DEFAULT NULL COMMENT '有效期',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`line_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=201 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='装箱明细表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wm_package_line`
--

LOCK TABLES `wm_package_line` WRITE;
/*!40000 ALTER TABLE `wm_package_line` DISABLE KEYS */;
INSERT INTO `wm_package_line` VALUES (200,200,NULL,200,'1001','测试物料',NULL,'千克',0.00,200,'MO202411070001',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,0,0,'','2024-11-08 16:51:13','',NULL);
/*!40000 ALTER TABLE `wm_package_line` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wm_product_produce`
--

DROP TABLE IF EXISTS `wm_product_produce`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wm_product_produce` (
  `record_id` bigint NOT NULL AUTO_INCREMENT COMMENT '入库单ID',
  `workorder_id` bigint DEFAULT NULL COMMENT '生产工单ID',
  `workorder_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '生产工单编码',
  `workorder_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '生产工单名称',
  `task_id` bigint DEFAULT NULL COMMENT '生产任务ID',
  `task_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '生产任务编号',
  `task_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '生产任务名称',
  `workstation_id` bigint DEFAULT NULL COMMENT '工作站ID',
  `workstation_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '工作站编号',
  `workstation_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '工作站名称',
  `process_id` bigint DEFAULT NULL COMMENT '工序ID',
  `process_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '工序编号',
  `process_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '工序名称',
  `produce_date` datetime DEFAULT NULL COMMENT '生产日期',
  `status` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT 'PREPARE' COMMENT '单据状态',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`record_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=201 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='产品产出记录表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wm_product_produce`
--

LOCK TABLES `wm_product_produce` WRITE;
/*!40000 ALTER TABLE `wm_product_produce` DISABLE KEYS */;
INSERT INTO `wm_product_produce` VALUES (200,201,'MO202411080001','工单2',200,'TASK20240001','铁板【5】毫米',200,'WS0120','测试工作站',200,'PROCESS195','注塑','2024-11-15 16:17:26','FINISHED','',NULL,NULL,0,0,'',NULL,'','2024-11-15 16:17:26');
/*!40000 ALTER TABLE `wm_product_produce` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wm_product_produce_line`
--

DROP TABLE IF EXISTS `wm_product_produce_line`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wm_product_produce_line` (
  `line_id` bigint NOT NULL AUTO_INCREMENT COMMENT '行ID',
  `record_id` bigint DEFAULT NULL COMMENT '产出记录ID',
  `item_id` bigint NOT NULL COMMENT '产品物料ID',
  `item_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '产品物料编码',
  `item_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '产品物料名称',
  `specification` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '规格型号',
  `unit_of_measure` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '单位',
  `quantity_produce` double(12,2) NOT NULL COMMENT '产出数量',
  `batch_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '批次号',
  `warehouse_id` bigint DEFAULT NULL COMMENT '仓库ID',
  `warehouse_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '仓库编码',
  `warehouse_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '仓库名称',
  `location_id` bigint DEFAULT NULL COMMENT '库区ID',
  `location_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库区编码',
  `location_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库区名称',
  `area_id` bigint DEFAULT NULL COMMENT '库位ID',
  `area_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库位编码',
  `area_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库位名称',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`line_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=201 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='产品产出记录表行表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wm_product_produce_line`
--

LOCK TABLES `wm_product_produce_line` WRITE;
/*!40000 ALTER TABLE `wm_product_produce_line` DISABLE KEYS */;
INSERT INTO `wm_product_produce_line` VALUES (200,200,201,'IF2024110635','铁板','100','毫米',10.00,'2',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,0,0,'',NULL,'',NULL);
/*!40000 ALTER TABLE `wm_product_produce_line` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wm_product_recpt`
--

DROP TABLE IF EXISTS `wm_product_recpt`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wm_product_recpt` (
  `recpt_id` bigint NOT NULL AUTO_INCREMENT COMMENT '入库单ID',
  `recpt_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '入库单编号',
  `recpt_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '入库单名称',
  `workorder_id` bigint DEFAULT NULL COMMENT '生产工单ID',
  `workorder_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '生产工单编码',
  `workorder_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '生产工单名称',
  `item_id` bigint NOT NULL COMMENT '产品物料ID',
  `item_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '产品物料编码',
  `item_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '产品物料名称',
  `specification` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '规格型号',
  `unit_of_measure` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '单位',
  `warehouse_id` bigint DEFAULT NULL COMMENT '仓库ID',
  `warehouse_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '仓库编码',
  `warehouse_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '仓库名称',
  `location_id` bigint DEFAULT NULL COMMENT '库区ID',
  `location_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库区编码',
  `location_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库区名称',
  `area_id` bigint DEFAULT NULL COMMENT '库位ID',
  `area_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库位编码',
  `area_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库位名称',
  `recpt_date` datetime DEFAULT NULL COMMENT '入库日期',
  `status` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT 'PREPARE' COMMENT '单据状态',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`recpt_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=204 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='产品入库录表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wm_product_recpt`
--

LOCK TABLES `wm_product_recpt` WRITE;
/*!40000 ALTER TABLE `wm_product_recpt` DISABLE KEYS */;
INSERT INTO `wm_product_recpt` VALUES (200,'PR20241115001','测试2',200,'MO202411070001','生产PVC',200,'1001','测试物料',NULL,'千克',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2024-11-15 00:00:00','PREPARE','测试',NULL,NULL,0,0,'admin','2024-11-15 14:41:47','admin','2025-11-29 15:31:49'),(201,'231321','123132',NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2025-11-29 00:00:00','PREPARE','123',NULL,NULL,0,0,'admin','2025-11-29 16:02:30','',NULL),(202,'test','123123',202,'MO202411150001','测试工单',200,'1001','测试物料','200','个',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2025-11-29 00:00:00','PREPARE','123123123',NULL,NULL,0,0,'admin','2025-11-29 16:22:06','admin','2025-11-29 17:23:20'),(203,'PR20251129001','请问',NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2025-11-29 00:00:00','PREPARE','',NULL,NULL,0,0,'admin','2025-11-29 17:35:57','',NULL);
/*!40000 ALTER TABLE `wm_product_recpt` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wm_product_recpt_line`
--

DROP TABLE IF EXISTS `wm_product_recpt_line`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wm_product_recpt_line` (
  `line_id` bigint NOT NULL AUTO_INCREMENT COMMENT '行ID',
  `recpt_id` bigint DEFAULT NULL COMMENT '入库记录ID',
  `material_stock_id` bigint DEFAULT NULL COMMENT '库存记录ID',
  `item_id` bigint NOT NULL COMMENT '产品物料ID',
  `item_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '产品物料编码',
  `item_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '产品物料名称',
  `specification` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '规格型号',
  `unit_of_measure` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '单位',
  `quantity_recived` double(12,2) NOT NULL COMMENT '入库数量',
  `workorder_id` bigint DEFAULT NULL COMMENT '生产工单ID',
  `workorder_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '生产工单编码',
  `workorder_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '生产工单名称',
  `batch_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '批次号',
  `warehouse_id` bigint DEFAULT NULL COMMENT '仓库ID',
  `warehouse_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '仓库编码',
  `warehouse_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '仓库名称',
  `location_id` bigint DEFAULT NULL COMMENT '库区ID',
  `location_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库区编码',
  `location_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库区名称',
  `area_id` bigint DEFAULT NULL COMMENT '库位ID',
  `area_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库位编码',
  `area_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库位名称',
  `expire_date` datetime DEFAULT NULL COMMENT '有效期',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`line_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=201 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='产品入库记录表行表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wm_product_recpt_line`
--

LOCK TABLES `wm_product_recpt_line` WRITE;
/*!40000 ALTER TABLE `wm_product_recpt_line` DISABLE KEYS */;
INSERT INTO `wm_product_recpt_line` VALUES (200,202,NULL,200,'1001','测试物料','200','PCS',7.01,NULL,NULL,NULL,NULL,208,'WH164','123123',204,'L049','库区1',205,'A0037','库位1',NULL,'',NULL,NULL,0,0,'admin','2025-11-29 17:20:47','','2025-11-29 17:22:52');
/*!40000 ALTER TABLE `wm_product_recpt_line` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wm_product_salse`
--

DROP TABLE IF EXISTS `wm_product_salse`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wm_product_salse` (
  `salse_id` bigint NOT NULL AUTO_INCREMENT COMMENT '出库单ID',
  `salse_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '出库单编号',
  `salse_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '出库单名称',
  `oqc_id` bigint DEFAULT NULL COMMENT '出货检验单ID',
  `oqc_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '出货检验单编号',
  `so_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '销售订单编号',
  `client_id` bigint DEFAULT NULL COMMENT '客户ID',
  `client_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '客户编码',
  `client_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '客户名称',
  `client_nick` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '客户简称',
  `warehouse_id` bigint DEFAULT NULL COMMENT '仓库ID',
  `warehouse_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '仓库编码',
  `warehouse_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '仓库名称',
  `location_id` bigint DEFAULT NULL COMMENT '库区ID',
  `location_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库区编码',
  `location_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库区名称',
  `area_id` bigint DEFAULT NULL COMMENT '库位ID',
  `area_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库位编码',
  `area_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库位名称',
  `salse_date` datetime DEFAULT NULL COMMENT '出库日期',
  `status` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT 'PREPARE' COMMENT '单据状态',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`salse_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=205 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='销售出库单表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wm_product_salse`
--

LOCK TABLES `wm_product_salse` WRITE;
/*!40000 ALTER TABLE `wm_product_salse` DISABLE KEYS */;
INSERT INTO `wm_product_salse` VALUES (200,'PS20241108001','出库1',NULL,NULL,'102',NULL,'101',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2024-11-08 00:00:00','PREPARE','',NULL,NULL,0,0,'admin','2024-11-08 16:32:45','','2024-11-08 16:33:32'),(202,'12313212','123123',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2025-11-29 00:00:00','PREPARE','',NULL,NULL,0,0,'admin','2025-11-29 15:31:59','',NULL),(203,'PS20251129002','123',NULL,NULL,NULL,NULL,NULL,'123',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2025-11-29 00:00:00','PREPARE','',NULL,NULL,0,0,'admin','2025-11-29 17:01:34','',NULL),(204,'PS20251129003','1234567',NULL,NULL,'12345678',202,'C00202','李四',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2025-11-29 00:00:00','PREPARE','',NULL,NULL,0,0,'admin','2025-11-29 17:24:57','admin','2025-11-29 17:25:26');
/*!40000 ALTER TABLE `wm_product_salse` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wm_product_salse_line`
--

DROP TABLE IF EXISTS `wm_product_salse_line`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wm_product_salse_line` (
  `line_id` bigint NOT NULL AUTO_INCREMENT COMMENT '行ID',
  `salse_id` bigint DEFAULT NULL COMMENT '出库记录ID',
  `material_stock_id` bigint DEFAULT NULL COMMENT '库存记录ID',
  `item_id` bigint NOT NULL COMMENT '产品物料ID',
  `item_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '产品物料编码',
  `item_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '产品物料名称',
  `specification` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '规格型号',
  `unit_of_measure` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '单位',
  `quantity_salse` double(12,2) NOT NULL COMMENT '出库数量',
  `batch_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '批次号',
  `warehouse_id` bigint DEFAULT NULL COMMENT '仓库ID',
  `warehouse_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '仓库编码',
  `warehouse_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '仓库名称',
  `location_id` bigint DEFAULT NULL COMMENT '库区ID',
  `location_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库区编码',
  `location_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库区名称',
  `area_id` bigint DEFAULT NULL COMMENT '库位ID',
  `area_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库位编码',
  `area_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库位名称',
  `oqc_check` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '是否出货检验',
  `oqc_id` bigint DEFAULT NULL COMMENT '出货检验单ID',
  `oqc_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '出货检验单编号',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`line_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=202 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='产品销售出库行表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wm_product_salse_line`
--

LOCK TABLES `wm_product_salse_line` WRITE;
/*!40000 ALTER TABLE `wm_product_salse_line` DISABLE KEYS */;
INSERT INTO `wm_product_salse_line` VALUES (200,200,200,200,'1001','测试物料','100','11',1.00,'101',201,'WH158','测试仓库',201,'L046','1库区',202,'A0036','1原料位','N',NULL,NULL,'',NULL,NULL,0,0,'admin','2024-11-08 16:33:28','',NULL),(201,204,NULL,200,'1001','测试物料','200','PCS',5.01,NULL,208,NULL,NULL,204,NULL,NULL,205,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,0,0,'admin','2025-11-29 17:25:11','',NULL);
/*!40000 ALTER TABLE `wm_product_salse_line` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wm_rt_issue`
--

DROP TABLE IF EXISTS `wm_rt_issue`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wm_rt_issue` (
  `rt_id` bigint NOT NULL AUTO_INCREMENT COMMENT '退料单ID',
  `rt_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '退料单编号',
  `rt_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '退料单名称',
  `workorder_id` bigint DEFAULT NULL COMMENT '生产工单ID',
  `workorder_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '生产工单编码',
  `warehouse_id` bigint DEFAULT NULL COMMENT '仓库ID',
  `warehouse_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '仓库编码',
  `warehouse_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '仓库名称',
  `location_id` bigint DEFAULT NULL COMMENT '库区ID',
  `location_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库区编码',
  `location_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库区名称',
  `area_id` bigint DEFAULT NULL COMMENT '库位ID',
  `area_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库位编码',
  `area_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库位名称',
  `rt_date` datetime DEFAULT NULL COMMENT '退料日期',
  `status` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT 'PREPARE' COMMENT '单据状态',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`rt_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=205 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='生产退料单头表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wm_rt_issue`
--

LOCK TABLES `wm_rt_issue` WRITE;
/*!40000 ALTER TABLE `wm_rt_issue` DISABLE KEYS */;
INSERT INTO `wm_rt_issue` VALUES (200,'RT202411150001','测试2',200,'MO202411070001',201,'WH158','测试仓库',201,'L046','1库区',202,'A0036','1原料位','2024-11-15 00:00:00','PREPARE','测试退料',NULL,NULL,0,0,'admin','2024-11-15 14:40:27','',NULL),(202,'123123','123123',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2025-11-29 00:00:00','PREPARE','',NULL,NULL,0,0,'admin','2025-11-29 15:29:17','admin','2025-11-29 17:20:31'),(203,'RI20251129001','123123',NULL,'1321',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2025-11-29 00:00:00','PREPARE','123',NULL,NULL,0,0,'admin','2025-11-29 17:01:23','',NULL),(204,'RI20251129002','132',NULL,'123',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2025-11-29 00:00:00','PREPARE','',NULL,NULL,0,0,'admin','2025-11-29 17:17:58','',NULL);
/*!40000 ALTER TABLE `wm_rt_issue` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wm_rt_issue_line`
--

DROP TABLE IF EXISTS `wm_rt_issue_line`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wm_rt_issue_line` (
  `line_id` bigint NOT NULL AUTO_INCREMENT COMMENT '行ID',
  `rt_id` bigint DEFAULT NULL COMMENT '退料单ID',
  `material_stock_id` bigint DEFAULT NULL COMMENT '库存ID',
  `item_id` bigint NOT NULL COMMENT '产品物料ID',
  `item_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '产品物料编码',
  `item_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '产品物料名称',
  `specification` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '规格型号',
  `unit_of_measure` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '单位',
  `quantity_rt` double(12,2) NOT NULL COMMENT '退料数量',
  `batch_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '领料批次号',
  `warehouse_id` bigint DEFAULT NULL COMMENT '仓库ID',
  `warehouse_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '仓库编码',
  `warehouse_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '仓库名称',
  `location_id` bigint DEFAULT NULL COMMENT '库区ID',
  `location_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库区编码',
  `location_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库区名称',
  `area_id` bigint DEFAULT NULL COMMENT '库位ID',
  `area_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库位编码',
  `area_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库位名称',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`line_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=200 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='生产退料单行表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wm_rt_issue_line`
--

LOCK TABLES `wm_rt_issue_line` WRITE;
/*!40000 ALTER TABLE `wm_rt_issue_line` DISABLE KEYS */;
/*!40000 ALTER TABLE `wm_rt_issue_line` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wm_rt_salse`
--

DROP TABLE IF EXISTS `wm_rt_salse`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wm_rt_salse` (
  `rt_id` bigint NOT NULL AUTO_INCREMENT COMMENT '退货单ID',
  `rt_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '退货单编号',
  `rt_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '退货单名称',
  `so_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '销售订单编号',
  `client_id` bigint DEFAULT NULL COMMENT '客户ID',
  `client_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '客户编码',
  `client_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '客户名称',
  `client_nick` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '客户简称',
  `warehouse_id` bigint DEFAULT NULL COMMENT '仓库ID',
  `warehouse_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '仓库编码',
  `warehouse_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '仓库名称',
  `location_id` bigint DEFAULT NULL COMMENT '库区ID',
  `location_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库区编码',
  `location_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库区名称',
  `area_id` bigint DEFAULT NULL COMMENT '库位ID',
  `area_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库位编码',
  `area_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库位名称',
  `rt_date` datetime DEFAULT NULL COMMENT '退货日期',
  `rt_reason` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '退货原因',
  `status` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT 'PREPARE' COMMENT '单据状态',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`rt_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=203 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='产品销售退货单表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wm_rt_salse`
--

LOCK TABLES `wm_rt_salse` WRITE;
/*!40000 ALTER TABLE `wm_rt_salse` DISABLE KEYS */;
INSERT INTO `wm_rt_salse` VALUES (200,'RS20241115001','测试2','1002',200,'C00200','张三',NULL,201,'WH158','测试仓库',201,'L046','1库区',202,'A0036','1原料位','2024-11-15 00:00:00','不需要了','PREPARE','',NULL,NULL,0,0,'admin','2024-11-15 14:45:09','admin','2025-11-29 17:26:23'),(202,'RS20251129001','1231233',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2025-11-29 00:00:00',NULL,'PREPARE','',NULL,NULL,0,0,'admin','2025-11-29 17:36:13','',NULL);
/*!40000 ALTER TABLE `wm_rt_salse` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wm_rt_salse_line`
--

DROP TABLE IF EXISTS `wm_rt_salse_line`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wm_rt_salse_line` (
  `line_id` bigint NOT NULL AUTO_INCREMENT COMMENT '行ID',
  `rt_id` bigint DEFAULT NULL COMMENT '退货单ID',
  `item_id` bigint NOT NULL COMMENT '产品物料ID',
  `item_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '产品物料编码',
  `item_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '产品物料名称',
  `specification` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '规格型号',
  `unit_of_measure` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '单位',
  `quantity_rted` double(12,2) NOT NULL COMMENT '退货数量',
  `batch_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '批次号',
  `warehouse_id` bigint DEFAULT NULL COMMENT '仓库ID',
  `warehouse_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '仓库编码',
  `warehouse_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '仓库名称',
  `location_id` bigint DEFAULT NULL COMMENT '库区ID',
  `location_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库区编码',
  `location_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库区名称',
  `area_id` bigint DEFAULT NULL COMMENT '库位ID',
  `area_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库位编码',
  `area_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库位名称',
  `expire_date` datetime DEFAULT NULL COMMENT '有效期',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`line_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=200 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='产品销售退货行表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wm_rt_salse_line`
--

LOCK TABLES `wm_rt_salse_line` WRITE;
/*!40000 ALTER TABLE `wm_rt_salse_line` DISABLE KEYS */;
/*!40000 ALTER TABLE `wm_rt_salse_line` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wm_rt_vendor`
--

DROP TABLE IF EXISTS `wm_rt_vendor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wm_rt_vendor` (
  `rt_id` bigint NOT NULL AUTO_INCREMENT COMMENT '退货单ID',
  `rt_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '退货单编号',
  `rt_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '退货单名称',
  `po_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '采购订单编号',
  `vendor_id` bigint DEFAULT NULL COMMENT '供应商ID',
  `vendor_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '供应商编码',
  `vendor_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '供应商名称',
  `vendor_nick` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '供应商简称',
  `batch_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '批次号',
  `rt_date` datetime DEFAULT NULL COMMENT '退货日期',
  `status` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT 'PREPARE' COMMENT '单据状态',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`rt_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=204 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='供应商退货表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wm_rt_vendor`
--

LOCK TABLES `wm_rt_vendor` WRITE;
/*!40000 ALTER TABLE `wm_rt_vendor` DISABLE KEYS */;
INSERT INTO `wm_rt_vendor` VALUES (200,'RTV20241107001','PVC','1001',200,'V00059','比亚迪','BYD','1001','2024-11-07 00:00:00','PREPARE','',NULL,NULL,0,0,'admin','2024-11-07 22:35:39','',NULL),(201,'123','123',NULL,NULL,NULL,NULL,NULL,NULL,'2025-11-29 00:00:00','PREPARE','',NULL,NULL,0,0,'admin','2025-11-29 14:21:30','',NULL),(203,'RV20251129001','123123',NULL,NULL,NULL,NULL,NULL,NULL,'2025-11-29 00:00:00','PREPARE','',NULL,NULL,0,0,'admin','2025-11-29 17:17:37','',NULL);
/*!40000 ALTER TABLE `wm_rt_vendor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wm_rt_vendor_line`
--

DROP TABLE IF EXISTS `wm_rt_vendor_line`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wm_rt_vendor_line` (
  `line_id` bigint NOT NULL AUTO_INCREMENT COMMENT '行ID',
  `rt_id` bigint DEFAULT NULL COMMENT '退货单ID',
  `material_stock_id` bigint DEFAULT NULL COMMENT '库存记录ID',
  `item_id` bigint NOT NULL COMMENT '产品物料ID',
  `item_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '产品物料编码',
  `item_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '产品物料名称',
  `specification` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '规格型号',
  `unit_of_measure` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '单位',
  `quantity_rted` double(12,2) NOT NULL COMMENT '退货数量',
  `batch_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '批次号',
  `warehouse_id` bigint DEFAULT NULL COMMENT '仓库ID',
  `warehouse_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '仓库编码',
  `warehouse_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '仓库名称',
  `location_id` bigint DEFAULT NULL COMMENT '库区ID',
  `location_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库区编码',
  `location_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库区名称',
  `area_id` bigint DEFAULT NULL COMMENT '库位ID',
  `area_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库位编码',
  `area_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库位名称',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`line_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=200 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='供应商退货行表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wm_rt_vendor_line`
--

LOCK TABLES `wm_rt_vendor_line` WRITE;
/*!40000 ALTER TABLE `wm_rt_vendor_line` DISABLE KEYS */;
/*!40000 ALTER TABLE `wm_rt_vendor_line` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wm_sn`
--

DROP TABLE IF EXISTS `wm_sn`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wm_sn` (
  `sn_id` bigint NOT NULL AUTO_INCREMENT COMMENT 'SN码ID',
  `sn_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'SN码',
  `item_id` bigint NOT NULL COMMENT '产品物料ID',
  `item_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '产品物料编码',
  `item_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '产品物料名称',
  `specification` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '规格型号',
  `unit_of_measure` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '单位',
  `batch_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '批次号',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`sn_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=200 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='SN码表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wm_sn`
--

LOCK TABLES `wm_sn` WRITE;
/*!40000 ALTER TABLE `wm_sn` DISABLE KEYS */;
/*!40000 ALTER TABLE `wm_sn` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wm_stock_taking`
--

DROP TABLE IF EXISTS `wm_stock_taking`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wm_stock_taking` (
  `taking_id` bigint NOT NULL AUTO_INCREMENT COMMENT '盘点单ID',
  `taking_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '盘点单编号',
  `taking_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '盘点单名称',
  `taking_date` datetime NOT NULL COMMENT '盘点日期',
  `user_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '盘点人用户名',
  `nick_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '盘点人',
  `taking_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '盘点类型',
  `warehouse_id` bigint DEFAULT NULL COMMENT '仓库ID',
  `warehouse_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '仓库编码',
  `warehouse_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '仓库名称',
  `status` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT 'PREPARE' COMMENT '单据状态',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`taking_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=200 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='库存盘点记录表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wm_stock_taking`
--

LOCK TABLES `wm_stock_taking` WRITE;
/*!40000 ALTER TABLE `wm_stock_taking` DISABLE KEYS */;
/*!40000 ALTER TABLE `wm_stock_taking` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wm_stock_taking_line`
--

DROP TABLE IF EXISTS `wm_stock_taking_line`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wm_stock_taking_line` (
  `line_id` bigint NOT NULL AUTO_INCREMENT COMMENT '行ID',
  `taking_id` bigint DEFAULT NULL COMMENT '报废单ID',
  `material_stock_id` bigint DEFAULT NULL COMMENT '库存ID',
  `item_id` bigint NOT NULL COMMENT '产品物料ID',
  `item_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '产品物料编码',
  `item_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '产品物料名称',
  `specification` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '规格型号',
  `unit_of_measure` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '单位',
  `unit_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '单位名称',
  `quantity` int NOT NULL DEFAULT '1' COMMENT '数量',
  `taking_quantity` int DEFAULT NULL COMMENT '盘点数量',
  `warehouse_id` bigint DEFAULT NULL COMMENT '仓库ID',
  `warehouse_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '仓库编码',
  `warehouse_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '仓库名称',
  `location_id` bigint DEFAULT NULL COMMENT '库区ID',
  `location_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库区编码',
  `location_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库区名称',
  `area_id` bigint DEFAULT NULL COMMENT '库位ID',
  `area_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库位编码',
  `area_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库位名称',
  `taking_status` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'LOSS' COMMENT '盘点状态',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`line_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=200 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='库存盘点明细表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wm_stock_taking_line`
--

LOCK TABLES `wm_stock_taking_line` WRITE;
/*!40000 ALTER TABLE `wm_stock_taking_line` DISABLE KEYS */;
/*!40000 ALTER TABLE `wm_stock_taking_line` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wm_stock_taking_result`
--

DROP TABLE IF EXISTS `wm_stock_taking_result`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wm_stock_taking_result` (
  `result_id` bigint NOT NULL AUTO_INCREMENT COMMENT '结果ID',
  `taking_id` bigint DEFAULT NULL COMMENT '盘点单ID',
  `item_id` bigint NOT NULL COMMENT '产品物料ID',
  `item_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '产品物料编码',
  `item_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '产品物料名称',
  `specification` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '规格型号',
  `unit_of_measure` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '单位',
  `unit_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '单位名称',
  `quantity` int NOT NULL DEFAULT '1' COMMENT '数量',
  `taking_quantity` int DEFAULT NULL COMMENT '盘点数量',
  `taking_status` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'LOSS' COMMENT '盘点状态',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`result_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=200 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='库存盘点结果表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wm_stock_taking_result`
--

LOCK TABLES `wm_stock_taking_result` WRITE;
/*!40000 ALTER TABLE `wm_stock_taking_result` DISABLE KEYS */;
/*!40000 ALTER TABLE `wm_stock_taking_result` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wm_storage_area`
--

DROP TABLE IF EXISTS `wm_storage_area`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wm_storage_area` (
  `area_id` bigint NOT NULL AUTO_INCREMENT COMMENT '库位ID',
  `area_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '库位编码',
  `area_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '库位名称',
  `location_id` bigint NOT NULL COMMENT '库区ID',
  `area` double(8,2) DEFAULT NULL COMMENT '面积',
  `max_loa` double(8,2) DEFAULT NULL COMMENT '最大载重量',
  `position_x` int DEFAULT NULL COMMENT '库位位置X',
  `position_y` int DEFAULT NULL COMMENT '库位位置y',
  `position_z` int DEFAULT NULL COMMENT '库位位置z',
  `enable_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '是否启用',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`area_id`) USING BTREE,
  UNIQUE KEY `area_code` (`area_code`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=207 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='库位表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wm_storage_area`
--

LOCK TABLES `wm_storage_area` WRITE;
/*!40000 ALTER TABLE `wm_storage_area` DISABLE KEYS */;
INSERT INTO `wm_storage_area` VALUES (200,'XBKKW_VIRTUAL','线边库库位-虚拟',200,20.00,20.00,2,1,3,'Y','',NULL,NULL,0,0,'',NULL,'','2024-11-07 22:17:21'),(201,'A0035','测试库位',200,10.00,100.00,2,2,2,'Y','',NULL,NULL,0,0,'','2024-11-07 22:32:10','',NULL),(202,'A0036','1原料位',201,10.00,10.00,1,1,1,'Y','',NULL,NULL,0,0,'','2024-11-08 15:33:47','',NULL),(204,'XBKKW_VIRTUAL1','线边库库位-虚拟',200,-1.00,NULL,NULL,NULL,NULL,'Y','',NULL,NULL,0,0,'',NULL,'',NULL),(205,'A0037','库位1',204,2.00,2.00,3,5,0,'Y','',NULL,NULL,0,0,'','2025-11-29 17:19:19','',NULL),(206,'A0038','入库库位',205,2.00,0.00,0,0,0,'Y','',NULL,NULL,0,0,'','2025-11-29 17:24:17','',NULL);
/*!40000 ALTER TABLE `wm_storage_area` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wm_storage_location`
--

DROP TABLE IF EXISTS `wm_storage_location`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wm_storage_location` (
  `location_id` bigint NOT NULL AUTO_INCREMENT COMMENT '库区ID',
  `location_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '库区编码',
  `location_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '库区名称',
  `warehouse_id` bigint NOT NULL COMMENT '仓库ID',
  `area` double(12,2) DEFAULT NULL COMMENT '面积',
  `area_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT 'Y' COMMENT '是否开启库位管理',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`location_id`) USING BTREE,
  UNIQUE KEY `location_code` (`location_code`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=206 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='库区表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wm_storage_location`
--

LOCK TABLES `wm_storage_location` WRITE;
/*!40000 ALTER TABLE `wm_storage_location` DISABLE KEYS */;
INSERT INTO `wm_storage_location` VALUES (200,'XBKKQ_VIRTUAL','线边库库区-虚拟',200,10.00,'Y','',NULL,NULL,0,0,'',NULL,'','2024-11-07 22:31:32'),(203,'XBKKQ_VIRTUAL1','线边库库区-虚拟',200,-1.00,'Y','',NULL,NULL,0,0,'',NULL,'',NULL),(204,'L049','库区1',208,5.00,'Y','',NULL,NULL,0,0,'','2025-11-29 17:18:56','',NULL),(205,'L050','入库',209,0.00,'Y','',NULL,NULL,0,0,'','2025-11-29 17:24:03','',NULL);
/*!40000 ALTER TABLE `wm_storage_location` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wm_transaction`
--

DROP TABLE IF EXISTS `wm_transaction`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wm_transaction` (
  `transaction_id` bigint NOT NULL AUTO_INCREMENT COMMENT '事务ID',
  `transaction_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '事务类型',
  `item_id` bigint NOT NULL COMMENT '产品物料ID',
  `item_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '产品物料编码',
  `item_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '产品物料名称',
  `specification` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '规格型号',
  `unit_of_measure` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '单位',
  `batch_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '入库批次号',
  `warehouse_id` bigint NOT NULL COMMENT '仓库ID',
  `warehouse_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '仓库编码',
  `warehouse_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '仓库名称',
  `location_id` bigint DEFAULT NULL COMMENT '库区ID',
  `location_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库区编码',
  `location_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库区名称',
  `area_id` bigint DEFAULT NULL COMMENT '库位ID',
  `area_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库位编码',
  `area_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '库位名称',
  `pakcage_id` bigint DEFAULT NULL COMMENT '容器ID',
  `package_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '容器编号',
  `vendor_id` bigint DEFAULT NULL COMMENT '供应商ID',
  `vendor_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '供应商编号',
  `vendor_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '供应商名称',
  `vendor_nick` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '供应商简称',
  `source_doc_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '单据类型',
  `source_doc_id` bigint DEFAULT NULL COMMENT '单据ID',
  `source_doc_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '单据编号',
  `source_doc_line_id` bigint DEFAULT NULL COMMENT '单据行ID',
  `material_stock_id` bigint NOT NULL COMMENT '库存记录ID',
  `transaction_flag` int DEFAULT '1' COMMENT '库存方向',
  `transaction_quantity` double(12,2) DEFAULT NULL COMMENT '事务数量',
  `transaction_date` datetime DEFAULT NULL COMMENT '事务日期',
  `related_transaction_id` bigint DEFAULT NULL COMMENT '关联的事务ID',
  `erp_date` datetime DEFAULT NULL COMMENT 'ERP账期',
  `workorder_id` bigint DEFAULT NULL COMMENT '生产工单ID',
  `workorder_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '生产工单编号',
  `recpt_date` datetime DEFAULT NULL COMMENT '接收日期',
  `expire_date` datetime DEFAULT NULL COMMENT '库存有效期',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`transaction_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=202 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='库存事务表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wm_transaction`
--

LOCK TABLES `wm_transaction` WRITE;
/*!40000 ALTER TABLE `wm_transaction` DISABLE KEYS */;
INSERT INTO `wm_transaction` VALUES (200,'ITEM_RECPT',200,'1001','测试物料',NULL,'11','101',201,'WH158','测试仓库',201,'L046','1库区',202,'A0036','1原料位',NULL,NULL,200,'V00059','比亚迪','BYD','IR',200,'R20241107001',200,200,1,1.00,'2024-11-08 15:42:41',NULL,NULL,NULL,NULL,'2024-11-07 00:00:00','2024-11-16 00:00:00',NULL,NULL,0,0,'admin','2024-11-07 22:09:13','',NULL),(201,'PRODUCT_PRODUCE',201,'IF2024110635','铁板','100','毫米','2',200,'XBK_VIRTUAL','线边库-虚拟',200,'XBKKQ_VIRTUAL','线边库库区-虚拟',200,'XBKKW_VIRTUAL','线边库库位-虚拟',NULL,NULL,NULL,NULL,NULL,NULL,'PRODUCT_PRODUCT',200,'',200,201,1,10.00,'2024-11-15 16:17:26',NULL,NULL,201,'MO202411080001',NULL,NULL,NULL,NULL,0,0,'',NULL,'',NULL);
/*!40000 ALTER TABLE `wm_transaction` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wm_transfer`
--

DROP TABLE IF EXISTS `wm_transfer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wm_transfer` (
  `transfer_id` bigint NOT NULL AUTO_INCREMENT COMMENT '转移单ID',
  `transfer_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '转移单编号',
  `transfer_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '转移单名称',
  `transfer_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '转移单类型',
  `destination` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '目的地',
  `carrier` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '承运商',
  `booking_note` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '托运单号',
  `receiver` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '收货人',
  `receiver_nick` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '收货人名称',
  `from_warehouse_id` bigint DEFAULT NULL COMMENT '移出仓库ID',
  `from_warehouse_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '移出仓库编码',
  `from_warehouse_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '移出仓库名称',
  `to_warehouse_id` bigint DEFAULT NULL COMMENT '移入仓库ID',
  `to_warehouse_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '移入仓库编码',
  `to_warehouse_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '移入仓库名称',
  `transfer_date` datetime DEFAULT NULL COMMENT '转移日期',
  `status` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT 'PREPARE' COMMENT '单据状态',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`transfer_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=200 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='转移单表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wm_transfer`
--

LOCK TABLES `wm_transfer` WRITE;
/*!40000 ALTER TABLE `wm_transfer` DISABLE KEYS */;
/*!40000 ALTER TABLE `wm_transfer` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wm_transfer_line`
--

DROP TABLE IF EXISTS `wm_transfer_line`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wm_transfer_line` (
  `line_id` bigint NOT NULL AUTO_INCREMENT COMMENT '明细行ID',
  `transfer_id` bigint NOT NULL COMMENT '装箱单ID',
  `material_stock_id` bigint NOT NULL COMMENT '库存记录ID',
  `item_id` bigint NOT NULL COMMENT '产品物料ID',
  `item_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '产品物料编码',
  `item_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '产品物料名称',
  `specification` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '规格型号',
  `unit_of_measure` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '单位',
  `quantity_transfer` double(12,2) NOT NULL COMMENT '装箱数量',
  `workorder_id` bigint DEFAULT NULL COMMENT '生产工单ID',
  `workorder_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '生产工单编号',
  `batch_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '批次号',
  `from_warehouse_id` bigint DEFAULT NULL COMMENT '移出仓库ID',
  `from_warehouse_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '移出仓库编码',
  `from_warehouse_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '移出仓库名称',
  `from_location_id` bigint DEFAULT NULL COMMENT '移出库区ID',
  `from_location_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '移出库区编码',
  `from_location_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '移出库区名称',
  `from_area_id` bigint DEFAULT NULL COMMENT '移出库位ID',
  `from_area_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '移出库位编码',
  `from_area_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '移出库位名称',
  `to_warehouse_id` bigint DEFAULT NULL COMMENT '移入仓库ID',
  `to_warehouse_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '移入仓库编码',
  `to_warehouse_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '移入仓库名称',
  `to_location_id` bigint DEFAULT NULL COMMENT '移入库区ID',
  `to_location_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '移入库区编码',
  `to_location_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '移入库区名称',
  `to_area_id` bigint DEFAULT NULL COMMENT '移入库位ID',
  `to_area_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '移入库位编码',
  `to_area_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '移入库位名称',
  `expire_date` datetime DEFAULT NULL COMMENT '有效期',
  `vendor_id` bigint DEFAULT NULL COMMENT '供应商ID',
  `vendor_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '供应商编码',
  `vendor_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '供应商名称',
  `vendor_nick` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '供应商简称',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`line_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=200 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='转移单行表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wm_transfer_line`
--

LOCK TABLES `wm_transfer_line` WRITE;
/*!40000 ALTER TABLE `wm_transfer_line` DISABLE KEYS */;
/*!40000 ALTER TABLE `wm_transfer_line` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wm_warehouse`
--

DROP TABLE IF EXISTS `wm_warehouse`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wm_warehouse` (
  `warehouse_id` bigint NOT NULL AUTO_INCREMENT COMMENT '仓库ID',
  `warehouse_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '仓库编码',
  `warehouse_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '仓库名称',
  `location` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '位置',
  `area` double(12,2) DEFAULT NULL COMMENT '面积',
  `charge` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '负责人',
  `enable_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT 'N' COMMENT '是否启用',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`warehouse_id`) USING BTREE,
  UNIQUE KEY `warehouse_code` (`warehouse_code`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=210 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='仓库表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wm_warehouse`
--

LOCK TABLES `wm_warehouse` WRITE;
/*!40000 ALTER TABLE `wm_warehouse` DISABLE KEYS */;
INSERT INTO `wm_warehouse` VALUES (200,'XBK_VIRTUAL','线边库-虚拟','2排2号',10.00,NULL,'N','',NULL,NULL,0,0,'',NULL,'','2024-11-07 21:59:01'),(204,'XBK_VIRTUAL1','线边库-虚拟',NULL,-1.00,NULL,'N','',NULL,NULL,0,0,'',NULL,'',NULL),(208,'WH164','123123',NULL,0.00,'123123123132','N','',NULL,NULL,0,0,'admin','2025-11-29 15:45:34','admin','2025-11-29 17:17:16'),(209,'WH165','入库仓库',NULL,5.00,NULL,'N','',NULL,NULL,0,0,'admin','2025-11-29 17:23:51','',NULL);
/*!40000 ALTER TABLE `wm_warehouse` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-12-02  1:16:25
