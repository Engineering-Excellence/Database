/* 만든 그룹을 조건별로 출력할 때 사용하는 HAVING절 */

-- GROUP BY절과 HAVING절을 사용하여 출력하기
SELECT DEPTNO, JOB, AVG(SAL)
FROM EMP
GROUP BY DEPTNO, JOB
HAVING AVG(SAL) >= 2000
ORDER BY DEPTNO, JOB;

/*
HAVING절의 기본 사용법

SELECT [조회할 열1 이름], [열2 이름], ..., [열n 이름]
FROM [조회할 테이블 이름]
WHERE [조회할 행을 선별하는 조건식]
GROUP BY [그룹화할 열을 지정(여러 개 지정할 수 있음)]
HAVING [출력 그룹을 제한하는 조건식]
ORDER BY [정렬할 열 지정]
 */

/*
-- HAVING절 대신 WHERE절을 잘못 사용할 때
SELECT DEPTNO, JOB, AVG(SAL)
FROM EMP
WHERE AVG(SAL) >= 2000 -- ORA-00934: 그룹 함수는 허가되지 않습니다
GROUP BY DEPTNO, JOB
ORDER BY DEPTNO, JOB;
 */

-- WHERE절을 사용하지 않고 HAVING절만 사용한 경우
SELECT DEPTNO, JOB, AVG(SAL)
FROM EMP
GROUP BY DEPTNO, JOB
HAVING AVG(SAL) >= 2000
ORDER BY DEPTNO, JOB;

-- WHERE절과 HAVING절을 모두 사용한 경우
SELECT DEPTNO, JOB, AVG(SAL)
FROM EMP
WHERE SAL <= 3000 -- WHERE절이 GROUP BY절과 HAVING절보다 먼저 실행됨
GROUP BY DEPTNO, JOB
HAVING AVG(SAL) >= 2000
ORDER BY DEPTNO, JOB;

-- 부서별 직책의 평균 급여가 500 이상인 사원의 부서 번호, 직책, 부서별 직책의 평균 급여를 출력
SELECT DEPTNO, JOB, AVG(SAL)
FROM EMP
GROUP BY DEPTNO, JOB
HAVING AVG(SAL) >= 500
ORDER BY DEPTNO, JOB;

/*
group by + having 절
- select 절에 명시한 별칭 사용이 불가능
  (group by 절과 having 절보다
   select 절이 늦게 해석

   select절의 별칭이 정해지기 전에
   group by 관련 내용들이 실행
   group by절과 having 절에서는
   select 절의 별칭 사용이 불가능)

- 참고: order by 절은
       select문에서 가장 마지막에 실행되므로
       select절의 별칭 사용이 가능

where절 vs having절
- where 절이 먼저 수행
- where 절로 걸러진 로우들은
  (즉, 출력되지 않은 대상 로우)
  group by 를 통한 그룹화 대상에 끼지 못한다.

순서
- where 절로 로우를 먼저 걸러내고
-> 걸러진 로우들로 group by 절을 통해 그룹화
-> 그룹화된 그룹들은 having절을 통해
   최종 출력에서 다시 걸러낸다.
 */
