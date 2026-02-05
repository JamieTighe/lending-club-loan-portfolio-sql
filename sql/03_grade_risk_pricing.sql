-- Average loan amount and interest rate by grade

SELECT cd.grade,
       ROUND(AVG(ld.loan_amnt), 2) AS avg_loan_amount,
       AVG(ld.int_rate) AS avg_int_rate
FROM loandata ld
JOIN customerdata cd
  ON CAST(cd.loan_id AS text) = ld.loan_id
GROUP BY cd.grade
ORDER BY avg_int_rate DESC;
