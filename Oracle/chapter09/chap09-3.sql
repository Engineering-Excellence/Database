/* SQL 속 또 다른 SQL, 서브쿼리 */

/* 실행 결과가 여러 개인 다중행 서브쿼리 */

-- IN 연산자 사용하기
SELECT *
FROM EMP
WHERE DEPTNO IN (20, 30);

-- 부서별 최고 급여와 같은 급여를 받는 사원 정보 출력하기
SELECT *
FROM EMP
WHERE SAL IN (SELECT MAX(SAL)
              FROM EMP
              GROUP BY DEPTNO);

-- 부서 번호별로 최대 급여 출력하기
SELECT MAX(SAL)
FROM EMP
GROUP BY DEPTNO;

-- ANY 연산자 사용하기
SELECT *
FROM EMP
WHERE SAL = ANY (SELECT MAX(SAL)
                 FROM EMP
                 GROUP BY DEPTNO);

-- SOME 연산자 사용하기
SELECT *
FROM EMP
WHERE SAL = SOME (SELECT MAX(SAL)
                  FROM EMP
                  GROUP BY DEPTNO);

-- 30번 부서 사원의 최대 급여보다 적은 급여를 받는 사원 정보 출력하기
SELECT *
FROM EMP
WHERE SAL < ANY (SELECT SAL
                 FROM EMP
                 WHERE DEPTNO = 30)
ORDER BY SAL, DEPTNO;

-- 부서 번호가 30인 사원의 급여 출력하기
SELECT SAL
FROM EMP
WHERE DEPTNO = 30;

-- 30번 부서 사원의 최소 급여보다 많은 급여를 받는 사원 정보 출력하기
SELECT *
FROM EMP
WHERE SAL > ANY (SELECT SAL
                 FROM EMP
                 WHERE DEPTNO = 30);

-- 부서 번호가 30번인 사원의 최소 급여보다 더 적은 급여를 받는 사원 출력하기
SELECT *
FROM EMP
WHERE SAL < ALL (SELECT SAL
                 FROM EMP
                 WHERE DEPTNO = 30);

-- 부서 번호가 30번인 사원의 최대 급여보다 더 많은 급여를 받는 사원 출력하기
SELECT *
FROM EMP
WHERE SAL > ALL (SELECT SAL
                 FROM EMP
                 WHERE DEPTNO = 30);

-- 서브쿼리에 결괏값이 있을 때
SELECT *
FROM EMP
WHERE EXISTS(SELECT DNAME
             FROM DEPT
             WHERE DEPTNO = 10);

-- 서브쿼리 결괏값이 없을 때
SELECT *
FROM EMP
WHERE EXISTS(SELECT DNAME
             FROM DEPT
             WHERE DEPTNO = 50);

-- 10번 부서에 속한 모든 사원보다 일찍 입사한 사원 정보를 출력
SELECT *
FROM EMP
WHERE HIREDATE < ALL (SELECT HIREDATE
                      FROM EMP
                      WHERE DEPTNO = 10);
