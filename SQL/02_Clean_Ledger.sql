SELECT entry_id,
 CAST(posting_date AS date) AS posting_date, account,
 UPPER(REPLACE(REPLACE(LTRIM(RTRIM([reference])),
 ' ', ''), '-', '')) AS clean_ref,
 [reference] AS original_reference, description,
 CAST(amount AS decimal(18,2)) AS amount
INTO dbo.ledger_stage
FROM dbo.ledger;