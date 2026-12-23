# 출력 모듈: 받은 값을 보기 좋게 출력만 함

# 1. 학생 한 명의 성적표 출력 (반환 X)
def print_student_report(
        name: str,
        scores: dict,
        total: int,
        average: float,
        grade: str,
        weak: list[str]
):
    # 1. 이름 출력
    print(f"[{name}]")

    # 2. 성적 요약본 (총점, 평균, 등급) 출력
    for subject in scores:
        print(f"    {subject}: {scores[subject]}점")
    print (f"    총점: {total} / 평균: {average:.1f}점 / 등급: {grade}")

    # 3. 기준 미달 과목 출력
    if len(weak) == 0:
        print("    보충 과목: 없음")
    else:
        print(f"    보충 과목: {", ".join(weak)}")


# 2. stats.calc_ranking에서 반환된 list를 전달하여 학생의 성적 평균 기준 순위 출력
def print_ranking(ranking: list[tuple[str, float]]):
    print("=== 평균 순위 ===")
    for rank, (name, average) in enumerate(ranking, start=1):
        print(f"{rank}위 {name}: {average:.1f}점")

# 3. 과목 평균 출력
def print_subject_average(subject: str, average: float):
    print(f"{subject} 평균: {average:.1f}점")