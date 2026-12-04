"""Dev-only rows so the admin 12-month chart has a trend to forecast.

Refuses to run unless the database name is kaaamnow_dev. Re-running replaces the
previous chart-test rows (phones +91700012…).
"""

from __future__ import annotations

import asyncio
from pathlib import Path

import asyncpg

PHONE_PREFIX = "+91700012"
BUSINESS_PHONE = "+917000129999"
WORKERS_BY_MONTH = (1, 1, 2, 2, 2, 3, 3, 4, 4, 5, 6, 7)
BUSINESSES_BY_MONTH = (0, 1, 0, 1, 1, 1, 2, 1, 2, 2, 3, 3)
EXTRA_CANCELLATIONS = (0, 0, 1, 0, 1, 1, 2, 1, 2, 2, 3, 4)
PENDING_PAYMENTS = (1, 0, 1, 2, 1, 2, 1, 2, 3, 2, 3, 2)
CANCELLED_PAYMENTS = (0, 1, 0, 1, 1, 0, 1, 1, 2, 1, 2, 2)
COMPLETED_WORK = (2, 3, 4, 5, 6, 7, 8, 9, 10, 12, 14, 16)
PENDING_WORK = (2, 1, 1, 2, 1, 2, 1, 1, 2, 1, 2, 1)
LIVE_SHIFTS = (1, 1, 2, 2, 2, 3, 3, 4, 4, 5, 5, 3)
OPEN_TICKETS = (1, 0, 1, 1, 2, 1, 2, 2, 1, 2, 3, 2)
PROGRESS_TICKETS = (0, 1, 0, 1, 1, 2, 1, 1, 2, 1, 2, 1)
CLOSED_TICKETS = (1, 1, 2, 1, 2, 2, 3, 2, 3, 3, 4, 2)
PAYMENTS_MINOR = (
    1200000,
    1500000,
    1800000,
    2400000,
    2800000,
    2600000,
    3400000,
    4100000,
    3900000,
    5200000,
    6400000,
    7800000,
)


def database_url() -> str:
    env = Path(__file__).resolve().parents[1] / ".env.dev"
    for line in env.read_text().splitlines():
        if line.startswith("DATABASE_URL="):
            url = line.split("=", 1)[1].strip().strip('"').strip("'")
            name = url.rsplit("/", 1)[-1].split("?", 1)[0]
            if name != "kaaamnow_dev":
                raise SystemExit(f"refusing to seed {name}")
            return url
    raise SystemExit("DATABASE_URL missing from .env.dev")


async def main() -> None:
    conn = await asyncpg.connect(database_url())
    try:
        async with conn.transaction():
            await conn.execute("DELETE FROM support_tickets WHERE subject = 'Chart test'")
            await conn.execute(
                """
                DELETE FROM payments
                WHERE provider_order_id LIKE 'chart-test-%'
                """
            )
            await conn.execute(
                """
                DELETE FROM shift_invoices
                WHERE reference LIKE 'CHARTTEST%'
                   OR reference LIKE 'CHARTP%'
                   OR reference LIKE 'CHARTC%'
                """
            )
            await conn.execute(
                """
                DELETE FROM shifts
                WHERE job_title = 'Chart test'
                """
            )
            test_users = await conn.fetch(
                "SELECT id FROM users WHERE phone LIKE '+91700012%' OR phone LIKE '+91700013%'"
            )
            user_ids = [row["id"] for row in test_users]
            if user_ids:
                await conn.execute(
                    "DELETE FROM worker_profiles WHERE user_id = ANY($1::uuid[])", user_ids
                )
                await conn.execute(
                    "DELETE FROM business_profiles WHERE user_id = ANY($1::uuid[])", user_ids
                )
                await conn.execute(
                    "DELETE FROM user_roles WHERE user_id = ANY($1::uuid[])", user_ids
                )
                await conn.execute("DELETE FROM users WHERE id = ANY($1::uuid[])", user_ids)

            category_id = await conn.fetchval("SELECT id FROM work_categories ORDER BY sort_order LIMIT 1")
            if category_id is None:
                raise SystemExit("no work category to attach the test shifts to")

            business_user = await conn.fetchval(
                """
                INSERT INTO users (phone, full_name, email, active_role, created_at)
                VALUES ($1, 'Chart test business', 'chart-test-business@kaaamnow.test', 'business',
                        now() - interval '11 months')
                RETURNING id
                """,
                BUSINESS_PHONE,
            )
            await conn.execute(
                "INSERT INTO user_roles (user_id, role) VALUES ($1, 'business')", business_user
            )
            business_id = await conn.fetchval(
                """
                INSERT INTO business_profiles (
                    user_id, business_name, category_id, address_text, locality,
                    verification_status, is_primary, created_at
                )
                VALUES ($1, 'Chart test cafe', $2, 'Test address', 'Test', 'verified', true,
                        now() - interval '11 months')
                RETURNING id
                """,
                business_user,
                category_id,
            )

            worker_number = 1
            business_number = 1
            for offset, (workers, amount) in enumerate(zip(WORKERS_BY_MONTH, PAYMENTS_MINOR, strict=True)):
                months_ago = 11 - offset
                for _ in range(workers):
                    phone = f"{PHONE_PREFIX}{worker_number:04d}"
                    user_id = await conn.fetchval(
                        """
                        INSERT INTO users (phone, full_name, active_role, created_at)
                        VALUES ($1, $2, 'worker',
                                (date_trunc('month', now() AT TIME ZONE 'Asia/Kolkata')
                                - make_interval(months => $3) + interval '15 days')
                                AT TIME ZONE 'Asia/Kolkata')
                        RETURNING id
                        """,
                        phone,
                        f"Test worker {worker_number}",
                        months_ago,
                    )
                    await conn.execute(
                        "INSERT INTO user_roles (user_id, role) VALUES ($1, 'worker')", user_id
                    )
                    await conn.execute(
                        """
                        INSERT INTO worker_profiles (
                            user_id, address_text, locality, verification_status, created_at
                        )
                        VALUES ($1, 'Test address', 'Test', 'verified',
                                (date_trunc('month', now() AT TIME ZONE 'Asia/Kolkata')
                                - make_interval(months => $2) + interval '15 days')
                                AT TIME ZONE 'Asia/Kolkata')
                        """,
                        user_id,
                        months_ago,
                    )
                    worker_number += 1

                for _ in range(BUSINESSES_BY_MONTH[offset]):
                    phone = f"+91700013{business_number:04d}"
                    owner_id = await conn.fetchval(
                        """
                        INSERT INTO users (phone, full_name, active_role, created_at)
                        VALUES ($1, $2, 'business',
                                (date_trunc('month', now() AT TIME ZONE 'Asia/Kolkata')
                                - make_interval(months => $3) + interval '8 days')
                                AT TIME ZONE 'Asia/Kolkata')
                        RETURNING id
                        """,
                        phone,
                        f"Test business {business_number}",
                        months_ago,
                    )
                    await conn.execute(
                        "INSERT INTO user_roles (user_id, role) VALUES ($1, 'business')", owner_id
                    )
                    await conn.execute(
                        """
                        INSERT INTO business_profiles (
                            user_id, business_name, category_id, address_text, locality,
                            verification_status, is_primary, created_at
                        )
                        VALUES ($1, $2, $3, 'Test address', 'Test', 'verified', true,
                                (date_trunc('month', now() AT TIME ZONE 'Asia/Kolkata')
                                - make_interval(months => $4) + interval '8 days')
                                AT TIME ZONE 'Asia/Kolkata')
                        """,
                        owner_id,
                        f"Test shop {business_number}",
                        category_id,
                        months_ago,
                    )
                    business_number += 1

                shift_id = await conn.fetchval(
                    """
                    INSERT INTO shifts (
                        business_profile_id, category_id, shift_type, status, job_title,
                        workers_required, hourly_rate_minor, starts_at, ends_at,
                        address_text, check_in_code, created_at, cancelled_at, updated_at
                    )
                    VALUES (
                        $1, $2, 'scheduled', 'cancelled', 'Chart test',
                        1, 10000,
                        (date_trunc('month', now() AT TIME ZONE 'Asia/Kolkata')
                            - make_interval(months => $3) + interval '10 days')
                            AT TIME ZONE 'Asia/Kolkata',
                        (date_trunc('month', now() AT TIME ZONE 'Asia/Kolkata')
                            - make_interval(months => $3) + interval '10 days 4 hours')
                            AT TIME ZONE 'Asia/Kolkata',
                        'Test address', $4,
                        (date_trunc('month', now() AT TIME ZONE 'Asia/Kolkata')
                            - make_interval(months => $3) + interval '10 days')
                            AT TIME ZONE 'Asia/Kolkata',
                        (date_trunc('month', now() AT TIME ZONE 'Asia/Kolkata')
                            - make_interval(months => $3) + interval '11 days')
                            AT TIME ZONE 'Asia/Kolkata',
                        (date_trunc('month', now() AT TIME ZONE 'Asia/Kolkata')
                            - make_interval(months => $3) + interval '11 days')
                            AT TIME ZONE 'Asia/Kolkata'
                    )
                    RETURNING id
                    """,
                    business_id,
                    category_id,
                    months_ago,
                    f"CT{offset:06d}",
                )
                paid_at = await conn.fetchval(
                    """
                    SELECT (date_trunc('month', now() AT TIME ZONE 'Asia/Kolkata')
                           - make_interval(months => $1) + interval '12 days')
                           AT TIME ZONE 'Asia/Kolkata'
                    """,
                    months_ago,
                )
                invoice_id = await conn.fetchval(
                    """
                    INSERT INTO shift_invoices (
                        shift_id, business_profile_id, reference, status, currency,
                        worker_subtotal_minor, platform_fee_minor, gateway_fee_minor, tax_minor,
                        total_minor, fee_percentage, fee_policy_version, invoice_kind,
                        issued_at, paid_at, created_at
                    )
                    VALUES (
                        $1, $2, $3, 'paid', 'INR',
                        $4, 0, 0, 0,
                        $4, 0, 1, 'final',
                        $5, $5, $5
                    )
                    RETURNING id
                    """,
                    shift_id,
                    business_id,
                    f"CHARTTEST{offset:04d}",
                    amount,
                    paid_at,
                )
                await conn.execute(
                    """
                    INSERT INTO payments (
                        invoice_id, business_profile_id, method, provider, status,
                        amount_minor, currency, reference, provider_order_id,
                        provider_payment_id, expires_at, paid_at, created_at
                    )
                    VALUES (
                        $1, $2, 'upi_qr', 'razorpay', 'succeeded',
                        $3, 'INR', $4, $5,
                        $6, $7, $7, $7
                    )
                    """,
                    invoice_id,
                    business_id,
                    amount,
                    f"CTPAY{offset:04d}XXXX",
                    f"chart-test-{offset:02d}",
                    f"pay_chart_test_{offset:02d}",
                    paid_at,
                )
                for kind, counts, code_mark in (
                    ("pending", PENDING_PAYMENTS, "P"),
                    ("cancelled", CANCELLED_PAYMENTS, "C"),
                ):
                    for extra in range(counts[offset]):
                        outcome_shift = await conn.fetchval(
                            """
                            INSERT INTO shifts (
                                business_profile_id, category_id, shift_type, status, job_title,
                                workers_required, hourly_rate_minor, starts_at, ends_at,
                                address_text, check_in_code, created_at
                            )
                            VALUES (
                                $1, $2, 'scheduled', 'cancelled', 'Chart test',
                                1, 10000,
                                (date_trunc('month', now() AT TIME ZONE 'Asia/Kolkata')
                                    - make_interval(months => $3) + interval '18 days')
                                    AT TIME ZONE 'Asia/Kolkata',
                                (date_trunc('month', now() AT TIME ZONE 'Asia/Kolkata')
                                    - make_interval(months => $3) + interval '18 days 3 hours')
                                    AT TIME ZONE 'Asia/Kolkata',
                                'Test address', $4,
                                (date_trunc('month', now() AT TIME ZONE 'Asia/Kolkata')
                                    - make_interval(months => $3) + interval '8 days')
                                    AT TIME ZONE 'Asia/Kolkata'
                            )
                            RETURNING id
                            """,
                            business_id,
                            category_id,
                            months_ago,
                            f"{code_mark}{offset:02d}{extra:05d}",
                        )
                        outcome_invoice = await conn.fetchval(
                            """
                            INSERT INTO shift_invoices (
                                shift_id, business_profile_id, reference, status, currency,
                                worker_subtotal_minor, platform_fee_minor, gateway_fee_minor, tax_minor,
                                total_minor, fee_percentage, fee_policy_version, invoice_kind,
                                issued_at, created_at
                            )
                            VALUES (
                                $1, $2, $3, 'pending', 'INR',
                                50000, 0, 0, 0,
                                50000, 0, 1, 'final',
                                $4, $4
                            )
                            RETURNING id
                            """,
                            outcome_shift,
                            business_id,
                            f"CHART{code_mark}{offset:02d}{extra:04d}",
                            paid_at,
                        )
                        await conn.execute(
                            """
                            INSERT INTO payments (
                                invoice_id, business_profile_id, method, provider, status,
                                amount_minor, currency, reference, provider_order_id,
                                expires_at, created_at, updated_at
                            )
                            VALUES (
                                $1, $2, 'upi_qr', 'razorpay', $3,
                                50000, 'INR', $4, $5,
                                $6, $6, $6
                            )
                            """,
                            outcome_invoice,
                            business_id,
                            kind,
                            f"CT{code_mark}{offset:02d}{extra:04d}X",
                            f"chart-test-{code_mark.lower()}-{offset:02d}-{extra:02d}",
                            paid_at,
                        )
                for extra in range(EXTRA_CANCELLATIONS[offset]):
                    await conn.execute(
                        """
                        INSERT INTO shifts (
                            business_profile_id, category_id, shift_type, status, job_title,
                            workers_required, hourly_rate_minor, starts_at, ends_at,
                            address_text, check_in_code, created_at, cancelled_at, updated_at
                        )
                        VALUES (
                            $1, $2, 'scheduled', 'cancelled', 'Chart test',
                            1, 10000,
                            (date_trunc('month', now() AT TIME ZONE 'Asia/Kolkata')
                                - make_interval(months => $3) + interval '14 days')
                                AT TIME ZONE 'Asia/Kolkata',
                            (date_trunc('month', now() AT TIME ZONE 'Asia/Kolkata')
                                - make_interval(months => $3) + interval '14 days 3 hours')
                                AT TIME ZONE 'Asia/Kolkata',
                            'Test address', $4,
                            (date_trunc('month', now() AT TIME ZONE 'Asia/Kolkata')
                                - make_interval(months => $3) + interval '14 days')
                                AT TIME ZONE 'Asia/Kolkata',
                            (date_trunc('month', now() AT TIME ZONE 'Asia/Kolkata')
                                - make_interval(months => $3) + interval '16 days')
                                AT TIME ZONE 'Asia/Kolkata',
                            (date_trunc('month', now() AT TIME ZONE 'Asia/Kolkata')
                                - make_interval(months => $3) + interval '16 days')
                                AT TIME ZONE 'Asia/Kolkata'
                        )
                        """,
                        business_id,
                        category_id,
                        months_ago,
                        f"X{offset:02d}{extra:05d}",
                    )
                for kind, counts, code_mark in (
                    ("completed", COMPLETED_WORK, "D"),
                    ("open", PENDING_WORK, "O"),
                ):
                    for extra in range(counts[offset]):
                        await conn.execute(
                            """
                            INSERT INTO shifts (
                                business_profile_id, category_id, shift_type, status, job_title,
                                workers_required, hourly_rate_minor, starts_at, ends_at,
                                address_text, check_in_code, created_at, completed_at, updated_at
                            )
                            VALUES (
                                $1, $2, 'scheduled', $5::varchar, 'Chart test',
                                1, 10000,
                                (date_trunc('month', now() AT TIME ZONE 'Asia/Kolkata')
                                    - make_interval(months => $3) + interval '6 days')
                                    AT TIME ZONE 'Asia/Kolkata',
                                (date_trunc('month', now() AT TIME ZONE 'Asia/Kolkata')
                                    - make_interval(months => $3) + interval '6 days 4 hours')
                                    AT TIME ZONE 'Asia/Kolkata',
                                'Test address', $4,
                                (date_trunc('month', now() AT TIME ZONE 'Asia/Kolkata')
                                    - make_interval(months => $3) + interval '6 days')
                                    AT TIME ZONE 'Asia/Kolkata',
                                CASE WHEN $5::varchar = 'completed' THEN
                                    (date_trunc('month', now() AT TIME ZONE 'Asia/Kolkata')
                                        - make_interval(months => $3) + interval '2 days')
                                        AT TIME ZONE 'Asia/Kolkata'
                                ELSE NULL END,
                                (date_trunc('month', now() AT TIME ZONE 'Asia/Kolkata')
                                    - make_interval(months => $3) + interval '8 days')
                                    AT TIME ZONE 'Asia/Kolkata'
                            )
                            """,
                            business_id,
                            category_id,
                            months_ago,
                            f"{code_mark}{offset:02d}{extra:05d}",
                            kind,
                        )
                for extra in range(LIVE_SHIFTS[offset]):
                    await conn.execute(
                        """
                        INSERT INTO shifts (
                            business_profile_id, category_id, shift_type, status, job_title,
                            workers_required, hourly_rate_minor, starts_at, ends_at,
                            address_text, check_in_code, created_at, started_at, updated_at
                        )
                        VALUES (
                            $1, $2, 'live', 'in_progress', 'Chart test',
                            1, 10000,
                            (date_trunc('month', now() AT TIME ZONE 'Asia/Kolkata')
                                - make_interval(months => $3) + interval '2 days')
                                AT TIME ZONE 'Asia/Kolkata',
                            (date_trunc('month', now() AT TIME ZONE 'Asia/Kolkata')
                                - make_interval(months => $3) + interval '2 days 3 hours')
                                AT TIME ZONE 'Asia/Kolkata',
                            'Test address', $4,
                            (date_trunc('month', now() AT TIME ZONE 'Asia/Kolkata')
                                - make_interval(months => $3) + interval '2 days')
                                AT TIME ZONE 'Asia/Kolkata',
                            (date_trunc('month', now() AT TIME ZONE 'Asia/Kolkata')
                                - make_interval(months => $3) + interval '2 days')
                                AT TIME ZONE 'Asia/Kolkata',
                            (date_trunc('month', now() AT TIME ZONE 'Asia/Kolkata')
                                - make_interval(months => $3) + interval '2 days')
                                AT TIME ZONE 'Asia/Kolkata'
                        )
                        """,
                        business_id,
                        category_id,
                        months_ago,
                        f"L{offset:02d}{extra:05d}",
                    )
                for status, counts in (
                    ("open", OPEN_TICKETS),
                    ("in_progress", PROGRESS_TICKETS),
                    ("closed", CLOSED_TICKETS),
                ):
                    for extra in range(counts[offset]):
                        await conn.execute(
                            """
                            INSERT INTO support_tickets (
                                user_id, topic, subject, message, status, created_at, updated_at, resolved_at
                            )
                            VALUES (
                                $1, 'general', 'Chart test', 'Chart test ticket', $2,
                                (date_trunc('month', now() AT TIME ZONE 'Asia/Kolkata')
                                    - make_interval(months => $3) + interval '2 days')
                                    AT TIME ZONE 'Asia/Kolkata',
                                (date_trunc('month', now() AT TIME ZONE 'Asia/Kolkata')
                                    - make_interval(months => $3) + interval '2 days')
                                    AT TIME ZONE 'Asia/Kolkata',
                                CASE WHEN $2::varchar = 'closed' THEN
                                    (date_trunc('month', now() AT TIME ZONE 'Asia/Kolkata')
                                        - make_interval(months => $3) + interval '3 days')
                                        AT TIME ZONE 'Asia/Kolkata'
                                ELSE NULL END
                            )
                            """,
                            business_user,
                            status,
                            months_ago,
                        )
        print(
            "seeded "
            f"{worker_number - 1} test workers, {business_number} test businesses, "
            f"12 succeeded payments, {sum(PENDING_PAYMENTS)} pending, {sum(CANCELLED_PAYMENTS)} cancelled"
        )
    finally:
        await conn.close()


if __name__ == "__main__":
    asyncio.run(main())
