-- Write your PostgreSQL query statement below
SELECT
    P.product_name,
    SUM(O.unit) AS unit
FROM orders O
LEFT JOIN products P ON P.product_id = O.product_id
WHERE (O.order_date BETWEEN '2020-02-01' AND '2020-02-29')
GROUP BY P.product_name
HAVING SUM(O.unit) > 99
;