CREATE TABLE ch10_departments AS
SELECT department_id, department_name
  FROM departments;

ALTER TABLE ch10_departments
  ADD CONSTRAINT pk_ch10_departments PRIMARY KEY (department_id);







CREATE OR REPLACE PROCEDURE ch10_iud_dep_proc (
    p_dept_id   IN ch10_departments.department_id%TYPE,
    p_dept_name IN ch10_departments.department_name%TYPE,
    p_flag      IN VARCHAR2 )
IS
BEGIN
    IF p_flag = 'I' THEN
        INSERT INTO ch10_departments (department_id, department_name)
        VALUES (p_dept_id, p_dept_name);
    ELSIF p_flag = 'U' THEN
        UPDATE ch10_departments
           SET department_name = p_dept_name
         WHERE department_id   = p_dept_id;
    ELSIF p_flag = 'D' THEN
        DELETE FROM ch10_departments
         WHERE department_id = p_dept_id;
    END IF;

    COMMIT;
END;
/




EXEC ch10_iud_dep_proc(10, '총무기획부', 'I');











CREATE OR REPLACE PROCEDURE ch10_iud_dep_proc (
    p_dept_id   IN ch10_departments.department_id%TYPE,
    p_dept_name IN ch10_departments.department_name%TYPE,
    p_flag      IN VARCHAR2 )
IS
BEGIN
    IF p_flag = 'I' THEN
        INSERT INTO ch10_departments (department_id, department_name)
        VALUES (p_dept_id, p_dept_name);
    ELSIF p_flag = 'U' THEN
        UPDATE ch10_departments
           SET department_name = p_dept_name
         WHERE department_id   = p_dept_id;
    ELSIF p_flag = 'D' THEN
        DELETE FROM ch10_departments
         WHERE department_id = p_dept_id;
    END IF;

    COMMIT;

EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('오류 코드: ' || SQLCODE);
        DBMS_OUTPUT.PUT_LINE('오류 메시지: ' || SQLERRM);
        ROLLBACK;
END;
/


EXEC ch10_iud_dep_proc(10, '총무기획부', 'I');
















CREATE OR REPLACE PROCEDURE ch10_iud_dep_proc (
    p_dept_id   IN ch10_departments.department_id%TYPE,
    p_dept_name IN ch10_departments.department_name%TYPE,
    p_flag      IN VARCHAR2 )
IS
    vn_cnt     NUMBER;
    ex_has_emp EXCEPTION;
BEGIN
    IF p_flag = 'I' THEN
        INSERT INTO ch10_departments (department_id, department_name)
        VALUES (p_dept_id, p_dept_name);
    ELSIF p_flag = 'U' THEN
        UPDATE ch10_departments
           SET department_name = p_dept_name
         WHERE department_id   = p_dept_id;
    ELSIF p_flag = 'D' THEN
        SELECT COUNT(*) INTO vn_cnt
          FROM employees
         WHERE department_id = p_dept_id;

        IF vn_cnt > 0 THEN
            RAISE ex_has_emp;
        END IF;

        DELETE FROM ch10_departments
         WHERE department_id = p_dept_id;
    END IF;

    COMMIT;

EXCEPTION
    WHEN ex_has_emp THEN
        DBMS_OUTPUT.PUT_LINE('해당 부서에 사원이 있어서 삭제할 수 없습니다.');
        ROLLBACK;
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('오류 코드: ' || SQLCODE);
        DBMS_OUTPUT.PUT_LINE('오류 메시지: ' || SQLERRM);
        ROLLBACK;
END;
/


EXEC ch10_iud_dep_proc(10, NULL, 'D');





















CREATE OR REPLACE PROCEDURE ch10_iud_dep_proc (
    p_dept_id   IN ch10_departments.department_id%TYPE,
    p_dept_name IN ch10_departments.department_name%TYPE,
    p_flag      IN VARCHAR2 )
IS
    vn_cnt     NUMBER;
    ex_has_emp EXCEPTION;
    PRAGMA EXCEPTION_INIT(ex_has_emp, -20000);
BEGIN
    IF p_flag = 'I' THEN
        INSERT INTO ch10_departments (department_id, department_name)
        VALUES (p_dept_id, p_dept_name);
    ELSIF p_flag = 'U' THEN
        UPDATE ch10_departments
           SET department_name = p_dept_name
         WHERE department_id   = p_dept_id;
    ELSIF p_flag = 'D' THEN
        SELECT COUNT(*) INTO vn_cnt
          FROM employees
         WHERE department_id = p_dept_id;

        IF vn_cnt > 0 THEN
            RAISE ex_has_emp;
        END IF;

        DELETE FROM ch10_departments
         WHERE department_id = p_dept_id;
    END IF;

    COMMIT;

EXCEPTION
    WHEN ex_has_emp THEN
        DBMS_OUTPUT.PUT_LINE('오류 코드: ' || SQLCODE);
        DBMS_OUTPUT.PUT_LINE('해당 부서에 사원이 있어서 삭제할 수 없습니다.');
        ROLLBACK;
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('오류 코드: ' || SQLCODE);
        DBMS_OUTPUT.PUT_LINE('오류 메시지: ' || SQLERRM);
        ROLLBACK;
END;
/


EXEC ch10_iud_dep_proc(10, NULL, 'D');















CREATE OR REPLACE PROCEDURE ch10_iud_dep_proc (
    p_dept_id   IN ch10_departments.department_id%TYPE,
    p_dept_name IN ch10_departments.department_name%TYPE,
    p_flag      IN VARCHAR2 )
IS
    vn_cnt NUMBER;
BEGIN
    IF p_flag = 'I' THEN
        INSERT INTO ch10_departments (department_id, department_name)
        VALUES (p_dept_id, p_dept_name);
    ELSIF p_flag = 'U' THEN
        UPDATE ch10_departments
           SET department_name = p_dept_name
         WHERE department_id   = p_dept_id;
    ELSIF p_flag = 'D' THEN
        SELECT COUNT(*) INTO vn_cnt
          FROM employees
         WHERE department_id = p_dept_id;

        IF vn_cnt > 0 THEN
            RAISE_APPLICATION_ERROR(-20000, '해당 부서에 사원이 있어서 삭제할 수 없습니다.');
        END IF;

        DELETE FROM ch10_departments
         WHERE department_id = p_dept_id;
    END IF;

    COMMIT;

EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('오류 코드: ' || SQLCODE);
        DBMS_OUTPUT.PUT_LINE('오류 메시지: ' || SQLERRM);
        ROLLBACK;
END;
/



EXEC ch10_iud_dep_proc(10, NULL, 'D');