SELECT department_id,
       LISTAGG(emp_name, ',') WITHIN GROUP (ORDER BY emp_name) AS empnames
  FROM employees
 WHERE department_id IS NOT NULL
 GROUP BY department_id;





SELECT department_id,
       SUBSTR(MAX(SYS_CONNECT_BY_PATH(emp_name, ',')), 2) AS empnames
  FROM (SELECT emp_name, department_id,
               ROW_NUMBER() OVER (PARTITION BY department_id ORDER BY emp_name) AS rn
          FROM employees
         WHERE department_id IS NOT NULL)
 START WITH rn = 1
 CONNECT BY PRIOR rn = rn - 1
        AND PRIOR department_id = department_id
 GROUP BY department_id
 ORDER BY department_id;






SELECT employee_id, emp_name, hire_date,
       LEAD(hire_date) OVER (ORDER BY hire_date) AS retire_date
  FROM employees
 WHERE job_id = 'SH_CLERK'
 ORDER BY hire_date;






SELECT TRUNC(TO_CHAR(SYSDATE, 'YYYY') - c.cust_year_of_birth, -1) || '대' AS 연령대,
       SUM(s.amount_sold) AS 매출금액
  FROM sales s, customers c
 WHERE s.cust_id = c.cust_id
   AND s.sales_month = '200112'
 GROUP BY TRUNC(TO_CHAR(SYSDATE, 'YYYY') - c.cust_year_of_birth, -1)
 ORDER BY TRUNC(TO_CHAR(SYSDATE, 'YYYY') - c.cust_year_of_birth, -1);







SELECT sales_month AS 매출월,
       country_region AS "지역(대륙)",
       sales_amt AS 매출금액
  FROM (SELECT s.sales_month,
               co.country_region,
               SUM(s.amount_sold) AS sales_amt,
               RANK() OVER (PARTITION BY s.sales_month
                            ORDER BY SUM(s.amount_sold)) AS rnk
          FROM sales s, customers c, countries co
         WHERE s.cust_id = c.cust_id
           AND c.country_id = co.country_id
         GROUP BY s.sales_month, co.country_region)
 WHERE rnk = 1
 ORDER BY sales_month;









SELECT region, gubun,
       amt1 || '(' || ROUND(RATIO_TO_REPORT(amt1) OVER (PARTITION BY region) * 100) || '%)' AS "201111",
       amt2 || '(' || ROUND(RATIO_TO_REPORT(amt2) OVER (PARTITION BY region) * 100) || '%)' AS "201112",
       amt3 || '(' || ROUND(RATIO_TO_REPORT(amt3) OVER (PARTITION BY region) * 100) || '%)' AS "201210",
       amt4 || '(' || ROUND(RATIO_TO_REPORT(amt4) OVER (PARTITION BY region) * 100) || '%)' AS "201211",
       amt5 || '(' || ROUND(RATIO_TO_REPORT(amt5) OVER (PARTITION BY region) * 100) || '%)' AS "201212",
       amt6 || '(' || ROUND(RATIO_TO_REPORT(amt6) OVER (PARTITION BY region) * 100) || '%)' AS "201310",
       amt7 || '(' || ROUND(RATIO_TO_REPORT(amt7) OVER (PARTITION BY region) * 100) || '%)' AS "201311"
  FROM (SELECT region, gubun,
               SUM(DECODE(period, '201111', loan_jan_amt, 0)) amt1,
               SUM(DECODE(period, '201112', loan_jan_amt, 0)) amt2,
               SUM(DECODE(period, '201210', loan_jan_amt, 0)) amt3,
               SUM(DECODE(period, '201211', loan_jan_amt, 0)) amt4,
               SUM(DECODE(period, '201212', loan_jan_amt, 0)) amt5,
               SUM(DECODE(period, '201310', loan_jan_amt, 0)) amt6,
               SUM(DECODE(period, '201311', loan_jan_amt, 0)) amt7
          FROM kor_loan_status
         GROUP BY region, gubun)
 ORDER BY region, gubun;