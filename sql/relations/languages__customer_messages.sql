SELECT kn_add_foreign_key(
    'customer_messages',
    'customer_messages_language_code_fkey',
    'language_code',
    'languages',
    'code',
    'RESTRICT'
);
