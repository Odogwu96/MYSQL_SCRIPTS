select 
Geography as "Country", count(CustomerID) as "Total churned Customers"
from bank_churn
WHERE
	Exited = 1 
group by Geography