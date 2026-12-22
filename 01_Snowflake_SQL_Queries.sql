/*====================
    create database
  ====================*/
  
CREATE DATABASE BANK_ANALYTICS_DB;

/*===================
    create schema
  ===================*/

CREATE SCHEMA BANK_ANALYTICS_DB.BANK_SCHEMA;

USE DATABASE BANK_ANALYTICS_DB;

USE SCHEMA BANK_SCHEMA;

/*=====================================
    create fact and dimension tables
  =====================================*/
CREATE TABLE DIM_DATE
(
    DATE_KEY NUMBER PRIMARY KEY,
    FULL_DATE DATE,
    DAY NUMBER,
    MONTH NUMBER,
    MONTH_NAME VARCHAR(20),
    QUARTER NUMBER,
    YEAR NUMBER
);

CREATE TABLE DIM_CUSTOMER
(
    CUSTOMER_KEY NUMBER PRIMARY KEY,
    CUSTOMER_ID VARCHAR(20),
    CUSTOMER_NAME VARCHAR(100),
    CUSTOMER_TYPE VARCHAR(30),
    GENDER VARCHAR(10),
    AGE NUMBER,
    CITY VARCHAR(50),
    CUSTOMER_SEGMENT VARCHAR(30)
);

CREATE TABLE DIM_BRANCH
(
    BRANCH_KEY NUMBER PRIMARY KEY,
    BRANCH_ID VARCHAR(20),
    BRANCH_NAME VARCHAR(100),
    CITY VARCHAR(50),
    STATE VARCHAR(50),
    REGION VARCHAR(30)
);

CREATE TABLE DIM_ACCOUNT
(
    ACCOUNT_KEY NUMBER PRIMARY KEY,
    ACCOUNT_ID VARCHAR(20),
    ACCOUNT_TYPE VARCHAR(30),
    ACCOUNT_STATUS VARCHAR(20),
    OPENING_DATE DATE
);

CREATE TABLE DIM_PRODUCT
(
    PRODUCT_KEY NUMBER PRIMARY KEY,
    PRODUCT_ID VARCHAR(20),
    PRODUCT_NAME VARCHAR(100),
    PRODUCT_CATEGORY VARCHAR(50),
    INTEREST_RATE NUMBER(5,2)
);

CREATE TABLE FACT_BANK_FINANCIALS
(
    FINANCIAL_KEY NUMBER PRIMARY KEY,

    DATE_KEY NUMBER,
    CUSTOMER_KEY NUMBER,
    BRANCH_KEY NUMBER,
    ACCOUNT_KEY NUMBER,
    PRODUCT_KEY NUMBER,

    INTEREST_INCOME NUMBER(12,2),
    FEE_INCOME NUMBER(12,2),

    INTEREST_EXPENSE NUMBER(12,2),
    OPERATING_EXPENSE NUMBER(12,2),

    TOTAL_REVENUE NUMBER(12,2),
    TOTAL_EXPENSE NUMBER(12,2),
    NET_PROFIT NUMBER(12,2),

    FOREIGN KEY (DATE_KEY) REFERENCES DIM_DATE(DATE_KEY),
    FOREIGN KEY (CUSTOMER_KEY) REFERENCES DIM_CUSTOMER(CUSTOMER_KEY),
    FOREIGN KEY (BRANCH_KEY) REFERENCES DIM_BRANCH(BRANCH_KEY),
    FOREIGN KEY (ACCOUNT_KEY) REFERENCES DIM_ACCOUNT(ACCOUNT_KEY),
    FOREIGN KEY (PRODUCT_KEY) REFERENCES DIM_PRODUCT(PRODUCT_KEY)
);

/*===============================
   insert data dimension tables
  ===============================*/
  
INSERT INTO DIM_DATE VALUES
(20260101, '2026-01-01', 1, 1, 'January', 1, 2026),
(20260201, '2026-02-01', 1, 2, 'February', 1, 2026),
(20260301, '2026-03-01', 1, 3, 'March', 1, 2026),
(20260401, '2026-04-01', 1, 4, 'April', 2, 2026),
(20260501, '2026-05-01', 1, 5, 'May', 2, 2026),
(20260601, '2026-06-01', 1, 6, 'June', 2, 2026);

INSERT INTO DIM_CUSTOMER VALUES
(1, 'C101', 'Arun', 'Individual', 'Male', 28, 'Chennai', 'Premium'),
(2, 'C102', 'Priya', 'Individual', 'Female', 32, 'Coimbatore', 'Regular'),
(3, 'C103', 'Karthik', 'Individual', 'Male', 40, 'Madurai', 'Premium'),
(4, 'C104', 'Divya', 'Individual', 'Female', 26, 'Chennai', 'Regular'),
(5, 'C105', 'Ramesh Traders', 'Business', NULL, NULL, 'Coimbatore', 'Business'),
(6, 'C106', 'Meena', 'Individual', 'Female', 45, 'Madurai', 'Premium'),
(7, 'C107', 'Vijay Stores', 'Business', NULL, NULL, 'Chennai', 'Business');

INSERT INTO DIM_BRANCH VALUES
(1, 'B101', 'Chennai Main Branch', 'Chennai', 'Tamil Nadu', 'South'),
(2, 'B102', 'Coimbatore Branch', 'Coimbatore', 'Tamil Nadu', 'West'),
(3, 'B103', 'Madurai Branch', 'Madurai', 'Tamil Nadu', 'South'),
(4, 'B104', 'Trichy Branch', 'Trichy', 'Tamil Nadu', 'Central');

INSERT INTO DIM_ACCOUNT VALUES
(1, 'A101', 'Savings', 'Active', '2023-01-15'),
(2, 'A102', 'Current', 'Active', '2022-05-20'),
(3, 'A103', 'Savings', 'Active', '2024-03-10'),
(4, 'A104', 'Current', 'Inactive', '2021-08-12'),
(5, 'A105', 'Savings', 'Active', '2025-01-05'),
(6, 'A106', 'Savings', 'Active', '2023-11-18'),
(7, 'A107', 'Current', 'Active', '2024-07-22');

INSERT INTO DIM_PRODUCT VALUES
(1, 'P101', 'Personal Loan', 'Loan', 12.50),
(2, 'P102', 'Home Loan', 'Loan', 8.50),
(3, 'P103', 'Savings Account', 'Deposit', 3.50),
(4, 'P104', 'Fixed Deposit', 'Deposit', 7.00),
(5, 'P105', 'Current Account', 'Deposit', 0.00),
(6, 'P106', 'Business Loan', 'Loan', 11.00);

/*=========================
   insert data fact table
  ========================*/

INSERT INTO FACT_BANK_FINANCIALS VALUES

(1, 20260101, 1, 1, 1, 1, 15000, 2000, 4000, 3000, 17000, 7000, 10000),

(2, 20260101, 2, 2, 3, 3, 5000, 1000, 2000, 1500, 6000, 3500, 2500),

(3, 20260201, 3, 3, 2, 2, 25000, 3000, 8000, 5000, 28000, 13000, 15000),

(4, 20260201, 4, 1, 5, 5, 2000, 1500, 500, 1000, 3500, 1500, 2000),

(5, 20260201, 5, 2, 2, 6, 30000, 5000, 10000, 6000, 35000, 16000, 19000),

(6, 20260301, 1, 1, 1, 1, 18000, 2500, 5000, 3500, 20500, 8500, 12000),

(7, 20260301, 2, 2, 3, 4, 7000, 1200, 2500, 1800, 8200, 4300, 3900),

(8, 20260301, 6, 3, 6, 2, 22000, 3000, 7000, 4500, 25000, 11500, 13500),

(9, 20260401, 3, 3, 2, 2, 28000, 3500, 9000, 5500, 31500, 14500, 17000),

(10, 20260401, 4, 1, 5, 3, 3000, 1000, 800, 1200, 4000, 2000, 2000),

(11, 20260401, 7, 1, 7, 6, 35000, 6000, 12000, 7000, 41000, 19000, 22000),

(12, 20260501, 5, 2, 2, 6, 32000, 4500, 11000, 6500, 36500, 17500, 19000),

(13, 20260501, 6, 3, 6, 4, 9000, 1800, 3000, 2000, 10800, 5000, 5800),

(14, 20260601, 1, 1, 1, 1, 20000, 3000, 6000, 4000, 23000, 10000, 13000),

(15, 20260601, 7, 1, 7, 6, 38000, 6500, 13000, 7500, 44500, 20500, 24000);

/*==================
   25 sql queries 
  =================*/

-- 1.	Display all customer details from the customer dimension table?

select * from dim_customer;

-- 2. Display customer name, city and customer segment only?

select customer_name,city,customer_segment from dim_customer;

-- 3.Find customers who belong to Chennai?

select * from dim_customer
where city='Chennai';

-- 4.Find all customers whose age is greater than 30?

select * from dim_customer
where age>30;

-- 5.Display all unique customer segments?

select distinct(customer_segment) from dim_customer;

-- 6.Display all financial records in descending order of net profit?

select * from fact_bank_financials
order by net_profit desc;

-- 7.Calculate the total revenue, total expenses and total net profit generated by the bank?

select sum(total_revenue) as total_revenue,
       sum(total_expense) as total_expense,
       sum(net_profit) as total_net_profit from fact_bank_financials;

-- 8.Calculate total revenue for each branch?

    select branch_key,sum(total_revenue) as total_revenue
    from fact_bank_financials
    group by branch_key;

-- 9.Find branches whose total net profit is greater than ₹20,000?

with cte as(
select b.branch_name,
       f.net_profit
from dim_branch b
inner join fact_bank_financials f
on b.branch_key=f.branch_key)
select branch_name,sum(net_profit) from cte
group by branch_name
having sum(net_profit)>20000;


-- 10.Display customers whose names start with the letter 'A'?

select customer_name 
from dim_customer
where customer_name like 'A%';

-- 11. Find customers whose age is between 25 and 40?

select customer_name,age from dim_customer
where age between 25 and 40;

-- 12.Display customers who belong to either Chennai or Madurai?

 select * from dim_customer
 where city in ('Chennai','Madurai');

-- 13.Display customer name along with their branch name?

select c.customer_name,
       b.branch_name
from dim_customer c
inner join dim_branch b
on c.city=b.city;

-- 14.Display all branches, including branches that have no financial records?

select b.branch_id,
       b.branch_name,
       f.interest_income,
       f.fee_income,
       f.interest_expense,
       f.operating_expense,
       f.total_revenue,
       f.total_expense,
       f.net_profit
from dim_branch b
left join fact_bank_financials f
on b.branch_key=f.branch_key;

-- 15. Find products whose total revenue is greater than the average product revenue?

with cte as (
select p.product_name,
       sum(f.total_revenue) as total_product_revenue
from dim_product p
join fact_bank_financials f
on p.product_key=f.product_key
group by p.product_name),

cte1 as (select avg(total_product_revenue) as avg_product_revenue from cte
        )

select * from cte
where total_product_revenue>(
select avg_product_revenue  from cte1);

-- 16.Create a CTE to calculate branch-wise total revenue and display branches with revenue above ₹30,000?

with cte as(
select b.branch_name,
       f.total_revenue
from dim_branch b
join fact_bank_financials f
on b.branch_key=f.branch_key)

select * from cte 
where total_revenue>30000;

-- 17. Categorise customers as Young (below 30), Middle-aged (30–40) and Senior (above 40)?

select customer_name, 
       age,
       case
          when age<30 then 'young'
          when age between 30 and 40 then 'middle_aged'
          when age>40 then 'senior'
        end as age_category
from dim_customer;

-- 18.Find customers whose total revenue is greater than the average revenue generated by all customers?

with  cte as
(select 
        c.customer_key as customerkey,
       c.customer_name,
       f.total_revenue
from dim_customer c
join fact_bank_financials f
on c.customer_key=f.customer_key)

select c1.customer_name,c1.total_revenue
       from cte c1
where c1.total_revenue>(
select avg(f1.total_revenue) from fact_bank_financials f1
where c1.customerkey=f1.customer_key
);

-- 19.Find customers who have at least one financial record in the fact table?

select c.customer_key,
       c.customer_name
from dim_customer c
where exists(
select 1 from fact_bank_financials f
where
c.customer_key=f.customer_key
);

-- 20. Find customers who do not have any financial records in the fact table?

select c.customer_key,
       c.customer_name
from dim_customer c
where not exists
(select 1 from fact_bank_financials f
where c.customer_key=f.customer_key);

-- 21.Rank branches based on total net profit from highest to lowest?

with cte as
(select b.branch_name,
        f.net_profit
from dim_branch b
inner join fact_bank_financials f
on b.branch_key=f.branch_key)

select branch_name,
       sum(net_profit) as total_net_profit,
       rank() over (order by sum(net_profit) desc) as r
from cte
group by branch_name;   

-- 22.Create a view showing branch name, total revenue, total expenses and net profit?

create view branch_finance_details as
select b.branch_name,
       sum(f.total_revenue) as total_revenue,
       sum(f.total_expense) as total_expenses,
       sum(f.net_profit) as net_profit
from dim_branch b
join fact_bank_financials f 
on b.branch_key=f.branch_key
group by b.branch_name;

select * from branch_finance_details;

-- 23.	Create a stored procedure that accepts a branch name as input and returns its total net profit?

create procedure gettotalprofit (branchname varchar)
returns int 
language sql
as 
$$
declare totalprofit int;
begin
 select sum(f.net_profit) into :totalprofit
 from fact_bank_financials f
 join dim_branch b 
 on f.branch_key=b.branch_key
 where b.branch_name=:branchname;
 
 return totalprofit;

end;
$$;

call gettotalprofit('Chennai Main Branch');

-- 24.Create a function to calculate the total revenue using interest income and fee income?

create function calculate_totalrevenue(interest_income int,fee_income int)
returns int
language sql
as
$$
     interest_income+fee_income
$$;

select calculate_totalrevenue(15000,2000);