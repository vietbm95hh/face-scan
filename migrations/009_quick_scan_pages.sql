-- =====================================================================
-- 009: quick scan request cho Page đang theo dõi
-- =====================================================================

ALTER TABLE scan_requests ADD COLUMN IF NOT EXISTS page_ref text;
CREATE INDEX IF NOT EXISTS ix_requests_page ON scan_requests (page_ref, created_at DESC)
    WHERE page_ref IS NOT NULL;
