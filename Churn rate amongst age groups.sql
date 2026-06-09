select CASE 
        WHEN AGE BETWEEN 18 AND 35 THEN 'Young Adult'
        WHEN AGE BETWEEN 36 AND 55 THEN 'Adult'
		WHEN AGE > 55 THEN 'Senior Citizens'
        else ''
       
    END AS Age_Grade,
    count(*) as Total_Customers,
    SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) AS Total_Churned,
    ROUND(
        (SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) / COUNT(*)) * 100, 
        2/ count(*)
    ) AS "Churn Rate Percentage"
    from bank_churn
    GROUP BY Age_Grade
    