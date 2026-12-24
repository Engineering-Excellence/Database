/* 데이터 정의어 */

/* 테이블을 삭제하는 DROP */

-- EMP_RENAME 테이블 삭제하기
DROP TABLE EMP_RENAME;

-- EMP_RENAME 테이블 구성 살펴보기
DESC EMP_RENAME/* ORA-04043: EMP_RENAME 객체가 존재하지 않습니다. */;

/* 오라클 10g부터는 FLASHBACK 기능을 사용하여 DROP한 테이블을 복구 가능 */
