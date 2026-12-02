-- Level 5
/*
For the Marbles game, the Front Man needs you to discover who Player 456's closest companion 
is. First, find the player who has interacted with Player 456 the most frequently in daily 
activities. Then, confirm this player is still alive and return a row with both players' 
first names, and the number of interactions they've had.
*/
WITH two_players AS (
  SELECT
      CASE 
          WHEN player1_id = 456 THEN player2_id
          ELSE player1_id
      END AS companion_id,
      COUNT(*) AS interaction_count
  FROM daily_interactions
  WHERE player1_id = 456 OR player2_id = 456
  GROUP BY companion_id
)
SELECT
    p1.first_name AS player1_name,
    p2.first_name AS player2_name,
    tp.interaction_count
FROM two_players tp
JOIN player p1 ON p1.id = 456
JOIN player p2 ON p2.id = tp.companion_id
WHERE p2.status = 'alive'
ORDER BY tp.interaction_count DESC
LIMIT 1;