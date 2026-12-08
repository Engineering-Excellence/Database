/* SQL 속 또 다른 SQL, 서브쿼리 */

/* 실행 결과가 하나인 단일행 서브쿼리 */

-- 서브쿼리의 결괏값이 날짜형인 경우
SELECT *
FROM EMP
WHERE HIREDATE < (SELECT HIREDATE
                  FROM EMP
                  WHERE ENAME = 'SCOTT');

-- 서브쿼리 안에서 함수를 사용한 경우
SELECT E.EMPNO, E.ENAME, E.JOB, E.SAL, D.DEPTNO, D.DNAME, D.LOC
FROM EMP E,
     DEPT D
WHERE E.DEPTNO = D.DEPTNO
  AND E.DEPTNO = 20
  AND E.SAL > (SELECT AVG(SAL)
               FROM EMP);
