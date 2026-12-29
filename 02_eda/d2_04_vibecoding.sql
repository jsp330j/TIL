-- Part 4. AI와 쿼리 생성
-- -------------------------------------------
set search_path to commerce;

-- 1. 프로모션 유형별 주문 수와 할인금액 합
-- tables: orders, promotions
-- 프롬프트:
/*
orders 테이블과 promotions 테이블을 통해, 프로모션 유형별 주문 수와 할인금액 합을 조회할 수 있는 PostgreSQL 쿼리를 작성해줘.
출력할 컬럼: promotion_id, promotion_name, order_count, total_disc_amount
*/
select * from promotions;

SELECT
    p.promo_id,
    p.promo_name,
    COUNT(o.order_id) AS order_count,
    coalesce(SUM(o.discount_amount),0) AS total_disc_amount
    -- coalesce(값1, 값2, ...): 왼쪽 값 기준으로 null 값이면 오른쪽 값 반환
FROM promotions AS p
LEFT JOIN orders AS o
    ON p.promo_id = o.promo_id
GROUP BY
    p.promo_id,
    p.promo_name
ORDER BY
    p.promo_id;

-- Q2. 지역별(customers) 완료(orders) 주문 수 상위 5개 지역
-- 프롬프트:
/*
customers 테이블과, orders 테이블을 통해, 지역(region)별 '완료(status)' 주문 수 상위 5개 지역을 조회할 수 있는 쿼리를 작성해줘.
조회할 컬럼명: 지역, 주문수
*/
SELECT
    c.region AS 지역,
    COUNT(o.order_id) AS 주문수
FROM customers AS c
INNER JOIN orders AS o
    ON c.customer_id = o.customer_id
WHERE o.status = '완료'
GROUP BY
    c.region
ORDER BY
    COUNT(o.order_id) DESC
LIMIT 5;

-- Q3. 상품 카테고리별 판매 수량 합
-- table: products, order_items
-- 프롬프트:
/*
products, order_items 테이블을 통해, 상품 카테고리(category)별 판매 수량(quantity) 합을 조회할 수 있는 쿼리를 작성해줘.
조회할 컬럼명: 카테고리, 판매_수량
*/
SELECT
    p.category AS 카테고리,
    SUM(oi.quantity) AS 판매_수량
FROM products AS p
INNER JOIN order_items AS oi
    ON p.product_id = oi.product_id
GROUP BY
    p.category
ORDER BY
    SUM(oi.quantity) DESC;