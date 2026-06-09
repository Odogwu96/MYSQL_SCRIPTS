SELECT 
    u.id AS owner_id,
    CONCAT(u.first_name, ' ', u.last_name) AS full_name,
    COUNT(CASE
        WHEN p.is_regular_savings = 1 THEN 1
    END) AS savings_count,
    COUNT(CASE
        WHEN p.is_a_fund = 1 THEN 1
    END) AS investment_count,
    SUM(s.confirmed_amount) AS total_deposits
FROM
    users_customuser u
        JOIN
    plans_plan p ON u.id = p.owner_id
        JOIN
    savings_savingsaccount s ON p.owner_id = s.owner_id
GROUP BY u.id
HAVING COUNT(CASE
    WHEN p.is_regular_savings = 1 THEN 1
END) > 0
    AND COUNT(CASE
    WHEN p.is_a_fund = 1 THEN 1
END) > 0;

