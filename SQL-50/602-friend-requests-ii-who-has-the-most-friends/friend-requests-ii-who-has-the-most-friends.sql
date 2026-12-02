-- Write your PostgreSQL query statement below
WITH all_requests AS (
    SELECT requester_id as id
    FROM RequestAccepted
    UNION ALL
    SELECT accepter_id as id
    FROM RequestAccepted
)
SELECT
    id,
    count(*) AS num
FROM all_requests
GROUP BY id
ORDER BY num DESC
LIMIT 1;