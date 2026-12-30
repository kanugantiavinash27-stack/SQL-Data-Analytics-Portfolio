/*anlysis 1 (total custyomers)*/

select count(*) as total_customers
from customers;

/*analysis 2 (Total Churned Customers)*/
select count(*) as churned_customers
from customers
where churn = 'yes';

/*analysis 3 (Customers Who Stayed)*/
select count(*) as retained_customers
from customers
where churn = 'no';

/*analysis 4 (customer churn percentage)*/
SELECT
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS churn_percentage
FROM customers;