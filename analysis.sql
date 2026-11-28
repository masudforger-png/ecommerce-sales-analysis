-- HR Employee Attrition Analysis
-- Dataset: hr_employee_attrition_dataset.csv
-- Table name assumed: employees

-- 1. Total employees
SELECT COUNT(*) AS total_employees
FROM employees;

-- 2. Employees who left
SELECT COUNT(*) AS employees_left
FROM employees
WHERE LOWER(attrition) = 'yes';

-- 3. Overall attrition rate (%)
SELECT
  ROUND(
    100.0 * SUM(CASE WHEN LOWER(attrition) = 'yes' THEN 1 ELSE 0 END)
    / NULLIF(COUNT(*), 0), 2
  ) AS attrition_rate_pct
FROM employees;

-- 4. Department-wise attrition
SELECT
  department,
  COUNT(*) AS total_employees,
  SUM(CASE WHEN LOWER(attrition) = 'yes' THEN 1 ELSE 0 END) AS employees_left,
  ROUND(
    100.0 * SUM(CASE WHEN LOWER(attrition) = 'yes' THEN 1 ELSE 0 END)
    / NULLIF(COUNT(*), 0), 2
  ) AS attrition_rate_pct
FROM employees
GROUP BY department
ORDER BY attrition_rate_pct DESC;

-- 5. Average monthly income by department
SELECT
  department,
  ROUND(AVG(monthly_income_usd), 2) AS avg_monthly_income_usd
FROM employees
GROUP BY department
ORDER BY avg_monthly_income_usd DESC;

-- 6. Attrition by overtime
SELECT
  overtime,
  COUNT(*) AS total_employees,
  SUM(CASE WHEN LOWER(attrition) = 'yes' THEN 1 ELSE 0 END) AS employees_left,
  ROUND(
    100.0 * SUM(CASE WHEN LOWER(attrition) = 'yes' THEN 1 ELSE 0 END)
    / NULLIF(COUNT(*), 0), 2
  ) AS attrition_rate_pct
FROM employees
GROUP BY overtime;

-- 7. Average job satisfaction by department
SELECT
  department,
  ROUND(AVG(job_satisfaction), 2) AS avg_job_satisfaction
FROM employees
GROUP BY department
ORDER BY avg_job_satisfaction DESC;

-- 8. Attrition by job satisfaction
SELECT
  job_satisfaction,
  COUNT(*) AS total_employees,
  SUM(CASE WHEN LOWER(attrition) = 'yes' THEN 1 ELSE 0 END) AS employees_left
FROM employees
GROUP BY job_satisfaction
ORDER BY job_satisfaction;

-- 9. Top 10 highest-paid employees
SELECT employee_id, department, job_role, monthly_income_usd
FROM employees
ORDER BY monthly_income_usd DESC
LIMIT 10;

-- 10. Attrition by years at company
SELECT
  years_at_company,
  COUNT(*) AS total_employees,
  SUM(CASE WHEN LOWER(attrition) = 'yes' THEN 1 ELSE 0 END) AS employees_left
FROM employees
GROUP BY years_at_company
ORDER BY years_at_company;
