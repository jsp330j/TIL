-- Part 0. 환경 점검
-- -----------------------------------------------------------
select current_user, current_database(); --접속한 계정과 DB 확인

select table_schema, table_name
from information_schema.tables
where table_schema in ('commerce', 'finance')
order by table_schema, table_name; -- 조회할 수 있는 테이블 목록

-- -----------------------------------------------------------
-- Part 1. select, where
-- -----------------------------------------------------------
-- 1.1 select: products 테이블의 모든 컬럼, 데이터 조회

set search_path to commerce;
select * -- select: 컬럼 선택 쿼리
from products; -- from: 테이블 선택 쿼리

-- 1.2 select: 필요한 열만, 별칭과 함께 조회
-- 상품명만 조회
select product_name 제품명, price as 판매가 -- as는 생략 가능
from products;

-- 1.3 select: 데이터 개수 조회
select count(*)
from products;

-- 1.4 select: 상위 5개의 데이터만 조회(limit)
select *
from products
limit 5;

-- 1.5 DISTINCT: 범주형 데이터를 가진 컬럼에서 고유한 그룹(범주)을 확인
select * from orders;
select distinct channel
from orders;
select DISTINCT status
from orders;

-- 1.6 정렬: 특정 칼럼 기준 오름차순, 내림차순 정렬
select * from products;
select product_name as 상품명,
	category as 카테고리,
	price as 가격
from products
order by 가격 desc;

-- 1.7 where: 조건 걸기
-- 2026년 3월 완료 주문 중 결제 금액이 10만원 이상인 데이터만
select * from orders;
select * 
from orders
where status = '완료'
	and paid_amount >= 100000
	and order_ts >= '2026-03-01'
	and order_ts < '2026-04-01';

select count(*) as 주문_수
from orders
where status = '완료'
	and paid_amount >= 100000
	and order_ts >= '2026-03-01'
	and order_ts < '2026-04-01';

-- 1.8 NULL: 결측치 다루기
-- 프로모션이 붙은 주문인지 아닌지 확인
select * from orders;

select distinct promo_id from orders;

select order_id, promo_id, paid_amount, discount_amount
from orders
where promo_id = null; -- null은 모르는 값이라서 '='로 비교 불가

select order_id, promo_id, paid_amount, discount_amount
from orders
where promo_id is null; -- is는 객체가 맞는지를 비교

select count(*)
from orders
where promo_id is null;

-- PR01
select count(*)
from orders
where promo_id <> 'PR01';
	-- <>: null행을 결과에서 제외
	-- 프로모션이 붙은 주문 중 PR01이 아닌 주문의 개수

select count(*)
from orders
where promo_id <> 'PR01' or promo_id is null;
	-- 위와 동일하되, null까지 포함

-- Q1. 가격이 비싼 상품 5개 조회 (동점이면 product_id 순으로 정렬)
select product_name, price
from products
order by price desc, product_id
limit 5;

-- Q2. 2026-01-01 이후 가입한 우수 또는 VIP 고객 수
-- grade in ('우수', 'VIP')
select * from customers;
select count(*) as 고객수
from customers
where joined_at >= '2026-01-01' and grade in ('우수', 'VIP')

-- Q3. 상품명이 200ml로 끝나는 상품 수
select * from products;
select count(*) as 상품수
from products
where product_name like '%200ml';

select product_name
from products
where product_name like '%200ml';