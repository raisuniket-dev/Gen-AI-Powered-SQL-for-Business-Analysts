CREATE DATABASE employee;

USE employee;

SELECT
    EMP_ID,
    FIRST_NAME,
    LAST_NAME,
    GENDER,
    DEPT
FROM emp_record_table;


SELECT EMP_ID, FIRST_NAME, LAST_NAME,
       GENDER, DEPT, EMP_RATING
FROM emp_record_table
WHERE EMP_RATING < 2;


SELECT EMP_ID, FIRST_NAME, LAST_NAME,
       GENDER, DEPT, EMP_RATING
FROM emp_record_table
WHERE EMP_RATING BETWEEN 2 AND 4;


SELECT EMP_ID, FIRST_NAME, LAST_NAME,
       GENDER, DEPT, EMP_RATING
FROM emp_record_table
WHERE EMP_RATING > 4;


SELECT
    EMP_ID,
    FIRST_NAME,
    ROLE,
    DEPT
FROM emp_record_table
WHERE ROLE IN ('Manager', 'President', 'CEO');


SELECT
    EMP_ID,
    FIRST_NAME,
    LAST_NAME,
    ROLE,
    DEPT,
    EMP_RATING,
    MAX(EMP_RATING) OVER (PARTITION BY DEPT)
    AS MAX_DEPT_RATING
FROM emp_record_table;


SELECT
    ROLE,
    MIN(SALARY) AS MIN_SALARY,
    MAX(SALARY) AS MAX_SALARY
FROM emp_record_table
GROUP BY ROLE;


SELECT
    EMP_ID,
    FIRST_NAME,
    LAST_NAME,
    ROLE,
    EXP,
    RANK() OVER (ORDER BY EXP DESC) AS EXPERIENCE_RANK
FROM emp_record_table;


CREATE VIEW high_salary_employees AS
SELECT
    EMP_ID,
    FIRST_NAME,
    LAST_NAME,
    COUNTRY,
    SALARY
FROM emp_record_table
WHERE SALARY > 6000;


SELECT * FROM high_salary_employees;


CREATE VIEW employee_salary_view AS
SELECT
    EMP_ID,
    FIRST_NAME,
    LAST_NAME,
    ROLE,
    DEPT,
    COUNTRY,
    SALARY
FROM emp_record_table
WHERE SALARY > 6000;


SELECT * FROM employee_salary_view;


EXPLAIN
SELECT *
FROM emp_record_table
WHERE FIRST_NAME = 'Eric';

SHOW INDEX FROM emp_record_table;

ALTER TABLE emp_record_table
MODIFY FIRST_NAME VARCHAR(100);

CREATE INDEX idx_first_name
ON emp_record_table (FIRST_NAME);


EXPLAIN
SELECT *
FROM emp_record_table
WHERE FIRST_NAME = 'Eric';


SELECT
    CONTINENT,
    COUNTRY,
    AVG(SALARY) AS AVERAGE_SALARY
FROM emp_record_table
GROUP BY
    CONTINENT,
    COUNTRY
ORDER BY
    CONTINENT,
    COUNTRY;


