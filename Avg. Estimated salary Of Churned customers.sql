select 
 avg(EstimatedSalary) as "Avg. Estimated salary Of Churned customers"
from bank_churn
WHERE
	Exited = 1 
#group by Geography


# select * from bank_churn