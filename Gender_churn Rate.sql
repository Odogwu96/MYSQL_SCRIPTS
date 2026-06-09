select Gender,
    count(*) as Total_Customers,
    SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) AS Total_Churned,
    ROUND(
        (SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) / COUNT(*)) * 100, 
        2/ count(*)
    ) AS "Churn Rate Percentage"
    from bank_churn
    GROUP BY Gender
   
   
   select * from bank_churn