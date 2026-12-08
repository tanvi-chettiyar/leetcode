-- Write your PostgreSQL query statement below
WITH ranked AS (
    SELECT *,
    DENSE_RANK() OVER(PARTITION BY departmentId ORDER BY SALARY DESC) AS rnk
    FROM employee
)
SELECT
    d.name AS Department,
    r.name AS Employee,
    r.salary AS Salary
FROM ranked r
INNER JOIN department d ON d.id = r.departmentID
WHERE r.rnk < 4;