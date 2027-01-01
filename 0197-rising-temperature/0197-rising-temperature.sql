SELECT
    id
FROM (
    SELECT
        id,
        DATEDIFF(recordDate,LAG(recordDate,1,recordDate) OVER(ORDER BY date_rank)) AS date_diff,
        temperature - LAG(temperature,1,temperature) OVER(ORDER BY recordDate) AS tem_diff
    FROM (
        SELECT
            *,
            ROW_NUMBER() OVER(ORDER BY recordDate) AS date_rank
        FROM weather
        ORDER BY recordDate
    ) AS mlg
) AS mkg
WHERE
    date_diff = 1
    AND
    tem_diff >0

