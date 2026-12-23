SELECT break_reason, COUNT(*) AS row_count,
 SUM(break_value) AS value_of_breaks
FROM dbo.recon_all
GROUP BY break_reason
ORDER BY row_count DESC;