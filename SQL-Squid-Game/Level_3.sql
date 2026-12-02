-- Level 3
/*
Analyze the average completion times for each shape in the honeycomb game during the 
hottest and coldest months, using data from the past 20 years only. Order the results by 
average completion time.
*/
SELECT 
    shape,
    EXTRACT(MONTH FROM date) AS month,
    AVG(average_completion_time) AS avg_time
FROM honeycomb_game
WHERE EXTRACT(MONTH FROM date) IN (
    SELECT month 
    FROM monthly_temperatures 
    WHERE avg_temperature = (SELECT MAX(avg_temperature) FROM monthly_temperatures)
       OR avg_temperature = (SELECT MIN(avg_temperature) FROM monthly_temperatures)
)
AND date >= CURRENT_DATE - INTERVAL '20 years'
GROUP BY shape, EXTRACT(MONTH FROM date)
ORDER BY avg_time;