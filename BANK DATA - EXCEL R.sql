use bank_data;

SELECT SUM(`Funded Amount Inv`) AS total_loan_amount
FROM bank_data;

SELECT COUNT(*) AS total_loans
FROM bank_data;

SELECT SUM(`Total Rrec int`) AS total_interest
FROM bank_data;

SELECT COUNT(*) AS default_loan_count
FROM bank_data
WHERE `default_loan` = 'Y';

SELECT State, COUNT(*) AS loan_count, SUM(`Funded Amount Inv`) AS loan_amount
FROM bank_data
GROUP BY State
ORDER BY loan_count DESC;

SELECT Age, COUNT(*) AS loan_count, SUM(`Funded Amount Inv`) AS total_amount
FROM bank_data
GROUP BY Age
ORDER BY loan_count DESC;

SELECT Religion, COUNT(*) AS loan_count, SUM(`Funded Amount Inv`) AS total_amount
FROM bank_data
GROUP BY Religion;

SELECT 
    DATE_FORMAT(`Disbursement Date_years`, '%Y-%m') AS month,
    COUNT(*) AS loans_disbursed,
    SUM(invested_amt) AS amount_disbursed
FROM bank_data
GROUP BY month
ORDER BY month;

SELECT `Loan Status`, COUNT(*) AS loan_count, SUM(`invested_amt`) AS loan_amount
FROM bank_data
GROUP BY `Loan Status`;

SELECT Gender, COUNT(*) AS total_loans
FROM bank_data
GROUP BY Gender;

SELECT city, SUM(loan_amt) AS total_amt
FROM bank_data
GROUP BY city
ORDER BY total_amt DESC
LIMIT 10;

