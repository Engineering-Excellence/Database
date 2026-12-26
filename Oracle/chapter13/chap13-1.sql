/* 객체 종류 */

/* 데이터베이스 관련 데이터를 저장한 데이터 사전 */

-- SCOTT 계정에서 사용할 수 있는 데이터 사전 살펴보기(DICT 사용)
SELECT *
FROM DICT;

-- SCOTT 계정에서 사용할 수 있는 데이터 사전 살펴보기(DICTIONARY 사용)
SELECT *
FROM DICTIONARY;

-- SCOTT 계정이 가진 객체 정보 살펴보기(USER_ 접두어 사용)
SELECT *
FROM USER_TABLES;

-- SCOTT 계정이 가진 객체 정보 살펴보기(ALL_ 접두어 사용)
SELECT *
FROM ALL_TABLES;

-- SYSTEM 계정으로 DBA_ 접두어 사용하기
SELECT *
FROM DBA_TABLES;

-- DBA_USERS를 사용하여 사용자 정보 알아보기
SELECT *
FROM DBA_USERS
WHERE USERNAME = 'SCOTT';
