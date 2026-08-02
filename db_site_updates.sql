-- Migration: site_updates
-- Run this against the existing `samp_rp` database (see db.sql for the base schema).
-- Backs the "post an update" feature in the web admin panel (/admin/updates, level 5+),
-- shown publicly under the hero on the landing page.

CREATE TABLE `site_updates` (
  `ID` int(11) NOT NULL,
  `Title` varchar(255) NOT NULL,
  -- One of UPDATE_TYPES in src/lib/queries.ts (SERVER, WEBSITE, NEWS, EVENT, MAINTENANCE)
  `Type` varchar(16) NOT NULL DEFAULT 'NEWS',
  `Content` text NOT NULL,
  `AuthorID` int(11) NOT NULL,
  `AuthorName` varchar(24) NOT NULL,
  -- JSON array of {name, url, size} objects, e.g. [{"name":"patch.zip","url":"/uploads/updates/3/patch.zip","size":10240}]
  `Attachments` text DEFAULT NULL,
  `CreatedAt` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

ALTER TABLE `site_updates`
  ADD PRIMARY KEY (`ID`);

ALTER TABLE `site_updates`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;
