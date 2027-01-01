# Write your MySQL query statement below
WITH PREVIOUS_TEMP AS (SELECT id,recordDate, DATEDIFF(recordDate,LAG(recordDate) over(ORDER BY recordDate ASC )
) AS DATE_DIFF ,temperature, LAG(temperature) over(ORDER BY recordDate ASC )  AS PRVIOUS_WH FROM 
Weather)
SELECT id FROM PREVIOUS_TEMP
WHERE temperature>PRVIOUS_WH AND DATE_DIFF=1


