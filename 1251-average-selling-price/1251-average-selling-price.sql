SELECT
    p.product_id,
    COALESCE(ROUND(SUM(price*units)/SUM(units),2),0) AS average_price
FROM prices p
LEFT JOIN unitssold u
ON p.product_id = u.product_id
AND u.purchase_date <= p.end_date AND u.purchase_date >= p.start_date
GROUP BY product_id
