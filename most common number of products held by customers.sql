SELECT count(*) as 'Total Customers', NumOfProducts as 'Products Held'
from bank_churn
 GROUP BY NumOfProducts
 ORDER BY 'Products Held' desc;