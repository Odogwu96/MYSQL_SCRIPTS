SELECT Geography 'Counrtry', avg(balance) 'Avg.Balance' 
from bank_churn
GROUP BY Geography