"""SQL for the generic admin CRUD layer and dashboard metrics.

Templates marked ``{...}`` only ever receive identifiers that were whitelisted against the
resource registry *and* the database catalog and then quoted with ``quote_ident``;
every user-supplied value is bound as a ``$n`` parameter.
"""

from __future__ import annotations

# Same values as information_schema.columns, read from pg_catalog directly: the
# information_schema view runs privilege checks per column and takes seconds on Neon.
LIST_TABLE_COLUMNS = """
SELECT c.relname::text AS table_name,
       a.attname::text AS column_name,
       CASE
           WHEN coalesce(bt.typelem, t.typelem) <> 0 AND coalesce(bt.typlen, t.typlen) = -1
               THEN 'ARRAY'
           WHEN coalesce(nbt.nspname, nt.nspname) = 'pg_catalog'
               THEN format_type(coalesce(bt.oid, t.oid), NULL)
           ELSE 'USER-DEFINED'
       END AS data_type,
       coalesce(bt.typname, t.typname)::text AS udt_name,
       NOT (a.attnotnull OR (t.typtype = 'd' AND t.typnotnull)) AS is_nullable,
       (a.atthasdef AND a.attgenerated = '') OR a.attidentity <> '' AS has_default,
       a.attgenerated <> '' AS is_generated,
       CASE
           WHEN coalesce(bt.typname, t.typname) IN ('bpchar', 'varchar')
                AND (CASE WHEN t.typtype = 'd' THEN t.typtypmod ELSE a.atttypmod END) <> -1
               THEN (CASE WHEN t.typtype = 'd' THEN t.typtypmod ELSE a.atttypmod END) - 4
           WHEN coalesce(bt.typname, t.typname) IN ('bit', 'varbit')
                AND (CASE WHEN t.typtype = 'd' THEN t.typtypmod ELSE a.atttypmod END) <> -1
               THEN (CASE WHEN t.typtype = 'd' THEN t.typtypmod ELSE a.atttypmod END)
       END AS max_length
FROM pg_attribute a
JOIN pg_class c ON c.oid = a.attrelid
JOIN pg_namespace n ON n.oid = c.relnamespace
JOIN pg_type t ON t.oid = a.atttypid
JOIN pg_namespace nt ON nt.oid = t.typnamespace
LEFT JOIN pg_type bt ON t.typtype = 'd' AND bt.oid = t.typbasetype
LEFT JOIN pg_namespace nbt ON nbt.oid = bt.typnamespace
WHERE n.nspname = current_schema()
  AND c.relname = ANY($1::text[])
  AND c.relkind IN ('r', 'v', 'f', 'p', 'm')
  AND a.attnum > 0
  AND NOT a.attisdropped
ORDER BY c.relname, a.attnum
"""

SELECT_PAGE = "SELECT {columns} FROM {table}{where} ORDER BY {order} LIMIT {limit} OFFSET {offset}"
SELECT_ALL = "SELECT {columns} FROM {table}{where} ORDER BY {order} LIMIT {limit}"
COUNT_ROWS = "SELECT count(*) FROM {table}{where}"
SELECT_ONE = "SELECT {columns} FROM {table} WHERE {key}"
INSERT_ROW = "INSERT INTO {table} ({columns}) VALUES ({values}) RETURNING {returning}"
INSERT_DEFAULTS = "INSERT INTO {table} DEFAULT VALUES RETURNING {returning}"
UPDATE_ROW = "UPDATE {table} SET {assignments} WHERE {key} RETURNING {returning}"
DELETE_ROW = "DELETE FROM {table} WHERE {key} RETURNING 1"

WHERE_PREFIX = " WHERE "
AND_JOIN = " AND "
OR_JOIN = " OR "
COMMA_JOIN = ", "
EQUALS_PARAM = "{column} = ${n}"
IS_NULL = "{column} IS NULL"
SEARCH_CLAUSE = "{column}::text ILIKE ${n} ESCAPE '\\'"
ORDER_ASC = "{column} ASC"
ORDER_DESC = "{column} DESC NULLS LAST"
SET_NOW = "{column} = now()"
SET_FALSE = "{column} = false"
PARAM = "${n}"

METRICS_SCALARS = """
SELECT
    (SELECT count(*) FROM users) AS users_total,
    (SELECT count(*) FROM users WHERE is_active) AS users_active,
    (SELECT count(*) FROM worker_profiles) AS workers_total,
    (SELECT count(*) FROM business_profiles) AS businesses_total,
    (SELECT count(*) FROM shifts) AS shifts_total,
    (SELECT count(*) FROM support_tickets WHERE status = $1) AS open_support_tickets,
    (SELECT count(*) FROM withdrawals WHERE status = ANY($2::text[])) AS pending_withdrawals,
    (SELECT COALESCE(sum(amount_minor), 0) FROM withdrawals WHERE status = ANY($2::text[]))
        AS pending_withdrawals_minor,
    (SELECT COALESCE(sum(amount_minor), 0) FROM withdrawals WHERE status = $3)
        AS total_paid_out_minor,
    (SELECT COALESCE(sum(total_minor), 0) FROM shift_invoices
     WHERE status = $4 AND invoice_kind = 'final')
        AS invoiced_paid_minor,
    (SELECT COALESCE(sum(platform_fee_minor), 0) FROM shift_invoices
     WHERE status = $4 AND invoice_kind = 'final')
        AS platform_fees_minor,
    (SELECT COALESCE(sum(amount_minor), 0) FROM payments
     WHERE status = $5 AND provider = $6
       AND provider_payment_id IS NOT NULL AND provider_payment_id <> '')
        AS payments_succeeded_minor
"""

WORKERS_BY_VERIFICATION = """
SELECT verification_status AS key, count(*) AS count
FROM worker_profiles GROUP BY verification_status ORDER BY verification_status
"""

BUSINESSES_BY_VERIFICATION = """
SELECT verification_status AS key, count(*) AS count
FROM business_profiles GROUP BY verification_status ORDER BY verification_status
"""

SHIFTS_BY_STATUS = """
SELECT status AS key, count(*) AS count FROM shifts GROUP BY status ORDER BY status
"""

# Last 12 calendar months in India, including the current one. Workers are new profiles.
# Payments are succeeded Razorpay charges, counted in the month they were paid.
MONTHLY_ACTIVITY = """
WITH bounds AS (
    SELECT date_trunc('month', now() AT TIME ZONE 'Asia/Kolkata') AS this_month
),
months AS (
    SELECT (this_month - make_interval(months => n))::date AS month_start
    FROM bounds, generate_series(11, 0, -1) AS n
),
workers AS (
    SELECT date_trunc('month', created_at AT TIME ZONE 'Asia/Kolkata')::date AS month_start,
           count(*)::int AS workers
    FROM worker_profiles
    WHERE created_at AT TIME ZONE 'Asia/Kolkata'
          >= (SELECT this_month FROM bounds) - interval '11 months'
    GROUP BY 1
),
businesses AS (
    SELECT date_trunc('month', created_at AT TIME ZONE 'Asia/Kolkata')::date AS month_start,
           count(*)::int AS businesses
    FROM business_profiles
    WHERE created_at AT TIME ZONE 'Asia/Kolkata'
          >= (SELECT this_month FROM bounds) - interval '11 months'
    GROUP BY 1
),
cancelled AS (
    SELECT date_trunc(
               'month', COALESCE(cancelled_at, updated_at) AT TIME ZONE 'Asia/Kolkata'
           )::date AS month_start,
           count(*)::int AS cancellations
    FROM shifts
    WHERE status = 'cancelled'
      AND COALESCE(cancelled_at, updated_at) AT TIME ZONE 'Asia/Kolkata'
          >= (SELECT this_month FROM bounds) - interval '11 months'
    GROUP BY 1
),
completed AS (
    SELECT date_trunc(
               'month', COALESCE(completed_at, updated_at) AT TIME ZONE 'Asia/Kolkata'
           )::date AS month_start,
           count(*)::int AS work_completed
    FROM shifts
    WHERE status = 'completed'
      AND COALESCE(completed_at, updated_at) AT TIME ZONE 'Asia/Kolkata'
          >= (SELECT this_month FROM bounds) - interval '11 months'
    GROUP BY 1
),
open_work AS (
    SELECT date_trunc('month', created_at AT TIME ZONE 'Asia/Kolkata')::date AS month_start,
           count(*)::int AS work_pending
    FROM shifts
    WHERE status IN ('draft', 'awaiting_payment', 'searching', 'open', 'filled', 'in_progress')
      AND created_at AT TIME ZONE 'Asia/Kolkata'
          >= (SELECT this_month FROM bounds) - interval '11 months'
    GROUP BY 1
),
paid AS (
    SELECT date_trunc(
               'month', COALESCE(paid_at, updated_at) AT TIME ZONE 'Asia/Kolkata'
           )::date AS month_start,
           COALESCE(sum(amount_minor), 0)::bigint AS payments_minor
    FROM payments
    WHERE status = $1
      AND provider = $2
      AND provider_payment_id IS NOT NULL
      AND provider_payment_id <> ''
      AND COALESCE(paid_at, updated_at) AT TIME ZONE 'Asia/Kolkata'
          >= (SELECT this_month FROM bounds) - interval '11 months'
    GROUP BY 1
),
payment_counts AS (
    SELECT date_trunc(
               'month',
               CASE
                   WHEN status = 'succeeded' THEN COALESCE(paid_at, created_at)
                   ELSE created_at
               END AT TIME ZONE 'Asia/Kolkata'
           )::date AS month_start,
           count(*) FILTER (WHERE status = 'succeeded')::int AS payments_succeeded,
           count(*) FILTER (WHERE status = 'cancelled')::int AS payments_cancelled,
           count(*) FILTER (WHERE status = 'pending')::int AS payments_pending
    FROM payments
    WHERE provider = $2
      AND status IN ('succeeded', 'cancelled', 'pending')
      AND CASE
              WHEN status = 'succeeded' THEN COALESCE(paid_at, created_at)
              ELSE created_at
          END AT TIME ZONE 'Asia/Kolkata'
          >= (SELECT this_month FROM bounds) - interval '11 months'
    GROUP BY 1
),
tickets AS (
    SELECT date_trunc(
               'month',
               CASE
                   WHEN status = 'closed' THEN COALESCE(resolved_at, updated_at)
                   ELSE created_at
               END AT TIME ZONE 'Asia/Kolkata'
           )::date AS month_start,
           count(*) FILTER (WHERE status = 'open')::int AS tickets_open,
           count(*) FILTER (WHERE status = 'in_progress')::int AS tickets_in_progress,
           count(*) FILTER (WHERE status = 'closed')::int AS tickets_closed
    FROM support_tickets
    WHERE CASE
              WHEN status = 'closed' THEN COALESCE(resolved_at, updated_at)
              ELSE created_at
          END AT TIME ZONE 'Asia/Kolkata'
          >= (SELECT this_month FROM bounds) - interval '11 months'
    GROUP BY 1
)
SELECT to_char(m.month_start, 'YYYY-MM') AS month,
       COALESCE(w.workers, 0) AS workers,
       COALESCE(b.businesses, 0) AS businesses,
       COALESCE(c.cancellations, 0) AS cancellations,
       COALESCE(done.work_completed, 0) AS work_completed,
       COALESCE(open_work.work_pending, 0) AS work_pending,
       COALESCE(p.payments_minor, 0) AS payments_minor,
       COALESCE(pc.payments_succeeded, 0) AS payments_succeeded,
       COALESCE(pc.payments_cancelled, 0) AS payments_cancelled,
       COALESCE(pc.payments_pending, 0) AS payments_pending,
       COALESCE(t.tickets_open, 0) AS tickets_open,
       COALESCE(t.tickets_in_progress, 0) AS tickets_in_progress,
       COALESCE(t.tickets_closed, 0) AS tickets_closed
FROM months m
LEFT JOIN workers w ON w.month_start = m.month_start
LEFT JOIN businesses b ON b.month_start = m.month_start
LEFT JOIN cancelled c ON c.month_start = m.month_start
LEFT JOIN completed done ON done.month_start = m.month_start
LEFT JOIN open_work ON open_work.month_start = m.month_start
LEFT JOIN paid p ON p.month_start = m.month_start
LEFT JOIN payment_counts pc ON pc.month_start = m.month_start
LEFT JOIN tickets t ON t.month_start = m.month_start
ORDER BY m.month_start
"""

# One row per India calendar day, earliest day first, for the last 12 months through today.
# Every count is only that day. A day with no rows is 0. Nothing is carried over from another day.
# $1 is the payment provider.
DAILY_SHIFTS = """
WITH bounds AS (
    SELECT (date_trunc('month', now() AT TIME ZONE 'Asia/Kolkata') - interval '11 months')::date AS start_day,
           (now() AT TIME ZONE 'Asia/Kolkata')::date AS today
),
days AS (
    SELECT generate_series(
               (SELECT start_day FROM bounds),
               (SELECT today FROM bounds),
               interval '1 day'
           )::date AS day
),
posted AS (
    SELECT (created_at AT TIME ZONE 'Asia/Kolkata')::date AS day,
           count(*)::int AS posted
    FROM shifts
    WHERE status <> 'draft'
      AND (created_at AT TIME ZONE 'Asia/Kolkata')::date BETWEEN
          (SELECT start_day FROM bounds) AND (SELECT today FROM bounds)
    GROUP BY 1
),
live AS (
    SELECT (COALESCE(started_at, starts_at) AT TIME ZONE 'Asia/Kolkata')::date AS day,
           count(*)::int AS live
    FROM shifts
    WHERE shift_type = 'live'
      AND status <> 'draft'
      AND (COALESCE(started_at, starts_at) AT TIME ZONE 'Asia/Kolkata')::date BETWEEN
          (SELECT start_day FROM bounds) AND (SELECT today FROM bounds)
    GROUP BY 1
),
workers AS (
    SELECT (created_at AT TIME ZONE 'Asia/Kolkata')::date AS day,
           count(*)::int AS workers
    FROM worker_profiles
    WHERE (created_at AT TIME ZONE 'Asia/Kolkata')::date BETWEEN
          (SELECT start_day FROM bounds) AND (SELECT today FROM bounds)
    GROUP BY 1
),
businesses AS (
    SELECT (created_at AT TIME ZONE 'Asia/Kolkata')::date AS day,
           count(*)::int AS businesses
    FROM business_profiles
    WHERE (created_at AT TIME ZONE 'Asia/Kolkata')::date BETWEEN
          (SELECT start_day FROM bounds) AND (SELECT today FROM bounds)
    GROUP BY 1
),
cancelled AS (
    SELECT (COALESCE(cancelled_at, updated_at) AT TIME ZONE 'Asia/Kolkata')::date AS day,
           count(*)::int AS cancellations
    FROM shifts
    WHERE status = 'cancelled'
      AND (COALESCE(cancelled_at, updated_at) AT TIME ZONE 'Asia/Kolkata')::date BETWEEN
          (SELECT start_day FROM bounds) AND (SELECT today FROM bounds)
    GROUP BY 1
),
completed AS (
    SELECT (COALESCE(completed_at, updated_at) AT TIME ZONE 'Asia/Kolkata')::date AS day,
           count(*)::int AS work_completed
    FROM shifts
    WHERE status = 'completed'
      AND (COALESCE(completed_at, updated_at) AT TIME ZONE 'Asia/Kolkata')::date BETWEEN
          (SELECT start_day FROM bounds) AND (SELECT today FROM bounds)
    GROUP BY 1
),
open_work AS (
    SELECT (created_at AT TIME ZONE 'Asia/Kolkata')::date AS day,
           count(*)::int AS work_pending
    FROM shifts
    WHERE status IN ('draft', 'awaiting_payment', 'searching', 'open', 'filled', 'in_progress')
      AND (created_at AT TIME ZONE 'Asia/Kolkata')::date BETWEEN
          (SELECT start_day FROM bounds) AND (SELECT today FROM bounds)
    GROUP BY 1
),
payment_counts AS (
    SELECT (
               CASE
                   WHEN status = 'succeeded' THEN COALESCE(paid_at, created_at)
                   ELSE created_at
               END AT TIME ZONE 'Asia/Kolkata'
           )::date AS day,
           count(*) FILTER (WHERE status = 'succeeded')::int AS payments_succeeded,
           count(*) FILTER (WHERE status = 'cancelled')::int AS payments_cancelled,
           count(*) FILTER (WHERE status = 'pending')::int AS payments_pending
    FROM payments
    WHERE provider = $1
      AND status IN ('succeeded', 'cancelled', 'pending')
      AND (
              CASE
                  WHEN status = 'succeeded' THEN COALESCE(paid_at, created_at)
                  ELSE created_at
              END AT TIME ZONE 'Asia/Kolkata'
          )::date BETWEEN (SELECT start_day FROM bounds) AND (SELECT today FROM bounds)
    GROUP BY 1
),
tickets AS (
    SELECT (
               CASE
                   WHEN status = 'closed' THEN COALESCE(resolved_at, updated_at)
                   ELSE created_at
               END AT TIME ZONE 'Asia/Kolkata'
           )::date AS day,
           count(*) FILTER (WHERE status = 'open')::int AS tickets_open,
           count(*) FILTER (WHERE status = 'in_progress')::int AS tickets_in_progress,
           count(*) FILTER (WHERE status = 'closed')::int AS tickets_closed
    FROM support_tickets
    WHERE (
              CASE
                  WHEN status = 'closed' THEN COALESCE(resolved_at, updated_at)
                  ELSE created_at
              END AT TIME ZONE 'Asia/Kolkata'
          )::date BETWEEN (SELECT start_day FROM bounds) AND (SELECT today FROM bounds)
    GROUP BY 1
)
SELECT to_char(d.day, 'YYYY-MM-DD') AS day,
       COALESCE(p.posted, 0) AS posted,
       COALESCE(l.live, 0) AS live,
       COALESCE(w.workers, 0) AS workers,
       COALESCE(b.businesses, 0) AS businesses,
       COALESCE(c.cancellations, 0) AS cancellations,
       COALESCE(done.work_completed, 0) AS work_completed,
       COALESCE(open_work.work_pending, 0) AS work_pending,
       COALESCE(pc.payments_succeeded, 0) AS payments_succeeded,
       COALESCE(pc.payments_cancelled, 0) AS payments_cancelled,
       COALESCE(pc.payments_pending, 0) AS payments_pending,
       COALESCE(t.tickets_open, 0) AS tickets_open,
       COALESCE(t.tickets_in_progress, 0) AS tickets_in_progress,
       COALESCE(t.tickets_closed, 0) AS tickets_closed
FROM days d
LEFT JOIN posted p ON p.day = d.day
LEFT JOIN live l ON l.day = d.day
LEFT JOIN workers w ON w.day = d.day
LEFT JOIN businesses b ON b.day = d.day
LEFT JOIN cancelled c ON c.day = d.day
LEFT JOIN completed done ON done.day = d.day
LEFT JOIN open_work ON open_work.day = d.day
LEFT JOIN payment_counts pc ON pc.day = d.day
LEFT JOIN tickets t ON t.day = d.day
ORDER BY d.day
"""

INSERT_AUDIT = """
INSERT INTO admin_audit_log (resource, record_id, action, actor_user_id, old_values, new_values)
VALUES ($1, $2, $3, $4, $5, $6)
"""
