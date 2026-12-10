/* SQL 속 또 다른 SQL, 서브쿼리 */

/* 비교할 열이 여러 개인 다중열 서브쿼리 */

-- 다중열 서브쿼리 사용하기
SELECT *
FROM EMP
WHERE (DEPTNO, SAL) IN (SELECT DEPTNO, MAX(SAL)
                        FROM EMP
                        GROUP BY DEPTNO);
