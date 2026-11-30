SELECT employee_id,
       phone_number,
       '(02)' || SUBSTR(phone_number, 4) AS new_phone
  FROM employees;



SELECT employee_id AS 사원번호,
       emp_name    AS 사원명,
       hire_date   AS 입사일자,
       ROUND((SYSDATE - hire_date) / 365) AS 근속년수
  FROM employees
 WHERE ROUND((SYSDATE - hire_date) / 365) >= 10
 ORDER BY 근속년수 DESC;



SELECT cust_name,
       cust_main_phone_number,
       REPLACE(cust_main_phone_number, '-', '/') AS new_phone_number
  FROM customers;




SELECT cust_name,
       cust_main_phone_number,
       TRANSLATE(cust_main_phone_number, '0123456789', 'acielsxqpz') AS new_phone_number
  FROM customers;




SELECT cust_name,
       cust_year_of_birth,
       TO_CHAR(SYSDATE, 'YYYY') - cust_year_of_birth AS age,
       DECODE(TRUNC(TO_CHAR(SYSDATE, 'YYYY') - cust_year_of_birth, -1),
              30, '30대',
              40, '40대',
              50, '50대',
              '기타') AS generation
  FROM customers;
  
  
  
  SELECT cust_name,
       cust_year_of_birth,
       TO_CHAR(SYSDATE, 'YYYY') - cust_year_of_birth AS age,
       CASE WHEN TO_CHAR(SYSDATE, 'YYYY') - cust_year_of_birth < 10 THEN '10대 미만'
            ELSE TRUNC(TO_CHAR(SYSDATE, 'YYYY') - cust_year_of_birth, -1) || '대'
       END AS generation
  FROM customers;