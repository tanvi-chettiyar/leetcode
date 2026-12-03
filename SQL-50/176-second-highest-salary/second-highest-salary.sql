-- Write your PostgreSQL query statement below
WITH ranked AS (
    SELECT
        DENSE_RANK() OVER (ORDER BY salary DESC) AS rank,
        salary
    FROM employee
)
SELECT 
    MAX(CASE 
            WHEN rank = 2 THEN salary
        END) AS SecondHighestSalary
FROM ranked;