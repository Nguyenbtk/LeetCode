# Write your MySQL query statement below
SELECT
    name
FROM (
    SELECT
        managerId,
        COUNT(*) AS no_of_direct
    FROM employee
GROUP BY managerId
) AS mId
INNER JOIN employee emp
ON mId.managerId = emp.id
WHERE no_of_direct >=5