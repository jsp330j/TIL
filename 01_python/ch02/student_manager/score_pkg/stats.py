# 통계 모듈: 점수를 계산해서 숫자로 반환 (출력 X)

# 1. 학생 한 명의 총점을 계산
def calc_total(scores: dict) -> int:
    total = 0
    for subject in scores:
        total += scores[subject]
    return total

# 2. 학생 한 명의 성적 평균: 총점 / 과목 개수
def calc_average(scores: dict) -> float:
    return calc_total(scores) / len(scores)

# 3. 특정 과목의 전체 학생 평균: 한 과목 총합 / 학생 수
def calc_subject_average(students: dict, subject: str) -> float:
    total = 0
    for name in students:
        total += students[name][subject]
    return total / len(students)

# 4. 평균 순으로 내림차순 리스트 반환
def calc_ranking(students: dict) -> list[tuple[str, float]]:
    result = []
    for name in students:
        result.append((name, calc_average(students[name])))
    return sorted(result, key=lambda x: x[1], reverse=True)




if __name__ == '__main__':
    test = {'수학': 80, '영어': 90}
    print('총점:', calc_total(test))
    print("평균:", calc_average(test))