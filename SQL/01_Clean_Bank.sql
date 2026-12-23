SELECT txn_id,
 CAST(value_date AS date) AS value_date,
 UPPER(REPLACE(REPLACE(LTRIM(RTRIM(bank_reference)),
 ' ', ''), '-', '')) AS clean_ref,
 bank_reference AS original_reference, description,
 CAST(amount AS decimal(18,2)) AS amount
INTO dbo.bank_clean
FROM dbo.bank_statement;