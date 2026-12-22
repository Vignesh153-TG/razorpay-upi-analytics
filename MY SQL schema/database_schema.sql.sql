-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: razorpay_analytics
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
-- Table structure for table `bank_psp_downtime_2026`
--

DROP TABLE IF EXISTS `bank_psp_downtime_2026`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bank_psp_downtime_2026` (
  `ï»¿incident_id` text,
  `service_provider` text,
  `provider_type` text,
  `incident_category` text,
  `incident_start_timestamp` text,
  `incident_end_timestamp` text,
  `downtime_minutes` double DEFAULT NULL,
  `severity` text,
  `affected_region` text,
  `estimated_failed_transactions` int DEFAULT NULL,
  `incident_status` text,
  `data_as_of_date` text,
  `is_synthetic` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `bank_settlement_events_2026`
--

DROP TABLE IF EXISTS `bank_settlement_events_2026`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bank_settlement_events_2026` (
  `ï»¿bank_event_id` text,
  `settlement_batch_id` text,
  `merchant_id` text,
  `bank_partner` text,
  `bank_reference_id` text,
  `event_timestamp` text,
  `settlement_amount_inr` double DEFAULT NULL,
  `bank_event_status` text,
  `bank_response_code` text,
  `failure_reason` text,
  `retry_number` int DEFAULT NULL,
  `data_as_of_date` text,
  `is_synthetic` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `banking_calendar_2026`
--

DROP TABLE IF EXISTS `banking_calendar_2026`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `banking_calendar_2026` (
  `ï»¿calendar_date` text,
  `day_name` text,
  `week_number` int DEFAULT NULL,
  `is_weekend` text,
  `is_bank_holiday` text,
  `holiday_name` text,
  `is_working_day` text,
  `region` text,
  `data_as_of_date` text,
  `is_synthetic` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `fraud_risk_events_2026`
--

DROP TABLE IF EXISTS `fraud_risk_events_2026`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fraud_risk_events_2026` (
  `ï»¿risk_event_id` text,
  `payment_id` text,
  `merchant_id` text,
  `risk_score` double DEFAULT NULL,
  `risk_band` text,
  `risk_category` text,
  `flagged_timestamp` text,
  `investigation_status` text,
  `recommended_action` text,
  `data_as_of_date` text,
  `is_synthetic` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `merchant_liquidity_daily_2026`
--

DROP TABLE IF EXISTS `merchant_liquidity_daily_2026`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `merchant_liquidity_daily_2026` (
  `ï»¿snapshot_id` text,
  `snapshot_date` text,
  `merchant_id` text,
  `opening_liquidity_inr` double DEFAULT NULL,
  `expected_upi_inflow_inr` double DEFAULT NULL,
  `actual_upi_inflow_inr` double DEFAULT NULL,
  `scheduled_settlement_outflow_inr` double DEFAULT NULL,
  `rolling_reserve_blocked_inr` double DEFAULT NULL,
  `minimum_operating_buffer_inr` double DEFAULT NULL,
  `closing_liquidity_inr` double DEFAULT NULL,
  `liquidity_gap_inr` double DEFAULT NULL,
  `liquidity_stress_flag` text,
  `bank_partner` text,
  `data_as_of_date` text,
  `is_synthetic` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `merchant_master_2026`
--

DROP TABLE IF EXISTS `merchant_master_2026`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `merchant_master_2026` (
  `ï»¿merchant_id` text,
  `merchant_name` text,
  `business_category` text,
  `city` text,
  `onboard_date` text,
  `risk_tier` text,
  `settlement_cycle` text,
  `merchant_status` text,
  `bank_partner` text,
  `expected_daily_volume_inr` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `merchant_payout_requests_2026`
--

DROP TABLE IF EXISTS `merchant_payout_requests_2026`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `merchant_payout_requests_2026` (
  `ï»¿payout_id` text,
  `merchant_id` text,
  `requested_timestamp` text,
  `requested_amount_inr` double DEFAULT NULL,
  `payout_mode` text,
  `destination_bank` text,
  `payout_status` text,
  `processed_timestamp` text,
  `processing_time_hours` text,
  `failure_reason` text,
  `data_as_of_date` text,
  `is_synthetic` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `refunds_disputes_2026`
--

DROP TABLE IF EXISTS `refunds_disputes_2026`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `refunds_disputes_2026` (
  `ï»¿case_id` text,
  `payment_id` text,
  `merchant_id` text,
  `case_type` text,
  `reason_category` text,
  `case_amount_inr` double DEFAULT NULL,
  `case_created_timestamp` text,
  `case_status` text,
  `resolution_timestamp` text,
  `resolution_outcome` text,
  `data_as_of_date` text,
  `is_synthetic` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `settlement_batches_2026`
--

DROP TABLE IF EXISTS `settlement_batches_2026`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `settlement_batches_2026` (
  `ï»¿settlement_batch_id` text,
  `merchant_id` text,
  `batch_date` text,
  `transaction_count` int DEFAULT NULL,
  `gross_amount_inr` double DEFAULT NULL,
  `processing_fee_inr` double DEFAULT NULL,
  `gst_inr` double DEFAULT NULL,
  `reserve_amount_inr` double DEFAULT NULL,
  `net_payable_inr` double DEFAULT NULL,
  `batch_status` text,
  `scheduled_settlement_date` text,
  `actual_settlement_date` text,
  `data_as_of_date` text,
  `is_synthetic` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `upi_payments_raw_2026`
--

DROP TABLE IF EXISTS `upi_payments_raw_2026`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `upi_payments_raw_2026` (
  `ï»¿payment_id` text,
  `merchant_id` text,
  `transaction_timestamp` text,
  `transaction_date` text,
  `upi_transaction_ref` text,
  `upi_payer_vpa` text,
  `payer_psp` text,
  `payee_vpa` text,
  `payment_amount_inr` double DEFAULT NULL,
  `currency` text,
  `payment_status` text,
  `failure_reason` text,
  `refund_amount_inr` double DEFAULT NULL,
  `processing_fee_inr` double DEFAULT NULL,
  `gst_on_fee_inr` double DEFAULT NULL,
  `risk_tier` text,
  `reserve_rate` double DEFAULT NULL,
  `rolling_reserve_inr` double DEFAULT NULL,
  `net_settlement_amount_inr` double DEFAULT NULL,
  `settlement_cycle` text,
  `settlement_due_timestamp` text,
  `actual_settlement_timestamp` text,
  `settlement_status` text,
  `settlement_delay_hours` text,
  `settlement_batch_id` text,
  `bank_partner` text,
  `data_as_of_date` text,
  `is_synthetic` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-22 11:18:08
