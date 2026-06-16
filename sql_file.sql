CREATE database HR_ANALYTICS;
USE HR_ANALYTICS;

SELECT COUNT(*)
FROM employees;

SELECT Attrition,
COUNT(*) AS EmployeeCount
FROM employees
GROUP BY Attrition;

SELECT
ROUND(
SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END)
*100.0/COUNT(*),2
) AS AttritionRate
FROM employees;

SELECT
Department,
COUNT(*) AS TotalEmployees,
SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END) AS AttritionCount
FROM employees
GROUP BY Department;

/*Job Role Attrition*/
SELECT
JobRole,
COUNT(*) AS TotalEmployees,
SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END) AS AttritionCount
FROM employees
GROUP BY JobRole
ORDER BY AttritionCount DESC;

/*Average Salary by Department*/

SELECT
Department,
ROUND(AVG(MonthlyIncome),2) AS AvgSalary
FROM employees
GROUP BY Department;	

