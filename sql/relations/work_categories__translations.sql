SELECT kn_add_foreign_key(
    'work_category_translations',
    'work_category_translations_category_id_fkey',
    'category_id',
    'work_categories',
    'id',
    'CASCADE'
);
SELECT kn_add_foreign_key(
    'work_category_translations',
    'work_category_translations_language_code_fkey',
    'language_code',
    'languages',
    'code',
    'RESTRICT'
);
