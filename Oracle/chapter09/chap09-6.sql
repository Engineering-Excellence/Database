/* SQL 속 또 다른 SQL, 서브쿼리 */

/* SELECT절에 사용하는 서브쿼리 */

-- SELECT절에 서브쿼리 사용하기
SELECT EMPNO
     , ENAME
     , JOB
     , SAL
     , (SELECT GRADE
        FROM SALGRADE
        WHERE E.SAL BETWEEN LOSAL AND HISAL) AS SALGRADE /* SELECT절에 명시하는 서브쿼리는 성능에 문제 생길 수 있으므로 유의 */
     , DEPTNO
     , (SELECT DNAME
        FROM DEPT
        WHERE E.DEPTNO = DEPT.DEPTNO)        AS DNAME
FROM EMP E;
