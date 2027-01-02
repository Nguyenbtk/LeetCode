SELECT
    contest_id,
    ROUND(COUNT(user_id) * 100 / total_user,2) AS percentage
FROM register s
CROSS JOIN (
    SELECT
        COUNT(user_id) AS total_user
    FROM users
) s
GROUP BY contest_id
ORDER BY percentage DESC, contest_id