SELECT *,
 ROW_NUMBER() OVER (
 PARTITION BY clean_ref, amount
 ORDER BY entry_id
 ) AS rn
INTO dbo.ledger_numbered
FROM dbo.ledger_stage;SELECT * INTO dbo.ledger_clean
FROM dbo.ledger_numbered WHERE rn = 1;
SELECT * INTO dbo.ledger_duplicates
FROM dbo.ledger_numbered WHERE rn > 1;SELECT COUNT(*) AS clean_rows
FROM dbo.ledger_clean;
SELECT COUNT(*) AS duplicate_rows
FROM dbo.ledger_duplicates;