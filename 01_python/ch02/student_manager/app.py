from score_pkg.data import students
from score_pkg import stats, grade, report as rp

def main():
    print("=== 학생 성적 관리 ===\n")

    # 1. 학생별 성적표
    for name in students:
        scores = students[name]
        total = stats.calc_total(scores)
        average = stats.calc_average(scores)
        level = grade.get_grade(average)
        weak = grade.find_weak_subjects(scores)
        rp.print_student_report(name, scores, total, average, level, weak)

    # 2. 평균 순위
    print()
    rp.print_ranking(stats.calc_ranking(students))

    # 3. 과목별 평균
    print("=== 과목별 평균 ===")
    for subject in ['수학', '영어', '과학']:
        rp.print_subject_average(subject, stats.calc_subject_average(students, subject))


if __name__ == "__main__":
    main()