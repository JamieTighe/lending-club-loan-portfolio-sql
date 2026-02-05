-- Late loans by grade + delinquency rate %

SELECT cd.grade,
       COUNT(CASE WHEN cd.loan_status_code IN ('L','D') THEN 1 END) AS late_loans,
       COUNT(*) AS total_loans,
       ROUND(
         100.0 * COUNT(CASE WHEN cd.loan_status_code IN ('L','D') THEN 1 END) / COUNT(*),
         2
       ) AS delinquency_rate_pct
FROM loandata ld
JOIN customerdata cd
  ON cd.loan_id::text = ld.loan_id
GROUP BY cd.grade
ORDER BY delinquency_rate_pct DESC;
