USE octoplus


select 
Geography as "Country", count(CustomerID) as "Total Customer Number"
from bank_churn
group by Geography