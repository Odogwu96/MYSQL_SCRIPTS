select 
CustomerId 'Customer Number', Surname 'Name', Geography 'Country', 
Balance
from bank_churn
ORDER BY Balance DESC
limit 10 ;