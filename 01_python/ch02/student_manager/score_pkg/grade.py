# 판정 모듈: 계산된 숫자를 보고 등급, 보충 과목을 판단

# 1. 학생 한 명의 평균 점수를 기준으로 등급 판정
def get_grade(average: float) -> str:
    if average >= 90:
        return "A"
    elif average >= 80:
        return "B"
    elif average >= 70:
        return "C"
    elif average >= 60:
        return "D"
    else:
        return "F"

# 2. 기준 점수 미만인 과목을 리스트로 반환
def find_weak_subjects(scores: dict, standard: int = 80) -> list[str]:
    weak = []
    for subject in scores:
        if scores[subject] < standard:
            weak.append(subject)
    return weak
