select CASE IsActiveMember
        WHEN 1 THEN 'Active'
        else 'Inactive'
       
    END AS bank_Status,
    count(*) as 'Total Customers',
    SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) AS 'Total Churned',
    ROUND(
        (SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) / COUNT(*)) * 100, 
        2
    ) AS 'Churn Rate Percentage'
    from bank_churn
    GROUP BY IsActiveMember