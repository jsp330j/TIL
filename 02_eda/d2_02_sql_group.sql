-- Part 2. 집계 / GROUP BY / HAVING
-- --------------------------------------------------
set search_path to commerce; --여기서만 조회할거라는 뜻으로 스키마 세팅 -> 앞으로 테이블명 앞에 commerce. 안 붙여도 됨

-- 2.1 count: 데이터 개수 확인
-- 전체 데이터 개수, 주문건 중 promo가 진행된 건수, 고객 수 확인
select * from orders;

select count(*) from orders; -- null값 포함
select count(promo_id) from orders; -- null값 제외

select count(*) from customers; -- 가입한 모든 고객 수
select count(distinct customer_id) from orders; -- 주문한 적이 한 번 이상인 고객 수

select count(*) as 전체_주문_수,
	count(promo_id) as 프로모_진행_수,
	count(distinct customer_id) as 주문_고객_수
from orders;

-- 2.2 SUM, AVG, 중앙값
select * from orders;
select sum(paid_amount) as 합계,
	round(avg(paid_amount), 1) as 평균,
	PERCENTILE_CONT(0.5) within group (order by paid_amount) as 중앙값,
	min(paid_amount) as 최소,
	max(paid_amount) as 최대
from orders;
