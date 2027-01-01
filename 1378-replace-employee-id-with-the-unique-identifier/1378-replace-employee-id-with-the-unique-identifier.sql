# Write your MySQL query statement below
SELECT
    EU.unique_id,
    Em.name
FROM
    Employees Em
    LEFT JOIN EmployeeUNI EU
    ON Em.id = EU.id