/* 데이터 정의어 */

/* 테이블 이름을 변경하는 RENAME */

-- 테이블 이름 변경하기
RENAME EMP_ALTER TO EMP_RENAME;

-- 바꾸기 전 이름으로 테이블 구성 살펴보기
DESC EMP_ALTER/* ORA-04043: EMP_ALTER 객체가 존재하지 않습니다. */;

-- 변경된 테이블 이름(EMP_RENAME)으로 조회하기
SELECT *
FROM EMP_RENAME;
