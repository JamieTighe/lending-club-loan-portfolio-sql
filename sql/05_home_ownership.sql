-- Renters vs Mortgage holders average borrowing (exclude other categories)

SELECT cd.home_ownership,
       ROUND(AVG(ld.loan_amnt), 2) AS avg_loan_amount
FROM loandata ld
JOIN customerdata cd
  ON cd.loan_id::text = ld.loan_id
WHERE cd.home_ownership IN ('RENT', 'MORTGAGE')
GROUP BY cd.home_ownership;
