# Write your MySQL query statement below
WITH start_time AS( SELECT machine_id,process_id , timestamp as start_timestamp FROM Activity
WHERE activity_type="start"
Group by machine_id,process_id),
end_time as (SELECT machine_id,process_id , timestamp as end_timestamp FROM Activity
WHERE activity_type="end"
Group by machine_id,process_id)

select Activity.machine_id,round(sum(end_timestamp-start_timestamp)/count(Activity.process_id),3) as  processing_time  FROM Activity JOIN  end_time  USING(machine_id) join start_time using(machine_id)
Group by Activity.machine_id