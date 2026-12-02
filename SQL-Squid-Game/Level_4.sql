-- Level 4
/*
The Front Man needs to analyze and rank the teams before the Tug of War game begins. 
For each team that has exactly 10 players, calculate their average player age. Additionally, 
categorize the teams based on their average player age into three age groups:

'Fit': Average age < 40
'Grizzled': Average age between 40 and 50 (inclusive)
'Elderly': Average age > 50

Show the team_id, average age, age group, and rank the teams based on their average player 
age (highest average age = rank 1).
*/
SELECT 
	team_id,
	AVG(age),
	CASE
		WHEN AVG(age) < 40 THEN 'Fit'
		WHEN AVG(age) > 50 THEN 'Elderly'
		ELSE 'Grizzled'
	END,
	RANK() OVER (ORDER BY AVG(age) DESC)
FROM player
WHERE team_id IS NOT NULL
GROUP BY team_id;