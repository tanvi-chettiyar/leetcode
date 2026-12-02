-- Level 6
/*
The guards are investigating equipment durability across different game types, as some 
equipment has been breaking prematurely. Determine the game type with the highest number 
of equipment failures and identify the supplier responsible for the most failures within 
that game type. Finally, calculate the average lifespan until first failure, in whole years 
(using 365.2425 days per year), of all failed equipment supplied by this supplier for the 
most faulty game type.
*/
WITH worstfailgame AS (
  SELECT
	  t2.game_type
  FROM failure_incidents t1
  JOIN equipment t2
  ON t1.failed_equipment_id = t2.id
  GROUP BY t2.game_type
  ORDER BY COUNT(*) DESC
  LIMIT 1
),
worstsupplier AS (
  SELECT t2.supplier_id
  FROM failure_incidents t1
  JOIN equipment t2
  ON t1.failed_equipment_id = t2.id
  WHERE game_type = (SELECT game_type FROM worstfailgame)
  GROUP BY t2.supplier_id
  ORDER BY COUNT(*) DESC
  LIMIT 1
),
earliestfailure AS (
	SELECT
  		t1.id,
  		MIN(t2.failure_date) AS minfaildate
 	FROM equipment t1
  JOIN failure_incidents t2
  ON t1.id = t2.failed_equipment_id
  GROUP BY t1.id
  )
SELECT
	FLOOR(AVG((t2.minfaildate - t1.installation_date))/365.2425) AS avglifespanyrs
FROM equipment t1
JOIN earliestfailure t2
ON t1.id = t2.id
WHERE supplier_id IN (SELECT supplier_id FROM worstsupplier);