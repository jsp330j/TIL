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

-- 2.3 GROUP BY: 그룹별로 집계
-- 주문 상태별로 데이터 개수를 세어보자
select status, count(*)
from orders
group by status
order by count(*) desc;

select status, round(avg(paid_amount))
from orders
group by status;

-- 2.4 비율과 분모
-- status별 데이터 개수와 전체 주문 개수 대비 비율 확인
select count(*) from orders;

select status, count(*),
	round(100.0 * count(*) / 23493, 1) as 비율
from orders
group by status;

-- 2.5 여러 컬럼 그룹핑
select * from orders;
select distinct channel from orders;

select channel, status, round(avg(paid_amount),1)
from orders
group by channel, status
order by channel, status;

-- 2.6 HAVING: 묶은 뒤 조건 걸기
select distinct promo_id
from orders;

-- where: 프로모션이 적용된 주문만 조회
select promo_id, count(*)		-- 4
from orders						-- 1
where promo_id is not null		-- 2: 그룹핑 전에 조건을 먼저 건다
group by promo_id				-- 3
order by count(*) desc;			-- 5

select promo_id, count(*)		-- 4
from orders						-- 1
where promo_id is not null		-- 2
group by promo_id				-- 3
having count(*) >= 100			-- 5: 그룹핑 후 결과 데이터에서 다시 조건을 건다
order by count(*) desc;			-- 6

-- Q1. 우리 플랫폼의 전체 고객 수, 연령층 데이터가 존재하는 데이터 개수, 서로 다른 연령층 수
select * from customers;

select count(*) as 테이블_전체행수,
	count(age_band) as null제외_데이터수,
	count(distinct age_band) as 서로_다른_연령층_수
from customers;

-- Q2. 채널별 주문 수, 평균 결제 금액, 중앙값 결제 금액 (주문 수 기준 내림차순)
select * from orders;

select
	channel,
	count(*) as 주문_수,
	round(avg(paid_amount), 1) as 평균,
	PERCENTILE_CONT(0.5) within group (order by paid_amount) as 중앙값
from orders
group by channel
order by 주문_수 desc;

-- Q3. 월별 주문 수와 결제 금액 합
select * from orders;

select order_ts, count(*)
from orders
group by order_ts;

select
	substr(order_ts, 1, 7) as 월,
	count(*) as 주문_수,
	sum(paid_amount) as 합계
from orders
group by 월 -- substr(문자열, 시작위치, 길이)
order by 월;

-- Q4. 주문수가 200건 이상인 프로모션
select
	promo_id,
	count(*) as 주문수
from orders
where promo_id is not null
group by promo_id
having count(*) >= 200
order by 주문수 desc, promo_id;