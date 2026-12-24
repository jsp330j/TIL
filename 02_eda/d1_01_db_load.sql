--1. DB 생성
-- create database cafe;

-- 2. 스키마 생성
create schema if not exists cafe;
set search_path to cafe;

-- 3. 테이블 생성
create table menus (
	menu_id integer primary key, -- 기본키: 행을 구별하는 식별자. not null + unique 자동 적용
	menu_name VARCHAR(50) not null unique,
	category VARCHAR(20) not null,
	price integer not null check (price > 0)
);

create table orders (
	order_id integer generated always as identity primary key, -- 1,2,3... 자동 번호 생성
	menu_id integer not null references menus (menu_id),
	quantity integer not null default 1 check (quantity > 0),
	ordered_at timestamp not null default now()
);

-- 4. 데이터 생성
-- 부모테이블의 데이터 먼저 생성
insert into menus (menu_id, menu_name, category, price) values
	(1, '아메리카노', '커피', 4000),
	(2, '카페라떼', '커피', 4500),
	(3, '바닐라라떼', '커피', 5000),
    (4, '레몬에이드', '음료', 5500),
    (5, '치즈케이크', '디저트', 6500),
    (6, '초코쿠키', '디저트', 3000);

-- 자식 데이터 생성: order_id는 자동생성으로 사용자가 직접 입력 시 에러 발생
insert into orders (menu_id, quantity, ordered_at) values
	(1, 2, '2026-11-02 08:40:00'),
	(2, 1, '2026-11-02 09:15:00'),
    (5, 1, '2026-11-02 14:05:00'),
    (1, 1, '2026-11-03 08:55:00'),
    (4, 3, '2026-11-03 13:20:00'),
    (3, 2, '2026-11-04 10:10:00'),
    (6, 4, '2026-11-04 15:30:00'),
    (1, 3, '2026-11-05 08:35:00'),
    (2, 2, '2026-11-05 09:45:00'),
    (5, 2, '2026-11-05 16:00:00');

-- 5. 데이터 생성 확인: 일부러 에러내가면서 들어가면 안될 값 안 들어가는지 확인
insert into menus values (7, '아메리카노', '커피', 4000);
insert into orders (menu_id, quantity) values (99, 1);
insert into orders (menu_id, quantity) values (1, 0);