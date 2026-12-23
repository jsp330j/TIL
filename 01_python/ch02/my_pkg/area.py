print(f"area 모듈 이름: {__name__}")

PI = 3.14   # 상수는 대문자로 변수명 선언 (한 번 정해두면 프로그램이 도는 동안 바뀌지 않는 값)

def circle(radius):
    return radius**2 * PI

def square(length):
    return length**2

