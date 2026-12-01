/* 여러 테이블을 하나의 테이블처럼 사용하는 조인 */

/* 조인 */

-- FROM절에 여러 테이블 지정하기
SELECT *
FROM EMP,
     DEPT /* Cartesion product, cross join */
ORDER BY EMPNO;

/*
조인하려는 테이블의 총 수 : n개
크로스조인이 일어나지 않기 위한 최소 조인 조건 개수: n-1 개
 */

-- 열 이름을 비교하는 조건식으로 조인하기
SELECT *
FROM EMP,
     DEPT
WHERE EMP.DEPTNO = DEPT.DEPTNO
ORDER BY EMPNO;

-- 테이블 이름을 별칭으로 표현하기
SELECT *
FROM EMP E,
     DEPT D
WHERE E.DEPTNO = D.DEPTNO
ORDER BY EMPNO;

-- 사원 번호와 부서 이름을 출력
SELECT E.EMPNO
     , D.DNAME
FROM EMP E,
     DEPT D
WHERE E.DEPTNO = D.DEPTNO
ORDER BY EMPNO;
