-- Average loan size for each reason

SELECT lr.reasoncode,
       ROUND(AVG(ld.loan_amnt), 2) AS avg_loan_amount
FROM customerdata cd
JOIN loandata ld
  ON CAST(cd.loan_id AS text) = ld.loan_id
JOIN loanreason lr
  ON lr.reasoncode = cd.reason_code
GROUP BY lr.reasoncode
ORDER BY avg_loan_amount DESC;

