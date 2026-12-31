# Write your MySQL query statement below
SELECT Visits.customer_id,SUM( CASE WHEN Transaction_id IS NULL THEN 1 ELSE 0 END) AS count_no_trans FROM Visits
LEFT JOIN Transactions USING(visit_id)
GROUP BY customer_id
HAVING SUM(CASE WHEN Transaction_id IS NULL THEN 1 ELSE 0 END)>=1


