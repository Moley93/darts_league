-- =====================================================================
-- Migration: saved copies of cup draws (Knockout Cup and the individual
-- cups), so a draw that is replaced or deleted can be put back.
--
-- Run ONCE in phpMyAdmin on the live database. Safe to re-run: the
-- table is created with IF NOT EXISTS. No existing data is changed.
--
-- Before a draw is redrawn, deleted or replaced by a restore, api.php
-- writes every row of it here as JSON: the matches, their games and
-- players, 180s and high finishes (Knockout Cup), or the draw, its
-- entries and matches (individual cups). The Cups tab lists these copies
-- with who replaced the draw and when, and can restore any of them.
--
-- cup_slug   'knockout' for the team Knockout Cup, else comp_draws.cup_slug
-- reason     what replaced it: 'redraw', 'delete' or 'restore'
-- summary    the matches in words (JSON), for the list in the Cups tab
-- data       the saved rows, as JSON
--
-- Season Reset empties this table along with the draws.
-- =====================================================================

CREATE TABLE IF NOT EXISTS `cup_draw_archive` (
  `archive_id`         int(11) NOT NULL AUTO_INCREMENT,
  `cup_slug`           varchar(40) NOT NULL,
  `division`           varchar(20) NOT NULL,
  `reason`             varchar(20) NOT NULL,
  `match_count`        int(11) NOT NULL DEFAULT 0,
  `played_count`       int(11) NOT NULL DEFAULT 0,
  `summary`            text DEFAULT NULL,
  `data`               longtext NOT NULL,
  `archived_by_admin_id` int(11) DEFAULT NULL,
  `archived_by_name`   varchar(50) DEFAULT NULL,
  `archived_at`        timestamp NOT NULL DEFAULT current_timestamp(),
  `restored_at`        datetime DEFAULT NULL,
  `restored_by_name`   varchar(50) DEFAULT NULL,
  PRIMARY KEY (`archive_id`),
  KEY `idx_cup_draw_archive_cup` (`cup_slug`, `division`, `archived_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
