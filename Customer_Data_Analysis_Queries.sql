show databases ;
use project_customer_segmentation;
select*from customer limit 10;
select count(*)as total_records from customer;
select gender, count(*) as total from customer group by gender;
select age, count(*) as total_customers from customer group by  age order by total_customers desc limit 10;
select category, count(*) as total_orders, sum(quantity) as total_quantity from customer group by category order by total_quantity desc ;
select payment_method, count(*) as total_transactions from customer group by payment_method order by 2 desc ;
select shopping_mall, count(*) as total_transaction, sum(quantity*price) as total_sales from customer group by
 shopping_mall order by total_sales desc ;
 select shopping_mall, sum(quantity*price) as total_sales from customer group by shopping_mall order by total_sales desc limit 1;
 select shopping_mall, sum(quantity*price) as total_sales from customer group by shopping_mall order by total_sales asc limit 1;
 select month(invoice_date) as month, sum(quantity * price) as total_sales  from customer group by month(invoice_date) order by month ;
 select invoice_date from customer limit 10 ;
 select invoice_date, case when invoice_date  like '%/%' then str_to_date(invoice_date,'%d/%m%/y') else str_to_date(invoice_date,'%d/%m/%y') end as converted_date from customer limit 10 ;
 describe customer;
 select distinct invoice_date from customer limit 10 ; 
 select invoice_date, str_to_date(invoice_date,'%d/%m/%y') as converted_date from customer limit 10;
 select invoice_date, length(invoice_date) as date_length, hex(invoice_date) as date_hex from  customer limit 10 ;
 select str_to_date('10-07-2022','%d-%m-%y') as test_date;
 select str_to_date('10-07-2022','%d-%m-%y') as date1, str_to_date('18-06-2021','%d-%m-%y') as date2;
 select version();
 select @@sql_mode,@@lc_time_names, str_to_date('10-07-2022','%d/%m/%y') as converted_date , year(str_to_date('10-07-2022','%d/%m/%y')) as coverted_year;
 select cast('2022'as unsigned) as test_year,str_to_date('2022-07-10','%d-%m-%y') as test_date;
 select cast('2022-07-10' as date)as test_date;
 select invoice_date, cast( concat(substring(invoice_date,7,4),'_',substring(invoice_date,4,2),'_',substring(invoice_date,1,2))as date) as converted_date from customer limit 10;
 select month(cast(concat(substring(invoice_date,7,4),'_',substring(invoice_date,4,2),'_',substring(invoice_date,1,2))as date)
 )as month_number,sum(quantity*price)as total_sales from customer group by month_number order by month_number;
 select gender, sum(quantity*price) as total_revenue from customer group by gender order by total_revenue desc;
 select case when age between 18 and 25 then '18-25' when age between 26 and 35 then '26-35'  when age between 36 and 45 then '36-45' when age between 46 and 55 then '46-55'
 else '56+' end as age_group, sum(quantity*price) as total_revenue from customer group by age_group order by total_revenue desc;
  select case when age between 18 and 25 then '18-25' when age between 26 and 35 then '26-35'  when age between 36 and 45 then '36-45' when age between 46 and 55 then '46-55'
 else '56+' end as age_group, sum(quantity) as total_products from customer group by age_group order by total_products desc;
 select gender,sum(quantity)as total_products from customer group by gender order by total_products desc;
 select category, sum(quantity*price) as total_revenue from customer group by category order by total_revenue desc ;
 select payment_method,count(*) as total_transaction, sum(quantity)as total_products, sum(quantity*price) as total_revenue from customer group by
 payment_method order by total_revenue desc;
 select gender, payment_method, count(*) as total_transactions, sum(quantity*price) as total_revenue from customer group by gender,
 payment_method order by gender, total_transactions desc ;
 select shopping_mall, count(*) as total_transactions , sum(quantity) as total_products,sum(quantity*price) as total_revenue from  customer
 group by shopping_mall order by total_transactions desc;
 select case when age between 18 and 25 then '18-25' when age between 26 and 35 then '26-35' when age between 36 and 45 then '36-45'
 when age between 46 and 55 then '46-55' else'56+' end as age_group, payment_method, count(*) as total_transactions, sum(quantity*price) 
 as total_revenue from customer group by age_group,payment_method order by age_group, total_transactions desc ;
 
 select category, gender, count(*) as total_transactions, sum(quantity) as total_products, sum(quantity*price) as total_revenue from customer
 group by category,gender order by category,gender;
 select  category,payment_method, count(*) as total_transactions, sum(quantity) as total_products,sum(quantity*price) as total_revenue from customer
 group by category,payment_method order by category,total_revenue desc;
 select count(*) as total_records, count(distinct customer_id) as unqiue_customers,count(distinct shopping_mall) as
 total_malls from customer;
