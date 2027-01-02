SELECT
    s.user_id,
    COALESCE(confirmation_rate,0) AS confirmation_rate
FROM signups s
LEFT JOIN (
SELECT
    user_id,
    ROUND(SUM(CASE WHEN action = 'confirmed' THEN 1 ELSE 0 END)/COUNT(*),2) AS confirmation_rate
FROM confirmations
GROUP BY user_id
) AS c
ON s.user_id = c.user_id