-- Workers do not pay a platform charge. Business commission and cancellation fines stay.
UPDATE platform_fee_policies
SET worker_percentage = 0
WHERE worker_percentage <> 0;

UPDATE shifts
SET worker_fee_percentage = 0
WHERE worker_fee_percentage IS NOT NULL AND worker_fee_percentage <> 0;

UPDATE shift_invoices
SET worker_fee_percentage = 0
WHERE worker_fee_percentage <> 0
  AND NOT EXISTS (
    SELECT 1 FROM earning_ledger_entries entry
    WHERE entry.invoice_id = shift_invoices.id AND entry.entry_type = 'commission'
  );

UPDATE live_booking_pricing
SET worker_commission_minor = 0,
    worker_net_minor = base_amount_minor
WHERE worker_commission_minor <> 0;

UPDATE live_extensions
SET worker_commission_minor = 0,
    worker_net_minor = base_amount_minor
WHERE worker_commission_minor <> 0;
