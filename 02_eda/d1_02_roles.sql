-- 1. 계정 생성
--		계정은 DB당 하나가 아니라 서버 전체에 만들어짐

create role reader login password 'reader1234';
create role writer login password 'writer1234';

-- 2. 권한 부여
-- 권한은 DB -> Schema -> table 순서로 하나씩 열어줘야 함

-- 2.1 DB에 접속할 수 있는 권한
grant connect on database sesac_db to reader, writer;

-- 2.2 스키마를 사용할 수 있는 권한
grant usage on schema cafe to reader, writer;

-- 2.3 테이블 권한
grant select on all tables in schema cafe to reader;
grant select, insert, update on all tables in schema cafe to writer;


alter default privileges in schema cafe grant select on tables to reader;
alter default privileges in schema cafe grant select, insert, update on tables to writer;