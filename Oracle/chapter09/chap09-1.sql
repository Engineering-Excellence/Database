/* SQL 속 또 다른 SQL, 서브쿼리 */

/* 서브쿼리 */

-- 이름이 JONES인 사원의 급여 출력하기
SELECT SAL
FROM EMP
WHERE ENAME = 'JONES';

-- 급여가 2975보다 높은 사원 정보 출력하기
SELECT *
FROM EMP
WHERE SAL > 2975;

-- 서브쿼리로 JONES의 급여보다 높은 급여를 받는 사원 정보 출력하기
SELECT *
FROM EMP
WHERE SAL > (SELECT SAL
             FROM EMP
             WHERE ENAME = 'JONES');
