/* =====================================================
   finance 스키마 : 금융 앱 가입 퍼널 데이터 (실습용 합성 데이터)
   -----------------------------------------------------
    퍼널:
        - 고객이 목표까지 가는 과정을 단계로 나누고, 단계마다 몇 명이 남고 빠지는지 보는 분석방법
        - 뒤로 갈수록 인원이 줄어 깔때기 모양이 된다고 해서 붙은 이름

   가입 흐름
   가입시작 → 약관동의 → 본인확인 → 계좌개설 → 첫입금 → 첫거래

   1) customers     : 고객 속성 (1행 = 고객 1명)
      - customer_id(PK), signup_channel(가입 채널: 광고, 검색, 추천 등),
        age_band, device_os(가입기기 os), app_version(가입 당시 앱 버전),
        region, joined_at

   2) funnel_steps  : 가입 단계 기준표 (1행 = 단계 1개)
      - step_no(PK, 단계 순서), step_name

   3) signup_events : 가입 이벤트 로그 (1행 = 단계 시도 1건)
      - event_id(PK), customer_id, step_name, event_ts
      - status      : 각 단계의 성공 / 실패 / 취소
      - fail_reason : 실패·취소 사유
      - amount      : 금액(원), 첫입금·첫거래 성공 건

   테이블 관계
   - customers.customer_id  (1) : (N) signup_events.customer_id
   - funnel_steps.step_name (1) : (N) signup_events.step_name

   ※ 한 고객이 같은 단계를 여러 번 시도할 수 있음
     → 이벤트 수 ≠ 고객 수 : COUNT(*)와 COUNT(DISTINCT customer_id) 구분
   ===================================================== */

-- 1. 퍼널 단계별 성공 고객 수와 전환 비율 (cte + window)
set search_path to finance;

select * from funnel_steps;
select * from signup_events;

-- 1.1 성공한 고객들만 남기기
select customer_id, step_name, status
from signup_events
where status = '성공';

select f.step_no,
	f.step_name,
	count(distinct e.customer_id) as 성공_고객수
from funnel_steps f
left join signup_events e
	on e.step_name = f.step_name
	and e.status = '성공'  -- 여기서 걸러줘야 null 포함한 취소 행들도 다 남음!!
group by f.step_no
order by f.step_no;

-- 1.2 위의 테이블에서 전환 비율 계산: 전환율은 분자부터 테이블을 생성 후, 분모 테이블을 cte와 window로 생성
with success as (
	select f.step_no,
		f.step_name,
		count(distinct e.customer_id) as 성공_고객수
	from funnel_steps f
	left join signup_events e
		on e.step_name = f.step_name
		and e.status = '성공'
	group by f.step_no
	order by f.step_no
)
select step_no, step_name, 성공_고객수,
	round(100.0 * 성공_고객수 / lag(성공_고객수) over (order by step_no), 1) prev -- 직전 단계 대비 전환율
from success
order by step_no;

-- 2. 채널별로 계좌개설에 성공한 고유 고객 비중
-- 분모: 특정 채널 내에서의 모든 고객
-- 분자: 계좌개설에 성공한 고객

-- 2.1 분자 생성
select distinct customer_id, step_name, status
from signup_events
where step_name = '계좌개설' and status = '성공';

-- 2.2 분모에 분자 붙이기
with success as (
	select distinct customer_id, step_name, status
	from signup_events
	where step_name = '계좌개설' and status = '성공'
)
/*
select c.customer_id, c.signup_channel, s.customer_id, s.step_name, s.status
from customers c
left join success s on s.customer_id = c.customer_id; 	  -- 비율 구하는건 웬만하면 left join
*/
select c.signup_channel,
	count(*) 채널별_고객수,
	count(s.customer_id) 계좌개설_성공_고객수,
	round(100.0 * count(s.customer_id) / count(*)) 비중
from customers c
left join success s on s.customer_id = c.customer_id
group by c.signup_channel
order by 계좌개설_성공_고객수 desc;

-- 3. 단계별 실패 사유가 가장 많은 상위 2행까지만 조회
-- 출력 칼럼: step_name, 순위, 실패사유
