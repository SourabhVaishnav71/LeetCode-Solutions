WITH start_time AS (
    SELECT machine_id, process_id,
           timestamp AS start_timestamp
    FROM Activity
    WHERE activity_type = 'start'
),
end_time AS (
    SELECT machine_id, process_id,
           timestamp AS end_timestamp
    FROM Activity
    WHERE activity_type = 'end'
)

SELECT
    s.machine_id,
    ROUND(AVG(e.end_timestamp - s.start_timestamp), 3) AS processing_time
FROM start_time s
JOIN end_time e
    ON s.machine_id = e.machine_id
    AND s.process_id = e.process_id
GROUP BY s.machine_id;