SET SERVEROUTPUT ON

BEGIN
    FOR i IN 1..9 LOOP
        DBMS_OUTPUT.PUT_LINE('3 * ' || i || ' = ' || 3 * i);
    END LOOP;
END;
/




DECLARE
    v_name  employees.emp_name%TYPE;
    v_email employees.email%TYPE;
BEGIN
    SELECT emp_name, email
      INTO v_name, v_email
      FROM employees
     WHERE employee_id = 201;

    DBMS_OUTPUT.PUT_LINE(v_name || ', ' || v_email);
END;
/









DECLARE
    v_max_id employees.employee_id%TYPE;
BEGIN
    SELECT MAX(employee_id)
      INTO v_max_id
      FROM employees;

    INSERT INTO employees (employee_id, emp_name, email, hire_date, department_id)
    VALUES (v_max_id + 1, 'Harrison Ford', 'HARRIS', SYSDATE, 50);

    COMMIT;
    DBMS_OUTPUT.PUT_LINE('새 사번: ' || (v_max_id + 1));
END;
/

SELECT employee_id, emp_name, email, hire_date, department_id
  FROM employees
 WHERE emp_name = 'Harrison Ford';