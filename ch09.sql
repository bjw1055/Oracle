SET SERVEROUTPUT ON

DECLARE
    vn_base_num NUMBER := 3;
BEGIN
    FOR i IN REVERSE 9..1 LOOP
        DBMS_OUTPUT.PUT_LINE(vn_base_num || '*' || i || '= ' || vn_base_num * i);
    END LOOP;
END;
/




CREATE OR REPLACE FUNCTION my_initcap (ps_string VARCHAR2)
RETURN VARCHAR2
IS
    vs_result VARCHAR2(4000);
    vs_word   VARCHAR2(4000);
    vn_start  NUMBER := 1;
    vn_pos    NUMBER;
BEGIN
    LOOP
        vn_pos := INSTR(ps_string, ' ', vn_start);
        IF vn_pos = 0 THEN
            vs_word := SUBSTR(ps_string, vn_start);
        ELSE
            vs_word := SUBSTR(ps_string, vn_start, vn_pos - vn_start);
        END IF;

        vs_result := vs_result
                  || UPPER(SUBSTR(vs_word, 1, 1))
                  || LOWER(SUBSTR(vs_word, 2));

        EXIT WHEN vn_pos = 0;
        vs_result := vs_result || ' ';
        vn_start  := vn_pos + 1;
    END LOOP;

    RETURN vs_result;
END;
/


SELECT my_initcap('hello ORACLE world') AS my_result,
       INITCAP('hello ORACLE world')    AS initcap_result
  FROM dual;











CREATE OR REPLACE FUNCTION my_last_day (ps_date VARCHAR2)
RETURN VARCHAR2
IS
    vd_first_day DATE;
BEGIN
    -- 입력한 달의 1일
    vd_first_day := TO_DATE(SUBSTR(ps_date, 1, 6) || '01', 'YYYYMMDD');

    -- 다음 달 1일에서 하루를 빼면 이번 달 마지막 날
    RETURN TO_CHAR(ADD_MONTHS(vd_first_day, 1) - 1, 'YYYYMMDD');
END;
/



SELECT my_last_day('20240215') AS my_result,
       TO_CHAR(LAST_DAY(TO_DATE('20240215', 'YYYYMMDD')), 'YYYYMMDD') AS last_day_result
  FROM dual;














CREATE TABLE ch09_dept (
    department_id   NUMBER,
    department_name VARCHAR2(100),
    levels          NUMBER
);






CREATE OR REPLACE PROCEDURE my_hier_dept_proc
IS
BEGIN
    DELETE FROM ch09_dept;

    INSERT INTO ch09_dept (department_id, department_name, levels)
    SELECT department_id,
           LPAD(' ', 3 * (LEVEL - 1)) || department_name,
           LEVEL
      FROM departments
     START WITH parent_id IS NULL
     CONNECT BY PRIOR department_id = parent_id;

    COMMIT;
END;
/



EXEC my_hier_dept_proc;
SELECT * FROM ch09_dept;














CREATE OR REPLACE PROCEDURE my_new_job_proc2 (
    p_job_id    IN jobs.job_id%TYPE,
    p_job_title IN jobs.job_title%TYPE,
    p_min_sal   IN jobs.min_salary%TYPE,
    p_max_sal   IN jobs.max_salary%TYPE )
IS
BEGIN
    MERGE INTO jobs a
    USING (SELECT p_job_id AS job_id FROM dual) b
       ON (a.job_id = b.job_id)
     WHEN MATCHED THEN
          UPDATE SET a.job_title   = p_job_title,
                     a.min_salary  = p_min_sal,
                     a.max_salary  = p_max_sal,
                     a.update_date = SYSDATE
     WHEN NOT MATCHED THEN
          INSERT (a.job_id, a.job_title, a.min_salary, a.max_salary, a.create_date, a.update_date)
          VALUES (p_job_id, p_job_title, p_min_sal, p_max_sal, SYSDATE, SYSDATE);

    COMMIT;
END;
/




EXEC my_new_job_proc2('SM_JOB1', 'Sample JOB1', 1000, 5000);
SELECT * FROM jobs WHERE job_id = 'SM_JOB1';




EXEC my_new_job_proc2('SM_JOB1', 'Sample JOB1 수정', 2000, 6000);
SELECT * FROM jobs WHERE job_id = 'SM_JOB1';





















CREATE TABLE ch09_departments AS
SELECT department_id, department_name, parent_id
  FROM departments;









CREATE OR REPLACE PROCEDURE my_dept_manage_proc (
    p_dept_id   IN NUMBER,
    p_dept_name IN VARCHAR2,
    p_parent_id IN NUMBER,
    p_flag      IN VARCHAR2 )
IS
    vn_cnt NUMBER;
BEGIN
    IF p_flag = 'upsert' THEN
        MERGE INTO ch09_departments a
        USING (SELECT p_dept_id AS department_id FROM dual) b
           ON (a.department_id = b.department_id)
         WHEN MATCHED THEN
              UPDATE SET a.department_name = p_dept_name,
                         a.parent_id       = p_parent_id
         WHEN NOT MATCHED THEN
              INSERT (a.department_id, a.department_name, a.parent_id)
              VALUES (p_dept_id, p_dept_name, p_parent_id);

    ELSIF p_flag = 'delete' THEN
        SELECT COUNT(*) INTO vn_cnt
          FROM employees
         WHERE department_id = p_dept_id;

        IF vn_cnt > 0 THEN
            DBMS_OUTPUT.PUT_LINE('해당 부서에 사원이 ' || vn_cnt || '명 있어서 삭제할 수 없습니다.');
            RETURN;
        END IF;

        DELETE FROM ch09_departments
         WHERE department_id = p_dept_id;
    END IF;

    COMMIT;
END;
/





EXEC my_dept_manage_proc(300, '신규부서', 10, 'upsert');
SELECT * FROM ch09_departments WHERE department_id = 300;

EXEC my_dept_manage_proc(300, '신규부서 수정', 10, 'upsert');
SELECT * FROM ch09_departments WHERE department_id = 300;

EXEC my_dept_manage_proc(50, NULL, NULL, 'delete');

EXEC my_dept_manage_proc(300, NULL, NULL, 'delete');
SELECT * FROM ch09_departments WHERE department_id = 300;