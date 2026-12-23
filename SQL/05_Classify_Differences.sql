SELECT match_layer, COUNT(*) AS rows_in_layer
FROM dbo.recon_joined
GROUP BY match_layer
ORDER BY match_layer;SELECT j.*,
 CASE
 WHEN match_layer = 1 THEN 'MATCHED'
 WHEN match_layer = 2
 AND bank_amount <> ledger_amount
 THEN 'AMOUNT_MISMATCH'
 WHEN match_layer = 2 THEN 'TIMING_DIFFERENCE'
 WHEN entry_id IS NULL AND clean_ref LIKE 'BFEE%'
 THEN 'UNRECORDED_BANK_FEE'
 WHEN entry_id IS NULL THEN 'MISSING_IN_LEDGER'
 ELSE 'MISSING_IN_BANK'
 END AS break_reason
INTO dbo.recon_classified
FROM dbo.recon_joined j;