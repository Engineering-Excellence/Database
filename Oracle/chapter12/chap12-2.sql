/* 데이터 정의어 */

/* 테이블을 생성하는 CREATE */

-- 모든 열의 자료형을 정의해서 테이블 생성하기
CREATE TABLE EMP_DDL
(
    EMPNO    NUMBER(4),
    ENAME    VARCHAR2(10),
    JOB      VARCHAR2(9),
    MGR      NUMBER(4),
    HIREDATE DATE,
    SAL      NUMBER(7, 2),
    COMM     NUMBER(7, 2),
    DEPTNO   NUMBER(2)
);

DESC EMP_DDL;

-- 다른 테이블을 복사하여 테이블 생성하기
CREATE TABLE DEPT_DDL AS
SELECT *
FROM DEPT;

DESC DEPT_DDL;

-- DEPT_DDL 테이블 전체 조회하기
SELECT *
FROM DEPT_DDL;

-- 다른 테이블 일부를 복사하여 테이블 생성하기
CREATE TABLE EMP_DDL_30 AS
SELECT *
FROM EMP
WHERE DEPTNO = 30;

SELECT *
FROM EMP_DDL_30;

-- 다른 테이블을 복사하여 테이블 생성하기
CREATE TABLE EMPDEPT_DDL AS
SELECT E.EMPNO
     , E.ENAME
     , E.JOB
     , E.MGR
     , E.HIREDATE
     , E.SAL
     , E.COMM
     , D.DEPTNO
     , D.DNAME
     , D.LOC
FROM EMP E
         JOIN DEPT D ON E.DEPTNO = D.DEPTNO
WHERE 1 <> 1;

SELECT *
FROM EMPDEPT_DDL;
