select 
 avg(EstimatedSalary) as "Avg. Estimated salary Of retained customers"
from bank_churn
WHERE
	Exited = 0