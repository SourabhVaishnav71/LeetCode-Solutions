# Write your MySQL query statement below
SELECT Project.project_id,ROUND(sum(Employee.experience_years)/COUNT(Project.employee_id),2) AS average_years FROM Project JOIN Employee USING(employee_id)
GROUP BY Project.project_id