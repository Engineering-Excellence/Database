/* 표준 SQL 문법으로 배우는 조인 */

-- NATURAL JOIN을 사용하여 조인하기
SELECT E.EMPNO
     , E.ENAME
     , E.JOB
     , E.MGR
     , E.HIREDATE
     , E.SAL
     , E.COMM
     , DEPTNO -- 조인 기준 열에 테이블 이름을 붙이면 안 됨!
     , D.DNAME
     , D.LOC
FROM EMP E
         NATURAL JOIN DEPT D
ORDER BY DEPTNO, E.EMPNO;

-- JOIN ~ USING을 사용하여 조인하기
SELECT E.EMPNO,
       E.ENAME,
       E.JOB,
       E.MGR,
       E.HIREDATE,
       E.SAL,
       E.COMM,
       DEPTNO, -- 조인 기준 열에 테이블 이름을 붙이면 안 됨!
       D.DNAME,
       D.LOC
FROM EMP E
         JOIN DEPT D USING (DEPTNO)
WHERE SAL >= 3000
ORDER BY DEPTNO, E.EMPNO;

-- JOIN ~ ON ★: 가장 범용적인 표준 조인 방식
SELECT E.EMPNO,
       E.ENAME,
       E.JOB,
       E.MGR,
       E.HIREDATE,
       E.SAL,
       E.COMM,
       E.DEPTNO, -- 조인 기준 열 이름이 중복될 경우 테이블 이름 명시 필수!
       D.DNAME,
       D.LOC
FROM EMP E
         JOIN DEPT D ON E.DEPTNO = D.DEPTNO
WHERE SAL <= 3000
ORDER BY DEPTNO, E.EMPNO;

-- 왼쪽 외부 조인을 표준 SQL로 작성하기
SELECT E1.EMPNO
     , E1.ENAME
     , E1.MGR
     , E2.EMPNO AS MGR_EMPNO
     , E2.ENAME AS MGR_ENAME
FROM EMP E1
         LEFT OUTER JOIN EMP E2 ON (E1.MGR = E2.EMPNO)
ORDER BY E1.EMPNO;

-- 오른쪽 외부 조인을 표준 SQL로 작성하기
SELECT E1.EMPNO
     , E1.ENAME
     , E1.MGR
     , E2.EMPNO AS MGR_EMPNO
     , E2.ENAME AS MGR_ENAME
FROM EMP E1
         RIGHT OUTER JOIN EMP E2 ON (E1.MGR = E2.EMPNO)
ORDER BY E1.EMPNO;

-- 전체 조인을 표준 SQL로 작성하기
SELECT E1.EMPNO
     , E1.ENAME
     , E1.MGR
     , E2.EMPNO AS MGR_EMPNO
     , E2.ENAME AS MGR_ENAME
FROM EMP E1
         FULL OUTER JOIN EMP E2 ON (E1.MGR = E2.EMPNO)
ORDER BY E1.EMPNO;

-- JOIN ~ USING을 사용한 등가 조인으로 급여가 3000 이상이고 직속상관이 존재하는 직원 목록을 출력
SELECT E.EMPNO
     , E.ENAME
     , E.JOB
     , E.MGR
     , E.HIREDATE
     , E.SAL
     , E.COMM
     , DEPTNO
     , D.DNAME
     , D.LOC
FROM EMP E
         JOIN DEPT D USING (DEPTNO)
WHERE E.SAL >= 3000
  AND E.MGR IS NOT NULL
ORDER BY DEPTNO, E.EMPNO;
