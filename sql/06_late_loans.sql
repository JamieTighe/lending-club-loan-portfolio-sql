-- Loans considered late (count per late status)

SELECT ls.loan_status,
       COUNT(ld.loan_id) AS total_loans
FROM loandata ld
JOIN loanstatus ls
  ON ld.loan_status_code = ls.loan_status_code
WHERE ls.loan_status_code LIKE 'L'
   OR ls.loan_status_code LIKE 'D'
GROUP BY ls.loan_status;
