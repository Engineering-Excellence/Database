/* 데이터를 추가, 수정, 삭제하는 데이터 조작어 */

/* 테이블에서 데이터를 삭제하는 DELETE */

-- EMP 테이블을 복사해서 EMP_TEMP2 테이블 만들기
CREATE TABLE EMP_TEMP2 AS
SELECT *
FROM EMP;

SELECT *
FROM EMP_TEMP2;

/*
-- DELETE문의 기본 형식
DELETE [FROM] [테이블명]
[WHERE 삭제할 대상 행을 선별하는 조건식]
 */

-- WHERE절을 사용하여 데이터 일부만 삭제하기
DELETE
FROM EMP_TEMP2
WHERE JOB = 'MANAGER';

SELECT *
FROM EMP_TEMP2;

-- WHERE절에 서브쿼리를 사용하여 데이터 일부만 삭제하기
DELETE
FROM EMP_TEMP2
WHERE EMPNO IN (SELECT E.EMPNO
                FROM EMP_TEMP2 E
                         JOIN SALGRADE S
                              ON E.SAL BETWEEN S.LOSAL AND S.HISAL
                                  AND S.GRADE = 3
                                  AND DEPTNO = 30);

SELECT *
FROM EMP_TEMP2;

-- 급여가 3000 이상인 사원을 삭제
DELETE
FROM EMP_TEMP2
WHERE SAL >= 3000;

SELECT *
FROM EMP_TEMP2;

-- 테이블에 있는 전체 데이터 삭제하기
DELETE
FROM EMP_TEMP2;

SELECT *
FROM EMP_TEMP2;

ROLLBACK;
