SELECT clean_ref, txn_id, value_date, bank_amount,
 entry_id, posting_date, ledger_amount, break_reason,
 CASE break_reason
 WHEN 'AMOUNT_MISMATCH'
 THEN ABS(bank_amount - ledger_amount)
 WHEN 'MISSING_IN_LEDGER' THEN ABS(bank_amount)
 WHEN 'UNRECORDED_BANK_FEE' THEN ABS(bank_amount)
 WHEN 'MISSING_IN_BANK' THEN ABS(ledger_amount)
 ELSE 0
 END AS break_value,
 CASE WHEN value_date IS NOT NULL
 AND posting_date IS NOT NULL
 AND EOMONTH(value_date) <> EOMONTH(posting_date)
 THEN 1 ELSE 0 END AS crosses_month_end,
 EOMONTH(COALESCE(value_date, posting_date)) AS recon_month
INTO dbo.recon_all
FROM dbo.recon_classified
UNION ALL
SELECT clean_ref, NULL, NULL, NULL,
 entry_id, posting_date, amount, 'DUPLICATE_IN_LEDGER',
 ABS(amount), 0, EOMONTH(posting_date)
FROM dbo.ledger_duplicates;