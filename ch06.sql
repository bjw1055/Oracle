SELECT a.employee_id     AS 사번,
       a.emp_name        AS 사원명,
       d.job_title       AS job명칭,
       b.start_date      AS job시작일자,
       b.end_date        AS job종료일자,
       c.department_name AS job수행부서명
  FROM employees a,
       job_history b,
       departments c,
       jobs d
 WHERE a.employee_id   = b.employee_id
   AND b.department_id = c.department_id
   AND b.job_id        = d.job_id
   AND a.employee_id   = 101;





SELECT a.employee_id, a.emp_name, b.job_id, b.department_id
  FROM employees a,
       job_history b
 WHERE a.employee_id   = b.employee_id(+)
   AND a.department_id(+) = b.department_id;






SELECT a.employee_id, a.emp_name, b.job_id
  FROM employees a, job_history b
 WHERE a.employee_id = b.employee_id(+)
   AND b.department_id(+) IN (10, 20);


SELECT a.employee_id, a.emp_name, b.job_id
  FROM employees a, job_history b
 WHERE a.employee_id = b.employee_id(+)
   AND b.department_id(+) IN (10);







SELECT DISTINCT a.department_id, a.department_name
  FROM departments a
 INNER JOIN employees b
    ON a.department_id = b.department_id
 WHERE b.salary > 3000
 ORDER BY a.department_name;




SELECT department_id, department_name
  FROM departments
 WHERE department_id IN (SELECT department_id
                           FROM job_history);











WITH emp_sales AS (
     SELECT SUBSTR(s.sales_month, 1, 4) AS years,
            s.employee_id,
            SUM(s.amount_sold) AS amount_sold
       FROM sales s, customers c, countries co
      WHERE s.cust_id = c.cust_id
        AND c.country_id = co.country_id
        AND co.country_name = 'Italy'
      GROUP BY SUBSTR(s.sales_month, 1, 4), s.employee_id
),
year_mm AS (
     SELECT years, MAX(amount_sold) AS max_sold, MIN(amount_sold) AS min_sold
       FROM emp_sales
      GROUP BY years
)
SELECT y.years,
       y.max_sold, e1.emp_name AS max_emp,
       y.min_sold, e2.emp_name AS min_emp
  FROM year_mm y, emp_sales mx, emp_sales mn, employees e1, employees e2
 WHERE y.years = mx.years AND y.max_sold = mx.amount_sold
   AND y.years = mn.years AND y.min_sold = mn.amount_sold
   AND mx.employee_id = e1.employee_id
   AND mn.employee_id = e2.employee_id
 ORDER BY y.years;