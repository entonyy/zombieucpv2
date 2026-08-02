-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Mar 13, 2026 at 06:41 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `samp_rp`
--

-- --------------------------------------------------------

--
-- Table structure for table `accounts`
--

CREATE TABLE `accounts` (
  `ID` int(11) NOT NULL,
  `Username` varchar(25) NOT NULL,
  `Password` varchar(255) NOT NULL,
  `AdminLevel` int(11) DEFAULT 0,
  `RegisteredAt` timestamp NULL DEFAULT current_timestamp(),
  `Banned` tinyint(1) DEFAULT 0,
  `BanReason` varchar(128) DEFAULT NULL,
  `BannedBy` varchar(24) DEFAULT NULL,
  `BanDate` datetime DEFAULT NULL,
  `reports_claimed` int(11) DEFAULT 0 COMMENT 'Number of reports claimed by admin',
  `reports_closed` int(11) DEFAULT 0 COMMENT 'Number of reports closed by admin',
  `helpme_claimed` int(11) DEFAULT 0 COMMENT 'Number of help requests claimed by admin',
  `helpme_closed` int(11) DEFAULT 0 COMMENT 'Number of help requests closed by admin'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `animals`
--

CREATE TABLE `animals` (
  `ID` int(11) NOT NULL,
  `Type` int(11) NOT NULL,
  `SpawnX` float NOT NULL,
  `SpawnY` float NOT NULL,
  `SpawnZ` float NOT NULL,
  `PackID` int(11) NOT NULL DEFAULT -1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `banned_ips`
--

CREATE TABLE `banned_ips` (
  `ID` int(11) NOT NULL,
  `IPAddress` varchar(16) NOT NULL,
  `BannedBy` varchar(24) NOT NULL,
  `Reason` varchar(128) NOT NULL,
  `BanDate` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ban_appeals`
--

CREATE TABLE `ban_appeals` (
  `ID` int(11) NOT NULL,
  `AccountID` int(11) NOT NULL,
  `CharacterName` varchar(25) NOT NULL,
  `BanReason` varchar(255) NOT NULL,
  `BanDate` datetime NOT NULL,
  `BannedBy` varchar(24) NOT NULL,
  `Explanation` text NOT NULL,
  `Screenshot` varchar(255) DEFAULT NULL,
  `Status` enum('PENDING','ACCEPTED','DENIED') DEFAULT 'PENDING',
  `AdminResponse` text DEFAULT NULL,
  `ReviewedBy` varchar(24) DEFAULT NULL,
  `ReviewedAt` datetime DEFAULT NULL,
  `CreatedAt` datetime DEFAULT current_timestamp(),
  `UpdatedAt` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ban_appeal_messages`
--

CREATE TABLE `ban_appeal_messages` (
  `ID` int(11) NOT NULL,
  `AppealID` int(11) NOT NULL,
  `SenderType` enum('PLAYER','ADMIN') NOT NULL,
  `SenderName` varchar(24) NOT NULL,
  `Message` text NOT NULL,
  `CreatedAt` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `biz_items`
--

CREATE TABLE `biz_items` (
  `ID` int(11) NOT NULL,
  `BizID` int(11) NOT NULL,
  `Type` int(11) NOT NULL DEFAULT 0 COMMENT '0=Item, 1=Vehicle',
  `ItemID` int(11) NOT NULL COMMENT 'ItemData index or Vehicle Model',
  `Price` int(11) NOT NULL,
  `Stock` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `businesses`
--

CREATE TABLE `businesses` (
  `ID` int(11) NOT NULL,
  `Name` varchar(64) NOT NULL DEFAULT 'Business',
  `Type` int(11) NOT NULL DEFAULT 0,
  `PosX` float NOT NULL,
  `PosY` float NOT NULL,
  `PosZ` float NOT NULL,
  `IntX` float NOT NULL DEFAULT 0,
  `IntY` float NOT NULL DEFAULT 0,
  `IntZ` float NOT NULL DEFAULT 0,
  `Interior` int(11) NOT NULL DEFAULT 0,
  `VirtualWorld` int(11) NOT NULL DEFAULT 0,
  `OwnerID` int(11) NOT NULL DEFAULT 0,
  `Price` int(11) NOT NULL DEFAULT 50000,
  `ForSale` tinyint(1) NOT NULL DEFAULT 1,
  `Vault` int(11) NOT NULL DEFAULT 0,
  `Locked` tinyint(1) NOT NULL DEFAULT 0,
  `VehSpawnX` float DEFAULT 0,
  `VehSpawnY` float DEFAULT 0,
  `VehSpawnZ` float DEFAULT 0,
  `VehSpawnRot` float DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `campfires`
--

CREATE TABLE `campfires` (
  `ID` int(11) NOT NULL,
  `OwnerID` int(11) NOT NULL DEFAULT 0,
  `PosX` float NOT NULL,
  `PosY` float NOT NULL,
  `PosZ` float NOT NULL,
  `Interior` int(11) NOT NULL DEFAULT 0,
  `VirtualWorld` int(11) NOT NULL DEFAULT 0,
  `FuelType` tinyint(1) NOT NULL DEFAULT 0 COMMENT '0=Wood, 1=Gas, 2=Coal',
  `FuelAmount` int(11) NOT NULL DEFAULT 100,
  `Active` tinyint(1) NOT NULL DEFAULT 1,
  `Created` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `casino_bet_history`
--

CREATE TABLE `casino_bet_history` (
  `ID` int(11) NOT NULL,
  `CharacterID` int(11) NOT NULL,
  `TableID` int(11) NOT NULL,
  `BetType` int(11) NOT NULL,
  `BetNumber` int(11) NOT NULL DEFAULT 0,
  `BetAmount` int(11) NOT NULL,
  `Result` int(11) NOT NULL,
  `Won` tinyint(1) NOT NULL,
  `Winnings` int(11) NOT NULL DEFAULT 0,
  `Timestamp` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `casino_dealers`
--

CREATE TABLE `casino_dealers` (
  `ID` int(11) NOT NULL,
  `Name` varchar(24) NOT NULL,
  `PosX` float NOT NULL,
  `PosY` float NOT NULL,
  `PosZ` float NOT NULL,
  `Rotation` float NOT NULL,
  `Skin` int(11) NOT NULL DEFAULT 0,
  `Active` tinyint(1) NOT NULL DEFAULT 1,
  `TableID` int(11) NOT NULL DEFAULT -1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `casino_stats`
--

CREATE TABLE `casino_stats` (
  `ID` int(11) NOT NULL,
  `CharacterID` int(11) NOT NULL,
  `TotalBets` int(11) NOT NULL DEFAULT 0,
  `TotalWins` int(11) NOT NULL DEFAULT 0,
  `TotalLosses` int(11) NOT NULL DEFAULT 0,
  `MoneyWon` int(11) NOT NULL DEFAULT 0,
  `MoneyLost` int(11) NOT NULL DEFAULT 0,
  `BiggestWin` int(11) NOT NULL DEFAULT 0,
  `LuckyNumber` int(11) NOT NULL DEFAULT -1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `changelogs`
--

CREATE TABLE `changelogs` (
  `ID` int(11) NOT NULL,
  `Title` varchar(255) NOT NULL,
  `Content` text NOT NULL,
  `AuthorID` int(11) NOT NULL,
  `CreatedAt` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `characters`
--

CREATE TABLE `characters` (
  `ID` int(11) NOT NULL,
  `AccountID` int(11) NOT NULL,
  `Name` varchar(25) NOT NULL,
  `PosX` float DEFAULT 1958.38,
  `PosY` float DEFAULT 1343.16,
  `PosZ` float DEFAULT 15.3746,
  `Rot` float DEFAULT 269.15,
  `Skin` int(10) UNSIGNED DEFAULT NULL,
  `Level` int(11) NOT NULL DEFAULT 1,
  `Money` int(11) DEFAULT 5000,
  `Kills` int(11) DEFAULT 0,
  `Deaths` int(11) DEFAULT 0,
  `PlayingHours` int(11) DEFAULT 0,
  `Hunger` int(11) DEFAULT 100,
  `Thirst` int(11) DEFAULT 100,
  `FactionID` int(11) DEFAULT 0,
  `FactionTier` int(11) DEFAULT 0,
  `FactionRank` varchar(32) DEFAULT 'None',
  `FactionPayment` int(11) NOT NULL DEFAULT 0,
  `InHouse` int(11) DEFAULT -1,
  `CreatedAt` timestamp NULL DEFAULT current_timestamp(),
  `BankMoney` int(11) DEFAULT 0,
  `InBusiness` int(11) DEFAULT -1,
  `IsDealer` tinyint(1) DEFAULT 0,
  `Banned` tinyint(1) DEFAULT 0,
  `BanReason` varchar(128) DEFAULT NULL,
  `BannedBy` varchar(24) DEFAULT NULL,
  `BanDate` datetime DEFAULT NULL,
  `AccountName` varchar(24) NOT NULL DEFAULT '',
  `JobID` int(11) DEFAULT 0,
  `BirthYear` int(11) DEFAULT 1990,
  `Gender` varchar(16) DEFAULT 'Unknown',
  `Nationality` varchar(32) DEFAULT 'Unknown',
  `HasLicense` tinyint(1) DEFAULT 0,
  `InventorySlots` int(11) NOT NULL DEFAULT 6,
  `Infection` int(11) DEFAULT 0 COMMENT '0-100 infection level',
  `Radiation` int(11) DEFAULT 0 COMMENT '0-100 radiation level',
  `LastSeen` datetime DEFAULT NULL COMMENT 'Last login time',
  `IsInfected` tinyint(1) DEFAULT 0,
  `InfectionStage` int(11) DEFAULT 0,
  `InfectionTime` int(11) DEFAULT 0,
  `GroupID` int(11) DEFAULT 0,
  `BackpackEquipped` int(11) DEFAULT 0,
  `SpawnPreference` int(11) DEFAULT 0,
  `Warnings` int(11) NOT NULL DEFAULT 0,
  `Health` float NOT NULL DEFAULT 100,
  `Armour` float NOT NULL DEFAULT 0,
  `LastIP` varchar(16) DEFAULT NULL,
  `RadioFreq1` int(11) NOT NULL DEFAULT 0,
  `RadioFreq2` int(11) NOT NULL DEFAULT 0,
  `RadioFreq3` int(11) NOT NULL DEFAULT 0,
  `FightStyle` int(11) NOT NULL DEFAULT 4
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `character_weapon_blueprints`
--

CREATE TABLE `character_weapon_blueprints` (
  `ID` int(11) NOT NULL,
  `CharacterID` int(11) NOT NULL,
  `BlueprintID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `corpses`
--

CREATE TABLE `corpses` (
  `ID` int(11) NOT NULL,
  `OwnerID` int(11) NOT NULL,
  `OwnerName` varchar(24) NOT NULL,
  `PosX` float NOT NULL,
  `PosY` float NOT NULL,
  `PosZ` float NOT NULL,
  `Interior` int(11) NOT NULL DEFAULT 0,
  `VirtualWorld` int(11) NOT NULL DEFAULT 0,
  `Created` int(11) NOT NULL,
  `Money` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `corpse_inventory`
--

CREATE TABLE `corpse_inventory` (
  `ID` int(11) NOT NULL,
  `CorpseID` int(11) NOT NULL,
  `Slot` int(11) NOT NULL,
  `ItemID` int(11) NOT NULL,
  `Amount` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `craft_schematics`
--

CREATE TABLE `craft_schematics` (
  `ID` int(11) NOT NULL,
  `Name` varchar(64) NOT NULL,
  `Item1` int(11) NOT NULL DEFAULT 0,
  `Amount1` int(11) NOT NULL DEFAULT 0,
  `Item2` int(11) NOT NULL DEFAULT 0,
  `Amount2` int(11) NOT NULL DEFAULT 0,
  `Item3` int(11) NOT NULL DEFAULT 0,
  `Amount3` int(11) NOT NULL DEFAULT 0,
  `OutputItem` int(11) NOT NULL,
  `OutputAmount` int(11) NOT NULL DEFAULT 1,
  `RequiresReloadingPress` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `drop_zones`
--

CREATE TABLE `drop_zones` (
  `ID` int(11) NOT NULL,
  `Name` varchar(64) NOT NULL,
  `PosX` float NOT NULL,
  `PosY` float NOT NULL,
  `PosZ` float NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `drying_racks`
--

CREATE TABLE `drying_racks` (
  `ID` int(11) NOT NULL,
  `OwnerID` int(11) NOT NULL DEFAULT 0,
  `PosX` float NOT NULL DEFAULT 0,
  `PosY` float NOT NULL DEFAULT 0,
  `PosZ` float NOT NULL DEFAULT 0,
  `RotX` float NOT NULL DEFAULT 0,
  `RotY` float NOT NULL DEFAULT 0,
  `RotZ` float NOT NULL DEFAULT 0,
  `Interior` int(11) NOT NULL DEFAULT 0,
  `VirtualWorld` int(11) NOT NULL DEFAULT 0,
  `InUse` tinyint(1) NOT NULL DEFAULT 0,
  `Amount` int(11) NOT NULL DEFAULT 0,
  `StartTime` int(11) NOT NULL DEFAULT 0,
  `Timer` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `factions`
--

CREATE TABLE `factions` (
  `ID` int(11) NOT NULL,
  `Name` varchar(32) NOT NULL,
  `Color` int(11) NOT NULL,
  `IsLegal` tinyint(1) NOT NULL DEFAULT 0,
  `LeaderID` int(11) NOT NULL DEFAULT 0,
  `Bank` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `faction_hqs`
--

CREATE TABLE `faction_hqs` (
  `ID` int(11) NOT NULL,
  `FactionID` int(11) NOT NULL,
  `EnterX` float NOT NULL,
  `EnterY` float NOT NULL,
  `EnterZ` float NOT NULL,
  `InteriorX` float NOT NULL DEFAULT 0,
  `InteriorY` float NOT NULL DEFAULT 0,
  `InteriorZ` float NOT NULL DEFAULT 0,
  `Interior` int(11) NOT NULL DEFAULT 0,
  `VirtualWorld` int(11) NOT NULL,
  `Locked` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `garage_npcs`
--

CREATE TABLE `garage_npcs` (
  `id` int(11) NOT NULL,
  `PosX` float DEFAULT 0,
  `PosY` float DEFAULT 0,
  `PosZ` float DEFAULT 0,
  `Rot` float DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `groups`
--

CREATE TABLE `groups` (
  `ID` int(11) NOT NULL,
  `Name` varchar(32) NOT NULL,
  `LeaderID` int(11) NOT NULL,
  `MemberCount` int(11) NOT NULL DEFAULT 1,
  `Created` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `helpme`
--

CREATE TABLE `helpme` (
  `helpme_id` int(11) NOT NULL,
  `player_id` int(11) NOT NULL,
  `message` varchar(256) NOT NULL,
  `timestamp` varchar(32) NOT NULL,
  `status` int(11) DEFAULT 0 COMMENT '0=open, 1=claimed, 2=closed',
  `claimed_admin_id` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `houses`
--

CREATE TABLE `houses` (
  `ID` int(11) NOT NULL,
  `HouseX` float NOT NULL,
  `HouseY` float NOT NULL,
  `HouseZ` float NOT NULL,
  `IntX` float NOT NULL,
  `IntY` float NOT NULL,
  `IntZ` float NOT NULL,
  `Interior` int(11) NOT NULL DEFAULT 0,
  `VirtualWorld` int(11) NOT NULL DEFAULT 0,
  `OwnerID` int(11) NOT NULL DEFAULT 0,
  `Price` int(11) NOT NULL DEFAULT 50000,
  `ForSale` tinyint(1) NOT NULL DEFAULT 1,
  `Locked` tinyint(1) NOT NULL DEFAULT 0,
  `StorageMoney` int(11) DEFAULT 0,
  `StorageCapacity` int(11) DEFAULT 1000,
  `RentPrice` int(11) DEFAULT 0,
  `RenterID` int(11) DEFAULT 0,
  `Abandoned` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `inventory`
--

CREATE TABLE `inventory` (
  `ID` int(11) NOT NULL,
  `CharacterID` int(11) NOT NULL,
  `Slot` int(11) NOT NULL,
  `ItemID` int(11) NOT NULL,
  `Amount` int(11) NOT NULL DEFAULT 1,
  `Equipped` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ip_history`
--

CREATE TABLE `ip_history` (
  `ID` int(11) NOT NULL,
  `CharacterID` int(11) NOT NULL,
  `CharacterName` varchar(24) NOT NULL,
  `IPAddress` varchar(16) NOT NULL,
  `LoginDate` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_points`
--

CREATE TABLE `job_points` (
  `ID` int(11) NOT NULL,
  `JobID` int(11) NOT NULL,
  `PosX` float NOT NULL,
  `PosY` float NOT NULL,
  `PosZ` float NOT NULL,
  `Skin` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `mining_spots`
--

CREATE TABLE `mining_spots` (
  `ID` int(11) NOT NULL,
  `PosX` float NOT NULL,
  `PosY` float NOT NULL,
  `PosZ` float NOT NULL,
  `Type` int(11) NOT NULL DEFAULT 0 COMMENT '0=Stone, 1=Iron, 2=Gold, 3=Diamond'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `objects`
--

CREATE TABLE `objects` (
  `ID` int(11) NOT NULL,
  `ModelID` int(11) NOT NULL,
  `PosX` float NOT NULL,
  `PosY` float NOT NULL,
  `PosZ` float NOT NULL,
  `RotX` float NOT NULL DEFAULT 0,
  `RotY` float NOT NULL DEFAULT 0,
  `RotZ` float NOT NULL DEFAULT 0,
  `Interior` int(11) NOT NULL DEFAULT 0,
  `VirtualWorld` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `placed_items`
--

CREATE TABLE `placed_items` (
  `ID` int(11) NOT NULL,
  `ItemID` int(11) NOT NULL,
  `Amount` int(11) NOT NULL DEFAULT 1,
  `PosX` float NOT NULL,
  `PosY` float NOT NULL,
  `PosZ` float NOT NULL,
  `Interior` int(11) NOT NULL DEFAULT 0,
  `VirtualWorld` int(11) NOT NULL DEFAULT 0,
  `ObjectType` int(11) DEFAULT 0,
  `LootTimestamp` int(11) NOT NULL DEFAULT 0,
  `Locked` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `reloading_presses`
--

CREATE TABLE `reloading_presses` (
  `ID` int(11) NOT NULL,
  `PosX` float NOT NULL DEFAULT 0,
  `PosY` float NOT NULL DEFAULT 0,
  `PosZ` float NOT NULL DEFAULT 0,
  `RotX` float NOT NULL DEFAULT 0,
  `RotY` float NOT NULL DEFAULT 0,
  `RotZ` float NOT NULL DEFAULT 0,
  `Interior` int(11) NOT NULL DEFAULT 0,
  `VirtualWorld` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `reports`
--

CREATE TABLE `reports` (
  `report_id` int(11) NOT NULL,
  `reporter_id` int(11) NOT NULL,
  `reported_id` int(11) NOT NULL,
  `reason` varchar(128) NOT NULL,
  `timestamp` varchar(32) NOT NULL,
  `status` int(11) DEFAULT 0 COMMENT '0=open, 1=claimed, 2=closed',
  `claimed_admin_id` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `roulette_tables`
--

CREATE TABLE `roulette_tables` (
  `ID` int(11) NOT NULL,
  `PosX` float NOT NULL,
  `PosY` float NOT NULL,
  `PosZ` float NOT NULL,
  `DealerID` int(11) NOT NULL,
  `Active` tinyint(1) NOT NULL DEFAULT 1,
  `LastResult` int(11) NOT NULL DEFAULT -1,
  `TotalSpins` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `server_logs`
--

CREATE TABLE `server_logs` (
  `ID` int(11) NOT NULL,
  `LogType` varchar(32) NOT NULL,
  `PlayerID` int(11) DEFAULT NULL,
  `PlayerName` varchar(24) DEFAULT NULL,
  `PlayerAccountName` varchar(24) DEFAULT 'N/A',
  `TargetID` int(11) DEFAULT NULL,
  `TargetName` varchar(24) DEFAULT NULL,
  `TargetAccountName` varchar(24) DEFAULT 'N/A',
  `AdminID` int(11) DEFAULT NULL,
  `AdminName` varchar(24) DEFAULT NULL,
  `Action` varchar(64) NOT NULL,
  `Details` varchar(255) DEFAULT NULL,
  `IP` varchar(16) DEFAULT NULL,
  `Timestamp` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `server_settings`
--

CREATE TABLE `server_settings` (
  `ID` int(11) NOT NULL,
  `VehicleTax` int(11) DEFAULT 50,
  `BusinessTax` int(11) DEFAULT 500,
  `HouseTax` int(11) DEFAULT 100
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `storages`
--

CREATE TABLE `storages` (
  `ID` int(11) NOT NULL,
  `StorageItemID` int(11) NOT NULL,
  `StorageSlots` int(11) NOT NULL,
  `PosX` float NOT NULL,
  `PosY` float NOT NULL,
  `PosZ` float NOT NULL,
  `Interior` int(11) NOT NULL DEFAULT 0,
  `VirtualWorld` int(11) NOT NULL DEFAULT 0,
  `OwnerType` int(11) NOT NULL DEFAULT 0,
  `OwnerID` int(11) NOT NULL DEFAULT 0,
  `CreatedAt` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `storage_inv`
--

CREATE TABLE `storage_inv` (
  `ID` int(11) NOT NULL,
  `StorageID` int(11) NOT NULL,
  `ItemID` int(11) NOT NULL,
  `Amount` int(11) NOT NULL DEFAULT 1,
  `Slot` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `turfs`
--

CREATE TABLE `turfs` (
  `ID` int(11) NOT NULL,
  `OwnerID` int(11) NOT NULL DEFAULT 0,
  `MinX` float NOT NULL,
  `MinY` float NOT NULL,
  `MaxX` float NOT NULL,
  `MaxY` float NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ucp_changelogs`
--

CREATE TABLE `ucp_changelogs` (
  `ID` int(11) NOT NULL,
  `Title` varchar(255) NOT NULL,
  `Content` text NOT NULL,
  `AuthorID` int(11) NOT NULL,
  `AuthorName` varchar(24) NOT NULL,
  `Version` varchar(16) DEFAULT NULL,
  `Category` varchar(32) DEFAULT 'General',
  `CreatedAt` datetime DEFAULT current_timestamp(),
  `UpdatedAt` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `Severity` varchar(16) DEFAULT 'INFO' COMMENT 'INFO, ALERT, CRITICAL'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `vehicles`
--

CREATE TABLE `vehicles` (
  `ID` int(11) NOT NULL,
  `Model` int(11) NOT NULL,
  `OwnerID` int(11) NOT NULL DEFAULT 0,
  `KeyID` int(11) NOT NULL,
  `FactionID` int(11) DEFAULT 0,
  `PosX` float NOT NULL,
  `PosY` float NOT NULL,
  `PosZ` float NOT NULL,
  `Rot` float NOT NULL,
  `Color1` int(11) NOT NULL DEFAULT -1,
  `Color2` int(11) NOT NULL DEFAULT -1,
  `Fuel` float NOT NULL DEFAULT 100
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `vehicle_blueprints`
--

CREATE TABLE `vehicle_blueprints` (
  `id` int(11) NOT NULL,
  `Name` varchar(64) DEFAULT '',
  `ModelID` int(11) DEFAULT 0,
  `CraftTime` int(11) DEFAULT 120,
  `Item1` int(11) DEFAULT -1,
  `Amount1` int(11) DEFAULT 0,
  `Item2` int(11) DEFAULT -1,
  `Amount2` int(11) DEFAULT 0,
  `Item3` int(11) DEFAULT -1,
  `Amount3` int(11) DEFAULT 0,
  `Item4` int(11) DEFAULT -1,
  `Amount4` int(11) DEFAULT 0,
  `Item5` int(11) DEFAULT -1,
  `Amount5` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `vendors`
--

CREATE TABLE `vendors` (
  `ID` int(11) NOT NULL,
  `Skin` int(11) NOT NULL DEFAULT 0,
  `Name` varchar(64) NOT NULL DEFAULT 'Vendor',
  `PosX` float NOT NULL DEFAULT 0,
  `PosY` float NOT NULL DEFAULT 0,
  `PosZ` float NOT NULL DEFAULT 0,
  `Rot` float NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `vendor_items`
--

CREATE TABLE `vendor_items` (
  `ID` int(11) NOT NULL,
  `VendorID` int(11) NOT NULL,
  `ItemID` int(11) NOT NULL,
  `Price` int(11) NOT NULL,
  `Slot` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `warnings`
--

CREATE TABLE `warnings` (
  `ID` int(11) NOT NULL,
  `CharacterID` int(11) NOT NULL,
  `AdminName` varchar(24) NOT NULL,
  `Reason` varchar(128) NOT NULL,
  `WarnDate` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `weapon_assembly_stations`
--

CREATE TABLE `weapon_assembly_stations` (
  `ID` int(11) NOT NULL,
  `PosX` float DEFAULT 0,
  `PosY` float DEFAULT 0,
  `PosZ` float DEFAULT 0,
  `RotX` float DEFAULT 0,
  `RotY` float DEFAULT 0,
  `RotZ` float DEFAULT 0,
  `Interior` int(11) DEFAULT 0,
  `VirtualWorld` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `weapon_blueprints`
--

CREATE TABLE `weapon_blueprints` (
  `ID` int(11) NOT NULL,
  `Name` varchar(64) DEFAULT NULL,
  `BlueprintItemID` int(11) DEFAULT 0,
  `Item1` int(11) DEFAULT 0,
  `Amount1` int(11) DEFAULT 0,
  `Item2` int(11) DEFAULT 0,
  `Amount2` int(11) DEFAULT 0,
  `Item3` int(11) DEFAULT 0,
  `Amount3` int(11) DEFAULT 0,
  `OutputItem` int(11) DEFAULT 0,
  `OutputAmount` int(11) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `weed_plants`
--

CREATE TABLE `weed_plants` (
  `ID` int(11) NOT NULL,
  `OwnerID` int(11) NOT NULL,
  `PosX` float NOT NULL,
  `PosY` float NOT NULL,
  `PosZ` float NOT NULL,
  `Stage` int(11) NOT NULL DEFAULT 0,
  `Health` int(11) NOT NULL DEFAULT 100,
  `WaterLevel` int(11) NOT NULL DEFAULT 50,
  `FertilizerLevel` int(11) NOT NULL DEFAULT 0,
  `PlantTime` timestamp NOT NULL DEFAULT current_timestamp(),
  `LastWatered` timestamp NULL DEFAULT NULL,
  `LastFertilized` timestamp NULL DEFAULT NULL,
  `Interior` int(11) NOT NULL DEFAULT 0,
  `VirtualWorld` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `zombies`
--

CREATE TABLE `zombies` (
  `ID` int(11) NOT NULL,
  `Type` int(11) NOT NULL DEFAULT 1,
  `SpawnX` float NOT NULL DEFAULT 0,
  `SpawnY` float NOT NULL DEFAULT 0,
  `SpawnZ` float NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `accounts`
--
ALTER TABLE `accounts`
  ADD PRIMARY KEY (`ID`),
  ADD UNIQUE KEY `Username` (`Username`);

--
-- Indexes for table `animals`
--
ALTER TABLE `animals`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `banned_ips`
--
ALTER TABLE `banned_ips`
  ADD PRIMARY KEY (`ID`),
  ADD UNIQUE KEY `IPAddress` (`IPAddress`);

--
-- Indexes for table `ban_appeals`
--
ALTER TABLE `ban_appeals`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `AccountID` (`AccountID`),
  ADD KEY `Status` (`Status`);

--
-- Indexes for table `ban_appeal_messages`
--
ALTER TABLE `ban_appeal_messages`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `AppealID` (`AppealID`);

--
-- Indexes for table `biz_items`
--
ALTER TABLE `biz_items`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `businesses`
--
ALTER TABLE `businesses`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `campfires`
--
ALTER TABLE `campfires`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `OwnerID` (`OwnerID`),
  ADD KEY `Active` (`Active`);

--
-- Indexes for table `casino_bet_history`
--
ALTER TABLE `casino_bet_history`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `CharacterID` (`CharacterID`),
  ADD KEY `TableID` (`TableID`);

--
-- Indexes for table `casino_dealers`
--
ALTER TABLE `casino_dealers`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `casino_stats`
--
ALTER TABLE `casino_stats`
  ADD PRIMARY KEY (`ID`),
  ADD UNIQUE KEY `CharacterID` (`CharacterID`);

--
-- Indexes for table `changelogs`
--
ALTER TABLE `changelogs`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `characters`
--
ALTER TABLE `characters`
  ADD PRIMARY KEY (`ID`),
  ADD UNIQUE KEY `Name` (`Name`),
  ADD KEY `AccountID` (`AccountID`);

--
-- Indexes for table `character_weapon_blueprints`
--
ALTER TABLE `character_weapon_blueprints`
  ADD PRIMARY KEY (`ID`),
  ADD UNIQUE KEY `unique_char_bp` (`CharacterID`,`BlueprintID`);

--
-- Indexes for table `corpses`
--
ALTER TABLE `corpses`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `corpse_inventory`
--
ALTER TABLE `corpse_inventory`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `CorpseID` (`CorpseID`);

--
-- Indexes for table `craft_schematics`
--
ALTER TABLE `craft_schematics`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `drop_zones`
--
ALTER TABLE `drop_zones`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `drying_racks`
--
ALTER TABLE `drying_racks`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `factions`
--
ALTER TABLE `factions`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `faction_hqs`
--
ALTER TABLE `faction_hqs`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `FactionID` (`FactionID`);

--
-- Indexes for table `garage_npcs`
--
ALTER TABLE `garage_npcs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `groups`
--
ALTER TABLE `groups`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `helpme`
--
ALTER TABLE `helpme`
  ADD PRIMARY KEY (`helpme_id`),
  ADD KEY `idx_helpme_status` (`status`),
  ADD KEY `idx_helpme_player` (`player_id`),
  ADD KEY `idx_helpme_claimed_admin` (`claimed_admin_id`);

--
-- Indexes for table `houses`
--
ALTER TABLE `houses`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `inventory`
--
ALTER TABLE `inventory`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `CharacterID` (`CharacterID`);

--
-- Indexes for table `ip_history`
--
ALTER TABLE `ip_history`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `CharacterID` (`CharacterID`),
  ADD KEY `IPAddress` (`IPAddress`);

--
-- Indexes for table `job_points`
--
ALTER TABLE `job_points`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `mining_spots`
--
ALTER TABLE `mining_spots`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `objects`
--
ALTER TABLE `objects`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `placed_items`
--
ALTER TABLE `placed_items`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `reloading_presses`
--
ALTER TABLE `reloading_presses`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `reports`
--
ALTER TABLE `reports`
  ADD PRIMARY KEY (`report_id`),
  ADD KEY `idx_reports_status` (`status`),
  ADD KEY `idx_reports_reporter` (`reporter_id`),
  ADD KEY `idx_reports_claimed_admin` (`claimed_admin_id`);

--
-- Indexes for table `roulette_tables`
--
ALTER TABLE `roulette_tables`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `DealerID` (`DealerID`);

--
-- Indexes for table `server_logs`
--
ALTER TABLE `server_logs`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `LogType` (`LogType`),
  ADD KEY `PlayerID` (`PlayerID`),
  ADD KEY `AdminID` (`AdminID`),
  ADD KEY `Timestamp` (`Timestamp`),
  ADD KEY `idx_logtype_timestamp` (`LogType`,`Timestamp`),
  ADD KEY `idx_player_timestamp` (`PlayerID`,`Timestamp`),
  ADD KEY `idx_admin_timestamp` (`AdminID`,`Timestamp`);

--
-- Indexes for table `server_settings`
--
ALTER TABLE `server_settings`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `storages`
--
ALTER TABLE `storages`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `storage_inv`
--
ALTER TABLE `storage_inv`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `StorageID` (`StorageID`);

--
-- Indexes for table `turfs`
--
ALTER TABLE `turfs`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `ucp_changelogs`
--
ALTER TABLE `ucp_changelogs`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `vehicles`
--
ALTER TABLE `vehicles`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `vehicle_blueprints`
--
ALTER TABLE `vehicle_blueprints`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `vendors`
--
ALTER TABLE `vendors`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `vendor_items`
--
ALTER TABLE `vendor_items`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `VendorID` (`VendorID`);

--
-- Indexes for table `warnings`
--
ALTER TABLE `warnings`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `CharacterID` (`CharacterID`);

--
-- Indexes for table `weapon_assembly_stations`
--
ALTER TABLE `weapon_assembly_stations`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `weapon_blueprints`
--
ALTER TABLE `weapon_blueprints`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `weed_plants`
--
ALTER TABLE `weed_plants`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `zombies`
--
ALTER TABLE `zombies`
  ADD PRIMARY KEY (`ID`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `accounts`
--
ALTER TABLE `accounts`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `animals`
--
ALTER TABLE `animals`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `banned_ips`
--
ALTER TABLE `banned_ips`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ban_appeals`
--
ALTER TABLE `ban_appeals`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ban_appeal_messages`
--
ALTER TABLE `ban_appeal_messages`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `biz_items`
--
ALTER TABLE `biz_items`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `businesses`
--
ALTER TABLE `businesses`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `campfires`
--
ALTER TABLE `campfires`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `casino_bet_history`
--
ALTER TABLE `casino_bet_history`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `casino_dealers`
--
ALTER TABLE `casino_dealers`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `casino_stats`
--
ALTER TABLE `casino_stats`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `changelogs`
--
ALTER TABLE `changelogs`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `characters`
--
ALTER TABLE `characters`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `character_weapon_blueprints`
--
ALTER TABLE `character_weapon_blueprints`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `corpses`
--
ALTER TABLE `corpses`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `corpse_inventory`
--
ALTER TABLE `corpse_inventory`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `craft_schematics`
--
ALTER TABLE `craft_schematics`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `drop_zones`
--
ALTER TABLE `drop_zones`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `drying_racks`
--
ALTER TABLE `drying_racks`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `factions`
--
ALTER TABLE `factions`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `faction_hqs`
--
ALTER TABLE `faction_hqs`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `garage_npcs`
--
ALTER TABLE `garage_npcs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `groups`
--
ALTER TABLE `groups`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `helpme`
--
ALTER TABLE `helpme`
  MODIFY `helpme_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `houses`
--
ALTER TABLE `houses`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `inventory`
--
ALTER TABLE `inventory`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ip_history`
--
ALTER TABLE `ip_history`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `job_points`
--
ALTER TABLE `job_points`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `mining_spots`
--
ALTER TABLE `mining_spots`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `objects`
--
ALTER TABLE `objects`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `placed_items`
--
ALTER TABLE `placed_items`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `reloading_presses`
--
ALTER TABLE `reloading_presses`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `reports`
--
ALTER TABLE `reports`
  MODIFY `report_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `roulette_tables`
--
ALTER TABLE `roulette_tables`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `server_logs`
--
ALTER TABLE `server_logs`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `storages`
--
ALTER TABLE `storages`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `storage_inv`
--
ALTER TABLE `storage_inv`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `turfs`
--
ALTER TABLE `turfs`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ucp_changelogs`
--
ALTER TABLE `ucp_changelogs`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `vehicles`
--
ALTER TABLE `vehicles`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `vehicle_blueprints`
--
ALTER TABLE `vehicle_blueprints`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `vendors`
--
ALTER TABLE `vendors`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `vendor_items`
--
ALTER TABLE `vendor_items`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `warnings`
--
ALTER TABLE `warnings`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `weapon_assembly_stations`
--
ALTER TABLE `weapon_assembly_stations`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `weapon_blueprints`
--
ALTER TABLE `weapon_blueprints`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `weed_plants`
--
ALTER TABLE `weed_plants`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `zombies`
--
ALTER TABLE `zombies`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `ban_appeal_messages`
--
ALTER TABLE `ban_appeal_messages`
  ADD CONSTRAINT `ban_appeal_messages_ibfk_1` FOREIGN KEY (`AppealID`) REFERENCES `ban_appeals` (`ID`) ON DELETE CASCADE;

--
-- Constraints for table `storage_inv`
--
ALTER TABLE `storage_inv`
  ADD CONSTRAINT `storage_inv_ibfk_1` FOREIGN KEY (`StorageID`) REFERENCES `storages` (`ID`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
