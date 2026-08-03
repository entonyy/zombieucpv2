-- Migration: notifications
-- Run this against the existing `samp_rp` database (see db.sql for the base schema).
--
-- Backs the site-wide notification system. `Type` is a key from
-- NOTIFICATION_TYPES in web/src/lib/notificationTypes.ts — the rendered Title /
-- Body / Link are snapshotted here at send time so old notifications keep
-- reading correctly even if the wording of a type is changed later.

CREATE TABLE `notifications` (
  `ID` int(11) NOT NULL,
  `RecipientAccountID` int(11) NOT NULL,
  `Type` varchar(48) NOT NULL,
  `Title` varchar(190) NOT NULL,
  `Body` text DEFAULT NULL,
  `Link` varchar(255) DEFAULT NULL,
  `Severity` varchar(16) NOT NULL DEFAULT 'INFO' COMMENT 'INFO, SUCCESS, WARNING, CRITICAL',
  `SenderAccountID` int(11) DEFAULT NULL,
  `SenderName` varchar(24) DEFAULT NULL,
  `ReadAt` datetime DEFAULT NULL,
  `CreatedAt` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

ALTER TABLE `notifications`
  ADD PRIMARY KEY (`ID`),
  -- The bell queries "unread for this account, newest first" on every poll.
  ADD KEY `recipient_unread` (`RecipientAccountID`,`ReadAt`,`CreatedAt`),
  ADD KEY `recipient_created` (`RecipientAccountID`,`CreatedAt`);

ALTER TABLE `notifications`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;
