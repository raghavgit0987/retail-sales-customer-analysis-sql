create database cust_behaviour
use cust_behaviour
select * from customer
select * from prod_cat_info
select * from transactions

alter table customer
alter column customer_id int not null

alter table customer
add constraint pk_customer primary key (customer_id)

update customer
set DOB = convert(date, DOB, 105)

alter table customer
alter column DOB date not null

alter table customer
alter column Gender varchar(2) not null

ALTER TABLE customer
ALTER COLUMN city_code INT not null

alter table prod_cat_info
alter column prod_cat_code int not null

alter table prod_cat_info
alter column prod_sub_cat_code int not null

ALTER TABLE customer ALTER COLUMN Gender VARCHAR(2) NULL;
UPDATE customer SET Gender = NULL WHERE Gender = '';

ALTER TABLE customer
ALTER COLUMN city_code INT NULL;

UPDATE customer
SET city_code = NULL
WHERE city_code = 0;

alter table transactions
alter column transaction_id bigint not null

alter table transactions
alter column cust_id int not null

alter table transactions
alter column tran_date date

update transactions
set tran_date = CONVERT(date, tran_date, 105)

alter table transactions
alter column prod_subcat_code int not null

alter table transactions
alter column prod_cat_code int not null

alter table transactions
alter column Qty int not null

ALTER TABLE transactions
ALTER COLUMN Rate FLOAT;

ALTER TABLE transactions
ALTER COLUMN Tax FLOAT;

ALTER TABLE transactions
ALTER COLUMN total_amt FLOAT;

alter table transactions
add constraint fk_cust_id foreign key (cust_id) references customer(customer_id)

ALTER TABLE prod_cat_info
ADD CONSTRAINT PK_Prod_Cat_Info 
PRIMARY KEY (prod_cat_code, prod_sub_cat_code);

ALTER TABLE transactions
ADD CONSTRAINT FK_Transactions_ProdCat
FOREIGN KEY (prod_cat_code, prod_subcat_code) 
REFERENCES prod_cat_info (prod_cat_code, prod_sub_cat_code);

--1. --Total number of Rows in each of the 3 Tables:->

select 'customer' as table_name, count(*) as total_rows from customer
union all
select 'prod_cat_info' as table_name, count(*) as total_rows from prod_cat_info
union all
select 'transactions' as table_name, count(*) as total_rows from transactions

--2. --Total number of transactions that have a return:->

select count(*) as total_returned_transactions from transactions
where qty <0

--3.


update transactions
set tran_date = CONVERT(date, tran_date, 105)

alter table transactions
alter column tran_date date

update customer
set DOB = convert(date, DOB, 105)

alter table customer
alter column DOB date not null


--4.--

    select DATEDIFF(day, min(tran_date), max(tran_date)) as day_s, 
    DATEDIFF(MONTH, min(tran_date), max(tran_date)) as months,
    DATEDIFF(year, min(tran_date), max(tran_date)) as years
    from transactions

--5.-- 

select prod_cat from prod_cat_info
where prod_subcat = 'DIY'


-----DATA ANALYSIS-----

--1. Which channel is used most frequqntly for transactions?

select  top 1 store_type, count(store_type) as count from transactions
group by store_type
order by count desc

--2. what is the count of male and female customers in the database?
select gender, count(gender) as count from customer
group by gender
order by count desc

--3. which city has the max number of customers and why?
select top 1 city_code, count(city_code) as count from customer
group by city_code
order by count desc
    
--4. how many cub-categories are there under the books category?
 select count(prod_subcat) as count_books from prod_cat_info
 where prod_cat='books'

--5. what is maximum quantity of products ever ordered?

select top 1 with ties transaction_id, qty from transactions
order by qty desc

--6. what is net total revenue generated in the categories books and electronics?
select prod_cat, sum(total_amt) as amount from transactions
inner join prod_cat_info
on prod_cat_info.prod_cat_code=transactions.prod_cat_code
and prod_cat_info.prod_sub_cat_code=transactions.prod_subcat_code
where prod_cat in ('books', 'electronics')
group by prod_cat

--7. how many customers have more than 10 transactions excluding returns?

select count(*) as total_customers from (select cust_id, count(cust_id) as count_transactions from transactions
where qty>0
group by cust_id
having count(cust_id)>10) as sub

--8. what is the combined revenue earned from "Electronics" and "Clothing" categories from "Flagship Stores"?

select sum(total_amt) as combined_revenue from transactions t
inner join prod_cat_info as p
on t.prod_cat_code=p.prod_cat_code
and t.prod_subcat_code=p.prod_sub_cat_code
where prod_cat in ('Electronics', 'clothing') and store_type='flagship store'

--9. what is the total revenue generated from male customers in electronics category? output should include total revenue by sub_cat?

select Gender, Prod_cat, Prod_subcat, sum(total_amt) as total_revenue from transactions t
inner join prod_cat_info as p
on t.prod_cat_code=p.prod_cat_code
and t.prod_subcat_code=p.prod_sub_cat_code
inner join customer c
on c.customer_Id=t.cust_id
where gender='M' and prod_cat='electronics'
group by Gender, Prod_cat, Prod_subcat
order by total_revenue desc

--10. what is the percentage of sales and returns by product sub category? only show top 5 sub categories.

select prod_subcat, sum(total_amt) as sales from transactions t
inner join prod_cat_info p
on t.prod_subcat_code=p.prod_sub_cat_code
and t.prod_cat_code=p.prod_cat_code


select top 5 * from

(select prod_subcat, (sum(total_amt)/(select sum(total_amt) from transactions
where qty>0))*100 as sales from transactions t
inner join prod_cat_info p
on t.prod_subcat_code=p.prod_sub_cat_code
and t.prod_cat_code=p.prod_cat_code
where qty>0
group by prod_subcat) as s

inner join 

(select prod_subcat, (sum(total_amt)/(select sum(total_amt) from transactions
where qty<0))*100 as returns from transactions t
inner join prod_cat_info p
on t.prod_subcat_code=p.prod_sub_cat_code
and t.prod_cat_code=p.prod_cat_code
where qty<0
group by prod_subcat) as r

on s.prod_subcat=r.prod_subcat
order by sales desc

--11.

SELECT 
    SUM(t.total_amt) AS Net_Total_Revenue
FROM transactions t
INNER JOIN customer c
    ON t.cust_id = c.customer_Id
WHERE DATEDIFF(YEAR, c.DOB, (SELECT MAX(tran_date) FROM transactions)) BETWEEN 25 AND 35
  AND t.tran_date >= DATEADD(DAY, -30, (SELECT MAX(tran_date) FROM transactions));


--12.

SELECT TOP 1 
    p.prod_cat,
    ABS(SUM(t.total_amt)) AS Total_Return_Value
FROM transactions t
INNER JOIN prod_cat_info p
    ON t.prod_cat_code = p.prod_cat_code
    AND t.prod_subcat_code = p.prod_sub_cat_code
WHERE t.total_amt < 0
  AND t.tran_date >= DATEADD(MONTH, -3, (SELECT MAX(tran_date) FROM transactions))
GROUP BY p.prod_cat
ORDER BY Total_Return_Value DESC;


--13.

SELECT TOP 1 
    Store_type,
    SUM(total_amt) AS Total_Sales_Amount,
    SUM(Qty) AS Total_Quantity_Sold
FROM transactions
WHERE total_amt > 0
GROUP BY Store_type
ORDER BY Total_Sales_Amount DESC, Total_Quantity_Sold DESC;


--14.

SELECT 
    p.prod_cat,
    AVG(t.total_amt) AS Category_Avg_Revenue
FROM transactions t
INNER JOIN prod_cat_info p
    ON t.prod_cat_code = p.prod_cat_code
    AND t.prod_subcat_code = p.prod_sub_cat_code
GROUP BY p.prod_cat
HAVING AVG(t.total_amt) > (SELECT AVG(total_amt) FROM transactions);


15.

SELECT 
    p.prod_cat,
    p.prod_subcat,
    SUM(t.total_amt) AS Total_Revenue,
    AVG(t.total_amt) AS Average_Revenue
FROM transactions t
INNER JOIN prod_cat_info p
    ON t.prod_cat_code = p.prod_cat_code
    AND t.prod_subcat_code = p.prod_sub_cat_code
WHERE p.prod_cat IN (
    SELECT TOP 5 p2.prod_cat
    FROM transactions t2
    INNER JOIN prod_cat_info p2
        ON t2.prod_cat_code = p2.prod_cat_code
        AND t2.prod_subcat_code = p2.prod_sub_cat_code
    GROUP BY p2.prod_cat
    ORDER BY SUM(t2.Qty) DESC
)
GROUP BY p.prod_cat, p.prod_subcat
ORDER BY p.prod_cat, Total_Revenue DESC;

