-- Which state has the customers who borrow the most?
-- number of loans by state
-- total loan amount by state

SELECT cd.addr_state,
       COUNT(cd.loan_id) AS num_of_loans_by_state,
       SUM(ld.loan_amnt) AS total_loan_amount
FROM customerdata cd
JOIN loandata ld
  ON CAST(cd.loan_id AS text) = ld.loan_id
GROUP BY cd.addr_state
ORDER BY num_of_loans_by_state DESC;
