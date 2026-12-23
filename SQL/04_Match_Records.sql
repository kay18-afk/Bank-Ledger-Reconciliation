SELECT clean_ref, COUNT(*) AS n
FROM dbo.bank_clean
GROUP BY clean_ref HAVING COUNT(*) > 1;
SELECT clean_ref, COUNT(*) AS n
FROM dbo.ledger_clean
GROUP BY clean_ref HAVING COUNT(*) > 1;SELECT COALESCE(b.clean_ref, l.clean_ref) AS clean_ref,
 b.txn_id, b.value_date, b.amount AS bank_amount,
 l.entry_id, l.posting_date, l.amount AS ledger_amount,
 CASE
 WHEN b.txn_id IS NOT NULL AND l.entry_id IS NOT NULL
 AND b.amount = l.amount
 AND b.value_date = l.posting_date THEN 1
 WHEN b.txn_id IS NOT NULL
 AND l.entry_id IS NOT NULL THEN 2
 ELSE 3
 END AS match_layer
INTO dbo.recon_joined
FROM dbo.bank_clean b
FULL OUTER JOIN dbo.ledger_clean l
 ON b.clean_ref = l.clean_ref;