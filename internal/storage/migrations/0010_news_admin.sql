-- News edited through the admin API (docs/admin-api.md): the language an item
-- is for ('' for every language) and its last change. updated_by is NULL for
-- rows written before the API or by reopenedspy-news.
ALTER TABLE news
    ADD COLUMN locale text NOT NULL DEFAULT '',
    ADD COLUMN updated_at timestamptz,
    ADD COLUMN updated_by text;
UPDATE news SET updated_at = created;
ALTER TABLE news
    ALTER COLUMN updated_at SET NOT NULL,
    ALTER COLUMN updated_at SET DEFAULT now();
