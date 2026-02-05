-- How many loans have been given out for each reason?

SELECT lr.reason,
       COUNT(loan_id) AS loans
FROM customerdata cd
JOIN loanreason lr
  ON cd.reason_code = lr.reasoncode
GROUP BY lr.reason
ORDER BY loans DESC;
