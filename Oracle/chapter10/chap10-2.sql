/* 데이터를 추가, 수정, 삭제하는 데이터 조작어 */

/* 테이블에서 데이터를 수정하는 UPDATE */

-- DEPT 테이블을 복사해서 DEPT_TEMP2 테이블 만들기
CREATE TABLE DEPT_TEMP2 AS
SELECT *
FROM DEPT;

SELECT *
FROM DEPT_TEMP2;

/*
-- UPDATE문의 기본 사용법
UPDATE [변경할 테이블]
SET [변경할 열1] = [데이터], [변경할 열2] = [데이터], ..., [변경할 열n] = [데이터]
[WHERE 데이터를 변경할 대상 행을 선별하는 조건]
 */

-- DEPT_TEMP2 테이블 업데이트 하기
UPDATE DEPT_TEMP2
SET LOC = 'SEOUL';

SELECT *
FROM DEPT_TEMP2;

-- ROLLBACK으로 테이블 내용을 이전 상태로 되돌리기
ROLLBACK;

SELECT *
FROM DEPT_TEMP2;

-- 테이블 데이터 일부만 수정하기
UPDATE DEPT_TEMP2
SET DNAME = 'DATABASE'
  , LOC   = 'SEOUL'
WHERE DEPTNO = 40;

SELECT *
FROM DEPT_TEMP2;

-- 서브쿼리로 데이터 한 번에 수정하기
UPDATE DEPT_TEMP2
SET (DNAME, LOC) = (SELECT DNAME, LOC
                    FROM DEPT
                    WHERE DEPTNO = 40)
WHERE DEPTNO = 40;

SELECT *
FROM DEPT_TEMP2;

-- 서브쿼리로 데이터 일부 수정하기
UPDATE DEPT_TEMP2
SET DNAME = (SELECT DNAME
             FROM DEPT
             WHERE DEPTNO = 40)
  , LOC   = (SELECT LOC
             FROM DEPT
             WHERE DEPTNO = 40)
WHERE DEPTNO = 40;

SELECT *
FROM DEPT_TEMP2;

-- UPDATE문의 WHERE절에 서브쿼리 사용하기
UPDATE DEPT_TEMP2
SET LOC = 'SEOUL'
WHERE DEPTNO = (SELECT DEPTNO
                FROM DEPT_TEMP2
                WHERE DNAME = 'OPERATIONS');

SELECT *
FROM DEPT_TEMP2;

COMMIT;
