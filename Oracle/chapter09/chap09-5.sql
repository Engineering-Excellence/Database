/* SQL 속 또 다른 SQL, 서브쿼리 */

/* FROM절에 사용하는 서브쿼리와 WITH절 */

-- 인라인 뷰 사용하기
SELECT E10.EMPNO
     , E10.ENAME
     , E10.DEPTNO
     , D.DNAME
     , D.LOC
FROM (SELECT *
      FROM EMP
      WHERE DEPTNO = 10) E10
         JOIN (SELECT *
               FROM DEPT) D
              ON E10.DEPTNO = D.DEPTNO;

-- WITH절 사용하기
WITH E10 AS (SELECT *
             FROM EMP
             WHERE DEPTNO = 10)
   , D AS (SELECT * FROM DEPT)
SELECT E10.EMPNO
     , E10.ENAME
     , E10.DEPTNO
     , D.DNAME
     , D.LOC
FROM E10
         JOIN D
              ON E10.DEPTNO = D.DEPTNO;

-- 상호 연관 서브쿼리
SELECT *
FROM EMP E1
WHERE SAL > (SELECT MIN(SAL)
             FROM EMP E2
             WHERE E2.DEPTNO = E1.DEPTNO)
ORDER BY DEPTNO, SAL;
