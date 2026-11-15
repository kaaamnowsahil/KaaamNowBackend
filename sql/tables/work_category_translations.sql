-- Per-language names for work categories. English stays on work_categories.name.
CREATE TABLE IF NOT EXISTS work_category_translations (
    category_id   UUID NOT NULL,
    language_code VARCHAR(8) NOT NULL,
    name          VARCHAR(120) NOT NULL,
    PRIMARY KEY (category_id, language_code)
);
