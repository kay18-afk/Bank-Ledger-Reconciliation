SELECT COUNT(*) AS total_rows,
 SUM(CASE WHEN break_reason = 'MATCHED'
 THEN 1 ELSE 0 END) AS matched_rows,
 CAST(100.0 * SUM(CASE WHEN break_reason = 'MATCHED'
 THEN 1 ELSE 0 END) / NULLIF(COUNT(*),0)
 AS decimal(5,2)) AS match_rate_pct,
 SUM(break_value) AS unreconciled_value
FROM dbo.recon_all;WITH p AS (
 SELECT
 (SELECT SUM(amount) FROM dbo.bank_clean) AS bank_total,
 (SELECT SUM(amount) FROM dbo.ledger_stage) AS ledger_total,
 SUM(CASE
 WHEN break_reason IN ('MISSING_IN_LEDGER',
 'UNRECORDED_BANK_FEE')
 THEN bank_amount
 WHEN break_reason = 'MISSING_IN_BANK'
 THEN -ledger_amount
 WHEN break_reason = 'AMOUNT_MISMATCH'
 THEN bank_amount - ledger_amount
 WHEN break_reason = 'DUPLICATE_IN_LEDGER'
 THEN -ledger_amount
 ELSE 0 END) AS explained_by_breaks
 FROM dbo.recon_all
)
SELECT bank_total, ledger_total, explained_by_breaks,
 bank_total-ledger_total-explained_by_breaks AS unexplained
FROM p;