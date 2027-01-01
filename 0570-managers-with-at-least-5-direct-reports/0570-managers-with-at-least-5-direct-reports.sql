SELECT
    name
FROM (
    SELECT
        managerId
    FROM employee e
    GROUP BY managerId
    HAVING COUNT(*) >=5
) AS e1
INNER JOIN employee e2
ON e1.managerId = e2.id