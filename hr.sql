use hr;

select * from locations;

select * from employees;

select location_id , city ,country_id
from locations;

select employee_id, phone_number, last_name
from employees;

select * 
from employees
where salary >5000;

select * 
from locations
where city like 'S % ';

SELECT 
    employee_id,
    first_name,
    last_name,
    department_id,
    salary,
    RANK() OVER (
        PARTITION BY department_id
        ORDER BY salary DESC
    ) AS salary_rank
FROM employees;

SELECT
    employee_id,
    first_name,
    salary,
    department_id,
    DENSE_RANK() OVER (
        PARTITION BY department_id
        ORDER BY salary DESC
    ) AS salary_rank
FROM employees;

SELECT
    employee_id,
    first_name,
    salary,
    department_id,
    DENSE_RANK() OVER (
        PARTITION BY department_id
        ORDER BY salary DESC
    ) AS salary_rank
FROM employees;

SELECT *
FROM employees
ORDER BY salary DESC;


SELECT
    department_name,
    UPPER(department_name) AS uppercase_department
FROM departments;

SELECT
    job_title,
    ROUND(min_salary, -2) AS rounded_min_salary
FROM jobs;

SELECT
    job_title,
    CEIL(min_salary) AS ceiling_salary
FROM jobs;

SELECT
    employee_id,
    start_date,
    end_date,
    DATEDIFF(end_date, start_date) AS days_in_job
FROM job_history;

SELECT
    employee_id,
    start_date,
    end_date,
    CASE
        WHEN end_date IS NULL THEN 'Current Job'
        ELSE 'Previous Job'
    END AS job_status
FROM job_history;

SELECT
    department_id,
    COUNT(*) AS total_employees
FROM employees
GROUP BY department_id;

SELECT
    department_id,
    SUM(salary) AS total_salary
FROM employees
GROUP BY department_id;

SELECT
    employee_id,
    first_name,
    salary,
    AVG(salary) OVER () AS overall_average_salary
FROM employees;

SELECT
    department_id,
    department_name,
    LAG(department_name) OVER (
        ORDER BY department_id
    ) AS previous_department
FROM departments;

SELECT
    department_id,
    department_name,
    lead(department_name) OVER (
        ORDER BY department_id
    ) AS previous_department
FROM departments;

SELECT
    l.location_id,
    l.city,
    c.country_name
FROM locations l
INNER JOIN countries c
    ON l.country_id = c.country_id;
    
    SELECT
    c.country_name,
    r.region_name
FROM countries c
INNER JOIN regions r
    ON c.region_id = r.region_id;
    
    SELECT
    l.city,
    c.country_name
FROM locations l
RIGHT JOIN countries c
    ON l.country_id = c.country_id;
    
    SELECT
    j.job_title,
    h.start_date
FROM jobs j
RIGHT JOIN job_history h
    ON j.job_id = h.job_id;
    
    
    SELECT
    l.city,
    c.country_name
FROM locations l
LEFT JOIN countries c
    ON l.country_id = c.country_id;
    
    SELECT
    d.department_name,
    l.state_province
FROM departments d
LEFT JOIN locations l
    ON d.location_id = l.location_id;
    
    SELECT
    l.city,
    c.country_name
FROM locations l
LEFT JOIN countries c
    ON l.country_id = c.country_id

UNION

SELECT
    l.city,
    c.country_name
FROM locations l
RIGHT JOIN countries c
    ON l.country_id = c.country_id;
    
    SELECT
    first_name,
    salary
FROM employees
WHERE salary > (
    SELECT AVG(salary)
    FROM employees
);

SELECT
    job_title,
    max_salary
FROM jobs
WHERE max_salary > (
    SELECT AVG(max_salary)
    FROM jobs
);

SELECT
    Job_ID,
    Job_Title,
    Max_Salary
FROM jobs
WHERE Max_Salary > (
    SELECT AVG(Max_Salary)
    FROM jobs
)
ORDER BY Max_Salary DESC;

   CREATE VIEW high_salary_jobs AS
SELECT
    job_id,
    job_title,
    min_salary,
    max_salary
FROM jobs
WHERE max_salary > 10000;


    