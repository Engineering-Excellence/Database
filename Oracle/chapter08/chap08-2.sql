/* 조인 종류 */

/* 등가 조인 */

/*
-- 두 테이블의 부서 번호가 똑같은 열 이름일 때
SELECT EMPNO
     , ENAME
     , DEPTNO -- ORA-00918: 열의 정의가 애매합니다
     , DNAME
     , LOC
FROM EMP E,
     DEPT D
WHERE E.DEPTNO = D.DEPTNO;
 */

-- 열 이름에 각각의 테이블 이름도 함께 명시할 때
SELECT EMPNO
     , ENAME
     , D.DEPTNO
     , DNAME
     , LOC
FROM EMP E,
     DEPT D
WHERE E.DEPTNO = D.DEPTNO;

-- WHERE절에 추가로 조건식 넣어 출력하기
SELECT E.EMPNO
     , E.ENAME
     , E.SAL
     , D.DEPTNO
     , D.DNAME
     , D.LOC
FROM EMP E,
     DEPT D
WHERE E.DEPTNO = D.DEPTNO
  AND SAL >= 3000;

-- 급여가 2500이하이고 사원 번호가 9999 이하인 사원 정보를 출력
SELECT E.EMPNO, E.ENAME, E.SAL, D.DEPTNO, D.DNAME, D.LOC
FROM EMP E,
     DEPT D
WHERE E.DEPTNO = D.DEPTNO
  AND E.SAL <= 2500
  AND E.EMPNO <= 9999;


/* 비등가 조인 */

-- 급여 범위를 지정하는 조건식으로 조인하기
SELECT *
FROM EMP E,
     SALGRADE S
WHERE E.SAL BETWEEN S.LOSAL AND S.HISAL;


/* 자체 조인 */

-- 같은 테이블을 두 번 사용하여 자체 조인하기
SELECT E1.EMPNO
     , E1.ENAME
     , E1.MGR
     , E2.EMPNO AS MGR_EMPNO
     , E2.ENAME AS MGR_ENAME
FROM EMP E1,
     EMP E2
WHERE E1.MGR = E2.EMPNO /* MGR이 NULL인 KING이 제외되는 문제 발생 */;


/* 외부 조인 */

-- 왼쪽 외부 조인 사용하기
SELECT E1.EMPNO
     , E1.ENAME
     , E1.MGR
     , E2.EMPNO AS MGR_EMPNO
     , E2.ENAME AS MGR_ENAME
FROM EMP E1,
     EMP E2
WHERE E1.MGR = E2.EMPNO(+)
ORDER BY E1.EMPNO;

-- 오른쪽 외부 조인 사용하기
SELECT E1.EMPNO
     , E1.ENAME
     , E1.MGR
     , E2.EMPNO AS MGR_EMPNO
     , E2.ENAME AS MGR_ENAME
FROM EMP E1,
     EMP E2
WHERE E1.MGR(+) = E2.EMPNO
ORDER BY E1.EMPNO;
