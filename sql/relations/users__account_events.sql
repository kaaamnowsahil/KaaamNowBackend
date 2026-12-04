SELECT kn_add_foreign_key('account_events', 'account_events_user_fkey', 'user_id', 'users', 'id', 'CASCADE');
SELECT kn_add_foreign_key('account_events', 'account_events_actor_fkey', 'actor_user_id', 'users', 'id', 'SET NULL');
