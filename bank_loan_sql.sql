USE project;

CREATE TABLE loan1(
id int, 
address_state text, 
application_type text, 
emp_length text, 
emp_title text, 
grade text, 
home_ownership text, 
issue_date text, 
last_credit_pull_date text, 
last_payment_date text, 
loan_status text, 
next_payment_date text, 
member_id int, 
purpose text, 
sub_grade text, 
term text, 
verification_status text, 
annual_income int, 
dti double, 
installment double, 
int_rate double, 
loan_amount int, 
total_acc int, 
total_payment int);

LOAD DATA INFILE 'E:/project/financial_loan.csv'
INTO TABLE loan1
FIELDS TERMINATED BY ',' 
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES;
---

#total.loan.applications
SELECT COUNT(ID) AS Total_Applications FROM loan;

UPDATE loan
SET issue_date =
  CASE
    WHEN issue_date LIKE '%/%' THEN STR_TO_DATE(issue_date, '%d/%m/%Y')
    WHEN issue_date LIKE '%-%' THEN STR_TO_DATE(issue_date, '%d-%m-%Y')
  END;
ALTER TABLE loan
MODIFY issue_date DATETIME;

#mtd loan applications
SELECT COUNT(ID) AS MTD_Applications FROM loan
WHERE MONTH(issue_date)= 12;

#pmtd loan applications
SELECT COUNT(ID) AS MTD_Applications FROM loan
WHERE MONTH(issue_date)= 11;

#total amount recieved
SELECT SUM(total_payment) AS Amnt_Collected FROM loan;

#MTD total amount received
SELECT SUM(total_payment) AS Amnt_Collected FROM loan
WHERE MONTH(issue_date)= 12;

#PMTD toal amount received 
SELECT SUM(total_payment) AS Amnt_Collected FROM loan
WHERE MONTH(issue_date)= 11;

#average interest rate
SELECT AVG(int_rate)*100 AS Avg_Int_Rate FROM loan;

#MTD average interest
SELECT AVG(int_rate)*100 AS MTD_Avg_Int_Rate FROM loan
WHERE MONTH(issue_date)= 12;

#PMTD average interest
SELECT AVG(int_rate)*100 AS PMTD_Avg_Int_Rate FROM loan
WHERE MONTH(issue_date)= 11;

#Avg DTI
SELECT ROUND(AVG(dti)*100, 2) AS Avg_DTI FROM loan;
 
#MTD Avg DTI
SELECT ROUND(AVG(dti)*100, 2) AS MTD_Avg_DTI FROM loan
WHERE MONTH(issue_date) = 12;
 
#PMTD Avg DTI
SELECT ROUND(AVG(dti)*100, 2) AS PMTD_Avg_DTI FROM loan
WHERE MONTH(issue_date) = 11;
---

#Good Loan Percentage
SELECT (COUNT(CASE WHEN loan_status='Fully Paid' OR loan_status='Current' THEN id END)* 100) / COUNT(id)
			AS Good_Loan_Percentage FROM loan;
					
#Good Loan Applications
SELECT COUNT(id) AS Good_Loan_Applications FROM loan
WHERE loan_status='Fully Paid' OR loan_status='Current';

#Good Loan Funded Amount
SELECT SUM(loan_amount) AS Good_Loan_Funded_Amount FROM loan 
WHERE loan_status='Fully Paid' OR loan_status='Current';

#Good Loan Amount Received
SELECT SUM(total_payment) AS Good_Loan_Amount_Received FROM loan
WHERE loan_status='Fully Paid' OR loan_status='Current';

#Bad Loan Percentage
SELECT (COUNT(CASE WHEN loan_status='Charged Off' THEN id END)* 100) / COUNT(id)
			AS Bad_Loan_Percentage FROM loan;

#Bad Loan Applications
SELECT COUNT(id) AS Bad_Loan_Applications FROM loan
WHERE loan_status='Charged Off';

#Bad Loan Funded Amount
SELECT SUM(loan_amount) AS Bad_Loan_Funded_Amount FROM loan 
WHERE loan_status='Charged Off';

#Bad  Loan Amount Received
SELECT SUM(total_payment) AS Bad_Loan_Amount_Received FROM loan
WHERE loan_status='Charged Off';

#Profit 
SELECT SUM(total_payment) - SUM(loan_amount) AS Profit
FROM loan
WHERE loan_status='Fully Paid' OR loan_status='Current';

#Loss
SELECT SUM(total_payment) - SUM(loan_amount) AS Loss
FROM loan
WHERE loan_status='Charged Off';

#OVR
SELECT SUM(total_payment) - SUM(loan_amount) AS Ovr
FROM loan;
---
#Loan Status
SELECT loan_status,
	COUNT(id) AS LoanCount,
	SUM(total_payment) AS Total_Amount_Received,
	SUM(loan_amount) AS Total_Funded_Amount,
	AVG(int_rate*100) AS Interest_Rate,
	AVG(dti*100) AS DTI
FROM loan
GROUP BY loan_status;

#MTD
SELECT loan_status,
		SUM(total_payment) AS MTD_Total_Amount_Received,
		SUM(loan_amount) AS MTD_Total_Funded_Amount
FROM loan
WHERE MONTH(issue_date)= 12
GROUP BY loan_status;

#BANK LOAN REPORT 
#MONTH
SELECT 
		MONTH(issue_date) AS Month_Number,
		MONTHNAME(issue_date) AS Month_Name,
        COUNT(id) AS Total_Loan_Applications,
		SUM(loan_amount) AS Total_Funded_Amount,
        SUM(total_payment) AS Total_Amount_Received
FROM loan
GROUP BY MONTH(issue_date), MONTHNAME( issue_date)
ORDER BY MONTH(issue_date);

#STATE
SELECT
		address_state AS STATE,
        COUNT(ID) AS Total_Loan_Applications,
        SUM(loan_amount) AS Total_Funded_Amount,
        SUM(total_payment) AS Total_Amount_Received
FROM loan
GROUP BY address_state
ORDER BY COUNT(ID) DESC;

#TERM
SELECT
		term as Term,
        COUNT(ID) AS Total_Loan_Applications,
        SUM(loan_amount) AS Total_Funded_Amount,
        SUM(total_payment) AS Total_Amount_Received
FROM loan
GROUP BY term
ORDER BY term;

#EMPLOYEE LENGTH
SELECT 
		emp_length as Employee_Length,
        COUNT(ID) AS Total_Loan_Applications,
        SUM(loan_amount) AS Total_Funded_Amount,
        SUM(total_payment) AS Total_Amount_Received
FROM loan
GROUP BY emp_length
ORDER BY emp_length;
        
#PURPOSE
SELECT 
		PURPOSE as PURPOSE,
        COUNT(ID) AS Total_Loan_Applications,
        SUM(loan_amount) AS Total_Funded_Amount,
        SUM(total_payment) AS Total_Amount_Received
FROM loan
GROUP BY purpose
ORDER BY purpose;
        
#HOME OWNERSHIP
SELECT 
		home_ownership AS Home_Ownership,
        COUNT(ID) AS Total_Loan_Applications,
        SUM(loan_amount) AS Total_Funded_Amount,
        SUM(total_payment) AS Total_Amount_Received
FROM loan
GROUP BY home_ownership
ORDER BY COUNT(id) DESC;

SELECT COUNT(int_rate) FROM loan;



