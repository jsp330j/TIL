# 1. module 실행 후 import 해보기
print("calc 모듈을 import했습니다.")
print("모듈이 수정되었습니다.")

# 2. 변수 생성 및 import
name = 'calculator'

# 3. 함수 정의 및 import
def add(a, b):
    return a + b

def sub(a, b):
    return a - b

# 4. __name__ 확인
print(f"calc 모듈 이름: {__name__}")  # 스크립트 자체를 실행시켜 출력 결과 확인해보기

# 5. __name__ 변수 활용: 현재 모듈에서 작성된 소스코드가 잘 실행되는지 테스트해보기 위함
if __name__ == "__main__":
    print(add(1,2))
    print(name)