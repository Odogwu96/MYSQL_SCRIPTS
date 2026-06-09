select CASE 
        WHEN Tenure BETWEEN 0 AND 2 THEN 'New Customers'
        WHEN Tenure BETWEEN 3 AND 6 THEN 'Mid-Term Customers'
		WHEN Tenure > 6 THEN 'Long-Term Customers'
        else ''
       
    END AS Tenure_Grade,
    count(*) as Total_Customers,
    SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) AS Total_Churned,
    ROUND(
        (SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) / COUNT(*)) * 100, 
        2/ count(*)
    ) AS "Churn Rate Percentage"
    from bank_churn
    GROUP BY Tenure_Grade
   