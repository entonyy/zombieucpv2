-- Migration: add Type to site_updates
-- Only needed if you already ran db_site_updates.sql before the Type column was added
-- there. Safe to skip on a fresh install (db_site_updates.sql already includes it).

ALTER TABLE `site_updates`
  ADD COLUMN `Type` varchar(16) NOT NULL DEFAULT 'NEWS' AFTER `Title`;
