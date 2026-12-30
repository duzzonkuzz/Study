

<details>
<summary><b>Java</b></summary>

<details>
<summary>01. 자바 실행 원리와 JVM (10.12)</summary>

#### 실행 과정

```
소스 코드(.java) → [javac] 컴파일 → 바이트코드(.class) → [JVM] 실행
```

바이트코드는 OS가 아니라 JVM이 실행하기 때문에, JVM만 있으면 Windows, Mac, Linux 어디서든 같은 .class 파일이 실행된다. (Write Once, Run Anywhere)

#### 소스 코드와 바이트코드

- 소스 코드(.java): 개발자가 직접 작성하는 코드. 사람이 읽을 수 있다.
- 바이트코드(.class): javac가 소스 코드를 변환한 결과물. JVM 전용 중간 언어로, 사람이 직접 작성하거나 수정하지 않는다.

#### JDK / JRE / JVM

JDK ⊃ JRE ⊃ JVM

- JVM: 바이트코드를 실행하는 가상 머신
- JRE: JVM + 기본 라이브러리 (실행 전용)
- JDK: JRE + 개발 도구(javac 등) → 개발자는 JDK를 설치한다

#### JVM 구조

JVM은 크게 세 부분으로 나뉜다.

**1) 클래스 로더**

.class 파일을 메모리로 불러온다. 실행 전 준비 단계.

**2) 런타임 데이터 영역**

프로그램이 실행되는 동안 쓰는 메모리 공간. 변수 같은 데이터가 여기 저장된다.

- Method Area: 클래스 정보, static 변수
- Heap: new로 만든 객체, 인스턴스 변수
- Stack: 메소드 호출 정보, 지역 변수, 매개변수

**3) 실행 엔진**

- 인터프리터: 바이트코드를 한 줄씩 기계어로 바꿔서 바로 실행한다. 시작은 빠르지만 반복되는 코드도 매번 번역해서 느리다.
- JIT 컴파일러: 자주 실행되는 코드를 통째로 기계어로 바꿔 저장해두고 재사용한다. 인터프리터의 속도 문제를 보완한다.
- 가비지 컬렉터(GC): 더 이상 쓰지 않는 메모리를 자동으로 정리한다.

</details>

<details>
<summary>02. 변수 (10.13)</summary>

#### 변수

값을 저장하는 메모리 공간에 붙인 이름. 프로그램이 실행되는 동안 값을 기억해두고 계속 바꿔 쓰기 위해 사용한다.

```java
int hp;        // 선언
hp = 100;      // 초기화 (처음으로 값을 넣는 것)
int mp = 50;   // 선언 + 초기화
```

#### 변수의 종류

| 종류 | 선언 위치 | 저장 영역 | 소멸 |
|---|---|---|---|
| 인스턴스 변수 (멤버 변수) | 클래스 안, 메소드 밖 | Heap | 객체를 더 이상 안 쓰면 GC가 정리 |
| 정적 변수 (static) | 클래스 안, 메소드 밖 | Method Area | 프로그램 종료 시 |
| 지역 변수, 매개변수 | 메소드 안 | Stack | 메소드가 끝나면 자동 삭제 |

#### 클래스 기본 구조

```java
package com.example;              // 클래스의 위치 지정
import java.util.Scanner;         // 다른 클래스를 가져올 때 사용

public class Player {
    String name;                  // 인스턴스 변수 (멤버 변수)
    static int count;             // 정적 변수 - 다른 클래스에서 Player.count로 사용 가능

    public Player() { }           // 생성자

    void attack() { }             // 메소드

    public static void main(String[] args) {
        int hp = 100;             // 지역 변수 - main 안에서만 사용 가능
    }
}
```

#### 메모리와 DB

- 메모리(RAM): 실행 중 사용하는 공간. 빠르지만 프로그램이 끝나면 사라진다. 변수가 저장되는 곳.
- DB / 하드: 오래 보관하는 공간. 꺼져도 남는다.

</details>

<details>
<summary>03. 자료형 (10.13)</summary>

#### 기본형

자료형에 따라 차지하는 메모리 크기가 다르다.

| 종류 | 자료형 | 크기 | 비고 |
|---|---|---|---|
| 정수 | byte | 1byte (8bit) | 네트워크, 파일 |
| | short | 2byte | |
| | int | 4byte | 정수 기본 |
| | long | 8byte | 금융, AI, 데이터 분석. 값 뒤에 L |
| 실수 | float | 4byte | 값 뒤에 f |
| | double | 8byte | 실수 기본 |
| 문자 | char | 2byte | 유니코드 |
| 논리 | boolean | 1byte | true / false |

```java
long money = 10000000000L;   // 소문자 l도 되지만 숫자 1이랑 헷갈려서 대문자로 쓴다
float pi = 3.14f;            // f 안 붙이면 double로 인식돼서 에러
double rate = 3.14;
char grade = 'A';            // 문자 1개는 작은따옴표
String name = "Java";        // 문자열은 큰따옴표, String 사용
```

#### 참조형

- 기본형을 제외한 나머지: 클래스(String 등), 배열, 인터페이스
- 값 자체가 아니라 객체가 있는 위치(주소)를 저장한다.
- 문자열은 기본형이 아니라 String을 사용한다.

</details>

<details>
<summary>04. 식별자와 명명 규칙 (10.13)</summary>

#### 식별자

변수, 클래스, 메소드, 인터페이스, 배열에 붙이는 이름.

#### 규칙 (어기면 에러)

- 숫자로 시작할 수 없다. (`1st` X, `st1` O)
- 대소문자를 구분한다. (`age`와 `Age`는 다른 이름)
- 특수문자는 `_`와 `$`만 사용 가능하다.
- 공백을 넣을 수 없다.
- 키워드(int, class 등)는 사용할 수 없다.

#### 개발자 약속

- 변수: 소문자로 시작, 단어가 두 개면 두 번째 단어 첫 글자를 대문자로 (`myAge`)
- 클래스: 대문자로 시작 (`Scanner`)
- 메소드, 배열: 소문자로 시작
- 상수: 전부 대문자 (`MAX_HP`)

</details>

<details>
<summary>05. 키보드 입력 - Scanner (10.13)</summary>

```java
import java.util.Scanner;

Scanner scan = new Scanner(System.in);
int a = scan.nextInt();   // 입력한 정수를 a에 저장
```

- Scanner는 java.util에 있어서 import가 필요하다.

</details>

<details>
<summary>06. 연산자 (10.14)</summary>

#### 연산 우선순위

| 순위 | 연산자 |
|---|---|
| 1 | `( )` |
| 2 | `++` `--` `!` |
| 3 | `*` `/` `%` |
| 4 | `+` `-` |
| 5 | `<` `>` `<=` `>=` |
| 6 | `==` `!=` |
| 7 | `&&` |
| 8 | `\|\|` |
| 9 | `=` `+=` `-=` |

- 우선순위가 같으면 왼쪽부터 계산한다. (대입 연산자만 오른쪽부터)
- 헷갈릴 때는 괄호로 순서를 명확하게 하는 게 좋다.

```java
int a = 5 + 3 * 2;     // 11
int b = (5 + 3) * 2;   // 16
```

#### 증감 연산자 (전위 / 후위)

++는 1 증가, --는 1 감소.

- 전위 `++a`: 먼저 증가시키고 그 값을 사용
- 후위 `a++`: 현재 값을 먼저 사용하고 나중에 증가

```java
int a = 5;
int b = ++a;   // a=6, b=6

int c = 5;
int d = c++;   // c=6, d=5
```

단독으로 쓰면(`a++;` / `++a;`) 결과가 같지만, 다른 연산과 함께 쓰면 결과가 달라진다.

#### 문자열 결합 연산자 (+)

한쪽이라도 문자열이면 더하기가 아니라 이어 붙이기가 되고, 결과는 문자열이 된다.

```java
"점수: " + 100     // "점수: 100"
1 + 2 + "3"        // "33"  (1+2=3 먼저 계산 후 결합)
"1" + 2 + 3        // "123" (처음부터 문자열이라 계속 결합)
```

- 왼쪽부터 순서대로 계산되는 점에 주의
- 문자열에는 -, *, / 사용 불가 (`"10" - 5`는 에러)

#### 논리 연산자

여러 조건을 묶어서 판단할 때 사용한다. 결과는 항상 true 또는 false.

| 연산자 | 의미 | 설명 |
|---|---|---|
| `&&` | AND | 둘 다 true일 때만 true |
| `\|\|` | OR | 하나라도 true면 true |
| `!` | NOT | true와 false를 뒤집음 |

```java
int hp = 30;
int level = 6;

System.out.println(hp > 0 && level >= 6);   // true  (둘 다 참)
System.out.println(hp > 50 || level >= 6);  // true  (하나만 참이어도 됨)
System.out.println(!(hp > 0));              // false (true를 뒤집음)
```

#### 단축 평가 (Short Circuit)

결과가 이미 정해지면 뒤쪽 조건은 계산하지 않는다.

- `A && B`: A가 false면 B는 확인하지 않는다. (어차피 false)
- `A || B`: A가 true면 B는 확인하지 않는다. (어차피 true)

```java
int a = 5;
boolean r = (a > 10) && (++a > 0);   // 앞이 false라 ++a는 실행 안 됨
System.out.println(a);               // 5
```

</details>

<details>
<summary>07. 제어문 (1) 조건문 (10.15)</summary>

#### 제어문

조건에 따라 코드를 다르게 실행하거나, 같은 작업을 반복하거나, 반복을 중단할 때 사용한다.

| 분류 | 문장 | 언제 쓰나 |
|---|---|---|
| 조건문 | if, switch | 조건에 따라 실행할 코드를 고를 때 (예: 회원 / 비회원) |
| 반복문 | for | 반복 횟수가 정해져 있을 때 (예: 화면 출력) |
| | while | 반복 횟수가 정해져 있지 않을 때 (예: DB) |
| | do~while | 조건과 상관없이 반드시 한 번 이상 실행해야 할 때 |
| 반복 제어 | break | 반복을 종료할 때 (예: ESC 누르면 종료) |
| | continue | 특정 부분만 건너뛰고 반복은 계속할 때 |

자주 쓰는 것: if, if~else, for, while, break

#### 조건문 종류

- 단일 조건문: if
- 선택 조건문: if~else
- 다중 조건문: if else / if else

#### 단일 조건문 (if)

```java
if (조건식) {
    // 조건이 true일 때 실행
}
// false면 실행하지 않고 건너뛴다
```

- 조건식은 결과가 반드시 true / false여야 한다. 그래서 비교 연산자, 논리 연산자, 부정 연산자(또는 boolean 변수)를 사용한다.
- 숫자는 조건식으로 쓸 수 없다. (`if (1)`은 에러)

```java
int hp = 0;
if (hp <= 0) {
    System.out.println("게임 오버");
}
```

if를 여러 개 쓰면 각각 독립적으로 검사한다. 앞에서 이미 조건이 맞았어도 뒤에 있는 if까지 전부 검사하기 때문에 느리다.

```java
int score = 85;
if (score >= 90) { System.out.println("A"); }
if (score >= 80 && score < 90) { System.out.println("B"); }
if (score >= 70 && score < 80) { System.out.println("C"); }
// B가 출력된 뒤에도 마지막 if까지 검사한다
```

이렇게 여러 개 중 하나만 고르는 경우에는 다중 조건문을 쓰는 게 낫다.

#### 선택 조건문 (if~else)

조건이 true면 if 블록, false면 else 블록을 실행한다. 둘 중 하나는 반드시 실행된다.

```java
boolean isMember = false;
if (isMember) {
    System.out.println("회원 할인 적용");
} else {
    System.out.println("비회원");
}
```

#### 다중 조건문 (if~else / if~else)

위에서부터 차례로 검사하다가 처음으로 true인 블록 하나만 실행하고 빠져나온다. 전부 false면 else를 실행한다.

```java
int score = 85;
if (score >= 90) {
    System.out.println("A");
} else if (score >= 80) {
    System.out.println("B");   // 여기서 실행하고 끝
} else if (score >= 70) {
    System.out.println("C");
} else {
    System.out.println("F");
}
```

위에서 90 이상은 이미 걸러졌기 때문에 두 번째 조건은 `score >= 80`만 써도 된다.

</details>

<details>
<summary>08. 제어문 (2) switch문 (10.16)</summary>

#### 랜덤 숫자 만들기

```java
int month = (int)(Math.random() * 12) + 1;   // 1~12
```

- Math.random(): 0.0 이상 1.0 미만의 실수
- `* 12` → 0.0 ~ 11.9xx
- `(int)` → 소수점을 버려서 0 ~ 11
- `+ 1` → 1 ~ 12

#### 다중 조건문 예제 (계절)

```java
if (month == 12 || month == 1 || month == 2) {
    System.out.println(month + "월은 겨울입니다.");
} else if (month >= 3 && month <= 5) {
    System.out.println(month + "월은 봄입니다.");
} else if (month >= 6 && month <= 8) {
    System.out.println(month + "월은 여름입니다.");
} else if (month >= 9 && month <= 11) {
    System.out.println(month + "월은 가을입니다.");
} else {
    System.out.println("없는 달입니다.");
}
```

#### switch문

값이 같은지(==)만 비교해서 맞는 case를 실행한다. 범위 비교(>=, <=)가 필요하면 if를 쓴다.

```java
switch (month) {
    case 3: case 4: case 5:
        System.out.println(month + "월은 봄입니다.");
        break;
    case 6: case 7: case 8:
        System.out.println(month + "월은 여름입니다.");
        break;
    case 9: case 10: case 11:
        System.out.println(month + "월은 가을입니다.");
        break;
    case 12: case 1: case 2:
        System.out.println(month + "월은 겨울입니다.");
        break;
    default:
        System.out.println("없는 달입니다.");
}
```

- case를 여러 개 이어 쓰면 그중 하나만 맞아도 실행된다.
- break: switch를 빠져나간다. break가 없으면 그 아래 case 문장까지 이어서 실행된다.
- default: 맞는 case가 없을 때 실행된다. (if문의 else 역할)

#### 화살표 switch (Java 14 이상)

```java
switch (month) {
    case 12, 1, 2 -> System.out.println(month + "월은 겨울입니다.");
    case 3, 4, 5 -> System.out.println(month + "월은 봄입니다.");
    case 6, 7, 8 -> System.out.println(month + "월은 여름입니다.");
    case 9, 10, 11 -> System.out.println(month + "월은 가을입니다.");
    default -> System.out.println("없는 달입니다.");
}
```

- case 값은 쉼표로 묶는다.
- 해당 case만 실행하고 끝나기 때문에 break가 필요 없다.

#### 중괄호 { }

모든 제어문은 { }가 없으면 바로 밑에 있는 문장 1개만 제어한다. 문장이 여러 개면 { }로 묶어야 하고, 1개여도 { }를 쓰는 게 기본이다.

```java
if (hp <= 0)
    System.out.println("게임 오버");   // if에 포함
    System.out.println("다시 시작");   // if와 상관없이 항상 실행
```

#### Scanner 입력 메소드

- 정수: nextInt()
- 실수: nextDouble()
- 논리: nextBoolean()
- 문자열: next() / nextLine()
  - next(): 띄어쓰기 전까지 한 단어
  - nextLine(): 엔터 전까지 한 줄 전체
- 문자(char)를 받는 메소드는 없다. 문자열로 받아서 charAt(0)으로 첫 글자를 꺼낸다.

#### 예제: 입력한 문자 판별

```java
Scanner scan = new Scanner(System.in);
System.out.println("문자 입력");
char c = scan.next().charAt(0);   // 입력한 문자열의 첫 글자

if (c >= 'A' && c <= 'Z') {
    System.out.println(c + " : 대문자");
}
if (c >= 'a' && c <= 'z') {
    System.out.println(c + " : 소문자");
}
if (c >= '0' && c <= '9') {
    System.out.println(c + " : 숫자");
}
if (!((c >= 'A' && c <= 'Z') || (c >= 'a' && c <= 'z') || (c >= '0' && c <= '9'))) {
    System.out.println(c + " : 기타");
}
```

- char는 내부적으로 유니코드 숫자로 저장돼서 >=, <=로 비교할 수 있다. ('A' = 65, 'a' = 97, '0' = 48)
- 마지막 if는 위의 세 조건이 전부 아닐 때 → 기타
- if 4개가 독립적이라 매번 4번 다 검사한다. else if로 바꾸면 맞는 곳에서 바로 끝나고, 마지막은 else 하나로 처리할 수 있다.

</details>

<details>
<summary>09. 제어문 (3) 반복문 (10.19)</summary>

#### for문

```java
for (int i = 1; i <= 10; i++) {
    System.out.print(i + " ");   // 1 2 3 4 5 6 7 8 9 10
}
```

형식: `for (초기식; 조건식; 증감식)`

실행 순서: 초기식 → 조건식 검사 → true면 실행 → 증감식 → 다시 조건식 검사 → ... → false면 종료

- for문 안에서 선언한 변수(i)는 for문이 끝나면 사라진다. 그래서 for문 밖에서 같은 이름으로 다시 선언할 수 있다.
- 반복 횟수를 알 때 주로 사용한다.
- 사용 예: 화면 UI, 배열 처리, 컬렉션 처리 (배열, 컬렉션 = 여러 개의 데이터를 한 번에 저장하는 공간)

#### while문

```java
int i = 1;
while (i <= 10) {
    System.out.print(i + " ");
    i++;
}
```

- 조건이 true인 동안 계속 반복한다.
- 변수는 while문 밖에서 선언하고, 증감식은 안에서 직접 써야 한다. i++를 빼먹으면 조건이 계속 true라서 무한 반복된다.
- 반복 횟수를 모를 때(가변) 주로 사용한다.
- 사용 예: 파일 입출력, 데이터베이스, 네트워크 서버

#### do~while문

```java
i = 1;
do {
    System.out.print(i + " ");
    i++;
} while (i <= 10);   // 끝에 세미콜론 필수
```

- 먼저 실행하고 나중에 조건을 검사한다. 그래서 반드시 1번 이상 실행된다.
- 사용 예: 게임, 로그인 처리 (일단 한 번 입력받고, 틀리면 다시 입력)

while과 do~while 차이 (조건이 처음부터 false인 경우)

```java
int n = 11;

while (n <= 10) {
    System.out.println("while");      // 한 번도 실행 안 됨
}

do {
    System.out.println("do~while");   // 1번 실행됨
} while (n <= 10);
```

#### 정리

| | for | while | do~while |
|---|---|---|---|
| 조건 검사 | 실행 전 | 실행 전 | 실행 후 |
| 최소 실행 횟수 | 0번 | 0번 | 1번 |
| 주로 쓰는 경우 | 반복 횟수를 알 때 | 반복 횟수를 모를 때 | 반드시 1번은 실행해야 할 때 |

참고: print는 줄바꿈 없이 이어서 출력하고, println은 출력한 뒤 줄을 바꾼다.

</details>
<details>
<summary>10. 제어문 (4) break, continue (10.20)</summary>

```java
for (int i = 1; i <= 10; i++) {
    if (i == 5) {
        break;       // 반복문을 완전히 빠져나간다
    }
    System.out.print(i + " ");
}
// 1 2 3 4

for (int i = 1; i <= 10; i++) {
    if (i % 2 == 0) {
        continue;    // 이번 회차만 건너뛰고 다음 반복으로
    }
    System.out.print(i + " ");
}
// 1 3 5 7 9
```

- break: 반복문(또는 switch)을 종료한다. (예: ESC 누르면 종료)
- continue: 아래 문장을 건너뛰고 다음 반복으로 넘어간다. (특정 부분만 제외)
- while에서 continue를 쓸 때 i++가 continue 뒤에 있으면 i가 안 올라가서 무한 반복된다.

</details>

<details>
<summary>11. String (10.20)</summary>

#### String 특징

- 여러 개의 문자를 저장하는 클래스. 문자열은 `""`, 문자는 `''`
- 일반 데이터형처럼 쓰지만 참조형이다.
- final 클래스라서 상속해서 고쳐 쓸 수 없고, 제공하는 메소드를 그대로 사용한다. (표준화)
- 문자열 값 자체도 바뀌지 않는다. toUpperCase(), replace() 같은 메소드는 원본을 바꾸는 게 아니라 새 문자열을 만들어서 돌려준다.

#### 메모리 저장

```
String s = "Java";

  Stack           Heap
 -------        -------
 s: 0x100  ──▶  0x100: "Java"
```

- 변수 s(Stack)에는 주소만 있고, 실제 데이터는 Heap에 있다.
- Heap에 저장은 new로 하고, 해제는 GC가 자동으로 한다. (C는 malloc() / free()로 직접 해제)

#### == 와 equals()

```java
String a = "Java";
String b = "Java";
String c = new String("Java");

a == b        // true   같은 문자열 리터럴은 주소가 같다
a == c        // false  new는 새 메모리 공간을 만든다
a.equals(c)   // true   내용 비교
```

- `==`는 주소 비교, `equals()`는 내용 비교
- 문자열 비교는 항상 equals()를 쓴다. (로그인, 아이디 중복 체크)

#### 메소드 원형 읽는 법

```
char  charAt  (int index)
리턴형  메소드명   매개변수
```

int를 넣으면 char를 돌려준다는 뜻.

#### index

```
H  e  l  l  o     J  a  v  a
0  1  2  3  4  5  6  7  8  9
```

문자열의 index는 0부터 시작한다. (공백도 1칸)

#### 주요 메소드

| 원형 | 기능 |
|---|---|
| `char charAt(int index)` | index 위치의 문자 |
| `int length()` | 문자 개수 |
| `boolean equals(String s)` | 내용이 같은지 |
| `boolean equalsIgnoreCase(String s)` | 대소문자 구분 없이 비교 |
| `boolean contains(String s)` | 포함하는지 |
| `boolean startsWith(String s)` | ~로 시작하는지 |
| `boolean endsWith(String s)` | ~로 끝나는지 |
| `String toUpperCase()` / `toLowerCase()` | 대문자 / 소문자로 변환 |
| `String replace(old, new)` | 문자, 문자열 바꾸기 |
| `String replaceAll(정규식, new)` | 정규식에 맞는 부분 전부 바꾸기 |
| `String substring(int start)` | start부터 끝까지 자르기 |
| `String substring(int start, int end)` | start ~ end-1 자르기 |
| `int indexOf(String s)` | 처음 나오는 위치 (없으면 -1) |
| `int lastIndexOf(String s)` | 마지막으로 나오는 위치 (없으면 -1) |

#### 변환

```java
String ms = "Hello Java";
ms.toUpperCase()               // "HELLO JAVA"
ms.replace('a', 'b')           // "Hello Jbvb"
ms.replace("Java", "Oracle")   // "Hello Oracle"
System.out.println(ms);        // "Hello Java"  원본은 그대로
```

#### replaceAll + 정규식

```java
String s = "ABCD가나다라1234";
s.replaceAll("[가-힣]", "")    // "ABCD1234"      한글 전체 삭제
s.replaceAll("[A-Z]", "")      // "가나다라1234"   대문자 전체 삭제
s.replaceAll("[0-9]", "")      // "ABCD가나다라"   숫자 전체 삭제
s.replaceAll("[^가-힣]", "")   // "가나다라"       한글 빼고 전부 삭제
```

- `[가-힣]` 한글, `[A-Z]` 대문자, `[a-z]` 소문자, `[0-9]` 숫자
- `[^ ]` 괄호 안에 있는 것 제외
- `{1,3}` 1~3번 반복, `\.` 점 문자 그대로
- IP 주소: `[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}` (자바 문자열 안에서는 `\\.`로 쓴다)

#### substring + indexOf

```java
String msg = "hello Java";
msg.substring(6)       // "Java"
msg.substring(0, 5)    // "hello"  (0~4, 끝 번호는 포함 안 함)

String s = "자바.java";
s.substring(s.indexOf(".") + 1)               // "java"  점 다음부터

String path = "c:\\javaDev\\MainClass.java";  // \\는 \ 한 글자
path.substring(path.lastIndexOf("\\") + 1)    // "MainClass.java"  파일명만 추출
```

#### 활용: 웹 크롤링 (Jsoup)

```java
String fd = JOptionPane.showInputDialog("검색어 입력:");
for (int i = 1; i <= 4; i++) {
    Document doc = Jsoup.connect("https://www.genie.co.kr/chart/top200?ditc=D&ymd=20261020&hh=14&rtm=Y&pg=" + i).get();
    Elements title = doc.select("table.list-wrap td.info a.title");   // 제목
    Elements singer = doc.select("table.list-wrap a.artist");         // 가수명

    for (int j = 0; j < title.size(); j++) {
        if (title.get(j).text().endsWith(fd)) {
            System.out.println(title.get(j).text() + "(" + singer.get(j).text() + ")");
        }
    }
}
```

- 지니 차트 1~4페이지를 가져와서 검색어로 끝나는 제목만 출력
- 검색어가 들어간 곡을 전부 찾으려면 endsWith 대신 contains
- Jsoup 라이브러리(jar)를 추가해야 사용할 수 있다.

</details>
<details>
<summary>12. String (2), 메소드 (10.21)</summary>

#### 추가 메소드

| 원형 | 기능 |
|---|---|
| `String trim()` / `strip()` | 좌우 공백 제거 |
| `String valueOf(값)` | 모든 데이터형을 문자열로 변환 |
| `String[] split(String s)` | 지정한 문자로 잘라서 배열에 저장 |
| `String join(구분자, 문자열...)` | 여러 문자열을 하나로 묶기 |
| `String format(형식, 값...)` | 형식에 맞게 문자열 만들기 (printf와 같은 형식) |
| `String concat(String s)` | 문자열 결합 (거의 안 쓰고 + 사용) |

```java
"  Java  ".trim()                        // "Java"
String.valueOf(10)                       // "10"
"red,green,blue".split(",")              // {"red", "green", "blue"}
String.join("-", "2026", "10", "21")     // "2026-10-21"
String.format("%.2f", 3.14159)           // "3.14"
```

- valueOf, join, format은 `String.메소드()`로 호출한다.
- split에 `.`을 쓸 때는 `"\\."`로 써야 한다. (그냥 `"."`은 정규식에서 모든 문자라는 뜻)

#### 메소드

특정 기능을 수행하는 명령문의 집합. 라이브러리는 자바에서 만든 클래스이고, 메소드는 그 클래스의 기능이다.

```java
int add(int a, int b) {    // 리턴형 메소드명(매개변수)
    return a + b;          // 리턴형과 같은 데이터형으로 돌려준다
}

int c = add(10, 20);       // 호출할 때는 리턴형을 빼고 쓴다 → 30
```

- 결과값이 없는 메소드는 리턴형이 void
- 메소드 쓸 때 확인할 것: 어떤 클래스 → 어떤 기능 → 매개변수 → 리턴형 → 호출 방법
- 오버로딩: 이름은 같고 매개변수가 다른 메소드 여러 개 (valueOf(int), valueOf(double) ...)

</details>

<details>
<summary>13. 배열 (10.21)</summary>

#### 배열

같은 데이터형의 데이터 여러 개를 모아서 관리한다. (다른 데이터형을 모으면 클래스, 크기가 변하는 건 컬렉션: ArrayList 등)

- 특징: 연속된 메모리라 index로 접근, 크기 고정(선언 후 변경 불가, 늘리려면 더 큰 배열로 복사), 같은 데이터형만 저장
- 장점: 접근이 빠르다, 구조가 단순하다, 메모리 사용량을 예측할 수 있다
- 단점: 추가 / 삭제가 어렵다, 크게 만들면 메모리 낭비, 유연성이 떨어진다

#### 선언과 초기화

```java
int[] a = {10, 20, 30};        // 선언과 동시에 초기화 (값을 알 때)
int[] b = new int[3];          // 기본값으로 생성 (가장 많이 사용) → {0, 0, 0}
int[] c;
c = new int[]{10, 20, 30};     // 선언 먼저, 초기화는 나중에
```

`int a[]`도 되지만 C 방식이다.

new로 만들면 들어가는 기본값

| int | long | double | char | boolean | String (참조형) |
|---|---|---|---|---|---|
| 0 | 0L | 0.0 | '\u0000' | false | null |

null은 주소가 없다는 뜻이고, null인 상태로 사용하면 NullPointerException이 난다.

#### 메모리

```
int[] arr = {10, 20, 30};

  Stack            Heap
 ---------        ----------------
 arr: 0x200  ──▶  0x200: [10][20][30]
                          0   1   2
```

#### for vs for-each

```java
for (int i = 0; i < arr.length; i++) {     // index로 접근 → 값 변경 가능
    System.out.print(arr[i] + " ");
}

for (int n : arr) {                         // 데이터를 하나씩 꺼낸다 → 출력용
    System.out.print(n + " ");
}

System.out.println(Arrays.toString(arr));   // [10, 20, 30]
```

- 배열 크기는 `arr.length` (String은 `length()`, 배열은 괄호 없음)
- 값을 바꿀 때는 일반 for, 출력만 할 때는 for-each
- Arrays를 쓰려면 `import java.util.Arrays;`

#### 예제: 최대값, 최소값과 위치

```java
int max = arr[0];   // 0이 아니라 첫 번째 값으로 시작해야 한다
int min = arr[0];
for (int n : arr) {
    if (n > max) max = n;
    if (n < min) min = n;
}

for (int i = 0; i < arr.length; i++) {
    if (arr[i] == max) {
        System.out.println("max 위치: " + (i + 1));
        break;      // 처음 찾은 위치에서 종료
    }
}
```

#### 예제: 성적 처리

```java
int[] kor = new int[3];        // int kor1, kor2, kor3 대신
int[] total = new int[3];
double[] avg = new double[3];
char[] score = new char[3];

// 반복문 안에서
total[i] = kor[i] + eng[i] + math[i];
avg[i] = total[i] / 3.0;       // 3.0으로 나눠야 소수점까지 나온다
switch (total[i] / 30) {       // 300점 만점 → 0~10
    case 10, 9 -> score[i] = 'A';
    case 8, 7 -> score[i] = 'B';
    case 6, 5 -> score[i] = 'C';
    case 4, 3 -> score[i] = 'D';
    default -> score[i] = 'F';
}

System.out.printf("%-5d%-5d%-5d%-7d%-7.2f%-5c\n",
        kor[i], eng[i], math[i], total[i], avg[i], score[i]);
```

printf: `%d` 정수, `%f` 실수, `%c` 문자, `-5`는 왼쪽 정렬 5칸, `.2`는 소수점 둘째 자리까지

#### 예제: 로또 (중복 없는 번호)

```java
int[] lotto = new int[6];
for (int i = 0; i < lotto.length; i++) {
    lotto[i] = (int)(Math.random() * 45 + 1);   // 1~45
    for (int j = 0; j < i; j++) {               // 앞에서 뽑은 번호와 비교
        if (lotto[i] == lotto[j]) {
            i--;     // 중복이면 i를 하나 줄여서 같은 자리를 다시 뽑는다
            break;
        }
    }
}
Arrays.sort(lotto);  // 오름차순 정렬
```

</details>
<details>
<summary>16. 문자열 배열 - 파일 데이터 다루기 (10.23)</summary>

movie.txt는 한 줄이 영화 1개이고, 항목은 `|`로 구분돼 있다.

```
1|쇼생크 탈출|드라마|이미지주소|출연진|개봉일|15세 관람가|감독
```

#### 파일 → 배열

```java
FileReader fr = new FileReader("c:\\javaDev\\movie.txt");
StringBuffer sb = new StringBuffer();
int i = 0;
while ((i = fr.read()) != -1) {     // 한 글자씩 읽기, 파일 끝이면 -1
    sb.append((char) i);
}
fr.close();

String[] movies = sb.toString().split("\n");     // 줄 단위 → 영화 1개씩
String[] title = new String[movies.length];
String[] actor = new String[movies.length];

for (int j = 0; j < movies.length; j++) {
    String[] data = movies[j].split("\\|");      // 항목 단위
    title[j] = data[1];
    actor[j] = data[4];
}
```

- 파일 읽기는 try~catch로 감싸야 한다. (파일이 없을 수도 있어서)
- StringBuffer: 문자열을 계속 이어 붙일 때 사용한다. (String에 +=를 하면 매번 새 문자열이 만들어진다)
- 배열 크기는 1938처럼 직접 쓰지 말고 movies.length로

#### 검색

```java
int count = 0;
for (int j = 0; j < actor.length; j++) {
    if (actor[j].contains(ac)) {     // 입력한 배우 이름이 포함된 영화
        System.out.println(title[j]);
        count++;
    }
}
System.out.println("총 출연작은 " + count + "편입니다.");
```

- 같은 index = 같은 영화. 배열 여러 개를 같이 쓸 때는 index for, 배열 하나만 볼 때는 for-each

#### 페이지 나누기

```java
int totalPage = (int) Math.ceil(title.length / 10.0);   // 1938 / 10.0 = 193.8 → 194
int start = (page - 1) * 10;                            // 출력 시작 위치
```

Math.ceil은 올림. 10으로 나누면 정수 나눗셈이라 193이 돼서 마지막 페이지가 사라진다.

</details>

<details>
<summary>17. 정렬 (10.23)</summary>

- 오름차순(ASC): 작은 값 → 큰 값
- 내림차순(DESC): 큰 값 → 작은 값

두 값 바꾸기 (swap)

```java
int temp = arr[i];
arr[i] = arr[j];
arr[j] = temp;
```

#### 선택 정렬

기준 자리(i)와 그 뒤의 값들(j)을 비교한다. 라운드마다 앞자리부터 고정된다.

```
30 20 50 10 40
1 round: 10 30 50 20 40
2 round: 10 20 50 30 40
3 round: 10 20 30 50 40
4 round: 10 20 30 40 50
```

```java
for (int i = 0; i < arr.length - 1; i++) {        // 기준 자리 0 ~ 3
    for (int j = i + 1; j < arr.length; j++) {    // 비교 대상 i+1 ~ 4
        if (arr[i] > arr[j]) {                    // 내림차순은 <
            int temp = arr[i];
            arr[i] = arr[j];
            arr[j] = temp;
        }
    }
}
```

- char 배열도 같은 방식으로 정렬된다. (문자는 유니코드 값으로 비교)
- 수업 코드는 비교할 때마다 바로 교환한다. 원래 선택 정렬은 라운드마다 최소값 위치(minIndex)를 찾아서 1번만 교환한다.

#### 버블 정렬

인접한 두 값끼리 비교한다. 라운드마다 가장 큰 값이 맨 뒤로 가서 뒷자리부터 고정된다.

```
30 20 50 10 40
1 round: 20 30 10 40 50
2 round: 20 10 30 40 50
3 round: 10 20 30 40 50
4 round: 10 20 30 40 50
```

```java
for (int i = 0; i < arr.length - 1; i++) {
    for (int j = 0; j < arr.length - 1 - i; j++) {   // 뒤에 고정된 i개는 빼고 비교
        if (arr[j] > arr[j + 1]) {
            int temp = arr[j];
            arr[j] = arr[j + 1];
            arr[j + 1] = temp;
        }
    }
}
```

| | 선택 정렬 | 버블 정렬 |
|---|---|---|
| 비교 | 기준 자리 vs 뒤의 값들 | 인접한 두 값 |
| 고정 | 앞자리부터 | 뒷자리부터 |
| 시간 복잡도 | O(n²) | O(n²) |

실무에서는 `Arrays.sort(arr)`를 쓴다. (오름차순) 정렬 원리는 면접, 코딩테스트용

</details>

<details>
<summary>18. 1~4장 정리 (10.23)</summary>

#### 자바 → 웹 개발 흐름

- 모든 프로그램의 기본: 변수, 연산자, 제어문
- 데이터 묶기: 배열, 클래스 / 명령어 묶기: 메소드 → 객체 지향
- 그다음: 예외처리, 라이브러리(컬렉션, DB 연동)
- 이후 과정: Oracle → HTML/CSS/JavaScript → JSP → Spring, MyBatis/JPA → Spring AI → AWS 배포

#### 삼항 연산자

```java
String result = (score >= 60) ? "합격" : "불합격";   // 조건이 true면 앞, false면 뒤
```

#### 이중 for: 문자 패턴

```java
for (int i = 0; i < 4; i++) {
    char c = 'A';                 // 줄마다 'A'부터 다시 시작
    for (int j = 0; j < 4; j++) {
        System.out.print(c++);
    }
    System.out.println();
}
```

- c를 바깥 for 안에서 선언 → ABCD가 4줄
- c를 바깥 for 밖에서 선언 → ABCD / EFGH / IJKL / MNOP
- 지역 변수는 선언된 { }가 끝나면 사라진다. 그래서 바깥 for 안에서 선언한 c는 줄마다 새로 만들어진다.

</details>
<details>
<summary>19. 메소드 (10.26)</summary>

#### 메소드 규칙

- 클래스 안에만 만들 수 있고, 메소드 안에 메소드는 못 만든다.
- 한 메소드는 한 가지 기능만 → 재사용, 유지보수, 가독성, 반복 제거
- main에서는 메소드 호출만 하고, 처리는 각 메소드에서 한다.
- 메소드가 끝나면 호출한 위치로 돌아온다.

#### 리턴형 / 매개변수 조합

| 리턴형 | 매개변수 | 예 |
|---|---|---|
| O | O | `String substring(int start)` |
| O | X | `double random()` |
| X (void) | O | `void println(String s)` |
| X (void) | X | `void println()` |

- 리턴형(결과값)은 1개만 돌려줄 수 있다. 여러 개면 배열, 컬렉션, 클래스로 묶어서 돌려준다.
- 매개변수(요청값)는 여러 개 가능. 3개 이상이면 보통 배열이나 클래스로 묶는다.
- return 값은 리턴형과 같은 데이터형으로 쓴다. (long 리턴형에 int 값처럼 더 작은 형은 가능)
- void는 return 생략 가능

#### static vs 인스턴스 메소드

- static 메소드: `클래스명.메소드()` (예: Math.random(), String.valueOf())
- 인스턴스 메소드: 객체를 만든 뒤 `객체명.메소드()` (예: s.length())
- 같은 클래스 안의 static 메소드는 `메소드명()`만으로 호출

#### 지역 변수는 호출할 때마다 새로 만들어진다

```java
static int display() {
    int a = 10;
    a++;
    return a;
}

display();   // 11
display();   // 11
```

#### 예제

```java
// 1~n 합. sum()과 이름은 같고 매개변수만 다름 (오버로딩)
static int sum(int n) {
    int s = 0;
    for (int i = 1; i <= n; i++) {
        s += i;
    }
    return s;
}

// 대문자 → 소문자 ('A'=65, 'a'=97, 차이 32)
static char change(char c) {
    return (char)(c + 32);
}

// 문자열 거꾸로 출력
static void reverse(String msg) {
    for (int i = msg.length() - 1; i >= 0; i--) {
        System.out.print(msg.charAt(i));
    }
}

// 배열을 받아서 최대값 리턴
static int max(int[] arr) {
    int m = arr[0];
    for (int n : arr) {
        if (n > m) m = n;
    }
    return m;
}
```

배열은 참조형이라 메소드에 주소가 넘어간다. 그래서 메소드 안에서 `Arrays.sort(arr)`를 하면 원본 배열도 정렬된다.

#### 예제: 로그인

```java
static boolean isLogin(String id, String pwd) {
    final String MID = "hong";     // final: 값을 바꿀 수 없는 상수
    final String PWD = "1234";
    return id.equals(MID) && pwd.equals(PWD);
}
```

#### 예제: 숫자야구 (기능별로 메소드 분리)

| 메소드 | 기능 |
|---|---|
| `int[] rand()` | 1~9 중 중복 없는 숫자 3개 |
| `int[] userInput()` | 세 자리 입력을 검사하고 배열로 나누기 |
| `int hint(int[] com, int[] user)` | 스트라이크, 볼 계산 후 출력, 스트라이크 수 리턴 |
| `boolean exit(int s)` | 3스트라이크면 true |
| `void process()` | 위 메소드를 순서대로 호출 (게임 진행) |

```java
// 자릿수 나누기
user[0] = input / 100;          // 369 → 3
user[1] = (input % 100) / 10;   // 369 → 6
user[2] = input % 10;           // 369 → 9

// 스트라이크, 볼
for (int i = 0; i < 3; i++) {
    for (int j = 0; j < 3; j++) {
        if (com[i] == user[j]) {
            if (i == j) s++;    // 같은 수, 같은 자리 → 스트라이크
            else b++;           // 같은 수, 다른 자리 → 볼
        }
    }
}
```

- `System.exit(0)`: 프로그램 종료
- 메소드 안에서 자기 자신을 다시 호출하면(재귀 호출) 처음부터 다시 실행된다. 단, 이전 호출이 끝나지 않고 계속 쌓이기 때문에 단순 반복이 목적이면 while이 더 안전하다.

</details>
<details>
<summary>20. 메소드 (2) 활용 (10.27)</summary>

#### 리턴형 고르는 기준

| 결과 | 리턴형 |
|---|---|
| 경우가 2가지 (로그인 성공 / 실패) | boolean |
| 경우가 여러 개 | String |
| 목록 | 배열, 컬렉션 |
| 상세보기 (데이터 여러 개) | 클래스 |
| 나머지 | 기본형 (int, double 등) |

매개변수도 같다. 페이지 변경은 int, 글쓰기나 회원가입처럼 보낼 값이 많으면 클래스로 묶는다.

#### return을 만나면 메소드 종료

```java
static boolean isLogin(String id, String pwd) {
    if (id.equals("admin") && pwd.equals("1234"))
        return true;      // 여기서 메소드 종료
    else
        return false;
}

if (isLogin(id, pwd)) {   // boolean 메소드는 if 조건에 바로 쓸 수 있다
    System.out.println("로그인 되었습니다");
}
```

#### 예제: 배열 통계 메소드

```java
static int hap(int[] arr) {
    int sum = 0;
    for (int n : arr) sum += n;
    return sum;
}

static double avg(int[] arr) {
    return (double) hap(arr) / arr.length;   // 만들어둔 메소드 재사용
}

static int even(int[] arr) {
    int count = 0;
    for (int n : arr) {
        if (n % 2 == 0) count++;              // 홀수는 n % 2 != 0
    }
    return count;
}
```

- max, min은 0이나 110 같은 임의의 값이 아니라 arr[0]으로 시작한다.
- 평균은 10.0 대신 arr.length로 나눠야 배열 크기가 바뀌어도 맞다.

</details>

<details>
<summary>21. 클래스 (10.27)</summary>

#### 클래스와 객체

- 클래스: 객체를 만들기 위한 설계도. 직접 만드는 데이터형(사용자 정의 데이터형)
- 객체: 설계도대로 new로 만든 실체

#### 클래스 종류

| 종류 | 구성 | 이름 예 |
|---|---|---|
| 데이터만 | 변수 | VO, DTO |
| 기능만 | 메소드 | DAO, Service, Manager |
| 혼합 | 변수 + 메소드 | |

#### 클래스 구성

```java
class ClassName {
    변수      // 인스턴스 변수: 객체마다 따로 저장 / static 변수: 1개를 모든 객체가 공유
    생성자    // 변수 초기화
    메소드
}
```

#### 예제

```java
class Student {
    String name;
    int hb;        // 학번
    String sex;

    Student(String n, int h, String s) {   // 생성자
        name = n;
        hb = h;
        sex = s;
    }
}

Student hong = new Student("홍길동", 1, "남자");
Student shim = new Student("심청이", 2, "여자");
System.out.println(hong.name);   // 홍길동
System.out.println(shim.name);   // 심청이
```

```
  Stack              Heap
 hong: 0x100  ──▶  0x100: name="홍길동", hb=1, sex="남자"
 shim: 0x200  ──▶  0x200: name="심청이", hb=2, sex="여자"
```

- 생성자: 클래스 이름과 같고 리턴형이 없다. new로 객체를 만들 때 자동으로 호출된다.
- 생성자는 외부에서 받은 값(입력, 파일, DB)으로 변수를 초기화할 때 쓴다.
- 객체마다 Heap에 따로 만들어져서 hong.name과 shim.name은 서로 다른 값이다. 접근은 `객체명.변수`

</details>
<details>
<summary>22. 클래스 (2) 구성요소, 생성자, this (10.28)</summary>

#### 객체 생명주기

생성 `A a = new A();` → 활용 `a.display()` → 소멸 `a = null;` → 메모리 해제 (GC가 자동으로, `System.gc()`는 요청만)

#### 인스턴스 변수 vs static 변수

```java
class A {
    int b;           // 인스턴스 변수: 객체마다 따로
    static int a;    // static 변수: 모든 객체가 1개를 공유
}

A aa = new A();
A bb = new A();
bb.a = 1000;     // aa.a, bb.a, A.a 전부 1000 (같은 메모리)
bb.b = 200;      // aa.b는 그대로 0
```

- static 변수는 `클래스명.변수`로 쓰는 게 원칙
- static 메소드, static 블록 안에서는 인스턴스 변수와 this를 쓸 수 없다. (객체가 없어도 실행되기 때문)

#### 이름이 같으면 지역 변수가 우선

```java
class A {
    static int a = 10;
    static void display() {
        int a = 20;
        System.out.println(a + A.a);   // 20 + 10 = 30
    }
}
```

멤버 변수는 `클래스명.변수`(static)나 `this.변수`(인스턴스)로 구분한다.

#### 클래스 영역에는 선언만

```java
class A {
    int a = 100;     // O 선언하면서 값 설정
    int b;
    b = 100;         // X 에러. 실행문은 메소드, 생성자, 초기화 블록 안에서만
}
```

#### 변수 초기화 방법

1. 명시적 초기화: `int a = 100;`
2. 초기화 블록: 인스턴스 블록 `{ }`는 객체를 만들 때마다, static 블록 `static { }`은 클래스가 처음 로딩될 때 1번
3. 생성자

인스턴스 변수는 명시적 → 초기화 블록 → 생성자 순서로 실행돼서 생성자에서 넣은 값이 최종 값이 된다.

#### 생성자

- 클래스 이름과 같고 리턴형이 없다. (void를 붙이면 일반 메소드가 된다)
- new로 객체를 만들 때 1번만 호출된다.
- 매개변수를 다르게 해서 여러 개 만들 수 있다. (오버로딩)
- 하나도 안 만들면 매개변수 없는 기본 생성자가 자동으로 만들어진다. 단, 생성자를 하나라도 직접 만들면 자동으로 안 만들어진다.
- 쓰임: 변수 초기화, 시작할 때 필요한 기능 (자동 로그인, 서버 연결, DB 연결)

#### this

객체 자기 자신의 주소. 매개변수와 멤버 변수 이름이 같을 때 구분하는 데 쓴다.

```java
class Student {
    int hakbun;
    String name;
    int kor, eng, math;

    Student(int hakbun, String name, int kor, int eng, int math) {
        this.hakbun = hakbun;     // this.hakbun = 멤버 변수, hakbun = 매개변수
        this.name = name;
        this.kor = kor;
        this.eng = eng;
        this.math = math;
    }
}

Student s1 = new Student(1, "홍길동", 90, 90, 90);
Student s2 = new Student(2, "심청이", 70, 70, 70);

Student[] std = {s1, s2};         // 객체도 배열로 묶을 수 있다
for (Student s : std) {
    System.out.println(s.hakbun + " " + s.name + " " + s.kor);
}
```

- s1 안에서 this는 s1, s2 안에서 this는 s2
- 이클립스: 우클릭 → Source → Generate Constructor using Fields로 생성자 자동 생성

#### 상속 맛보기

```java
class A { int a, b; }
class B extends A { }    // B는 A의 변수를 물려받는다
```

B 객체를 만들면 A 부분(super)과 B 부분(this)이 같이 만들어진다.

#### 객체지향 3대 특성

| 특성 | 목적 | 방법 |
|---|---|---|
| 캡슐화 | 데이터 보호 | private + getter / setter |
| 상속 | 재사용, 확장 | extends |
| 다형성 | 기능 추가 / 변경 | 오버로딩, 오버라이딩 |

추상화를 넣어서 4대 특성이라고도 한다.

- 접근지정어: public / protected / default / private
- 제어어: static / final / abstract

</details>
<details>
<summary>23. 영화 관리 프로그램 - 클래스 나누기 (10.29)</summary>

| 클래스 | 역할 |
|---|---|
| Movie | 영화 1개의 데이터 (VO) |
| MovieSystem | 데이터 불러오기 + 기능 (목록, 상세, 검색) |
| Main | 메뉴 출력, 입력 받기 |

#### Movie

```java
@Data              // lombok: getter, setter, toString 등 자동 생성
public class Movie {
    private int mno;
    private String title;
    private String genre;
    private String poster;
    private String actor;
    private String regdate;
    private String grade;
    private String director;
}
```

#### MovieSystem

```java
public class MovieSystem {
    private static Movie[] movies;

    static {    // 클래스가 처음 쓰일 때 1번 실행 → 파일 데이터를 미리 불러온다
        try {
            // 파일 읽기는 16번과 같음 → sb
            String[] lines = sb.toString().split("\n");
            movies = new Movie[lines.length];
            for (int i = 0; i < lines.length; i++) {
                String[] info = lines[i].split("\\|");
                movies[i] = new Movie();
                movies[i].setMno(Integer.parseInt(info[0]));   // 문자열 → 정수
                movies[i].setTitle(info[1]);
                movies[i].setGenre(info[2]);
                movies[i].setPoster(info[3]);
                movies[i].setActor(info[4]);
                movies[i].setRegdate(info[5]);
                movies[i].setGrade(info[6]);
                movies[i].setDirector(info[7]);
            }
        } catch (Exception ex) {
            ex.printStackTrace();
        }
    }

    public Movie[] movieListData() {               // 목록 → 여러 개라 Movie[]
        return movies;
    }

    public Movie movieDetailData(int mno) {        // 상세 → 1개라 Movie
        return movies[mno - 1];                    // 영화 번호 - 1 = index
    }

    public Movie[] moviesFindData(String fd) {     // 검색
        int count = 0;
        for (Movie m : movies) {
            if (m.getTitle().contains(fd)) count++;       // 1) 개수 세기
        }
        Movie[] result = new Movie[count];               // 2) 딱 맞는 크기로 배열 생성
        int i = 0;
        for (Movie m : movies) {
            if (m.getTitle().contains(fd)) result[i++] = m;   // 3) 담기
        }
        return result;
    }
}
```

- 배열은 크기가 고정이라 검색 결과 개수를 먼저 세야 한다. (나중에 배울 ArrayList는 개수를 몰라도 된다)
- 예외처리 3가지: 복구(try~catch), 회피(throws), 발생(throw)

#### Main

```java
MovieSystem ms = new MovieSystem();
while (true) {
    // 메뉴 출력 후 번호 입력
    if (menu == 4) {
        break;
    } else if (menu == 1) {
        for (Movie m : ms.movieListData()) {
            System.out.println(m.getMno() + "." + m.getTitle());
        }
    }
    // 2: movieDetailData(번호), 3: moviesFindData(검색어)
}
```

</details>

<details>
<summary>24. 캡슐화, 접근지정어, 생성자 오버로딩 (10.29)</summary>

#### 접근지정어

| | 같은 클래스 | 같은 패키지 | 다른 패키지 + 상속 | 전체 |
|---|---|---|---|---|
| private | O | | | |
| default | O | O | | |
| protected | O | O | O | |
| public | O | O | O | O |

- 보통 변수는 private, 생성자, 메소드, 클래스는 public
- default는 아무것도 안 쓴 것

#### 캡슐화: getter / setter

```java
class Sawon {
    private int sabun;                    // 밖에서 s.sabun으로 직접 접근 불가

    public int getSabun() {               // 읽기
        return sabun;
    }
    public void setSabun(int sabun) {     // 쓰기
        this.sabun = sabun;
    }
}

s.setSabun(1);
System.out.println(s.getSabun());
```

lombok을 쓰면 변수 위에 `@Getter` `@Setter`, 또는 클래스 위에 `@Data`만 붙여도 자동으로 만들어진다.

#### 제어어

- static: 공통 (모든 객체가 공유)
- final: 마지막. 변수는 값 변경 불가(상수), 메소드는 오버라이딩 불가, 클래스는 상속 불가
- abstract: 구현 없이 선언만 (추상 메소드, 추상 클래스)

순서는 `접근지정어 제어어 데이터형 이름` (예: `public static final int MAX = 100;`)

#### 생성자 오버로딩, this()

```java
class Sawon {
    private int sabun;
    private String name;
    private String dept;

    public Sawon() {                      // 기본값
        sabun = 1;
        name = "홍길동";
        dept = "개발부";
    }
    public Sawon(int sabun, String name) {
        this.sabun = sabun;
        this.name = name;                 // dept는 초기화 안 돼서 null
    }
    public Sawon(String name, String dept) {
        this();                           // 기본 생성자 먼저 실행 → sabun = 1
        this.name = name;
        this.dept = dept;
    }
}

new Sawon();                  // 1 홍길동 개발부
new Sawon(2, "심청이");       // 2 심청이 null
new Sawon("박문수", "영업부"); // 1 박문수 영업부
```

- this(): 같은 클래스의 다른 생성자 호출. 반드시 생성자의 첫 줄에 쓴다.
- 오버로딩 조건: 같은 클래스, 같은 이름, 매개변수 개수나 데이터형이 다름 (리턴형은 상관없음)

</details>
<details>
<summary>25. 상속, 오버라이딩 (10.30)</summary>

#### package, import

- package: 관련된 클래스를 묶는 폴더. 다른 패키지에서 쓰려면 public이어야 한다.
- import: 다른 패키지의 클래스를 가져온다. `java.util.*`은 그 패키지의 클래스 전부

#### 상속 (extends)

공통 변수와 메소드를 부모 클래스에 모아서 재사용한다.

```
사람: 이름, 성별, 나이
학생 extends 사람   → 학번, 전공만 추가
회사원 extends 사람 → 사번, 부서만 추가
```

- 부모 = super 클래스, 자식 = sub 클래스
- 자바는 단일 상속만 가능 (부모는 1개)
- 생성자, 초기화 블록은 상속되지 않는다.
- private은 상속은 되지만 자식에서 직접 못 쓴다. 자식에서 쓰게 하려면 protected
- is-a: 상속 (학생은 사람이다) / has-a: 포함 (클래스 안에 다른 클래스를 변수로 가진다)
- 단점: 객체를 만들 때 부모 부분까지 메모리에 같이 올라가서 무거워진다. 꼭 필요할 때만 쓴다.

#### 오버라이딩

부모 메소드를 자식에서 다시 정의한다.

```java
class Animal {
    int age = 10;
    public void eat() { System.out.println("먹는다"); }
}

class Pig extends Animal {
    int age = 5;
    public void eat() { System.out.println("돼지처럼 먹는다"); }   // 오버라이딩
}

Animal pig = new Pig();          // 부모 타입 변수에 자식 객체 저장 가능
pig.eat();                       // 돼지처럼 먹는다 → 메소드는 실제 객체(Pig) 기준
System.out.println(pig.age);     // 10 → 변수는 선언한 타입(Animal) 기준
```

조건: 상속 관계, 메소드 이름 / 매개변수 / 리턴형 동일, 접근지정어는 같거나 넓게만 (private < default < protected < public)

#### 오버로딩 vs 오버라이딩

| | 오버로딩 | 오버라이딩 |
|---|---|---|
| 의미 | 같은 이름으로 새 메소드 추가 | 부모 메소드를 다시 정의 |
| 위치 | 같은 클래스 | 상속 관계 |
| 매개변수 | 달라야 한다 | 같아야 한다 |
| 리턴형 | 상관없다 | 같아야 한다 |

둘 다 다형성(기능 추가 / 변경)에 해당한다.

</details>

<details>
<summary>26. 음악 차트 프로그램 - 상속 활용 (10.30)</summary>

| 클래스 | 역할 |
|---|---|
| MusicVo | 노래 1개의 데이터 (@Data) |
| Music | 부모. 공통 데이터(musics 배열)와 기능(목록, 제목 검색, 가수 검색) |
| GenieMusic, MelonMusic | 자식. 생성자에서 각 사이트를 크롤링해서 musics를 채운다 |
| UserMain, MusicList | 실행 (콘솔 / 윈도우 화면) |

```java
public class Music {
    public static MusicVo[] musics = new MusicVo[50];

    public MusicVo[] musicListData() { return musics; }
    public MusicVo[] musicSearchT(String title) { ... }    // 23번 영화 검색과 같은 방식
    public MusicVo[] musicSearchS(String singer) { ... }
}

public class MelonMusic extends Music {
    public MelonMusic() {
        // 멜론 차트 크롤링 → musics[i]에 저장
    }
}

Music music = new MelonMusic();             // new GenieMusic()으로 바꿔도 아래 코드는 그대로
MusicVo[] list = music.musicListData();     // 부모에 있는 메소드를 그대로 사용
list = music.musicSearchT(title);
```

- 사이트마다 다른 부분(크롤링)만 자식에, 같은 부분(목록, 검색)은 부모에 둔다.
- 부모 타입 변수로 받아두면 객체만 바꿔서 다른 사이트 데이터를 쓸 수 있다. (다형성)

#### 크롤링 데이터 처리

```java
poster.get(i).attr("src")        // text()는 글자, attr()은 태그 속성 값 (이미지 주소)

String temp = etc.get(i).text(); // 순위 변동 (숫자 + 상승/하강, 또는 유지)
if (temp.equals("유지")) {
    id = 0;
    state = "유지";
} else {
    id = Integer.parseInt(temp.replaceAll("[^0-9]", ""));   // 숫자만 남기기
    state = temp.replaceAll("[^가-힣]", "");                  // 한글만 남기기
}
```

윈도우 화면(MusicList)은 JFrame에 JTable을 붙이고, `model.addRow(배열)`로 한 줄씩 추가한다.

</details>
<details>
<summary>27. 상속 (2) super, 다형성 (11.02)</summary>

#### 재사용 기법

| 방법 | 관계 | 쓰는 경우 |
|---|---|---|
| 포함 | has-a | 변경 없이 그대로 사용 (`JFrame f = new JFrame();`) |
| 상속 | is-a | 변경해서 사용 (`extends JFrame` + 오버라이딩) |

- 모든 클래스는 Object를 자동으로 상속받는다. (최상위 클래스)
- final 클래스는 상속할 수 없다. (String, Math, System 등 표준화된 클래스)
- 상속 장점: 재사용, 유지보수, 신뢰성(이미 검증된 코드) / 단점: 메모리, 속도, 부모를 수정하면 자식도 영향을 받는다

#### 생성자 호출 순서와 super()

```java
class A {
    public A() { System.out.println("A() Call..."); }
}
class B extends A {
    public B() { System.out.println("B() Call..."); }
}

new B();   // A() Call... → B() Call...  (부모 생성자가 먼저)
```

자식 생성자 첫 줄에 `super()`가 자동으로 들어가서 부모 생성자가 먼저 실행된다.

부모에 매개변수 있는 생성자만 있으면 super(...)를 직접 호출해야 한다. (안 하면 컴파일 에러)

```java
class Human {
    String name, sex, address, phone;
    public Human(String name, String sex, String address, String phone) { ... }
}

class Student extends Human {
    int hakbun;
    public Student(String name, String sex, String address, String phone) {
        super(name, sex, address, phone);   // 공통 변수 초기화는 부모 생성자에 맡긴다
    }
}
```

| | this | super |
|---|---|---|
| 변수, 메소드 | 자기 객체 | 부모 객체 |
| 생성자 호출 | this(): 자기 다른 생성자 | super(): 부모 생성자 |

- this(), super()는 생성자 첫 줄에만 쓸 수 있어서 둘 중 하나만 가능
- static 메소드, static 블록에서는 this, super 사용 불가

#### 다형성: 부모 타입 변수 하나로 여러 자식 객체 다루기

```java
동물 animal = null;           // 아직 객체 없음 (주소 없음)
switch (ani) {
    case "개": animal = new 개(); break;
    case "소": animal = new 소(); break;
    case "말": animal = new 말(); break;
}
animal.run();                     // 입력한 동물의 run() → 실행할 때 결정된다 (동적 바인딩)
System.out.println(animal.a);     // 100 (변수는 선언한 동물 타입 기준)
```

- 부모 타입 변수에 자식 객체를 넣을 수 있다. 반대는 안 되고, 형제끼리도 안 된다. (`남자 a = new 여자();` X)
- 부모 타입 변수로는 부모에 있는 멤버만 쓸 수 있다. 자식에만 있는 메소드는 호출 불가
- case에 없는 값을 입력하면 animal이 null인 채로 run()을 호출해서 NullPointerException → default 처리 필요

</details>

<details>
<summary>28. 추상 클래스, 인터페이스 (11.02)</summary>

#### 추상 클래스

공통점을 모아둔 미완성 클래스. 클래스마다 구현이 다른 메소드는 선언만 해두고 상속받은 클래스가 구현한다.

```java
abstract class 도형 {
    String color = "검정색";
    abstract void draw();               // 추상 메소드: 선언만 → 자식이 반드시 구현
    void tick() {                       // 일반 메소드: 그대로 쓰거나 오버라이딩 (선택)
        System.out.println("두께: 5mm");
    }
}

class 원 extends 도형 {
    @Override
    void draw() { System.out.println("원을 그린다"); }
    @Override
    void tick() { System.out.println("두께: 10mm"); }
}

도형 a = new 원();    // new 도형()은 불가
a.draw();
a = new 네모();       // 변수 하나로 여러 도형을 제어
a.draw();
```

- @Override: 오버라이딩한 메소드라는 표시. 이름이나 매개변수가 틀리면 컴파일 에러로 알려준다.
- 이클립스: 클래스 이름의 에러에서 Add unimplemented methods → 추상 메소드 자동 생성
- 활용: 26번 Music → GenieMusic, MelonMusic 구조, DB 연결(오라클, MySQL을 같은 코드로 사용)
- 단점: 단일 상속만 가능, 추상 메소드를 추가하면 모든 자식 클래스를 수정해야 한다

#### 인터페이스

추상 클래스를 보완한 것. implements로 여러 개를 동시에 구현할 수 있다.

```java
interface A {
    int MAX = 10;          // 자동으로 public static final (상수)
    void display();        // 자동으로 public abstract
}

class B implements A, C {  // 여러 개 구현 가능
    public void display() { ... }
}
```

| | 추상 클래스 | 인터페이스 |
|---|---|---|
| 키워드 | extends | implements |
| 상속 | 1개만 | 여러 개 |
| 변수 | 일반 변수 가능 | 상수만 |
| 메소드 | 추상 + 일반 | 추상 (Java 8부터 default 메소드 가능) |
| 접근지정어 | 자유 | public (생략해도 자동) |

공통점: new로 직접 객체를 만들 수 없고, 관련된 클래스를 하나의 타입으로 묶어서 관리한다.

#### 익명 클래스, 람다

```java
Runnable r = new Runnable() {     // 이름 없는 클래스로 바로 구현
    @Override
    public void run() {
        System.out.println("쓰레드 실행");
    }
};

Runnable rr = () -> System.out.println("쓰레드 실행");   // 람다: 메소드 1개짜리 인터페이스를 짧게
```

윈도우 이벤트, 쓰레드, 네트워크에서 자주 쓴다.

</details>
<details>
<summary>29. 인터페이스 (2) (11.03)</summary>

#### 여러 클래스를 한 이름으로 관리

```java
List list = new ArrayList();   // List는 인터페이스라 new List()는 불가
list = new LinkedList();       // 구현 클래스만 바꿔 끼우면 나머지 코드는 그대로
list = new Vector();
```

클래스끼리 직접 묶이지 않아서(결합성이 낮아서) 유지보수가 쉽다.

#### 구성요소

```java
interface A {
    int MAX = 100;               // 상수 (public static final 자동). 반드시 값을 넣어야 한다
    void display();              // 추상 메소드 (public abstract 자동)
    default void print() { }     // default 메소드: 구현된 메소드 (Java 8)
    static void info() { }       // static 메소드: A.info()로 호출 (Java 8)
    private void help() { }      // private 메소드: 인터페이스 안에서만 사용 (Java 9)
}
```

default 메소드가 생긴 이유: 인터페이스에 추상 메소드를 추가하면 구현한 클래스가 전부 에러가 난다. 구현된 메소드로 추가하면 기존 클래스는 고칠 필요가 없다.

#### 상속 관계

| 관계 | 키워드 |
|---|---|
| 인터페이스 → 인터페이스 | extends (여러 개 가능: `interface C extends A, B`) |
| 인터페이스 → 클래스 | implements (여러 개 가능) |
| 클래스 → 인터페이스 | 불가 |

```java
class D extends C implements A, B { }   // 상속과 구현을 같이 할 때는 extends가 먼저
```

#### 구현할 때 public 필수

```java
interface A {
    void display();              // 자동으로 public
}

class B implements A {
    public void display() { }    // O
    // void display() { }        // X 에러
}
```

오버라이딩은 접근지정어를 줄일 수 없는데, 인터페이스 메소드는 전부 public이라서 구현 클래스에서도 public을 붙여야 한다.

사용처: 윈도우 이벤트, 쓰레드, 데이터베이스 연결, 웹 / 앱 연동

</details>
<details>
<summary>30. 예외처리 (11.04)</summary>

#### 예외처리란

실행 중에 생길 수 있는 에러에 미리 대비하는 코드. 목적은 비정상 종료 방지

에러를 고치는 게 아니라 건너뛰어서 프로그램이 계속 돌게 하는 것이다.

| | 에러 (Error) | 예외 (Exception) |
|---|---|---|
| 정도 | 심각 (메모리 부족 등) | 가벼움 (파일 없음, 잘못된 입력 등) |
| 코드로 처리 | 불가 | 가능 |

#### Checked vs Unchecked

| | Checked | Unchecked (RuntimeException) |
|---|---|---|
| 검사 시점 | 컴파일할 때 (저장하면 빨간 줄) | 실행할 때 |
| 예외처리 | 필수 (try~catch 또는 throws) | 선택 |
| 원인 | 바깥 (파일, 네트워크, DB) | 코드 실수, 사용자 입력 |
| 예 | java.io, java.net, java.sql | 아래 5가지 |

```
Throwable
 ├ Error
 └ Exception
     ├ IOException, SQLException ...   ← Checked
     └ RuntimeException                 ← Unchecked
         ├ ArithmeticException
         ├ NullPointerException
         ├ NumberFormatException
         ├ ArrayIndexOutOfBoundsException
         └ ClassCastException
```

예외도 전부 클래스다. 에러가 나면 자바가 예외 객체를 만들어서 던지고(`throw new ArithmeticException(...)`), catch가 그 객체를 받는다.

#### 자주 보는 Unchecked 예외

| 예외 | 원인 | 예 |
|---|---|---|
| ArithmeticException | 0으로 나누기 | `10 / 0` |
| NullPointerException | null로 메소드 호출 | `String s = null; s.length();` |
| NumberFormatException | 숫자로 못 바꾸는 문자열 | `Integer.parseInt(" 20")` (공백도 안 됨) |
| ArrayIndexOutOfBoundsException | 배열 범위 초과 | 크기 2인데 `arr[2]` |
| ClassCastException | 잘못된 형변환 | `A a = new A(); B b = (B) a;` |

- Unchecked는 먼저 if로 막고(유효성 검사), 그래도 필요하면 try~catch
- 형변환은 실제 객체가 B일 때만 된다. `A a = new B(); B b = (B) a;`는 정상

#### try ~ catch ~ finally

```java
try {
    // 에러가 날 수도 있는 코드
} catch (ArithmeticException e) {
    // 이 예외가 나면 실행
} catch (Exception e) {
    // 나머지 예외 전부 (부모라서 맨 마지막에)
} finally {
    // 무조건 실행 (파일 닫기, 연결 끊기). 생략 가능
}
```

실행 흐름 (try 안에 A, B, C / catch에 D / finally에 E / 그다음 F)

- 에러 없음: A → B → C → E → F
- B에서 에러: A → B → D → E → F (C는 건너뜀)
- try 밖에서 에러: 그 자리에서 프로그램 종료

- catch는 위에서부터 맞는 것 하나만 실행된다. Exception을 먼저 쓰면 아래 catch에 갈 수 없어서 컴파일 에러
- `catch (Exception e)`는 문법이라 모양 그대로 쓴다. e는 예외 객체를 담는 변수 이름
- `e.getMessage()`: 에러 메시지만 (`/ by zero`) / `e.printStackTrace()`: 종류와 몇 번째 줄인지까지
- 감싸는 범위: for 안을 감싸면 에러 난 바퀴만 건너뛰고 계속, for 전체를 감싸면 반복이 끝난다

#### 파일 닫기: finally vs try-with-resources

```java
FileReader fr = null;
try {
    fr = new FileReader("movie.txt");
    // 읽기
} catch (Exception ex) {
    System.out.println(ex.getMessage());
} finally {
    try {
        if (fr != null) fr.close();   // 파일을 못 열었으면 null이라 확인 필요
    } catch (Exception ex) { }        // close()도 Checked 예외라 한 번 더 감싼다
}

// try-with-resources (Java 7): try ( ) 안에서 연 것은 자동으로 닫힌다
try (FileReader fr = new FileReader("movie.txt")) {
    // 읽기
} catch (Exception ex) {
    ex.printStackTrace();
}
```

#### 예외 처리 방법 4가지

| 방법 | 코드 | 뜻 |
|---|---|---|
| 복구 (직접 처리) | `try ~ catch` | 그 자리에서 처리 |
| 회피 (간접 처리) | `메소드() throws 예외` | 메소드를 부른 쪽에 처리를 넘긴다 |
| 발생 | `throw new 예외("메시지")` | 일부러 발생시킨다 (테스트, 규칙 위반) |
| 사용자 정의 | `class MyException extends Exception` | 직접 만든 예외 |

```java
static void fff() throws Exception { }          // Checked → 부른 쪽에서 반드시 처리
static void ggg() throws RuntimeException { }   // Unchecked → 처리 안 해도 됨

try {
    fff();                    // throws로 넘어온 예외는 부른 쪽에서 try~catch
} catch (Exception e) { }

// 사용자 정의 + throw
class MyException extends Exception {
    public MyException(String msg) { super(msg); }
}

void withdraw(int money) throws MyException {
    if (money > balance) {
        throw new MyException("잔액 부족");
    }
}
```

main까지 throws로 계속 넘기면 결국 JVM이 받아서 프로그램이 종료된다.

</details>
<details>
<summary>31. 중첩 클래스 (11.05)</summary>

클래스 안에 만든 클래스. 안쪽 클래스는 바깥 클래스의 변수와 메소드를 private까지 바로 쓸 수 있다. 주로 쓰레드, 윈도우, 서버 프로그램에서 쓰고 웹(스프링)에서는 거의 안 쓴다.

| 종류 | 위치 | 비중 |
|---|---|---|
| 멤버 클래스 | 클래스 안 | 중요 |
| 정적 멤버 클래스 | 클래스 안 + static | 가끔 |
| 지역 클래스 | 메소드 안 | 거의 안 씀 |
| 익명 클래스 | 객체를 만드는 자리 | 가장 많이 씀 |

#### 멤버 클래스

```java
class Outer {
    private String name = "홍길동";

    class Inner {
        void print() {
            System.out.println(name);    // 바깥의 private 변수도 바로 사용
        }
    }
}

Outer p = new Outer();             // 바깥 객체를 먼저 만들고
Outer.Inner c = p.new Inner();     // 그 객체로 안쪽 객체 생성
```

변수 이름이 겹칠 때

```java
class Outer5 {
    int value = 10;
    class Inner {
        int value = 20;
        void method() {
            int value = 30;
            System.out.println(value);               // 30 지역 변수
            System.out.println(this.value);          // 20 Inner
            System.out.println(Outer5.this.value);   // 10 Outer5
        }
    }
}
```

예: 프로그레스바. BarThread를 JFrame 클래스 안에 만들어서 바깥의 go()와 bar를 바로 쓴다.

```java
class 중첩클래스_2 extends JFrame {
    JProgressBar[] bar;
    void go() { ... }                   // 바 채우기

    class BarThread extends Thread {    // 멤버 클래스
        public void run() {
            go();                       // 바깥 메소드를 바로 호출
        }
    }
}
```

밖에 따로 만들면 바깥 객체를 넘겨받아야 해서 코드가 복잡해진다.

#### 정적 멤버 클래스, 지역 클래스

```java
class Outer2 {
    static class Inner { }    // 바깥 객체 없이 new Outer2.Inner()로 생성, 바깥의 static 멤버만 사용 가능

    void print() {
        class Local { }       // 메소드 안에서만 사용
    }
}
```

#### 익명 클래스

클래스를 따로 만들지 않고 그 자리에서 상속 + 오버라이딩 + 객체 생성을 한 번에 한다. 이름이 없어서 다시 쓸 수 없는 일회용

```java
// 원래 방식
class 개 extends 동물 {
    void sound() { System.out.println("멍멍"); }
}
동물 a = new 개();

// 익명 클래스
동물 a = new 동물() {
    void sound() { System.out.println("멍멍"); }
};                            // 끝에 세미콜론
```

예: 표(JTable) 셀 수정 막기

```java
model = new DefaultTableModel(row, col) {
    @Override
    public boolean isCellEditable(int row, int column) {
        return false;         // 이 메소드 하나만 바꿔서 사용
    }
};
```

`new 클래스() { }` 모양이면 익명 클래스다. 람다식(`() -> { }`)은 이걸 더 짧게 쓴 것 (28번)

</details>
<details>
<summary>32. java.lang - Object, 객체 복사 (11.06)</summary>

#### java.lang

import 없이 쓰는 기본 클래스 묶음

| 클래스 | 역할 |
|---|---|
| Object | 모든 클래스의 최상위 클래스 |
| String | 문자열 저장, 제어 |
| StringBuffer / StringBuilder | 문자열을 빠르게 이어 붙이기 |
| Wrapper | 기본형을 클래스로 (int → Integer, double → Double, boolean → Boolean, char → Character ...) |
| Math | 수학 관련 기능 |
| System | 출력, 입력, 시간, gc |

- StringBuffer는 동기화(쓰레드 여러 개에서 안전), StringBuilder는 동기화 없음(대신 더 빠름)
- 다른 기본 라이브러리: java.util, java.text, java.io, java.net, java.sql

#### Object의 주요 메소드

모든 클래스가 Object를 상속받아서 아래 메소드를 바로 쓸 수 있다.

| 메소드 | 기능 |
|---|---|
| toString() | 객체를 문자열로. 기본은 `클래스명@해시코드`, `println(a)`하면 자동 호출 |
| equals() | 객체 비교. 기본은 주소 비교(==) |
| hashCode() | 객체 구분 번호 |
| getClass() | 객체의 클래스 정보 |
| clone() | 객체 복제 |
| finalize() | 객체가 메모리에서 해제될 때 호출 (Java 9부터 사용 비권장) |

```java
A a = new A("홍길동");
A b = new A("홍길동");
a.equals(b);          // false → 내용이 같아도 주소가 다른 객체

@Override
public String toString() {        // 보통 객체 정보를 출력하도록 오버라이딩
    return "이름: " + name;
}
System.out.println(a);            // 이름: 홍길동
```

내용으로 비교하려면 equals()를 오버라이딩한다. String은 이미 오버라이딩돼 있어서 내용 비교가 되고, lombok @Data도 자동으로 만들어 준다.

#### finalize()

```java
Main m = new Main(100);   // 생성
m.display();              // 활용
m = null;                 // 주소 삭제
System.gc();              // GC 요청 → 메모리가 해제될 때 finalize() 호출
```

- finalize()는 객체를 없애는 메소드가 아니라, 없어질 때 호출되는 메소드
- System.gc()는 요청일 뿐이라 바로 실행된다는 보장이 없다.

#### 객체 복사: 대입 vs clone()

```java
class Sawon implements Cloneable {    // Cloneable을 구현해야 clone() 사용 가능
    @Override
    protected Object clone() throws CloneNotSupportedException {
        return super.clone();
    }
}

Sawon shim = (Sawon) hong.clone();    // 새 객체 생성 (리턴형이 Object라 형변환 필요)
Sawon kim = shim;                     // 주소만 복사 → 같은 객체
kim.setName("김두한");                 // shim의 이름도 김두한으로 바뀐다
```

| | 대입 (`kim = shim`) | clone() |
|---|---|---|
| 새 객체 | X (같은 객체) | O |
| 한쪽을 수정하면 | 둘 다 바뀐다 | 서로 영향 없음 |

clone()은 필드 값을 그대로 복사한다(얕은 복사). 그래서 배열 같은 참조형 필드는 원본과 같은 배열을 가리킨다.

#### 메소드에 참조형 넘기기

```java
static void arrayUpdate(int[] arr) {    // arr = a (주소가 넘어온다)
    arr[0] = 100;
}

int[] a = new int[5];
arrayUpdate(a);
System.out.println(a[0]);               // 100 → 메소드 안에서 바꾼 값이 원본에 반영
```

- 배열, 객체는 주소가 넘어가서 메소드 안에서 바꾸면 원본도 바뀐다. (memberUpdate(mm)도 같다)
- String은 참조형이지만 값을 바꿀 수 없어서(불변) 메소드 안에서 바꿔도 원본은 그대로

</details>
<details>
<summary>33. Object (2) toString, equals, hashCode 오버라이딩 (11.09)</summary>

#### Object = 가장 큰 데이터형

```java
Object o = 10;
o = 0.5;
o = "Hello";
o = new A();     // 기본형, 참조형 전부 담을 수 있다
```

- java.lang에서 Object를 뺀 나머지(String, System, Math ...)는 final이라 상속해서 바꿀 수 없다.
- 라이브러리가 Object로 돌려주면(예: 콤보박스 `getSelectedItem()`) 형변환이나 toString()으로 바꿔서 쓴다. 이걸 없애 주는 게 제네릭 `< >`

#### toString()

```java
@Override
public String toString() {
    return "이름:" + name + ",성별:" + sex;
}

System.out.println(m1);          // 이름:홍길동,성별:남자 (toString() 자동 호출)
String s = "회원: " + m1;         // 문자열과 + 할 때도 자동 호출
```

- 오버라이딩 전에는 `Member@1b6d3586`처럼 `클래스명@해시코드`가 나온다.
- String, Integer, ArrayList는 이미 오버라이딩돼 있어서 출력하면 내용이 바로 보인다.

#### equals() + hashCode()

```java
@Override
public boolean equals(Object obj) {
    if (obj instanceof Sawon) {           // Sawon 객체인지 확인
        Sawon s = (Sawon) obj;            // Object → Sawon 형변환
        return sabun == s.sabun && name.equals(s.name);
    }
    return false;
}

@Override
public int hashCode() {
    return Objects.hash(sabun, name);     // 같은 값이면 같은 번호
}

Sawon s1 = new Sawon(1, "박문수");
Sawon s2 = new Sawon(1, "박문수");
s1.equals(s2);     // true  (내용 비교)
s1 == s2;          // false (주소는 다름)
```

- equals를 오버라이딩하면 hashCode도 같이 오버라이딩해야 한다.
- HashSet은 hashCode()로 먼저 비교하고, 같을 때만 equals()로 확인한다. hashCode를 안 바꾸면 s1, s2가 중복으로 걸러지지 않고 둘 다 들어간다.
- lombok `@Data`를 붙이면 toString, equals, hashCode가 자동으로 만들어진다.

</details>

<details>
<summary>34. System (11.09)</summary>

전부 static 메소드라 new 없이 `System.메소드()`로 쓴다.

| 기능 | 메소드 |
|---|---|
| 프로그램 종료 | `System.exit(0)` (0 = 정상 종료) |
| 출력 | `System.out.print()` / `println()` / `printf()` |
| 입력 | `System.in.read()` (보통은 Scanner 사용) |
| 메모리 회수 요청 | `System.gc()` |
| 시간 측정 | `System.currentTimeMillis()` (1/1000초) |
| 운영체제, 자바 정보 | `System.getProperty("os.name")` |

#### 종료 범위

| | 끝내는 범위 | 아래 코드 |
|---|---|---|
| break | 반복문만 | 실행됨 |
| return | 메소드만 | 메소드 밖은 계속 |
| System.exit(0) | 프로그램 전체 | 실행 안 됨 |

#### 걸린 시간 측정

```java
long start = System.currentTimeMillis();
// 작업
long end = System.currentTimeMillis();
System.out.println("걸린 시간:" + (end - start));    // 밀리초
```

#### System.in.read()

```java
int num = System.in.read();       // '1'을 입력하면 49 (문자 코드값)
System.out.println(num - '0');    // 49 - 48 = 1
```

- 글자 하나의 코드값을 읽고, 엔터도 따로 읽힌다. Checked 예외라 try~catch도 필요
- 불편해서 실제로는 Scanner를 쓴다.

getProperty 키: `os.name`(운영체제), `user.name`(사용자), `user.home`(홈 폴더), `java.version`(자바 버전)

</details>

<details>
<summary>35. String (3) 분리, 정규식, 활용 (11.09)</summary>

#### 문자열 관련 클래스

| 클래스 | 용도 | 패키지 |
|---|---|---|
| String | 문자열 저장, 제어 | java.lang |
| StringBuffer / StringBuilder | `append()`로 문자열 결합 | java.lang |
| StringTokenizer | 구분자로 문자열 나누기 | java.util |

#### split vs StringTokenizer

```java
String data = "계란,새송이버섯,대파,참기름";

String[] datas = data.split(",");                 // 배열로 받는다

StringTokenizer st = new StringTokenizer(data, ",");
System.out.println(st.countTokens());             // 나눠진 단어 개수
while (st.hasMoreTokens()) {                      // 남은 단어가 있는 동안
    System.out.println(st.nextToken());           // 하나씩 꺼낸다
}
```

| | split | StringTokenizer |
|---|---|---|
| 구분자 | 정규식 (특수문자 앞에 `\\`) | 문자 그대로 |
| 결과 | 배열 | 하나씩 꺼내기 |
| 빈 값 (`"a,,b"`) | a, 빈 문자열, b (빈 칸 유지) | a, b (빈 칸 건너뜀 → 칸이 밀릴 수 있다) |

```java
"red|green".split("|");                     // r, e, d, |, g ... 한 글자씩 다 쪼개진다
"red|green".split("\\|");                   // red, green
new StringTokenizer("red|green", "|");      // red, green (\\ 필요 없음)
```

#### 정규식 기호

| 기호 | 뜻 |
|---|---|
| `[^ ]` | 괄호 안의 것 제외 |
| `\|` | 또는 |
| `?` | 0개 또는 1개 |
| `+` | 1개 이상 |
| `*` | 0개 이상 |
| `.` | 아무 글자 하나 |

#### 메소드 쓰임새

```java
String url = "https://www.genie.co.kr/chart/genre";

url.substring(url.lastIndexOf("/") + 1);   // "genre"  마지막 / 다음부터
url.substring(0, url.indexOf(":"));        // "https"  처음부터 : 전까지
```

| 메소드 | 쓰임 |
|---|---|
| equals | 대소문자 구분 → 로그인 |
| equalsIgnoreCase | 대소문자 무시 → 검색 |
| contains | 검색 |
| startsWith | 자동 완성 |
| endsWith | 파일 확장자 확인 |

문자열 비교는 ==가 아니라 equals

#### 예제: 지니 장르별 차트

```java
public class GenieMusic {
    private static MusicVo[] musics = new MusicVo[50];
    private static String[] category = {
        "https://www.genie.co.kr/chart/top200",
        "https://www.genie.co.kr/chart/genre?ditc=D&ymd=20261108&genrecode=M0100",   // 가요
        // POP, OST, 트롯, JAZZ, CLASSIC ...
    };

    public void getData(int cno) {         // 요청할 때마다 다시 호출할 수 있게 메소드로
        Document doc = Jsoup.connect(category[cno]).get();
        // 크롤링 → musics[i]에 저장 (26번과 같은 방식)
    }
}

// UserMain
int cno = scan.nextInt();
gm.getData(cno - 1);                       // 메뉴 번호 - 1 = 배열 index
```

생성자나 static 블록은 1번만 실행돼서, 카테고리를 바꿀 때마다 다시 불러오려면 일반 메소드로 만들어야 한다.

</details>
<details>
<summary>36. 포맷(java.text), Math (11.10)</summary>

#### 날짜 포맷 SimpleDateFormat

```java
Date date = new Date();
SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
System.out.println(sdf.format(date));     // 2026-11-10 17:05:09
```

| 기호 | 뜻 |
|---|---|
| yyyy / yy | 년 (2026 / 26) |
| MM / M | 월 (11, 05 / 5) |
| dd / d | 일 |
| HH / hh | 시 (24시간 / 12시간) |
| mm | 분 |
| ss | 초 |

월은 대문자 `MM`, 분은 소문자 `mm`. `yyyy-mm-dd`로 쓰면 월 자리에 분이 나온다.

#### 숫자 포맷

```java
new DecimalFormat("###,###,###").format(100000);          // 100,000

double[] limits = {0, 60, 70, 80, 90};
String[] grades = {"F", "D", "C", "B", "A"};
new ChoiceFormat(limits, grades).format(85);               // B (범위별로 값 고르기)

NumberFormat.getInstance().format(1234567.89);             // 1,234,567.89
NumberFormat.getCurrencyInstance().format(1234567.89);     // ₩1,234,568
NumberFormat.getPercentInstance().format(0.25);            // 25%
```

NumberFormat은 추상 클래스라 new 대신 `getInstance()`로 객체를 받는다.

#### Math

전부 static 메소드라 `Math.메소드()`로 쓴다.

| 메소드 | 기능 | 예 |
|---|---|---|
| `random()` | 0.0 이상 1.0 미만 난수 | `(int)(Math.random() * 100) + 1` → 1~100 |
| `ceil()` | 올림, double로 리턴 | `(int)Math.ceil(1938 / 10.0)` → 194 (총 페이지) |
| `round()` | 반올림, long으로 리턴 | `Math.round(10.5)` → 11 |
| `max()` / `min()` | 큰 값 / 작은 값 | `Math.max(10, 20)` → 20 |
| `abs()` | 절대값 | `Math.abs(-1)` → 1 |

오라클에도 CEIL, ROUND가 같은 기능으로 있다.

</details>

<details>
<summary>37. StringBuffer, StringBuilder (11.10)</summary>

#### String과 비교

| | String | StringBuffer | StringBuilder |
|---|---|---|---|
| 문자열 변경 | 불가능 (불변) | 가능 | 가능 |
| 문자열 추가 | 새 객체 생성 | 기존 객체 변경 | 기존 객체 변경 |
| 동기화 | 해당 없음 | 지원 | 미지원 |
| 속도 | 반복 변경 시 느림 | 비교적 느림 | 빠름 |
| 용도 | 일반 문자열 | 쓰레드끼리 공유 | 일반 문자열 조립 |

String에 `+=`를 반복하면 매번 새 문자열이 만들어진다. "a"를 5만 번 붙이면 String은 약 450ms, StringBuilder는 약 2ms 걸렸다.

#### 주요 메소드

```java
StringBuilder sb = new StringBuilder("Java");
sb.append(" Hello");          // Java Hello              끝에 추가
sb.insert(4, "Language");     // JavaLanguage Hello      특정 위치에 삽입
sb.delete(0, 4);              // Language Hello          0~3 삭제 (end는 포함 안 함)
sb.replace(0, 4, "Spring");   // Springuage Hello        0~3을 Spring으로
sb.deleteCharAt(0);           // pringuage Hello         한 글자 삭제
sb.reverse();                 // olleH egaugnirp         뒤집기
String s = sb.toString();     // String으로 변환
```

`length()`, `charAt()`도 String과 똑같이 쓸 수 있다. StringBuffer도 메소드는 전부 같다.

#### 예제: 웹 페이지 HTML 읽기

```java
URL url = URI.create("https://www.10000recipe.com/recipe/list.html").toURL();   // new URL()은 Java 20부터 비권장
HttpURLConnection conn = (HttpURLConnection) url.openConnection();

BufferedReader br = new BufferedReader(new InputStreamReader(conn.getInputStream()));
StringBuilder sb = new StringBuilder();
while (true) {
    String line = br.readLine();     // 한 줄씩 읽기, 끝이면 null
    if (line == null) break;
    sb.append(line).append("\n");
}
System.out.println(sb.toString());
```

</details>

<details>
<summary>38. Wrapper 클래스 (11.10)</summary>

기본형을 객체로 쓸 수 있게 만든 클래스

| 기본형 | Wrapper | 문자열 → 기본형 |
|---|---|---|
| int | Integer | `Integer.parseInt("10")` |
| long | Long | `Long.parseLong("10")` |
| double | Double | `Double.parseDouble("10.5")` |
| boolean | Boolean | `Boolean.parseBoolean("true")` |
| char | Character | |
| byte, short, float | Byte, Short, Float | |

- 웹이나 윈도우에서 받은 값은 전부 String이라, parse로 필요한 형으로 바꿔서 쓴다.
- 제네릭에는 클래스만 들어간다. `<int>`는 안 되고 `<Integer>`

#### Boxing / Unboxing

```java
Integer i = 100;     // Boxing: 기본형 → Wrapper (자동)
int n = i;           // Unboxing: Wrapper → 기본형 (자동)
```

Wrapper끼리 비교도 equals를 쓴다. `Integer a = 128, b = 128;`이면 `a == b`는 false (주소 비교)

#### 그 밖의 기능

```java
Integer.MAX_VALUE              // 2147483647 (int 최대값)
Integer.MIN_VALUE              // -2147483648
Integer.toBinaryString(10)     // "1010" (2진수)
Integer.toHexString(10)        // "a"    (16진수)
Integer.toOctalString(10)      // "12"   (8진수)
```

parseInt(null)은 NumberFormatException이 나서, null일 수 있는 값은 먼저 확인한다.

```java
if (s != null) {
    int a = Integer.parseInt(s);
}
```

</details>
<details>
<summary>39. 리플렉션, 어노테이션 (11.11)</summary>

#### 리플렉션

실행 중에 클래스 정보(변수, 생성자, 메소드)를 읽어서 직접 조작하는 기술. new 없이 객체를 만들고, private 변수에도 접근할 수 있다.

스프링, MyBatis, JPA가 이걸로 객체 생성과 메소드 호출을 자동으로 처리한다. 직접 만들어 쓸 일은 거의 없고, 원리만 알면 된다.

| 클래스 구성 | 리플렉션 클래스 |
|---|---|
| 클래스 | Class |
| 변수 | Field |
| 생성자 | Constructor |
| 메소드 | Method |

#### Class 객체 얻기

```java
Class cls = String.class;
Class cls = str.getClass();
Class cls = Class.forName("com.sist.reflect.Member");   // 패키지명부터 전부
```

#### 조작하기

```java
Class cls = Class.forName("com.sist.reflect.Member");

// 객체 생성 (생성자 호출)
Object obj = cls.getDeclaredConstructor().newInstance();                    // new Member()
Object obj2 = cls.getDeclaredConstructor(int.class, String.class, String.class)
                 .newInstance(2, "박문수", "부산");                          // new Member(2, "박문수", "부산")

// 변수
Field f = cls.getDeclaredField("name");
f.setAccessible(true);           // private 변수에 접근 허용
f.set(obj, "심청이");             // 값 쓰기
f.get(obj);                      // 값 읽기

// 메소드
Method m = cls.getDeclaredMethod("insert");
m.invoke(obj);                   // obj.insert()

// 전체 목록
cls.getDeclaredFields();         // Field[]
cls.getDeclaredConstructors();   // Constructor[]
cls.getDeclaredMethods();        // Method[]
```

- `getDeclared~`: 그 클래스에 선언된 것 전부 (private 포함, 상속받은 것 제외)
- `getMethods()`, `getConstructor()`: public만 (상속받은 것 포함)
- 장점: 프레임워크 자동화, 재사용, 유지보수
- 단점: 직접 호출보다 느리다, private 접근이 가능해서 보안 문제, 코드가 읽기 어렵다

#### 어노테이션

클래스, 변수, 메소드에 표시를 붙여서 바로 찾을 수 있게 하는 것. 표시 자체에는 기능이 없고, 리플렉션으로 찾아서 처리한다.

- 스프링: `@Controller` `@Service` `@Autowired` `@GetMapping` `@RequestMapping`
- MyBatis: `@Select` `@Insert` `@Update` `@Delete`

```java
@Retention(RetentionPolicy.RUNTIME)   // 실행 중에도 읽을 수 있게 (없으면 리플렉션으로 못 찾는다)
@Target(ElementType.METHOD)           // 메소드 위에 붙이는 용도
public @interface RequestMapping {
    String value();
}

class Board {
    @RequestMapping("1")
    public void list() { System.out.println("list"); }

    @RequestMapping("2")
    public void insert() { System.out.println("insert"); }
}

// 메뉴 번호와 같은 어노테이션이 붙은 메소드를 찾아서 실행
Class cls = Class.forName("com.sist.reflect.Board");
Object obj = cls.getDeclaredConstructor().newInstance();
for (Method m : cls.getDeclaredMethods()) {
    RequestMapping rm = m.getAnnotation(RequestMapping.class);
    if (rm != null && Integer.parseInt(rm.value()) == menu) {
        m.invoke(obj);
    }
}
```

if~else로 메뉴마다 메소드를 연결하지 않아도, 메소드에 어노테이션만 붙이면 자동으로 찾아서 실행된다. 스프링이 URL 요청을 메소드에 연결하는 방식이 이것이다.

</details>

<details>
<summary>40. 정규식 Pattern, Matcher (11.11)</summary>

지정한 패턴으로 문자열을 검색하거나 검사(유효성 검사)한다. 자바, 자바스크립트, 오라클에서 같은 기호를 쓴다. 기본 기호는 35번 참고

#### 추가 기호

| 기호 | 뜻 | 예 |
|---|---|---|
| `\\d` | 숫자 (= `[0-9]`) | `\\d{3}` |
| `\\s` | 공백 | |
| `\\w` | 알파벳, 숫자, `_` 한 글자 | |
| `{n}` | n개 | `[가-힣]{5}` 한글 5글자 |
| `{n,m}` | n~m개 | `[0-9]{1,3}` → 1, 12, 123 |
| `^` (괄호 밖) | 시작 | `^홍` 홍으로 시작 |
| `$` | 끝 | `[A-Z]$` 대문자로 끝 |
| `( )` | 묶음 | `(abc)` → abc 그대로 |

- `[abc]`는 a, b, c 중 한 글자. `(abc)`는 abc라는 묶음
- 자바 문자열 안에서는 `\`를 두 번 쓴다. (`\d` → `"\\d"`)

```java
"010-1234-5678".matches("\\d{3}-\\d{4}-\\d{4}")                      // 전화번호 형식
"211.238.142.21".matches("\\d{1,3}\\.\\d{1,3}\\.\\d{1,3}\\.\\d{1,3}")  // IP 형식
"홍길동".matches("^홍[가-힣]+")                                          // 홍으로 시작하는 한글
"colour".matches("colou?r")                                           // u가 있어도 없어도 true
```

#### matches vs find

- `matches()`: 문자열 전체가 패턴과 맞아야 true (`"abc123".matches("[a-z]+")` → false)
- `find()`: 문자열 안에서 패턴에 맞는 부분을 찾는다

```java
String res = "맛있,맛있고,맛있게,맛없다,맛있습니다";
Pattern p = Pattern.compile("맛있[가-힣]+");   // 맛있 뒤에 한글 1개 이상
Matcher m = p.matcher(res);                    // 검색 대상 지정
while (m.find()) {                             // 다음으로 맞는 부분이 있는 동안
    System.out.println(m.group());             // 맛있고, 맛있게, 맛있습니다
}
```

`맛있`만 있는 건 뒤에 한글이 없어서 `+`(1개 이상)에 걸리지 않는다.

#### 그룹

```java
Matcher m = Pattern.compile("(\\d{1,3}\\.\\d{1,3}\\.\\d{1,3})\\.(\\d{1,3})").matcher("211.238.142.21");
m.find();
m.group();     // 211.238.142.21  전체
m.group(1);    // 211.238.142     첫 번째 ( )
m.group(2);    // 21              두 번째 ( )
```

그룹 번호는 여는 괄호 `(` 순서대로 매겨진다.

쓰임: 이메일, 전화번호, 비밀번호 검증 / 크롤링 데이터 정리 / 로그 분석 / 오라클 `REGEXP_LIKE`

</details>

<details>
<summary>41. 날짜, 시간 LocalDateTime (11.11)</summary>

java.time 패키지 (Java 8). 예전 Date, Calendar를 대신한다.

| 클래스 | 저장 |
|---|---|
| LocalDateTime | 날짜 + 시간 |
| LocalDate | 날짜 |
| LocalTime | 시간 |

```java
LocalDateTime now = LocalDateTime.now();                         // 현재
LocalDateTime dt = LocalDateTime.of(2026, 11, 11, 12, 30, 30);   // 특정 날짜, 시간 (월은 1~12 그대로)

now.plusDays(4).plusHours(3);    // 4일 3시간 뒤
now.minusMonths(1);              // 1달 전

now.getYear();                   // 년
now.getMonthValue();             // 월
now.getDayOfMonth();             // 일
now.getHour();                   // 시
```

plus, minus는 원본을 바꾸지 않고 새 객체를 돌려준다. (String처럼 불변)

#### 문자열 ↔ 날짜

```java
DateTimeFormatter ff = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss");

LocalDateTime t = LocalDateTime.parse("2026-03-31 15:47:40", ff);   // 문자열 → 날짜
String s = dt.format(ff);                                           // 날짜 → "2026-11-11 12:30:30"
```

패턴 기호는 SimpleDateFormat과 같다. (36번: MM 월 / mm 분, HH 24시간 / hh 12시간)

</details>
<details>
<summary>42. 컬렉션, ArrayList (11.12)</summary>

#### 컬렉션

데이터를 담는 상자들의 모음 (java.util). 배열의 단점을 보완한다.

- 크기가 자유롭다 (가변)
- 정렬, 검색 기능을 제공한다
- 모든 개발자가 같은 방식으로 쓴다 (표준화)

```
Collection (인터페이스)
 ├ List  → ArrayList, Vector, LinkedList
 └ Set   → HashSet, TreeSet

Map (인터페이스, Collection과 별개) → HashMap, Hashtable
```

| | 순서 | 중복 | 주로 쓰는 클래스 |
|---|---|---|---|
| List | O (자동 index) | 허용 | ArrayList |
| Set | X | 불가 | HashSet |
| Map | X | 키는 불가, 값은 허용 | HashMap |

| 클래스 | 특징 | 쓰임 |
|---|---|---|
| ArrayList | 동기화 X, 읽기 빠름, 중간 추가/삭제 느림 | 데이터베이스 (웹에서 가장 많이 씀) |
| Vector | 동기화 O (ArrayList의 옛 버전) | 네트워크 접속자 |
| LinkedList | 중간 추가/삭제 빠름 | 추가/삭제가 잦을 때 |
| HashSet | 중복 제거 | 오라클 DISTINCT 같은 용도 (장르, 부서명) |
| HashMap | 키-값 저장 (Hashtable은 동기화 버전) | 스프링, MyBatis, 요청/세션/쿠키 |

#### ArrayList 주요 메소드

```java
ArrayList<String> list = new ArrayList<String>();
list.add("홍길동");           // 추가 (끝에)
list.add(1, "을지문덕");      // 지정한 위치에 추가 (뒤 데이터가 밀려서 느리다)
list.get(0);                  // 읽기
list.set(0, "춘향이");        // 수정
list.remove(0);               // 삭제 (뒤 데이터가 앞으로 당겨진다)
list.size();                  // 개수 (배열의 length)
list.clear();                 // 전체 삭제
list.isEmpty();               // 비어 있는지 (장바구니, 검색 결과)
```

#### 정렬, 부분 복사, 집합 연산

```java
Collections.sort(list);                                   // 오름차순 정렬
ArrayList list2 = new ArrayList(list.subList(1, 4));      // index 1~3 복사 (end는 포함 안 함)
```

| 오라클 | ArrayList | a = [1,2,3,4,5], b = [1,2,6,7,8] |
|---|---|---|
| UNION ALL | `a.addAll(b)` | [1,2,3,4,5,1,2,6,7,8] |
| INTERSECT | `a.retainAll(b)` | [1,2] |
| MINUS | `a.removeAll(b)` | [3,4,5] |
| UNION | Set에 addAll (중복 제거) | [1,2,3,4,5,6,7,8] |

`containsAll(b)`는 b를 전부 포함하는지 true / false로 알려주는 메소드다.

</details>

<details>
<summary>43. 제네릭 (11.12)</summary>

#### 왜 쓰나

```java
ArrayList list = new ArrayList();             // 전부 Object로 저장
list.add("홍길동");
list.add(10);                                 // 아무 데이터나 들어간다
String name = (String) list.get(0);           // 꺼낼 때마다 형변환 → 잘못하면 ClassCastException

ArrayList<String> names = new ArrayList<String>();  // String만 저장
String name2 = names.get(0);                        // 형변환 필요 없음
names.add(10);                                      // 컴파일 에러로 바로 알려준다
```

- 데이터형을 하나로 고정해서 안전하다 (실행 전에 에러를 잡는다)
- 형변환이 없어서 코드가 간결하고 읽기 쉽다
- 제네릭 없이 쓰면 이클립스가 경고를 띄운다
- `< >` 안에는 클래스만 들어간다. `<int>` X → `<Integer>`

#### 제네릭 클래스 만들기

```java
class Box<T> {          // T는 사용할 때 정해진다
    T t;
    public void setT(T t) { this.t = t; }
    public T getT() { return t; }
}

Box<String> box1 = new Box<String>();     // T = String
Box<Integer> box2 = new Box<Integer>();   // T = Integer
Box box3 = new Box();                     // T = Object
```

관례로 쓰는 이름: T(Type), E(Element), K(Key), V(Value)

#### 제한, 와일드카드

```java
class Box<T extends Number> { }   // Number의 자식만 가능: Box<Integer> O, Box<String> X

Class<?> cls;                     // ? : 어떤 타입이든 (타입을 모를 때)
List<? extends Number> list;      // Number 자식들만, 꺼내기(읽기) 전용
```

라이브러리에서 가끔 보이는 정도라 읽을 줄만 알면 된다.

</details>

<details>
<summary>44. 음악 차트 프로그램 (2) ArrayList + 추상 클래스 (11.12)</summary>

26번(배열 + 일반 상속)을 ArrayList와 추상 클래스로 바꾼 버전

| 클래스 | 역할 |
|---|---|
| Music | 노래 1개의 데이터 (@Data) |
| MusicSystem | 추상 클래스. 공통 데이터(mList)와 기능(목록, 상세, 검색) + 추상 메소드 dataCollection() |
| GenieMusic, MelonMusic | dataCollection()만 오버라이딩해서 각 사이트를 크롤링 |
| UserMain | 사이트 선택, 메뉴 |

```java
public abstract class MusicSystem {
    @Getter
    private static ArrayList<Music> mList = new ArrayList<Music>();   // 크기를 정할 필요 없음

    public abstract void dataCollection();           // 사이트마다 다른 부분 → 자식이 구현

    public ArrayList<Music> musicAllData() { return mList; }                   // 전체 목록
    public Music musicDetailData(int mno) { return mList.get(mno - 1); }       // 상세
    public ArrayList<Music> musicFindData(String type, String fd) { ... }      // 검색 (맞는 것만 add)
}

public class GenieMusic extends MusicSystem {
    @Override
    public void dataCollection() {
        // 크롤링 → Music 객체를 만들어서 getMList().add(music)
    }
}

MusicSystem ms = (select == 1) ? new GenieMusic() : new MelonMusic();
ms.dataCollection();
```

- 인터페이스는 상수만 가질 수 있어서, 공통 변수(mList)와 구현된 공통 메소드가 있으면 추상 클래스를 쓴다.
- 배열 버전은 검색 결과 개수를 먼저 세야 했는데(23번), ArrayList는 맞는 것만 바로 add하면 된다.

#### 페이지 나누기

```java
final int ROWSIZE = 10;
int start = (page - 1) * ROWSIZE;
int end = Math.min(page * ROWSIZE, mList.size());          // 마지막 페이지에서 범위를 넘지 않게
ArrayList<Music> list = new ArrayList<Music>(mList.subList(start, end));
```

#### 유튜브 영상 키 찾기

```java
String url = "https://www.youtube.com/results?search_query=" + URLEncoder.encode(title, "UTF-8");
// URL에 한글을 넣을 때는 인코딩: 리센느 → %EB%A6%AC%EC%84%BC%EB%8A%90

Document doc = Jsoup.connect(url).get();
Matcher m = Pattern.compile("/watch\\?v=([A-Za-z0-9_-]{11})").matcher(doc.toString());
if (m.find()) {
    key = m.group(1);      // 영상 키 (유튜브 키는 11글자)
}
```

</details>
<details>
<summary>45. List 구현 클래스, Set, Map 정리 (11.13)</summary>

#### ArrayList vs Vector vs LinkedList

| | ArrayList | Vector | LinkedList |
|---|---|---|---|
| 구조 | 배열 | 배열 | 연결 리스트 (1-2-3) |
| 순서, 중복 | O | O | O |
| 조회 (index) | 빠름 | 빠름 | 느림 |
| 중간 추가, 삭제 | 느림 | 느림 | 빠름 |
| 동기화 | X | O | X |
| 쓰임 | 게시물, 회원, 상품 목록 (가장 많이 씀) | 예전 프로그램 유지보수 | Queue, 중간 추가/삭제가 잦을 때 |

- ArrayList, Vector는 중간에 넣거나 빼면 뒤의 index를 전부 밀거나 당겨야 해서 느리다.
- LinkedList는 앞뒤 연결만 바꾸면 돼서 빠르지만, index로 찾을 때는 처음부터 따라가야 해서 느리다. 연결 정보까지 저장해서 메모리도 더 쓴다.

#### Vector 전용 메소드 이름

| ArrayList | Vector (옛날 이름) |
|---|---|
| `add()` | `addElement()` |
| `set(i, 값)` | `setElementAt(값, i)` |
| `remove(i)` | `removeElementAt(i)` |
| `get(i)` | `elementAt(i)` |
| `clear()` | `removeAllElements()` |

Vector도 add, get 같은 List 메소드를 그대로 쓸 수 있다. 왼쪽 메소드들도 동기화돼 있다.

#### Arrays.asList

```java
String[] names = {"홍길동", "이순신", "박문수"};
List<String> list = Arrays.asList(names);                     // 배열 → List (크기 고정)
list.add("심청이");                                            // X UnsupportedOperationException

List<String> list2 = new ArrayList<String>(Arrays.asList(names));   // 추가, 삭제까지 하려면
```

#### Set, Map

| | Set | Map |
|---|---|---|
| 저장 | 값 | 키 + 값 |
| 순서 | X (index 없음) | X |
| 중복 | 불가 | 키는 불가 (같은 키로 넣으면 덮어씀), 값은 허용 |
| 클래스 | HashSet, TreeSet(정렬) | HashMap, Hashtable, Properties(환경 설정 파일) |
| 쓰임 | List에서 중복 제거 | 스프링 클래스 관리, MyBatis SQL 관리, 요청값/결과값 전송 |

Set은 index가 없어서 get(), set()이 없다. 꺼낼 때는 for-each로 읽는다.

#### Queue, Stack

- Queue: 먼저 넣은 게 먼저 나온다 (FIFO). 네트워크, 운영체제 작업 대기열
- Stack: 나중에 넣은 게 먼저 나온다 (LIFO). 메소드 호출 구조

#### 예제: 지니 vs 멜론 차트 비교

```java
ArrayList<String> genie = a.genieData();    // 지니 노래 제목
ArrayList<String> melon = a.melonData();    // 멜론 노래 제목

ArrayList<String> onlyGenie = new ArrayList<String>(genie);
onlyGenie.removeAll(melon);                 // 지니에만 있는 곡 (MINUS)

ArrayList<String> both = new ArrayList<String>(genie);
both.retainAll(melon);                      // 두 곳에 다 있는 곡 (INTERSECT)

ArrayList<String> all = new ArrayList<String>(genie);
all.addAll(melon);                          // 합치기 (UNION ALL)
```

`new ArrayList<>(원본)`으로 복사해서 쓰면 원본이 그대로 남아서 다시 크롤링할 필요가 없다.

</details>

<details>
<summary>46. 도서 관리 프로그램 - ArrayList 활용 (11.13)</summary>

#### BookVO (오라클 테이블과 같은 구조)

```java
@Data
public class BookVO {
    private int no;          // NUMBER
    private String title;    // VARCHAR2
    private String poster;
    private String author;
    private Date pubdate;    // DATE → java.util.Date
    private String pages;
    private int price;
}
```

#### BookSystem 기능과 사용한 메소드

| 기능 | 메소드 | ArrayList |
|---|---|---|
| 목록 (페이지) | `bookListData(page)` | subList |
| 상세보기 | `bookDetailData(no)` | get |
| 검색 | `bookFindData(fd)` | for-each + contains → add |
| 삭제 | `bookDelete(no)` | remove |
| 수정 | | set |

전체 데이터는 static `bList`에 저장해두고, BookSystem 객체를 처음 만들 때 static 블록이 실행돼서 데이터를 채운다.

#### 윈도우 화면 (BookMain)

```java
public class BookMain extends JFrame implements ActionListener, MouseListener {
    int curpage = 1;     // 현재 페이지
    int totalpage = 0;   // 총 페이지

    public void bookPrint() {
        for (int i = model.getRowCount() - 1; i >= 0; i--) {
            model.removeRow(i);        // 테이블 비우기 (뒤에서부터 지운다)
        }
        totalpage = (int) Math.ceil(BookSystem.getBList().size() / 10.0);
        for (BookVO vo : bs.bookListData(curpage)) {
            model.addRow(new String[]{ String.valueOf(vo.getNo()), vo.getTitle(), ... });
        }
        la2.setText(curpage + " page / " + totalpage + " pages");
    }

    public void actionPerformed(ActionEvent e) {          // 버튼 클릭
        if (e.getSource() == b2 && curpage > 1) {         // 이전
            curpage--;
            bookPrint();
        } else if (e.getSource() == b3 && curpage < totalpage) {   // 다음
            curpage++;
            bookPrint();
        }
    }

    public void mouseClicked(MouseEvent e) {              // 테이블 더블 클릭 → 상세
        if (e.getClickCount() == 2) {
            int row = table.getSelectedRow();
            String no = model.getValueAt(row, 0).toString();
            BookVO vo = bs.bookDetailData(Integer.parseInt(no));
            JOptionPane.showMessageDialog(this, "책제목:" + vo.getTitle() + ...);
        }
    }
}
```

- `implements ActionListener, MouseListener`: 인터페이스 여러 개 구현. 버튼은 ActionListener, 마우스는 MouseListener
- MouseListener는 쓰지 않는 메소드(mousePressed 등)도 전부 오버라이딩해야 한다. (인터페이스라서)
- `DecimalFormat("###,###")`로 가격에 쉼표 (36번)
- 검색 결과를 보여줄 때는 페이지 버튼 패널을 숨긴다. (`p.setVisible(false)`)

</details>
<details>
<summary>47. Set - HashSet, TreeSet (11.16)</summary>

| | HashSet | TreeSet |
|---|---|---|
| 중복 | 불가 | 불가 |
| 순서 | 보장 안 됨 | 자동 정렬 |
| 쓰임 | 중복 제거 (가장 많이 씀), 채팅 접속자 | 범위 검색, 순위, 가격순 정렬 |

#### HashSet

```java
HashSet<String> set = new HashSet<String>();
set.add("사과");
set.add("사과");          // 같은 데이터는 들어가지 않는다
set.remove("사과");       // index가 아니라 값으로 삭제
set.size();
set.clear();
set.isEmpty();
for (String f : set) { }  // index가 없어서 일반 for는 못 쓴다 → for-each
```

직접 만든 클래스를 넣을 때는 hashCode와 equals를 오버라이딩해야 같은 값이 중복으로 걸러진다. (33번)

#### List 중복 제거

```java
List<String> list = Arrays.asList(names);             // 중복 있는 목록
Set<String> set = new HashSet<String>(list);           // 중복 제거
List<String> list2 = new ArrayList<String>(set);       // 다시 List로 (index로 다루기 편해서)
```

#### TreeSet 검색

```java
TreeSet<Integer> t = new TreeSet<Integer>();   // [10, 30, 45, 50, 70, 90]

t.headSet(50);     // [10, 30, 45]   50 미만
t.tailSet(50);     // [50, 70, 90]   50 이상
t.higher(30);      // 45             30보다 바로 큰 값
t.lower(30);       // 10             30보다 바로 작은 값
t.ceiling(50);     // 50             같거나 큰 값
t.floor(50);       // 50             같거나 작은 값
t.first();         // 10             가장 작은 값
t.last();          // 90             가장 큰 값
```

`Set<Integer> t = new TreeSet<Integer>()`로 선언하면 위 메소드를 쓸 수 없다. 부모(Set) 타입 변수로는 부모에 있는 메소드만 보이기 때문 (27번 다형성)

</details>

<details>
<summary>48. Iterator, Queue, Stack (11.16)</summary>

#### Iterator / ListIterator

컬렉션의 데이터를 하나씩 꺼내는 도구. 반복 도중에 안전하게 삭제할 수 있다.

```java
Iterator<String> it = list.iterator();
while (it.hasNext()) {          // 다음 데이터가 있는 동안
    String f = it.next();       // 꺼내기
    if (f.equals("참외")) {
        it.remove();            // 지금 꺼낸 데이터 삭제
    }
}
```

| | Iterator | ListIterator |
|---|---|---|
| 사용 | List, Set, Map | List만 |
| 방향 | 앞으로만 | 앞뒤 (hasPrevious, previous) |
| 기능 | 조회, 삭제 | 조회, 추가, 수정, 삭제 |

- 단순 조회 → for-each
- 반복 도중 삭제 → Iterator
- for-each 안에서 `list.remove()`를 하면 ConcurrentModificationException

#### Queue (FIFO), Stack (LIFO)

```java
Queue<String> q = new LinkedList<String>();
q.offer("홍길동");      // 추가
q.peek();              // 맨 앞 데이터 보기 (꺼내지 않음)
q.poll();              // 맨 앞 데이터 꺼내기 (삭제됨)

Stack<String> s = new Stack<String>();
s.push("사과");         // 추가
s.peek();              // 맨 위(마지막) 데이터 보기
s.pop();               // 맨 위 데이터 꺼내기 (삭제됨)
```

- Queue: 먼저 넣은 게 먼저 나온다. 줄 서기. 네트워크, 운영체제, Kafka
- Stack: 나중에 넣은 게 먼저 나온다. 쌓기. 메소드 호출 구조

</details>

<details>
<summary>49. Map - HashMap (11.16)</summary>

키와 값을 같이 저장한다. 키는 중복 불가(구분자), 값은 중복 가능

```java
Map<String, String> map = new HashMap<String, String>();
map.put("id", "admin");        // 저장
map.put("id", "hong");         // 같은 키 → 덮어쓴다 (admin 사라짐)
map.get("id");                 // hong   (없는 키면 null)
map.remove("id");              // 키로 삭제
map.containsKey("id");         // 키가 있는지
map.containsValue("hong");     // 값이 있는지
map.size();
map.clear();
map.isEmpty();
```

#### 전체 읽기

```java
for (String key : map.keySet()) {                       // 키 전체
    System.out.println(key + ":" + map.get(key));
}

for (String value : map.values()) { }                   // 값 전체

for (Map.Entry<String, String> e : map.entrySet()) {    // 키 + 값
    System.out.println(e.getKey() + ":" + e.getValue());
}
```

#### 쓰임

- HashMap (가장 많이 씀, 동기화 X) / Hashtable (예전 버전, 동기화 O)
- JSON(`키:값`)과 같은 구조라 자바스크립트, React, Vue와 데이터 주고받을 때
- 쿠키, 세션, 요청값, 응답값 저장
- MyBatis: SQL 문장을 이름(키)으로 관리 (`map.put("boardList", "SELECT * FROM board")`)
- 스프링: 클래스(객체)를 이름으로 관리

```java
class Container {                        // 스프링이 하는 일을 흉내 낸 것
    Map<String, I> map = new HashMap<String, I>();

    public Container() {
        map.put("a", new A());           // 객체를 미리 만들어서 이름으로 저장
        map.put("b", new B());
    }
    public I getBean(String key) {
        return map.get(key);
    }
}

I i = c.getBean("a");     // 몇 번을 꺼내도 같은 객체 (싱글턴)
i.execute();
```

#### 정리

| | 저장 | 주로 쓰는 곳 |
|---|---|---|
| ArrayList | 순서대로 | 데이터베이스 결과를 화면으로 보낼 때 |
| HashSet | 중복 없이 | 접속자 정보 |
| HashMap | 키-값 | 클래스 관리, 쿠키, SQL 관리 |

`Collections`(Collection 제어: sort 등)와 `Arrays`(배열 제어: sort, asList 등)는 도구 클래스다.

</details>
<details>
<summary>50. 쓰레드 Thread (11.17)</summary>

하나의 프로그램 안에서 여러 작업을 동시에 하기 위한 작은 실행 단위

- 장점: 여러 작업 동시 처리, CPU 활용도 증가, 대기 시간 감소
- 단점: 코드가 복잡하다, 같은 데이터를 동시에 건드리면 충돌 → 동기화가 필요하고, 동기화하면 느려진다
- 쓰임: 크롤링 나눠서 수집, 네트워크 서버, 게임

#### 만드는 방법

```java
class MyThread extends Thread {           // 1) Thread 상속
    public void run() { }
}

class MyTask implements Runnable {        // 2) Runnable 구현 (권장: 다른 클래스를 상속할 수 있어서)
    public void run() { }
}

Runnable r = new Runnable() {             // 3) 익명 클래스
    public void run() { }
};

Runnable r2 = () -> { };                  // 4) 람다

new Thread(r).start();
```

`run()`을 직접 부르면 새 쓰레드가 생기지 않고 main 쓰레드에서 그냥 실행된다. 반드시 `start()`로 시작한다.

#### 주요 메소드

| 메소드 | 기능 |
|---|---|
| `start()` | 새 쓰레드를 만들고 run() 실행 |
| `run()` | 실제 작업 내용 |
| `sleep(ms)` | 지정한 시간만큼 대기 |
| `join()` | 그 쓰레드가 끝날 때까지 기다리기 |
| `interrupt()` | 중단 요청 (sleep 중이면 InterruptedException으로 깨운다) |
| `currentThread()` | 지금 실행 중인 쓰레드 |
| `isAlive()` | 아직 실행 중인지 |

interrupt()는 쓰레드를 바로 끝내는 게 아니라 "멈춰 달라"는 신호다. 쓰레드 안에서 그 신호를 확인하고 끝내야 멈춘다.

#### 예제: 지니 차트 4페이지를 쓰레드 4개로 동시에 수집

```java
List<Music> list = new ArrayList<Music>();
Thread[] threads = new Thread[4];

for (int i = 0; i < 4; i++) {
    final int page = i + 1;               // 익명 클래스 안에서 쓰려면 final
    threads[i] = new Thread(new Runnable() {
        public void run() {
            List<Music> temp = new ArrayList<Music>();
            // page 크롤링 → temp에 add
            synchronized (list) {          // 한 번에 한 쓰레드만 list에 추가 (동기화)
                list.addAll(temp);
            }
        }
    });
}

for (Thread t : threads) t.start();      // 4개 동시에 시작
for (Thread t : threads) t.join();       // 4개가 다 끝날 때까지 대기

list.sort(Comparator.comparingInt(Music::getMno));   // 끝난 순서대로 들어가서 순위순 정렬
```

- ArrayList는 동기화가 안 돼서, 여러 쓰레드가 동시에 add하면 데이터가 꼬일 수 있다. 그래서 `synchronized`
- 순서대로 1페이지씩 수집하는 것보다 걸린 시간이 줄어든다. (System.currentTimeMillis()로 비교)
- 웹 서버(톰캣, 스프링)는 요청마다 쓰레드를 알아서 관리해서 웹 개발에서 직접 Thread를 만들 일은 거의 없다.

</details>

<details>
<summary>51. ThreadPool, Comparator 정렬 (11.17)</summary>

#### ThreadPool

쓰레드를 미리 만들어 두고 작업이 생기면 재사용한다.

- 장점: 쓰레드 생성 비용 감소, 메모리 절약, 풀이 알아서 관리
- 단점: 풀 크기를 정해야 한다, 작업이 많으면 대기, 잘못 설정하면 성능 저하

```java
ExecutorService service = Executors.newFixedThreadPool(4);    // 쓰레드 4개짜리 풀
List<Future<List<Music>>> futures = new ArrayList<>();

for (int i = 1; i <= 4; i++) {
    final int page = i;
    Future<List<Music>> future = service.submit(new Callable<List<Music>>() {
        public List<Music> call() throws Exception {   // Runnable의 run() 대신 call(): 결과를 리턴
            List<Music> temp = new ArrayList<Music>();
            // page 크롤링 → temp에 add
            return temp;
        }
    });
    futures.add(future);
}

for (Future<List<Music>> f : futures) {
    list.addAll(f.get());       // 작업이 끝날 때까지 기다렸다가 결과 받기 (join 역할)
}
service.shutdown();             // 풀 종료
```

- `get()`을 등록한 순서대로 부르기 때문에 결과도 1~4페이지 순서대로 쌓인다. → 정렬, synchronized가 필요 없다
- `execute()`: 작업 실행만 (결과 없음) / `submit()`: 작업 실행 + 결과를 Future로 받기

| | Thread | ThreadPool |
|---|---|---|
| 생성 | `new Thread()` 직접 | 풀이 관리 |
| 시작 | `start()` | `submit()` / `execute()` |
| 결과 받기 | 직접 구현 | `Future.get()` |
| 종료 대기 | `join()` | `Future.get()` |
| 종료 | `interrupt()` | `shutdown()` |
| 재사용 | X | O |
| 작업 | Runnable (리턴 없음) | Callable (리턴 있음) |

#### Comparator 정렬

```java
list.sort(Comparator.comparingInt(MusicVO::getMno));              // 번호 오름차순
list.sort(Comparator.comparing(MusicVO::getTitle));               // 제목 가나다순
list.sort(Comparator.comparingInt(MusicVO::getMno).reversed());   // 번호 내림차순
```

- `MusicVO::getMno`: 메소드 참조. "MusicVO의 getMno() 값으로 비교하라"는 뜻
- 숫자(int)는 `comparingInt`, 문자열은 `comparing`
- 리스트를 바로 출력하면 toString()이 호출된다. (33번) 출력 모양을 정하려면 VO에서 toString()을 오버라이딩

</details>
<details>
<summary>52. 입출력(IO) - 스트림, File (11.18)</summary>

#### 스트림

데이터가 이동하는 통로. 한쪽 방향으로만 흐른다(단방향). 그래서 읽기용, 쓰기용을 따로 만든다.

| | 바이트 스트림 (1byte) | 문자 스트림 (2byte, char) |
|---|---|---|
| 부모 | InputStream / OutputStream | Reader / Writer |
| 파일 | FileInputStream / FileOutputStream | FileReader / FileWriter |
| 쓰임 | 이미지, PDF, zip / 파일 복사, 업로드, 다운로드 | 한글이 있는 txt, csv 읽기/쓰기 |
| 보조 (빠르게) | BufferedInputStream / BufferedOutputStream | BufferedReader / BufferedWriter |

- InputStreamReader: 바이트 스트림 → 문자 스트림으로 변환 (한글 깨짐 방지)
- ObjectInputStream / ObjectOutputStream: 객체 단위로 저장
- PrintWriter: 브라우저로 JSON 보낼 때
- java.io는 Checked 예외라 반드시 예외처리 (30번)

| 입출력 대상 | 예 |
|---|---|
| 메모리 | `System.in`, `System.out`, Scanner, BufferedReader |
| 파일 | 읽기, 쓰기, 복사 |
| 네트워크 | Socket, 웹(URL) |

#### File: 파일, 폴더 정보

```java
File file = new File("C:\\javaDev\\a.jpg");   // 파일
File dir = new File("C:\\javaDev");           // 폴더도 같은 File 클래스
```

| 메소드 | 기능 |
|---|---|
| `getName()` | 파일 이름 |
| `getPath()` | 경로 + 파일 이름 |
| `getParent()` | 경로만 |
| `length()` | 파일 크기 (long, byte) |
| `lastModified()` | 최종 수정일 (long → `new Date(값)`) |
| `isFile()` / `isDirectory()` | 파일인지 / 폴더인지 |
| `isHidden()` / `canRead()` / `canWrite()` | 숨김 파일인지 / 읽을 수 있는지 / 쓸 수 있는지 |
| `exists()` | 있는지 |
| `listFiles()` | 폴더 안의 파일, 폴더 전부 (File[]) |
| `mkdir()` / `mkdirs()` | 폴더 생성 / 중간 폴더까지 한 번에 생성 |
| `createNewFile()` | 빈 파일 생성 |
| `delete()` | 삭제 |

```java
File dir = new File("c:\\upload");
if (!dir.exists()) {
    dir.mkdir();
}

for (File f : dir.listFiles()) {     // 폴더 안 파일 목록
    if (f.isFile()) System.out.println(f.getName() + " " + f.length() + "Bytes");
    if (f.isDirectory()) System.out.println(f.getName() + " DIR");
}
```

- `mkdir()`은 상위 폴더가 없으면 실패한다. `c:\upload\data\data1`처럼 여러 단계는 `mkdirs()`
- 폴더는 비어 있어야 `delete()`가 된다. 그래서 안의 파일을 먼저 지우고 폴더를 지운다.
- 없는 폴더에 `listFiles()`를 하면 null이 돌아와서 for-each에서 NullPointerException
- File은 파일 정보, Files(java.nio)는 복사, 이동 같은 파일 작업용

#### 파일 형식

| 형식 | 쓰임 |
|---|---|
| xml | 설정 파일 (Spring, MyBatis) |
| json | 자바스크립트와 데이터 주고받기 |
| yml, properties | 스프링부트 설정 파일 |
| txt, csv | 일반 데이터 |

파일은 데이터 노출, 깨짐, 삭제 위험이 있고 구분자가 없어서, 실제 데이터는 오라클(컬럼으로 구분)에 저장한다.

</details>

<details>
<summary>53. 파일 읽기/쓰기, BufferedReader (11.18)</summary>

#### 바이트 단위 쓰기, 읽기

```java
FileOutputStream fos = new FileOutputStream("c:\\java_data\\sawon.txt", true);   // true: 이어서 쓰기
fos.write("1|홍길동|개발부|대리|4000\n".getBytes());     // 문자열 → byte[]
fos.close();

FileInputStream fis = new FileInputStream("c:\\java_data\\sawon.txt");
byte[] buffer = fis.readAllBytes();                      // 전부 읽기
fis.close();
```

`true`가 없으면 덮어쓰고, 있으면 기존 내용 뒤에 이어서 쓴다.

한글은 1byte가 아니라 여러 byte(UTF-8에서 3byte)라서, 바이트 스트림으로 한 byte씩 읽어서 `(char)`로 바꾸면 깨진다. 한글 텍스트는 문자 스트림으로 읽는다.

#### 파일 복사 (바이트 스트림)

```java
FileInputStream fis = new FileInputStream("C:\\javaDev\\lombok.jar");
FileOutputStream fos = new FileOutputStream("C:\\java_data\\lombok.jar");

byte[] buffer = new byte[1024];
int i = 0;
while ((i = fis.read(buffer, 0, 1024)) != -1) {   // 1024byte씩 모아서 읽기, i = 실제 읽은 byte 수
    fos.write(buffer, 0, i);                       // 읽은 만큼만 쓰기
}
fis.close();
fos.close();
```

한 byte씩 읽고 쓰는 것보다 훨씬 빠르다. 업로드, 다운로드가 이 방식이다.

#### 문자 단위: FileReader / FileWriter

```java
FileWriter fw = new FileWriter(file, true);      // true: 이어서 쓰기
fw.write("1|노래|가수\r\n");                       // 문자열을 그대로 쓴다
fw.close();

FileReader fr = new FileReader(file);
int i;
while ((i = fr.read()) != -1) {                  // 한 글자씩 (한글 OK)
    System.out.print((char) i);
}
fr.close();
```

#### BufferedReader: 한 줄씩 빠르게

```java
BufferedReader br = new BufferedReader(new InputStreamReader(System.in));                     // 키보드
BufferedReader br = new BufferedReader(new InputStreamReader(new FileInputStream(path)));    // 파일
BufferedReader br = new BufferedReader(new InputStreamReader(conn.getInputStream()));        // 웹
BufferedReader br = new BufferedReader(new InputStreamReader(socket.getInputStream()));      // 네트워크

while (true) {
    String line = br.readLine();     // 한 줄씩 String으로, 끝이면 null
    if (line == null) break;
    System.out.println(line);
}
br.close();
```

- 데이터를 임시 공간(버퍼)에 모아서 한 번에 처리해서, 한 글자씩 읽는 FileReader보다 빠르다.
- 연결 대상만 바꾸면 키보드, 파일, 웹, 네트워크를 같은 방식으로 읽는다. 웹에서 가장 많이 쓰는 입출력
- 파일은 `new BufferedReader(new FileReader(path))`도 된다. InputStreamReader를 쓰면 `new InputStreamReader(스트림, "UTF-8")`처럼 인코딩을 지정할 수 있다.
- `readLine()`은 줄 끝의 `\r\n`을 빼고 돌려준다. `split("\n")`으로 나누면 줄 끝에 `\r`이 남는다.

#### 예제: 크롤링 데이터를 파일에 저장하고 다시 읽기

```java
// 저장 (51번 ThreadPool로 수집한 list)
FileWriter fw = new FileWriter("c:\\java_data\\genie.txt", true);
for (Music m : list) {
    fw.write(m.getMno() + "|" + m.getTitle() + "|" + m.getSinger() + "|"
             + m.getAlbum() + "|" + m.getPoster() + "\r\n");
}
fw.close();

// 읽기
BufferedReader br = new BufferedReader(new FileReader("c:\\java_data\\genie.txt"));
String line;
while ((line = br.readLine()) != null) {
    String[] music = line.split("\\|");
    System.out.println("번호:" + music[0] + " 곡:" + music[1] + " 가수:" + music[2]);
}
br.close();
```

이어서 쓰기(true)로 열어서, 프로그램을 다시 실행하면 같은 데이터가 또 뒤에 붙는다.

</details>
<details>
<summary>54. Buffered 스트림, 웹 데이터 읽기 (11.19)</summary>

#### 웹에서 쓰는 입출력 클래스

| 클래스 | 단위 | 주요 메소드 | 쓰임 |
|---|---|---|---|
| BufferedReader | 문자 | `readLine()`, `close()` | txt, 로그 파일, 웹 데이터 읽기 (가장 많이 씀) |
| BufferedWriter | 문자 | `write()`, `newLine()`, `close()` | 메모장, 로그, 게시물 저장 |
| BufferedInputStream | 바이트 | `read()`, `read(byte[])`, `close()` | 이미지, 음악, 동영상 읽기 / 업로드 |
| BufferedOutputStream | 바이트 | `write()`, `close()` | 이미지 복사, 다운로드 |
| ObjectInputStream / ObjectOutputStream | 객체 | `readObject()` / `writeObject()` | 객체 통째로 읽기 / 저장 (55번) |
| File / Files | | | 파일 정보 / 파일 생성, 복사, 삭제 (52번) |

Buffered는 보조 스트림이라 혼자 못 쓰고, 기본 스트림을 넣어서 만든다.

```java
BufferedWriter bw = new BufferedWriter(new FileWriter(file, true));
bw.write("Hello Oracle!!");
bw.newLine();                // 줄바꿈 (안 하면 다음 실행 때 같은 줄에 이어 붙는다)
bw.close();                  // 안에 넣은 FileWriter까지 같이 닫힌다

BufferedInputStream bis = new BufferedInputStream(new FileInputStream("c:\\javaDev\\shoes.csv"));
BufferedOutputStream bos = new BufferedOutputStream(new FileOutputStream("c:\\java_data\\shoes.csv"));
byte[] buffer = new byte[1024];
int i;
while ((i = bis.read(buffer, 0, 1024)) != -1) {
    bos.write(buffer, 0, i);
}
bis.close();
bos.close();
```

안쪽 스트림(FileWriter)을 먼저 close하면, 바깥 Buffered로 쓸 때 "Stream closed" 에러가 난다. 닫는 건 바깥 것 하나만 하면 된다.

#### 예제: 영화진흥위원회 박스오피스 데이터 읽기

```java
String baseUrl = "https://www.kobis.or.kr/kobis/business/main/";
String[] strUrl = { "", "searchMainDailyBoxOffice.do", "searchMainRealTicket.do", "searchMainDailySeatTicket.do" };
                  // 메뉴 번호(1~3)를 그대로 index로 쓰려고 0번은 비워둠

URL url = new URI(baseUrl + strUrl[menu]).toURL();
HttpURLConnection conn = (HttpURLConnection) url.openConnection();

BufferedReader br = new BufferedReader(new InputStreamReader(conn.getInputStream()));
StringBuilder sb = new StringBuilder();
String line;
while ((line = br.readLine()) != null) {
    sb.append(line).append("\n");
}
br.close();
System.out.println(sb.toString().trim());    // JSON 데이터
```

날씨, 실시간 검색어처럼 실시간 데이터를 가져올 때 쓰는 방식이다. 결과는 JSON(키:값) 형태로 온다.

</details>

<details>
<summary>55. 객체 직렬화 ObjectOutputStream (11.19)</summary>

#### 직렬화

객체를 byte 흐름으로 바꿔서 파일이나 네트워크로 보낼 수 있게 하는 것. 다시 객체로 되돌리는 건 역직렬화

```java
class Music implements Serializable {    // 직렬화 허용 표시 (구현할 메소드 없음)
    private int mno;
    private String title;
    ...
}
```

- Serializable을 구현하지 않은 객체를 저장하면 NotSerializableException
- 리스트를 저장할 때는 리스트 안에 든 객체(Music)도 Serializable이어야 한다.

#### 저장, 읽기

```java
// 저장 (Output = 쓰기)
ObjectOutputStream oos = new ObjectOutputStream(new FileOutputStream("c:\\java_data\\music.dat"));
oos.writeObject(list);         // ArrayList<Music>를 통째로 저장
oos.close();

// 읽기 (Input = 읽기)
ObjectInputStream ois = new ObjectInputStream(new FileInputStream("c:\\java_data\\music.dat"));
ArrayList<Music> list = (ArrayList<Music>) ois.readObject();   // Object로 나와서 형변환
ois.close();
```

- 텍스트 파일처럼 `|`로 나누고 parseInt할 필요 없이 객체 그대로 저장하고 꺼낸다.
- 저장된 파일은 byte 데이터라 메모장으로 열면 깨져 보인다. (확장자를 .txt로 해도 텍스트가 아니다)

#### 예제: 텍스트 파일 → 객체 리스트 → 객체 파일

```java
ArrayList<Music> list = new ArrayList<Music>();
BufferedReader br = new BufferedReader(new FileReader("c:\\java_data\\genie.txt"));
String line;
while ((line = br.readLine()) != null) {
    String[] s = line.split("\\|");
    Music mu = new Music();
    mu.setMno(Integer.parseInt(s[0]));
    mu.setTitle(s[1]);
    mu.setSinger(s[2]);
    mu.setAlbum(s[3]);
    mu.setPoster(s[4]);
    list.add(mu);
}
br.close();

ObjectOutputStream oos = new ObjectOutputStream(new FileOutputStream("c:\\java_data\\music.dat"));
oos.writeObject(list);
oos.close();
```

</details>
</details>
<details>
<summary><b>Oracle</b></summary>

<details>
<summary>01. 관계 데이터 모델, 관계 대수 (11.24)</summary>

#### 용어

| 데이터베이스 | 일반 용어 | 자바로 치면 |
|---|---|---|
| 릴레이션 | 테이블 | 클래스 |
| 속성 (attribute) | 컬럼 (열) | 인스턴스 변수 |
| 튜플 | 행 (row, 레코드) | 객체 |
| 도메인 | 속성이 가질 수 있는 값의 범위, 데이터형 | 데이터형 |

- 스키마: 테이블 구조 (설계도, 잘 안 바뀐다) → `Member(id, name, sex)`
- 인스턴스: 실제로 저장된 데이터 (계속 바뀐다) → `aaa, 홍길동, 남자`
- 오라클은 행(ROW) 단위로 데이터를 다룬다.

#### 테이블(릴레이션)의 특징

- 데이터베이스 안에서 테이블 이름은 유일하다.
- 한 테이블 안에서 속성(컬럼) 이름은 중복될 수 없다.
- 같은 행(튜플)이 중복될 수 없다.
- 한 칸에는 값이 하나만 들어간다. (`aaa,bbb`처럼 여러 값 X)
- 행, 열의 순서는 의미가 없다.

#### 관계 데이터 모델

테이블끼리의 관계로 데이터를 관리한다.

```
학생 ──── 수강 ──── 과목
고객 ──── 예약 ──── 영화
고객 ──── 결제 ──── 쇼핑몰
```

#### 키

| 키 | 뜻 | 예 (학생 테이블) |
|---|---|---|
| 슈퍼키 | 행을 유일하게 구분할 수 있는 속성 묶음 | 학번, 학번+이름 |
| 후보키 | 슈퍼키 중 꼭 필요한 속성만 남은 것 (최소성) | 학번, 주민번호 |
| 기본키 (PK) | 후보키 중 대표로 고른 키. 중복, NULL 불가 | 학번 |
| 대체키 | 기본키가 안 된 나머지 후보키 | 주민번호, 이메일 |
| 외래키 (FK) | 다른 테이블의 기본키를 참조하는 키 | 수강 테이블의 학번 |

#### 무결성

데이터가 정확하고 일관되게 유지되도록 잘못된 데이터가 못 들어가게 막는 규칙

- 개체 무결성 (기본키): 기본키는 중복, NULL이 될 수 없다.
- 참조 무결성 (외래키): 외래키 값은 참조하는 테이블에 실제로 있는 값이어야 한다.

```
학생: 학번 1, 2, 3
수강: (101, 학번 1, Java) O
      (104, 학번 4, HTML) X → 학생 테이블에 4번이 없어서 오류
```

#### 관계 대수

테이블에서 원하는 데이터를 꺼내는 연산 방법

| 연산 | 뜻 | SQL |
|---|---|---|
| 셀렉션 | 조건에 맞는 행 선택 | `WHERE deptno = 10` |
| 프로젝션 | 필요한 열만 선택 | `SELECT empno, ename, sal` |
| 합집합 | 두 결과 합치기 (중복 제거) | `UNION` |
| 교집합 | 양쪽에 다 있는 것 | `INTERSECT` |
| 차집합 | 한쪽에만 있는 것 | `MINUS` |
| 조인 | 두 테이블을 연결해서 추출 | `JOIN` |

```sql
SELECT * FROM emp WHERE deptno = 10
UNION
SELECT * FROM emp WHERE deptno = 20;      -- ;는 맨 마지막에 한 번만
```

Java ArrayList의 addAll / retainAll / removeAll과 같은 개념 (42번)

#### 조인 종류 (다음에 배울 것)

- EQUI JOIN (같은 값으로 연결): NATURAL JOIN, JOIN USING
- NON-EQUI JOIN (범위로 연결)
- OUTER JOIN: LEFT, RIGHT, FULL
- 오라클 전용 조인 문법 / ANSI 조인(모든 데이터베이스 표준)

</details>

<details>
<summary>02. SQL 기초, SELECT (11.24)</summary>

#### SQL 분류

| 분류 | 뜻 | 명령어 |
|---|---|---|
| DQL | 검색 | SELECT |
| DML | 데이터 조작 | INSERT, UPDATE, DELETE |
| DDL | 테이블 생성, 수정, 삭제 | CREATE, ALTER, DROP |
| DCL | 권한 | GRANT, REVOKE |
| TCL | 저장 / 취소 | COMMIT, ROLLBACK, SAVEPOINT |

SQL은 비절차적 언어다. 처리 순서를 적는 게 아니라 원하는 결과만 적으면 데이터베이스가 알아서 찾는다.

#### SELECT 형식

```sql
SELECT * | 컬럼1, 컬럼2       -- 필수
FROM 테이블명                -- 필수
[WHERE 조건]
[GROUP BY 컬럼]
[HAVING 그룹 조건]
[ORDER BY 컬럼 ASC|DESC];
```

실행 순서: FROM → WHERE → GROUP BY → HAVING → SELECT → ORDER BY

SELECT가 WHERE보다 늦게 실행돼서, SELECT에서 만든 별칭은 WHERE에서는 못 쓰고 ORDER BY에서는 쓸 수 있다.

#### 주의점

- 키워드는 대소문자 구분이 없다. (보통 대문자로 쓴다) 저장된 데이터는 구분한다. (`KING` ≠ `king`)
- 문자, 날짜는 작은따옴표 `' '`. 큰따옴표 `" "`는 별칭에 쓴다.
- 문장 끝에 `;` (자바에서 SQL을 보낼 때는 `;`을 빼고 보낸다)
- 날짜 기본 형식은 `YY/MM/DD`
- 한 줄로 써도 되고 여러 줄로 나눠 써도 된다.

#### 기본 문법

```sql
DESC emp;                                   -- 테이블 구조 (컬럼명, 데이터형) 확인

SELECT * FROM emp;                          -- 전체
SELECT empno, ename, sal FROM emp;          -- 원하는 컬럼만

SELECT DISTINCT deptno FROM emp;            -- 중복 제거 (Java의 Set)

SELECT empno "사번", ename AS 이름 FROM emp;  -- 별칭 (AS 생략 가능)

SELECT ename || '의 연봉은 ' || sal || '입니다' FROM emp;   -- 문자열 결합은 ||

SELECT * FROM emp WHERE empno = &사번;       -- 실행할 때 값을 입력받는다 (Scanner처럼)
```

#### ORDER BY 정렬

```sql
SELECT * FROM emp ORDER BY sal DESC;          -- 내림차순
SELECT * FROM emp ORDER BY hiredate;          -- 오름차순 (ASC 생략 가능)
SELECT * FROM emp ORDER BY 4;                 -- 4번째 컬럼으로 정렬
SELECT * FROM emp ORDER BY deptno, sal DESC;  -- deptno 오름차순 → 같으면 sal 내림차순
```

`ASC` / `DESC`는 바로 앞 컬럼에만 적용된다. `ORDER BY 7, 2 DESC`는 7번 오름차순, 2번 내림차순

</details>

<details>
<summary>03. WHERE 연산자 (11.24)</summary>

```sql
SELECT 컬럼 FROM 테이블 WHERE 컬럼 연산자 값;
```

#### 산술 연산자 + - * /

```sql
SELECT 10 + 3, 10 - 3, 10 * 3, 10 / 3 FROM DUAL;   -- 10/3 = 3.333... (정수/정수도 실수)
SELECT sal * 12, sal + NVL(comm, 0) FROM emp;       -- 연봉, 총급여
```

- DUAL: 테이블 없이 계산 결과만 확인할 때 쓰는 오라클 기본 테이블
- 나머지는 `%`가 아니라 `MOD(10, 3)`
- `+`는 덧셈만. 문자열 결합은 `||`
- NULL과 계산하면 결과도 NULL. `NVL(comm, 0)`으로 NULL을 0으로 바꿔서 계산한다.
- `'10' - 3`처럼 문자열도 자동으로 숫자로 바뀌지만, 변환 시간이 들어서 `TO_NUMBER('10')`를 쓴다. (Java의 parseInt)

#### 비교 연산자

`=`, `<>`(같지 않다, 권장) / `!=` / `^=`, `<`, `>`, `<=`, `>=`

숫자, 문자, 날짜 전부 비교할 수 있다.

```sql
SELECT * FROM emp WHERE sal >= 3400000;
SELECT * FROM emp WHERE hiredate < '20/07/22';
SELECT * FROM emp WHERE ename = '조하준';
```

#### 논리 연산자

`AND`(둘 다 참), `OR`(하나라도 참), `NOT`(반대). `&&`, `||`, `!`는 쓰지 않는다.

#### BETWEEN, IN, LIKE, IS NULL

| 연산자 | 쓰임 | 예 |
|---|---|---|
| `BETWEEN A AND B` | 범위 (A, B 포함) | `sal BETWEEN 3000000 AND 4000000` |
| `IN (값, 값)` | OR 여러 개를 짧게 | `deptno IN (10, 20, 30)` |
| `LIKE` | 문자 패턴 검색 | 아래 표 |
| `IS NULL` / `IS NOT NULL` | NULL 확인 (`= NULL`은 안 된다) | `comm IS NOT NULL` |
| `NOT` | 반대 | `NOT IN`, `NOT LIKE`, `NOT BETWEEN` |

| LIKE | 뜻 | Java |
|---|---|---|
| `'김%'` | 김으로 시작 | startsWith |
| `'%김'` | 김으로 끝 | endsWith |
| `'%김%'` | 김이 포함 | contains |
| `'__김'` | `_` 하나 = 아무 글자 하나 | 정규식 `.` |

여러 단어 검색은 `REGEXP_LIKE(name, 'A|B|C')` (Java 정규식과 같은 기호, 40번)

#### 예제

```sql
-- 2020년 입사자
SELECT * FROM emp WHERE hiredate >= '20/01/01' AND hiredate <= '20/12/31';
SELECT * FROM emp WHERE hiredate BETWEEN '20/01/01' AND '20/12/31';

-- 2025년 입사 + 직위가 사원
SELECT * FROM emp WHERE hiredate LIKE '25%' AND job = '사원';

-- 2020년 입사 + 성과급을 받는 사원
SELECT * FROM emp WHERE hiredate LIKE '20%' AND comm IS NOT NULL;

-- 2020년 입사 + 김씨
SELECT * FROM emp WHERE hiredate LIKE '20%' AND ename LIKE '김%';
```

날짜를 `'20/01/01'` 같은 문자열로 비교하는 건 날짜 형식 설정(YY/MM/DD)에 맞춰 자동 변환되기 때문이다. 설정이 다른 환경에서는 `TO_DATE('2020-01-01', 'YYYY-MM-DD')`처럼 형식을 직접 지정한다.

</details>
<details>
<summary>04. 내장함수 - 단일행 함수 (11.25)</summary>

#### 연산자 쓰임 (03번 복습)

| 연산자 | 쓰는 곳 |
|---|---|
| 비교 `=` | 로그인, 아이디 찾기, 상세보기 |
| BETWEEN | 페이지 나누기 |
| IN | 검색 필터 |
| LIKE `'%값%'` | 검색 |

- `=`는 WHERE에서는 비교, `UPDATE ... SET ename='Hong'`에서는 대입
- `LIKE '_채%'`: 두 번째 글자가 채 / `LIKE '___'`: 세 글자
- ORDER BY가 없으면 결과 순서는 보장되지 않는다.

#### 내장함수 종류

| | 단일행 함수 | 집계 함수 (05번) |
|---|---|---|
| 처리 단위 | 행마다 하나씩 결과 | 여러 행을 모아서 결과 하나 |
| 예 | LENGTH, SUBSTR, TO_CHAR | COUNT, SUM, AVG |

직접 만드는 함수(사용자 정의, `CREATE FUNCTION`)는 5장에서 배운다.

#### 문자 함수

| 함수 | 결과 | 쓰임 |
|---|---|---|
| `LENGTH('홍길동')` | 3 (글자 수) | |
| `LENGTHB('홍길동')` | 9 (byte 수, UTF-8에서 한글 1글자 = 3byte) | |
| `UPPER` / `LOWER` / `INITCAP('king')` | KING / king / King | |
| `LPAD('KING', 7, '*')` | `***KING` | |
| `RPAD('KING', 7, '*')` | `KING***` | 아이디 찾기 결과 가리기 (`ho**`) |
| `RPAD('KING', 3, '*')` | `KIN` (길이보다 짧으면 잘린다) | |
| `REPLACE('Hello Java', 'Java', 'Oracle')` | `Hello Oracle` | 크롤링 데이터 정리 |
| `TRIM(' 문자 ')` / `LTRIM` / `RTRIM` | 좌우 / 왼쪽 / 오른쪽 공백 제거 | |
| `TRIM('H' FROM 'HHHelloHH')` | `ello` (지정한 문자 제거) | |
| `ASCII('A')` / `CHR(65)` | 65 / `'A'` | |
| `SUBSTR('Hello', 1, 2)` | `He` (시작 위치, 개수) | |
| `INSTR('ABCDEDG', 'D', 1, 2)` | 6 (1번부터 찾아서 두 번째 D의 위치) | |
| `INSTR('ABCDEDG', 'D', -1, 1)` | 6 (뒤에서부터 찾기 = lastIndexOf) | |
| `CONCAT('Hello ', 'Oracle')` | `Hello Oracle` (문자열 결합 연산자와 같다) | |

- 오라클은 위치가 0이 아니라 **1부터** 시작한다. (Java substring은 0부터)
- 오라클 CONCAT은 2개만 합칠 수 있다. 검색어 붙이기는 `LIKE '%' || 값 || '%'` (MySQL은 `CONCAT('%', 값, '%')`)
- 자주 쓰는 것: LENGTH, SUBSTR, INSTR, RPAD, REPLACE

#### 숫자 함수

| 함수 | 결과 |
|---|---|
| `MOD(5, 2)` | 1 (나머지, Java의 %) |
| `ROUND(123.5678, 2)` | 123.57 (반올림) |
| `TRUNC(123.5678, 2)` | 123.56 (버림) |
| `CEIL(123.1)` | 124 (올림) |

```sql
SELECT CEIL(COUNT(*) / 10.0) FROM book;     -- 총 페이지 수
```

#### 날짜 함수

| 함수 | 결과 |
|---|---|
| `SYSDATE` | 현재 날짜 + 시간 |
| `SYSDATE + 1` / `SYSDATE - 1` | 내일 / 어제 (날짜에 숫자를 더하면 일 단위) |
| `MONTHS_BETWEEN(SYSDATE, hiredate)` | 두 날짜 사이의 개월 수 (실수) |
| `ADD_MONTHS(날짜, 7)` | 7개월 뒤 (적금, 보험 만기) |
| `LAST_DAY(SYSDATE)` | 이번 달 마지막 날 |
| `NEXT_DAY(SYSDATE, '목')` | 다음 목요일 |

```sql
SELECT ename, TRUNC(MONTHS_BETWEEN(SYSDATE, hiredate) / 12) "근속연수" FROM emp;
```

#### 변환 함수

| 함수 | 변환 |
|---|---|
| `TO_CHAR(날짜 또는 숫자, '형식')` | → 문자 |
| `TO_DATE('26/11/25', 'YY/MM/DD')` | 문자 → 날짜 (예약) |
| `TO_NUMBER('10')` | 문자 → 숫자 (Integer.parseInt) |

```sql
TO_CHAR(hiredate, 'YYYY-MM-DD HH24:MI:SS')   -- 2026-11-25 15:08:00
TO_CHAR(hiredate, 'YYYY"년" MM"월" DD"일"')   -- 글자는 큰따옴표로 감싼다
TO_CHAR(hiredate, 'DAY')                      -- 요일
TO_CHAR(sal, 'L999,999,999')                  -- ₩3,400,000 (L = 지역 통화 기호)
```

날짜 형식: YYYY(년) MM(월) DD(일) HH / HH24(시) MI(분) SS(초). 분이 MM이 아니라 MI인 점이 Java와 다르다.

#### 기타 함수: NVL, CASE, DECODE

```sql
SELECT ename, sal + NVL(comm, 0) FROM emp;          -- NULL이면 0으로
SELECT ename, NVL(TO_CHAR(comm), '없음') FROM emp;   -- 바꿀 값은 컬럼과 같은 데이터형이어야 해서 문자로 변환

SELECT ename, deptno,
       CASE
           WHEN deptno = 10 THEN '영업부'
           WHEN deptno = 20 THEN '개발부'
           ELSE '신입'
       END AS dname
FROM emp;

SELECT ename, DECODE(deptno, 10, '영업부', 20, '개발부', '신입') AS dname
FROM emp;
```

| | CASE | DECODE |
|---|---|---|
| 비교 | 모든 조건 (`>=`, BETWEEN 등) | 값이 같은지만 |
| 가독성 | 좋다 | 길어지면 읽기 어렵다 |
| Java로 치면 | if ~ else if | switch |

</details>

<details>
<summary>05. 집계 함수, 순위 (11.25)</summary>

여러 행을 모아서 결과 하나를 낸다. (컬럼 단위)

| 함수 | 결과 | 쓰임 |
|---|---|---|
| `COUNT(*)` | 행 개수 (NULL 포함) | 로그인, 아이디 중복 확인, 검색 결과 건수 |
| `COUNT(컬럼)` | NULL을 뺀 개수 | |
| `COUNT(DISTINCT 컬럼)` | 중복을 뺀 개수 | |
| `SUM` / `AVG` | 합계 / 평균 | |
| `MAX` / `MIN` | 최대 / 최소 | `MAX(no) + 1`로 새 번호 만들기 |

```sql
SELECT COUNT(*) FROM emp;                          -- 전체 사원 수
SELECT COUNT(comm) FROM emp;                       -- 성과급 받는 사원 수
SELECT COUNT(DISTINCT deptno) FROM emp;            -- 부서 개수
SELECT TO_CHAR(AVG(sal), '9,999,999') FROM emp;    -- 평균 급여
SELECT MIN(sal), MAX(sal) FROM emp;
```

- 집계 함수와 일반 컬럼은 같이 SELECT할 수 없다. (`SELECT ename, MAX(sal)` → 에러) 같이 쓰려면 GROUP BY로 묶는다.
- `TO_CHAR(AVG(sal))`처럼 집계 결과에 단일행 함수를 씌우는 건 된다.

#### 순위

```sql
SELECT ename, sal, RANK() OVER (ORDER BY sal DESC) AS rank FROM emp;
SELECT ename, sal, DENSE_RANK() OVER (ORDER BY sal DESC) AS rank FROM emp;
```

| 함수 | 동점 다음 순위 |
|---|---|
| RANK | 1, 2, 2, 4 (건너뜀) |
| DENSE_RANK | 1, 2, 2, 3 (이어짐) |

`OVER (ORDER BY ...)`로 무엇 기준의 순위인지 정한다.

</details>

<details>
<summary>06. 자바 - 오라클 연동 JDBC (11.25)</summary>

#### 구조

| 클래스 | 역할 |
|---|---|
| EmpVO, DeptVO | 테이블 한 행을 담는 클래스 (컬럼 = 변수) |
| EmpDAO | 오라클 연결, SQL 전송 (Data Access Object) |
| Login, EmpList | 화면 (JPanel) |
| UserMain | CardLayout으로 로그인 화면 → 목록 화면 전환 |

```java
@Data
public class EmpVO {
    private int empno, comm, sal, deptno;   // NUMBER → int
    private String ename, job;              // VARCHAR2 → String
    private Date hiredate;                  // DATE → java.util.Date
}
```

#### EmpDAO

```java
public class EmpDAO {
    private Connection conn;                // 연결
    private PreparedStatement ps;           // SQL 송수신
    private static EmpDAO dao;
    private final String URL = "jdbc:oracle:thin:@localhost:1521:XE";

    public EmpDAO() {                       // 드라이버 등록은 한 번만
        Class.forName("oracle.jdbc.driver.OracleDriver");
    }
    public void getConnection() {
        conn = DriverManager.getConnection(URL, "hr", "happy");
    }
    public void disConnection() {
        if (ps != null) ps.close();
        if (conn != null) conn.close();
    }
    public static EmpDAO newInstance() {    // 싱글턴: 객체를 하나만 만들어서 계속 재사용
        if (dao == null) dao = new EmpDAO();
        return dao;
    }

    public List<EmpVO> empAllData() {
        List<EmpVO> list = new ArrayList<EmpVO>();
        try {
            getConnection();                                       // 1. 연결
            String sql = "SELECT empno, ename, job, hiredate, deptno "
                       + "FROM emp "                               //    줄 끝 공백이 없으면 "empFROM"처럼 붙어서 에러
                       + "ORDER BY hiredate";                      // 2. SQL (끝에 ; 없음)
            ps = conn.prepareStatement(sql);                       // 3. 전송
            ResultSet rs = ps.executeQuery();                      // 4. 결과 받기
            while (rs.next()) {                                    // 5. 한 행씩 VO에 담아서 List에 추가
                EmpVO vo = new EmpVO();
                vo.setEmpno(rs.getInt(1));
                vo.setEname(rs.getString(2));
                vo.setHiredate(rs.getDate(4));
                list.add(vo);
            }
            rs.close();
        } catch (Exception ex) {
            ex.printStackTrace();
        } finally {
            disConnection();                                       // 6. 에러가 나도 반드시 닫기
        }
        return list;
    }
}
```

#### PreparedStatement와 `?`

```java
String sql = "SELECT ename FROM emp WHERE empno = ?";
ps = conn.prepareStatement(sql);    // SQL을 먼저 보내고
ps.setInt(1, empno);                // ?에 값을 나중에 채운다 (첫 번째 ? = 1, 0이 아니라 1부터)
ResultSet rs = ps.executeQuery();
```

값을 SQL 문자열에 직접 이어 붙이지 않아서 SQL Injection(입력값으로 SQL을 조작하는 해킹)을 막는다.

#### 로그인 처리

```java
public String isLogin(int empno, String ename) {
    // 1) SELECT COUNT(*) FROM emp WHERE empno = ?  → 0이면 "NOSABUN"
    // 2) SELECT ename FROM emp WHERE empno = ?     → 입력한 이름과 같으면 "OK", 다르면 "NONAME"
}
```

화면(UserMain)은 결과 문자열에 따라 메시지를 띄우고, OK면 `dao.empAllData()`로 목록을 받아서 테이블에 넣은 뒤 `card.show(getContentPane(), "LIST")`로 화면을 바꾼다.

</details>
<details>
<summary>07. 데이터베이스 기본 개념 (11.26)</summary>

| 용어 | 뜻 |
|---|---|
| 데이터베이스 | 데이터를 체계적으로 저장하고 관리하는 공간 |
| DBMS | 데이터베이스를 만들고 저장, 조회, 수정, 삭제, 보안, 백업, 동시성 제어를 하는 소프트웨어 |
| RDBMS | 데이터를 테이블로 저장하고 테이블 간 관계를 관리하는 DBMS (오라클, MySQL). 중복을 줄이고 무결성 규칙으로 일관성을 지킨다 |

#### 데이터 종류

| 종류 | 예 |
|---|---|
| 정형 | 오라클, MySQL 테이블에 저장된 데이터 |
| 반정형 | 구분은 되어 있는 데이터: HTML, XML, JSON |
| 비정형 | txt, pdf, 이미지 → 가공해서 필요한 것만 데이터베이스에 저장 |

#### 오라클이 SQL을 처리하는 순서

SQL 작성 → 파싱 (문법, 권한 확인) → 실행 → 결과 반환

`SELECT *`는 필요 없는 컬럼까지 읽어서 느려진다. 실무에서는 필요한 컬럼만 적는다.

</details>

<details>
<summary>08. GROUP BY, HAVING (11.26)</summary>

```sql
SELECT 그룹 컬럼, 집계 함수
FROM 테이블
[WHERE 행 조건]          -- 그룹으로 묶기 전에 행을 걸러낸다
GROUP BY 그룹 컬럼       -- 같은 값끼리 묶는다
[HAVING 그룹 조건]        -- 묶은 결과(집계 함수)로 그룹을 걸러낸다
[ORDER BY 정렬];
```

| | WHERE | HAVING |
|---|---|---|
| 걸러내는 대상 | 행 | 그룹 |
| 실행 시점 | GROUP BY 전 | GROUP BY 후 |
| 집계 함수 | 못 쓴다 | 쓴다 |

- SELECT에 쓸 수 있는 건 GROUP BY에 적은 컬럼과 집계 함수뿐이다.
- HAVING은 보통 GROUP BY와 같이 쓴다. (GROUP BY 없이 쓰면 테이블 전체가 한 그룹)
- 쓰임: 관리자 페이지 통계 (연도별 매출, 월별 주문 수, 부서별 인건비, 연도별 입사자 수)

#### GROUP BY 예제

```sql
-- 부서별 인원수, 급여 합계, 평균
SELECT deptno, COUNT(*) "인원수", SUM(sal) "급여총합", ROUND(AVG(sal)) "평균"
FROM emp
GROUP BY deptno
ORDER BY deptno;

-- 입사 연도별 (함수 결과로도 묶을 수 있다)
SELECT EXTRACT(YEAR FROM hiredate) "입사년도", COUNT(*) "인원수"
FROM emp
GROUP BY EXTRACT(YEAR FROM hiredate)
ORDER BY 1;

-- 성씨별
SELECT SUBSTR(ename, 1, 1), COUNT(*) FROM emp GROUP BY SUBSTR(ename, 1, 1);

-- 부서별 + 직위별 (이중 그룹)
SELECT deptno, job, COUNT(*) FROM emp GROUP BY deptno, job ORDER BY deptno, job DESC;

-- 성과급 받는 사원만 → 부서별 인원, 성과급 합계 (WHERE로 먼저 거르고 묶기)
SELECT deptno, COUNT(*), SUM(comm)
FROM emp
WHERE comm IS NOT NULL
GROUP BY deptno;
```

- `GROUP BY hiredate`는 날짜(+시간)가 완전히 같아야 한 그룹이라, 연도나 월로 묶을 때는 EXTRACT나 TO_CHAR를 쓴다.
- `EXTRACT(YEAR FROM 날짜)`: 숫자로 꺼낸다 (MONTH, DAY도 된다) / `TO_CHAR(날짜, 'YYYY')`: 문자로 꺼낸다
- 요일 이름(`'DY'`)으로 정렬하면 가나다순이 된다. 월~일 순서로 정렬하려면 `TO_CHAR(hiredate, 'D')` (일요일 = 1)
- `AVG(comm)`은 NULL을 빼서 성과급 받는 사람끼리의 평균이다. 전체 사원 기준은 `AVG(NVL(comm, 0))`
- 별칭은 GROUP BY에서도 못 쓴다. 큰따옴표 별칭 `"hire_date"`는 대소문자가 그대로라 ORDER BY에서도 똑같이 `"hire_date"`로 써야 한다.

#### HAVING 예제

```sql
-- 사원이 10명 이상인 부서
SELECT deptno, COUNT(*) FROM emp GROUP BY deptno HAVING COUNT(*) >= 10;

-- 평균 급여가 400만 원 이상인 부서
SELECT deptno, ROUND(AVG(sal)) FROM emp GROUP BY deptno HAVING AVG(sal) >= 4000000;

-- 사원 10명 이상이면서 최고 급여 600만 원 이상
SELECT deptno, COUNT(*), MAX(sal)
FROM emp
GROUP BY deptno
HAVING COUNT(*) >= 10 AND MAX(sal) >= 6000000;

-- 최고, 최저 급여 차이가 300만 원 이상
SELECT deptno, MAX(sal) - MIN(sal) FROM emp GROUP BY deptno HAVING MAX(sal) - MIN(sal) >= 3000000;

-- 평균 급여가 350만 ~ 500만 원
SELECT deptno, ROUND(AVG(sal)) FROM emp GROUP BY deptno HAVING AVG(sal) BETWEEN 3500000 AND 5000000;
```

</details>

<details>
<summary>09. JDBC (2) 페이징, 검색 (11.26)</summary>

#### 페이징

```java
public List<EmpVO> empListData(int page) {
    getConnection();
    String sql = "SELECT empno, ename, job, hiredate, sal "
               + "FROM emp "
               + "ORDER BY empno "
               + "OFFSET ? ROWS FETCH NEXT 10 ROWS ONLY";    // ?개 건너뛰고 10개만
    ps = conn.prepareStatement(sql);
    ps.setInt(1, (page * 10) - 10);                          // 1페이지 0, 2페이지 10 ...
    ResultSet rs = ps.executeQuery();
    // while (rs.next()) → EmpVO에 담아서 list.add
}

public int empTotalPage() {
    String sql = "SELECT CEIL(COUNT(*) / 10.0) FROM emp";   // 총 페이지 수
    ...
    rs.next();
    total = rs.getInt(1);
}
```

- `OFFSET ? ROWS FETCH NEXT 10 ROWS ONLY`: 오라클 12c부터. MySQL은 `LIMIT 0, 10`
- Java에서 subList로 자르던 페이지 나누기를 오라클에서 처리해서, 필요한 10개만 가져온다.

#### 검색

```java
String sql = "SELECT empno, ename, job, hiredate, sal "
           + "FROM emp "
           + "WHERE ename LIKE '%' || ? || '%'";     // ? 앞뒤에 %를 붙인다
ps = conn.prepareStatement(sql);
ps.setString(1, name);
```

`'%?%'`처럼 따옴표 안에 넣으면 ?가 그냥 글자로 취급돼서 setString에서 에러가 난다. ?는 따옴표 밖에 두고 `||`로 붙인다.

#### 데이터형 매칭

NUMBER → int (소수가 있으면 double) / CHAR, VARCHAR2, CLOB → String / DATE, TIMESTAMP → java.util.Date

DAO는 테이블 하나당 하나씩 만든다. (EmpDAO, DeptDAO ...)

</details>
<details>
<summary>10. JOIN (11.27)</summary>

#### 왜 쓰나

한 테이블에 다 넣으면 부서명, 근무지 같은 데이터가 행마다 중복된다. 그래서 테이블을 나눠서 저장하고(정규화), 조회할 때 공통 컬럼으로 다시 연결한다.

```
dept(1) ──< emp(n)                          부서 하나에 사원 여러 명
customer(1) ──< orders(n) >── (1)book       고객 1명이 여러 번 주문, 책 1권이 여러 번 팔린다
```

- orders처럼 두 테이블의 PK(custid, bookid)를 FK로 가지고 둘을 이어주는 테이블을 매핑 테이블이라고 한다.
- 연결하는 컬럼은 이름이 달라도 된다. 저장된 값만 같으면 된다.

#### 종류

| 종류 | 연결 조건 | 예 |
|---|---|---|
| 등가 조인 (EQUI JOIN) | `=` | `emp.deptno = dept.deptno` |
| 비등가 조인 (NON-EQUI JOIN) | BETWEEN, 비교 연산자 | `sal BETWEEN losal AND hisal` |
| NATURAL JOIN, JOIN USING | 이름이 같은 컬럼끼리 자동으로 `=` | `emp NATURAL JOIN dept` |

여기까지는 INNER JOIN이라 짝이 있는 행만 나온다. (deptno가 NULL인 사원은 빠진다) 짝이 없는 행까지 보려면 OUTER JOIN (11번)

#### 형식: 오라클 조인 / ANSI 조인 (권장, 모든 DB 공통)

```sql
-- 오라클 조인: FROM에 콤마, 연결 조건은 WHERE
SELECT empno, ename, dname, loc
FROM emp e, dept d
WHERE e.deptno = d.deptno;

-- ANSI 조인: JOIN ~ ON (INNER는 생략 가능)
SELECT empno, ename, dname, loc
FROM emp e JOIN dept d
ON e.deptno = d.deptno;

-- 컬럼명이 같을 때만 (잘 안 쓴다)
SELECT empno, ename, dname FROM emp NATURAL JOIN dept;
SELECT empno, ename, dname FROM emp JOIN dept USING (deptno);
```

- 양쪽에 다 있는 컬럼(deptno)은 `e.deptno`처럼 테이블명이나 별칭을 붙여야 한다. 안 붙이면 "열의 정의가 애매합니다" 에러
- NATURAL, USING은 반대로 연결 컬럼에 `e.deptno`처럼 붙이면 에러. 그냥 `deptno`
- 테이블에 별칭을 주면 그 SQL 안에서는 원래 이름(`emp.deptno`) 대신 별칭만 쓸 수 있다.

#### 예제

```sql
-- 비등가 조인: 급여가 어느 등급 범위에 들어가는지
SELECT ename, sal, grade
FROM emp JOIN salgrade
ON sal BETWEEN losal AND hisal;

-- 테이블 3개: JOIN ~ ON을 이어 붙인다 (오라클 조인은 WHERE에 AND로)
SELECT ename, dname, loc, grade
FROM emp JOIN dept ON emp.deptno = dept.deptno
         JOIN salgrade ON sal BETWEEN losal AND hisal;

SELECT o.orderid, c.name, b.bookname, o.saleprice
FROM orders o JOIN customer c ON o.custid = c.custid
              JOIN book b ON o.bookid = b.bookid;

-- 조인 + 검색 조건
SELECT ename, dname, loc
FROM emp JOIN dept ON emp.deptno = dept.deptno
WHERE loc = '수원' AND ename LIKE '황%';

-- 조인 + GROUP BY: 부서명별 사원 수, 평균 급여
SELECT dname, COUNT(*), ROUND(AVG(sal))
FROM emp JOIN dept ON emp.deptno = dept.deptno
GROUP BY dname;

-- emp 전체 컬럼 + dept 일부
SELECT emp.*, dname, loc FROM emp JOIN dept ON emp.deptno = dept.deptno;
```

수업에서는 검색 조건을 `ON ... AND loc = '수원'`처럼 ON 뒤에 붙였다. INNER JOIN에서는 WHERE에 써도 결과가 같으니까 연결 조건은 ON, 검색 조건은 WHERE로 나누면 읽기 쉽다. (OUTER JOIN에서는 결과가 달라진다, 11번)

</details>

<details>
<summary>11. OUTER JOIN, 집합 연산자 (11.27)</summary>

INNER JOIN은 짝이 맞는 행만 나온다. OUTER JOIN은 짝이 없는 행도 남기고 빈 쪽을 NULL로 채운다. (사원이 없는 부서 확인 같은 관리자 페이지)

| 종류 | 결과 |
|---|---|
| LEFT OUTER JOIN | 교집합 + 왼쪽 테이블에만 있는 행 |
| RIGHT OUTER JOIN | 교집합 + 오른쪽 테이블에만 있는 행 |
| FULL OUTER JOIN | 교집합 + 왼쪽에만 있는 행 + 오른쪽에만 있는 행 (ANSI로만 가능) |

```sql
-- 모든 부서 + 사원 이름 (사원이 없는 부서는 ename이 NULL)
SELECT d.deptno, dname, ename
FROM dept d LEFT OUTER JOIN emp e
ON d.deptno = e.deptno;

-- 같은 결과: 테이블 순서를 바꾸면 RIGHT
SELECT d.deptno, dname, ename
FROM emp e RIGHT OUTER JOIN dept d
ON e.deptno = d.deptno;

-- 오라클 조인: NULL로 채워질 쪽(데이터가 없는 쪽)에 (+)
SELECT d.deptno, dname, ename
FROM dept d, emp e
WHERE d.deptno = e.deptno(+);
```

- LEFT, RIGHT는 FROM에서 전부 보여줄 테이블이 어느 쪽에 있는지다. 전부 보여줄 dept가 왼쪽이면 LEFT
- OUTER는 생략 가능 (`LEFT JOIN`)
- (+)는 양쪽에 동시에 못 붙인다. 그래서 FULL은 ANSI로만 쓴다.

```sql
-- 부서별 평균 급여 (사원 없는 부서도 나오고 평균은 NULL)
SELECT dname, ROUND(AVG(sal))
FROM dept LEFT JOIN emp ON dept.deptno = emp.deptno
GROUP BY dname;

-- 사원이 없는 부서 수: 짝이 없어서 emp 쪽이 NULL인 행만 센다
SELECT COUNT(*)
FROM dept LEFT JOIN emp ON dept.deptno = emp.deptno
WHERE empno IS NULL;
```

- OUTER JOIN으로 부서별 사원 수를 셀 때는 `COUNT(empno)`. 사원이 없는 부서도 NULL 행이 하나 생겨서 `COUNT(*)`는 1이 나온다.
- 조건을 ON에 쓰는지 WHERE에 쓰는지에 따라 결과가 다르다.

```sql
SELECT dname, ename
FROM dept d LEFT JOIN emp e
ON d.deptno = e.deptno AND e.job = '과장';    -- 모든 부서 출력, 과장이 없는 부서는 ename NULL

SELECT dname, ename
FROM dept d LEFT JOIN emp e
ON d.deptno = e.deptno
WHERE e.job = '과장';                          -- 과장이 있는 부서만 (INNER JOIN과 같아진다)
```

#### 집합 연산자

SELECT 결과 두 개를 위아래로 합친다. (JOIN은 옆으로 붙인다)

aaa: 1 2 3 4 5 / bbb: 4 5 6 7 8

| 연산자 | 결과 |
|---|---|
| UNION | 1 ~ 8 (중복 제거) |
| UNION ALL | 1 2 3 4 5 4 5 6 7 8 (중복 그대로, 중복 검사를 안 해서 더 빠르다) |
| INTERSECT | 4 5 |
| bbb MINUS aaa | 6 7 8 |

```sql
SELECT no FROM aaa
UNION ALL
SELECT no FROM bbb;
```

위아래 SELECT의 컬럼 개수와 데이터형이 같아야 한다. ORDER BY는 맨 마지막에 한 번만 쓴다.

</details>

<details>
<summary>12. JDBC (3) 조인 결과 VO에 담기 (11.27)</summary>

조인하면 emp 컬럼과 dept 컬럼이 같이 온다. EmpVO 안에 DeptVO를 넣어서(포함 클래스) 받는다.

```java
@Data
public class DeptVO {
    private int deptno;
    private String dname, loc;
}

@Getter @Setter
public class EmpVO {
    private int empno, deptno, sal, comm;
    private String ename, job;
    private Date hiredate;
    private DeptVO dvo = new DeptVO();   // new를 안 하면 getDvo()가 null → NullPointerException
}
```

```java
String sql = "SELECT empno, ename, job, hiredate, sal, dname, loc "
           + "FROM emp JOIN dept "
           + "ON emp.deptno = dept.deptno "
           + "ORDER BY empno ASC";
...
while (rs.next()) {
    EmpVO vo = new EmpVO();
    vo.setEmpno(rs.getInt(1));
    vo.setEname(rs.getString(2));
    ...
    vo.getDvo().setDname(rs.getString(6));   // dept 컬럼은 DeptVO에
    vo.getDvo().setLoc(rs.getString(7));
    list.add(vo);
}

// 꺼낼 때
System.out.println(vo.getEname() + " " + vo.getDvo().getDname() + " " + vo.getDvo().getLoc());
```

- `rs.getXxx(번호)`의 번호는 SELECT에 적은 컬럼 순서다. (1부터)
- INNER JOIN이라 부서가 없는 사원은 목록에서 빠진다. 전부 보여줘야 하면 LEFT JOIN

</details>
<details>
<summary>13. 서브쿼리 (1) WHERE 서브쿼리 (11.30)</summary>

SQL 안에 들어가는 또 다른 SELECT. 먼저 필요한 값을 구하고(서브쿼리) 그 결과로 최종 조회(메인쿼리)를 한다.

```sql
-- 따로 하면 SQL 2번
SELECT AVG(sal) FROM emp;                    -- 4514000
SELECT * FROM emp WHERE sal < 4514000;

-- 서브쿼리로 합치면 1번
SELECT * FROM emp
WHERE sal < (SELECT AVG(sal) FROM emp);
```

- 서브쿼리는 괄호로 감싸고 SELECT만 쓴다. 서브쿼리가 먼저 실행되고 결과가 메인쿼리로 들어간다.
- 자바에서 SQL을 한 번만 보내면 돼서 빠르다. 값을 직접 적으면 데이터가 바뀔 때 틀려진다.
- SELECT뿐 아니라 INSERT, UPDATE, DELETE 안에도 쓸 수 있다.

| 위치 | 이름 | 역할 |
|---|---|---|
| WHERE 뒤 | 일반 서브쿼리 | 조건 값 |
| SELECT 뒤 | 스칼라 서브쿼리 | 컬럼 대신 (14번) |
| FROM 뒤 | 인라인뷰 | 테이블 대신 (14번) |

#### 단일행 서브쿼리: 결과가 1개 → `=`, `<>`, `>`, `<` ...

```sql
SELECT ename, sal FROM emp WHERE sal = (SELECT MAX(sal) FROM emp);                  -- 최고 급여 사원
SELECT * FROM emp WHERE sal > (SELECT sal FROM emp WHERE ename = '김민준');           -- 김민준보다 많이
SELECT * FROM emp WHERE job = (SELECT job FROM emp WHERE ename = '박도윤');           -- 박도윤과 같은 직급
SELECT * FROM emp WHERE deptno = (SELECT deptno FROM dept WHERE dname = '개발부');    -- 다른 테이블 값으로 조건

-- 커미션 받는 사원 중 최고 급여 (메인쿼리에도 조건을 걸어야 커미션 없는 동급여 사원이 안 섞인다)
SELECT * FROM emp
WHERE comm IS NOT NULL
AND sal = (SELECT MAX(sal) FROM emp WHERE comm IS NOT NULL);

-- 영업부 평균보다 많이 받는 사원 (서브쿼리 안에 서브쿼리)
SELECT * FROM emp
WHERE sal > (SELECT AVG(sal) FROM emp
             WHERE deptno = (SELECT deptno FROM dept WHERE dname = '영업부'));
```

`=` 같은 단일행 연산자에 결과가 여러 행인 서브쿼리를 쓰면 "단일 행 하위 질의에 2개 이상의 행이 리턴되었습니다" 에러

#### 다중행 서브쿼리: 결과가 여러 개 → IN, ANY, ALL, EXISTS

| 연산자 | 뜻 | 같은 뜻 |
|---|---|---|
| `IN` | 결과 중 하나와 같으면 | `= ANY` |
| `> ANY` (= SOME) | 한 명보다라도 크면 | `> MIN` |
| `< ANY` | 한 명보다라도 작으면 | `< MAX` |
| `> ALL` | 전부보다 크면 | `> MAX` |
| `< ALL` | 전부보다 작으면 | `< MIN` |
| `EXISTS` | 서브쿼리 결과가 1행이라도 있으면 | - |

```sql
-- 개발부, 영업부 사원
SELECT * FROM emp
WHERE deptno IN (SELECT deptno FROM dept WHERE dname IN ('개발부', '영업부'));

-- 10번 부서 누구 한 명보다라도 많이 = 10번 부서 최저 급여보다 많이
SELECT * FROM emp WHERE sal > ANY (SELECT sal FROM emp WHERE deptno = 10);
SELECT * FROM emp WHERE sal > (SELECT MIN(sal) FROM emp WHERE deptno = 10);

-- 10번 부서 모든 사원보다 많이 = 10번 부서 최고 급여보다 많이
SELECT * FROM emp WHERE sal > ALL (SELECT sal FROM emp WHERE deptno = 10);
SELECT * FROM emp WHERE sal > (SELECT MAX(sal) FROM emp WHERE deptno = 10);
```

ANY, ALL은 MIN, MAX로 바꿔 쓰는 게 읽기 쉽다. IN 안에서는 중복이 있어도 결과가 같아서 DISTINCT가 필요 없다.

#### 다중 열 서브쿼리: 컬럼 여러 개를 한 번에 비교

```sql
-- 부서별 최고 급여를 받는 사원
SELECT ename, deptno, sal FROM emp
WHERE (deptno, sal) IN (SELECT deptno, MAX(sal) FROM emp GROUP BY deptno);
```

`sal IN (SELECT MAX(sal) ...)`만 쓰면 다른 부서 최고 급여와 금액이 같은 사원도 섞여 나온다. 그래서 부서번호와 같이 비교한다.

#### EXISTS

```sql
-- 사원이 한 명이라도 있는 부서 / 한 명도 없는 부서
SELECT * FROM dept d
WHERE EXISTS (SELECT 1 FROM emp e WHERE e.deptno = d.deptno);

SELECT * FROM dept d
WHERE NOT EXISTS (SELECT 1 FROM emp e WHERE e.deptno = d.deptno);
```

| IN | EXISTS |
|---|---|
| 값이 서브쿼리 결과 목록에 있는지 | 조건에 맞는 행이 있는지 |
| 값 중심 | 존재 여부 중심. 하나 찾으면 바로 멈춘다 |

- EXISTS는 있는지만 보니까 `SELECT 1`처럼 아무 값이나 적는다.
- 서브쿼리 안에서 메인쿼리 컬럼(`d.deptno`)을 쓰는 걸 상관 서브쿼리라고 한다. 메인쿼리 행마다 다시 실행된다.
- `NOT IN`은 서브쿼리 결과에 NULL이 하나라도 있으면 결과가 0건이 된다. (`deptno NOT IN (SELECT deptno FROM emp)`에서 deptno가 NULL인 사원이 있으면 0건) 없는 걸 찾을 때는 NOT EXISTS가 안전하다.

</details>

<details>
<summary>14. 서브쿼리 (2) 스칼라 서브쿼리, 인라인뷰, ROWNUM (11.30)</summary>

#### 스칼라 서브쿼리: SELECT 뒤, 컬럼 대신

```sql
-- 조인 없이 부서명, 근무지 가져오기
SELECT empno, ename, job,
       (SELECT dname FROM dept d WHERE d.deptno = e.deptno) AS dname,
       (SELECT loc FROM dept d WHERE d.deptno = e.deptno) AS loc
FROM emp e;

-- 사원마다 소속 부서 인원수
SELECT ename, deptno,
       (SELECT COUNT(*) FROM emp e2 WHERE e2.deptno = e1.deptno) AS cnt
FROM emp e1;

-- 급여 옆에 전체 평균
SELECT ename, sal, (SELECT ROUND(AVG(sal)) FROM emp) AS avg_sal FROM emp;
```

- 결과가 반드시 1행 1열이어야 한다. 여러 행이 나오면 에러
- 맞는 값이 없으면 NULL이 나온다. 그래서 부서가 없는 사원도 빠지지 않는다. (LEFT JOIN처럼)
- 행마다 실행되니까 가져올 컬럼이 많으면 JOIN이 낫다. 자주 쓰는 건 FUNCTION으로 만든다.

#### 인라인뷰: FROM 뒤, 테이블 대신

먼저 정렬이나 집계를 해둔 결과를 테이블처럼 쓴다.

```sql
-- 급여 상위 5명 (Top-N)
SELECT ename, sal, ROWNUM
FROM (SELECT ename, sal FROM emp ORDER BY sal DESC)
WHERE ROWNUM <= 5;

-- 사원 수가 가장 많은 부서의 사원
SELECT * FROM emp
WHERE deptno = (SELECT deptno
                FROM (SELECT deptno, COUNT(*) cnt FROM emp GROUP BY deptno ORDER BY cnt DESC)
                WHERE ROWNUM = 1);
```

#### ROWNUM

조회 결과에 1부터 번호를 붙이는 가상 컬럼. 테이블에 저장된 컬럼이 아니다.

- 번호는 WHERE에서 붙고 ORDER BY는 그 다음이다. `SELECT ... FROM emp WHERE ROWNUM <= 5 ORDER BY sal DESC`는 아무 5명을 뽑아서 정렬한 것. 정렬 먼저 하려면 인라인뷰 안에서 ORDER BY
- `ROWNUM = 2`, `ROWNUM BETWEEN 11 AND 20`은 0건이다. 1번이 조건에서 떨어지면 다음 행이 다시 1번이 되기 때문
- 중간 범위가 필요하면 인라인뷰에서 ROWNUM에 별칭을 붙여 일반 컬럼으로 만든다. (12c 이전 페이징 방식, 지금은 OFFSET / FETCH, 09번)

```sql
SELECT ename, sal, num
FROM (SELECT ename, sal, ROWNUM AS num
      FROM (SELECT ename, sal FROM emp ORDER BY sal DESC))
WHERE num BETWEEN 11 AND 20;
```

쓰임: 인기 순위, 조회수 많은 상품, 구매 많은 고객 같은 상위 N개, 페이징

#### JOIN vs 서브쿼리

| | JOIN | 서브쿼리 |
|---|---|---|
| 개념 | 데이터 + 데이터 (테이블을 옆으로 연결) | SQL + SQL (먼저 구한 값을 이용) |
| 쓰임 | 여러 테이블 컬럼을 같이 출력, 누락 데이터 확인 (OUTER) | 평균, 최대, 최소 비교, 존재 여부, 집계한 결과를 다시 가공 |

</details>

<details>
<summary>15. JDBC (4) INSERT, 지니 뮤직 저장 (11.30)</summary>

Jsoup으로 지니 차트를 읽어서(자바 26번과 같은 방식) MusicVO에 담고, `dao.genieInsert(vo)`로 오라클에 저장한다.

```java
public void genieInsert(MusicVO vo) {
    try {
        getConnection();
        String sql = "INSERT INTO genie_music VALUES("
                   + "(SELECT NVL(MAX(mno) + 1, 1) FROM genie_music),"   // 번호 자동 증가
                   + "?, ?, ?, ?, ?, ?, ?, '')";
        ps = conn.prepareStatement(sql);
        ps.setInt(1, vo.getCno());
        ps.setString(2, vo.getTitle());
        ...
        ps.setInt(7, vo.getIdcrement());
        ps.executeUpdate();
    } catch (Exception ex) {
        ex.printStackTrace();
    } finally {
        disConnection();
    }
}
```

| 메소드 | SQL | 리턴 |
|---|---|---|
| `executeQuery()` | SELECT | ResultSet |
| `executeUpdate()` | INSERT, UPDATE, DELETE | 처리된 행 개수 (int) |

- `NVL(MAX(mno) + 1, 1)`: 테이블이 비어 있으면 MAX가 NULL이라 1부터 시작한다. (나중에 SEQUENCE로 바꾼다)
- 오라클에서 `''`(빈 문자열)는 NULL로 저장된다.
- 자바에서 실행하면 자동 커밋이라 COMMIT을 안 해도 저장된다. SQL Developer에서 직접 INSERT하면 COMMIT 해야 한다.
- 컬럼 목록 없이 `VALUES(...)`만 쓰면 테이블 컬럼 순서와 개수를 정확히 맞춰야 한다. `INSERT INTO genie_music(mno, cno, title, ...) VALUES(...)`처럼 컬럼을 적으면 안전하다.
- 드라이버: 오라클 `oracle.jdbc.driver.OracleDriver` (ojdbc11.jar) / MySQL `com.mysql.cj.jdbc.Driver`. jar는 mvnrepository.com에서 받는다.

</details>
<details>
<summary>16. 서브쿼리 보충, VIEW, INDEX (12.01)</summary>

#### 다중 열 서브쿼리: 그룹별 1등 찾기

```sql
-- 직급별 최고 급여 사원
SELECT ename, job, sal FROM emp
WHERE (job, sal) IN (SELECT job, MAX(sal) FROM emp GROUP BY job);

-- 부서별로 가장 먼저 입사한 사원
SELECT ename, deptno, hiredate FROM emp
WHERE (deptno, hiredate) IN (SELECT deptno, MIN(hiredate) FROM emp GROUP BY deptno);
```

GROUP BY 컬럼과 MAX, MIN을 묶어서 비교하는 패턴이다. (부서별, 직급별, 입사년도별 1등)

#### 인라인뷰에서 만든 별칭은 바깥에서 컬럼처럼 쓴다

```sql
-- 평균 급여가 500만 이상인 부서 (HAVING과 같은 역할)
SELECT deptno, avg_sal
FROM (SELECT deptno, ROUND(AVG(sal)) AS avg_sal FROM emp GROUP BY deptno)
WHERE avg_sal >= 5000000;
```

같은 SELECT 안에서는 별칭을 WHERE에 못 쓴다.(02번) 하지만 인라인뷰의 별칭은 바깥 쿼리에서 보면 진짜 컬럼이라 WHERE에서 쓸 수 있다.

#### VIEW, INDEX (자세한 건 다음에)

| 객체 | 뜻 | 쓰임 |
|---|---|---|
| VIEW | SELECT문을 이름 붙여 저장한 것. 데이터는 저장하지 않는다 | 복잡한 쿼리 재사용, 보안 (테이블 대신 뷰에만 권한을 준다) |
| INDEX | 검색 속도를 높이는 목차 | 검색, 정렬이 많은 컬럼 |

</details>

<details>
<summary>17. DDL - 테이블 생성, 데이터형, 제약조건 (12.01)</summary>

```sql
CREATE TABLE board (
    no       NUMBER,
    name     VARCHAR2(51),
    subject  VARCHAR2(4000),
    content  CLOB,
    pwd      VARCHAR2(10),
    regdate  DATE DEFAULT SYSDATE,      -- 값을 안 넣으면 현재 시간
    hit      NUMBER DEFAULT 0           -- 값을 안 넣으면 0
);
```

설계 순서: 필요한 컬럼 뽑기 (개념적 설계) → 데이터형, 제약조건 정하기 (논리적 설계)

#### 이름 규칙 (테이블, 컬럼)

- 문자로 시작한다. 숫자는 쓸 수 있지만 맨 앞은 안 된다.
- 특수문자는 `_`, `$`, `#`만 된다. 공백, 키워드(SELECT 등)는 안 된다.
- 대소문자 구분 없이 대문자로 저장된다. 그래서 `user_tables`에서 찾을 때는 대문자로 쓴다: `SELECT * FROM user_tables WHERE table_name = 'BOARD';`
- 테이블명은 같은 계정 안에서 유일하고, 컬럼명은 한 테이블 안에서 유일하다. (테이블명과 컬럼명은 같아도 된다)
- 길이: 30byte (12.2 버전부터 128byte)
- 한글도 되지만 서버 환경(리눅스 등)에 따라 깨질 수 있어서 영어로 짓는다.

#### 데이터형

| 구분 | 데이터형 | 설명 | 예 |
|---|---|---|---|
| 문자 | CHAR(n) | 고정 길이, 최대 2000byte. 글자 수가 항상 같을 때 | 성별 `CHAR(6)`, y/n `CHAR(1)` |
| 문자 | VARCHAR2(n) | 가변 길이, 최대 4000byte. 가장 많이 쓴다 | 이름, 주소, 이메일, 제목 |
| 문자 | CLOB | 긴 문자 (4GB) | 본문, 줄거리, 자기소개 |
| 숫자 | NUMBER | 자리수 제한 없음 (정수, 실수 다 된다) | 번호, 수량, 가격 |
| 숫자 | NUMBER(5) | 정수 5자리 | 재고 |
| 숫자 | NUMBER(8,2) | 전체 8자리 중 소수 2자리 (정수부 6자리) | 가격, 평점 |
| 날짜 | DATE | 날짜 + 시간 (초까지) | 등록일, 가입일, 예약일 |
| 날짜 | TIMESTAMP | 소수점 아래 초까지 | 로그, 이벤트 발생 시간 |
| 기타 | BLOB | 바이너리 (4GB) | 이미지, 동영상 |
| 기타 | BFILE | 파일은 밖에 두고 위치만 저장 | 큰 사진, 설계도 |

- CHAR는 남는 자리를 공백으로 채운다. `CHAR(6)`에 'y'를 넣으면 'y' + 공백 5칸. 그래서 길이가 일정한 값에만 쓴다.
- 한글은 1글자 3byte (UTF-8). `VARCHAR2(30)`이면 한글 10글자
- 자바에서는 문자 → String, NUMBER → int / double, DATE → java.util.Date, BLOB → InputStream

#### 제약조건

| 제약조건 | 뜻 |
|---|---|
| PRIMARY KEY | 행 구분자. 중복 X, NULL X (테이블에 하나) |
| FOREIGN KEY | 다른 테이블의 PK를 참조. 그 테이블에 있는 값만 들어간다 |
| UNIQUE | 중복 X, NULL은 허용 (이메일, 전화번호) |
| NOT NULL | 반드시 입력 |
| CHECK | 정해진 값만 (`CHECK (sex IN ('남자', '여자'))`) |
| DEFAULT | 값을 안 넣으면 들어갈 기본값 |

한 컬럼에 여러 개를 걸 수 있다. 위 board 테이블은 아직 제약조건이 없어서 no가 중복되거나 NULL이어도 들어간다. 보통은 이렇게 만든다.

```sql
CREATE TABLE board (
    no       NUMBER PRIMARY KEY,
    name     VARCHAR2(51) NOT NULL,
    subject  VARCHAR2(4000) NOT NULL,
    content  CLOB NOT NULL,
    pwd      VARCHAR2(10) NOT NULL,
    regdate  DATE DEFAULT SYSDATE,
    hit      NUMBER DEFAULT 0
);
```

#### 테이블 변경, 삭제

| 명령 | 하는 일 |
|---|---|
| `ALTER TABLE board ADD email VARCHAR2(100)` | 컬럼 추가 |
| `ALTER TABLE board MODIFY name VARCHAR2(100)` | 컬럼 데이터형, 크기 변경 |
| `ALTER TABLE board DROP COLUMN email` | 컬럼 삭제 |
| `RENAME board TO board2` | 테이블 이름 변경 |
| `TRUNCATE TABLE board` | 데이터만 전부 삭제 (테이블 구조는 남는다) |
| `DROP TABLE board` | 테이블 자체 삭제 |

</details>

<details>
<summary>18. DML, TCL - INSERT, UPDATE, DELETE, COMMIT (12.01)</summary>

```sql
-- 컬럼을 골라서 넣기: 안 적은 컬럼은 DEFAULT 값 (DEFAULT가 없으면 NULL)
INSERT INTO board(no, name, subject, content, pwd)
VALUES(1, '홍길동', '오라클 CRUD', '오라클 CRUD', '1234');

-- 컬럼 목록 생략: 모든 컬럼을 순서대로 넣어야 한다. 기본값을 쓰려면 DEFAULT라고 적는다
INSERT INTO board VALUES(2, '심청이', '오라클 CRUD', '오라클 CRUD', '1234', DEFAULT, DEFAULT);

-- 번호 자동 증가 (서브쿼리)
INSERT INTO board(no, name, subject, content, pwd)
VALUES((SELECT NVL(MAX(no) + 1, 1) FROM board), '홍길동', '오라클 CRUD', '오라클 CRUD', '1234');

-- 수정: 여러 컬럼은 콤마로
UPDATE board SET
subject = '오라클 자바 연동을 위한 CRUD',
hit = hit + 1
WHERE no = 1;

-- 삭제
DELETE FROM board WHERE no IN (1, 2);

COMMIT;
```

UPDATE, DELETE에 WHERE가 없으면 테이블 전체 행이 바뀌거나 지워진다.

#### COMMIT, ROLLBACK

| | DML (INSERT, UPDATE, DELETE) | DDL (CREATE, ALTER, DROP, TRUNCATE) |
|---|---|---|
| 대상 | 행 (데이터) | 테이블 같은 객체 |
| 저장 | COMMIT 해야 확정 | 실행하면 자동 COMMIT |
| 되돌리기 | COMMIT 전이면 ROLLBACK 가능 | 안 된다 |

- DDL을 실행하면 그 전에 COMMIT 안 한 DML까지 같이 COMMIT된다.
- 자바(JDBC)는 자동 커밋이다. SQL Developer는 직접 COMMIT 해야 한다.
- SQL Developer에서 바꾸고 COMMIT 안 한 데이터는 자바(다른 접속)에서 안 보인다. 그 행을 자바에서 UPDATE, DELETE하면 락이 걸려서 프로그램이 멈춘다.
- DELETE는 DML이라 WHERE로 골라서 지우고 ROLLBACK도 된다. TRUNCATE는 DDL이라 전부 지우고 되돌릴 수 없지만 빠르다.

#### DCL (권한)

```sql
GRANT CREATE VIEW TO hr;       -- hr에게 뷰를 만들 권한 주기 (관리자 계정에서 실행)
REVOKE CREATE VIEW FROM hr;    -- 권한 회수
```

</details>

<details>
<summary>19. JDBC (5) 게시판 CRUD (12.01)</summary>

| 기능 | SQL | DAO 메소드 | 리턴 |
|---|---|---|---|
| 목록 | SELECT ... OFFSET | `boardList(page)` | `List<BoardVO>` |
| 총 페이지 | `SELECT CEIL(COUNT(*)/10)` | `boardTotalPage()` | int |
| 글쓰기 | INSERT | `boardInsert(vo)` | int (추가된 행 수) |
| 상세보기 | UPDATE hit → SELECT | `boardDetailData(no)` | BoardVO |
| 수정 | SELECT → pwd 확인 → UPDATE | `boardUpdateData(no)`, `boardUpdate(vo)` | BoardVO, boolean |
| 삭제 | SELECT → pwd 확인 → DELETE | `boardDelete(no, pwd)` | boolean |

게시물 1개는 VO, 여러 개는 `List<VO>`로 주고받는다. DAO와 VO는 윈도우, 웹, 모바일 어디서든 그대로 쓰고 화면만 바뀐다.

#### 상세보기: 조회수 증가 + 조회

```java
public BoardVO boardDetailData(int no) {
    BoardVO vo = new BoardVO();
    try {
        getConnection();
        String sql = "UPDATE board SET hit = hit + 1 WHERE no = ?";
        ps = conn.prepareStatement(sql);
        ps.setInt(1, no);
        ps.executeUpdate();                       // 조회수 증가

        sql = "SELECT no, name, subject, content, regdate, hit FROM board WHERE no = ?";
        ps = conn.prepareStatement(sql);
        ps.setInt(1, no);
        ResultSet rs = ps.executeQuery();
        rs.next();                                // 결과가 1행이면 while 대신 next() 한 번
        vo.setNo(rs.getInt(1));
        ...
        rs.close();
    } catch (Exception ex) {
        ex.printStackTrace();
    } finally {
        disConnection();
    }
    return vo;
}
```

#### 수정, 삭제: 비밀번호 확인 후 실행

```java
String sql = "SELECT pwd FROM board WHERE no = ?";
...
String db_pwd = rs.getString(1);
if (db_pwd.equals(pwd)) {                         // 입력한 비밀번호와 DB 비밀번호 비교
    sql = "DELETE FROM board WHERE no = ?";
    ...
    ps.executeUpdate();
    bCheck = true;                                // 화면: true면 목록으로, false면 "비밀번호가 틀립니다"
}
```

SQL 하나로도 된다: `DELETE FROM board WHERE no = ? AND pwd = ?` → `executeUpdate()`가 1이면 성공, 0이면 비밀번호가 틀린 것

#### 화면 (BoardMain)

- CardLayout으로 LIST, INSERT, DETAIL, UPDATE, DELETE 화면을 바꾼다. (`card.show(getContentPane(), "LIST")`)
- 목록 새로 고침: `model.removeRow(i)`로 뒤에서부터 지우고 다시 `addRow`
- 테이블 더블클릭: `mouseClicked`에서 `e.getClickCount() == 2` → `model.getValueAt(row, 0)`(번호)으로 상세보기
- 입력값 검사: `if (name.trim().length() < 1) { nameTf.requestFocus(); return; }` → NOT NULL 컬럼은 화면에서 먼저 막는다
- 비밀번호: `JPasswordField.getPassword()`는 char[]라서 `String.valueOf()`로 바꾼다
- `java.util.*`와 `java.awt.*`를 같이 import하면 List가 양쪽에 있어서 충돌한다. `import java.util.List;`를 따로 적어서 해결
- 화면 이동: 글쓰기, 삭제 후 → 목록 / 수정 후 → 상세보기

</details>
<details>
<summary>20. VIEW, SEQUENCE, INDEX (12.03)</summary>

#### VIEW: SELECT문을 저장한 가상 테이블

데이터는 저장하지 않고 SELECT문만 저장한다. 조회할 때마다 저장된 SELECT가 실행된다.

```sql
-- 만들기 (OR REPLACE: 있으면 덮어쓰기)
CREATE OR REPLACE VIEW emp_dept_v
AS
  SELECT empno, ename, job, sal, dname, loc
  FROM emp JOIN dept ON emp.deptno = dept.deptno;

-- 테이블처럼 사용
SELECT * FROM emp_dept_v WHERE loc = '서울';

-- 저장된 SELECT문 확인 (이름은 대문자로)
SELECT text FROM user_views WHERE view_name = 'EMP_DEPT_V';

DROP VIEW emp_dept_v;
```

- 쓰임: 복잡한 JOIN, 서브쿼리를 짧게 재사용 / 보안 (급여 같은 컬럼을 빼고 뷰만 보여준다)
- 권한이 없으면 관리자 계정에서 `GRANT CREATE VIEW TO hr;` (18번)
- 뷰로는 조회만 하게 하려면 끝에 `WITH READ ONLY`

| 종류 | 참조 | INSERT, UPDATE, DELETE |
|---|---|---|
| 단순뷰 | 테이블 1개, 함수, GROUP BY 없음 | 된다 (원본 테이블이 바뀐다) |
| 복합뷰 | 테이블 2개 이상(JOIN), 함수, GROUP BY | 대부분 안 된다 |
| 인라인뷰 | FROM 안의 서브쿼리 (14번) | 저장되지 않는 일회용 |

#### SEQUENCE: 자동 증가 번호

```sql
CREATE SEQUENCE board_no_seq
  START WITH 1        -- 1부터
  INCREMENT BY 1      -- 1씩 증가
  NOCACHE             -- 번호를 미리 만들어두지 않는다
  NOCYCLE;            -- 끝까지 가도 처음으로 돌아가지 않는다

INSERT INTO board(no, name, subject, content, pwd)
VALUES(board_no_seq.NEXTVAL, '홍길동', '제목', '내용', '1234');

SELECT board_no_seq.CURRVAL FROM dual;   -- 마지막으로 받은 번호 (NEXTVAL을 한 번 쓴 뒤에만)

DROP SEQUENCE board_no_seq;
```

- `NVL(MAX(no) + 1, 1)`은 두 명이 동시에 글을 쓰면 같은 번호가 나올 수 있다. 시퀀스는 겹치지 않는다.
- ROLLBACK해도 한 번 받은 번호는 돌아오지 않아서 중간 번호가 빌 수 있다.
- CACHE를 쓰면 빠르지만 서버가 재시작되면 번호가 건너뛸 수 있다. 수업에서는 NOCACHE
- 자바에서는 SQL 안에 `board_no_seq.NEXTVAL`을 그대로 적으면 된다.

#### INDEX: 검색 속도를 높이는 목차

```sql
CREATE INDEX idx_emp_ename ON emp(ename);                -- 일반 (B-Tree)
CREATE INDEX idx_emp_upper ON emp(UPPER(ename));         -- 함수 기반: WHERE UPPER(ename) = 'KING'일 때 쓰인다
CREATE INDEX idx_emp_dept_job ON emp(deptno, job);       -- 복합: 앞 컬럼(deptno) 조건이 있어야 잘 쓰인다
CREATE UNIQUE INDEX idx_member_email ON member(email);   -- 중복 불가
DROP INDEX idx_emp_ename;
```

| 만들면 좋은 곳 | 안 좋은 곳 |
|---|---|
| WHERE 검색, JOIN 연결에 자주 쓰는 컬럼 | INSERT, UPDATE, DELETE가 많은 테이블 (인덱스도 같이 고쳐야 해서 느려진다) |
| 데이터가 많은 테이블 | 데이터가 적은 테이블 (그냥 다 읽는 게 빠르다) |

- PRIMARY KEY, UNIQUE 제약조건을 걸면 인덱스가 자동으로 만들어진다.
- NULL은 인덱스에 안 들어간다. 그래서 NULL이 많은 컬럼은 인덱스가 작아지지만, `IS NULL` 검색에는 인덱스가 안 쓰인다.
- 인덱스가 있어도 안 쓰이는 경우: `LIKE '%축구%'`처럼 앞에 %가 붙을 때 (`'축구%'`는 쓰인다), 컬럼에 함수를 씌웠을 때 (함수 기반 인덱스가 없으면)

#### 힌트로 인덱스 순서대로 읽기

```sql
SELECT /*+ INDEX_DESC(board board_no_pk) */ no, subject, name
FROM board;                                  -- board_no_pk 인덱스(no) 역순으로 읽는다
```

- `/*+`는 붙여 쓴다. FROM에서 테이블에 별칭을 줬으면 힌트에도 별칭을 쓴다.
- 힌트가 틀려도 에러 없이 무시된다. 결과 순서를 확실히 보장하는 건 ORDER BY뿐이다.

#### 정리: 웹 개발에서 DB 작업

- 설계: 테이블(데이터형, 제약조건), 시퀀스, 인덱스 만들기
- 개발: SELECT, INSERT, UPDATE, DELETE + COMMIT, ROLLBACK
- 필요할 때: FUNCTION, TRIGGER

</details>
<details>
<summary>21. 맛집 프로젝트 (1) 화면 구성, DBUtil, 이미지 목록 (12.04)</summary>

지금까지 배운 JDBC(페이징, Top-N, 상세보기)를 맛집 프로그램 하나로 묶는다. 데이터는 food 테이블 (메뉴판닷컴 데이터)

#### 구조

| 클래스 | 역할 |
|---|---|
| ClientMainFrame | JFrame. 위에 MenuPanel, 아래 ControllerPanel을 `setBounds`로 직접 배치 (`setLayout(null)`) |
| ControllerPanel | CardLayout으로 화면 전환 (HOME, FOODDETAIL). `cardChange("HOME")` |
| HomePanel | 맛집 이미지 12개 (3x4) + 이전/다음 + 인기 맛집 Top10 테이블 |
| FoodDetailPanel | 상세보기 (포스터, 업체 정보, 찜하기 / 예약하기 / 목록) |
| DBUtil | 드라이버 등록, 연결, 닫기를 공통 클래스로 분리 |
| FoodVO, FoodDAO | food 테이블 한 행 / SQL 처리 |
| LoginPanel | 아직 비어 있다 |

각 패널은 생성자로 ControllerPanel(`this`)을 받는다. 그래야 패널끼리 `cp.cardChange()`, `cp.hp`, `cp.fdp`로 서로 부를 수 있다.

#### DBUtil: 연결 코드 공통화

```java
public class DBUtil {
    private final String URL = "jdbc:oracle:thin:@localhost:1521:XE";

    public DBUtil() {                                    // 드라이버 등록
        Class.forName("oracle.jdbc.driver.OracleDriver");
    }
    public Connection getConnection() {                  // 연결해서 돌려준다
        return DriverManager.getConnection(URL, "hr", "happy");
    }
    public void disConnection(Connection conn, PreparedStatement ps) {
        if (ps != null) ps.close();
        if (conn != null) conn.close();
    }
}   // try-catch 생략
```

- DAO마다 똑같이 있던 getConnection, disConnection(06번)을 한 곳에 모았다. DAO에서는 `conn = db.getConnection();` ... `db.disConnection(conn, ps);`
- 나중에 MyBatis, Spring에서는 이런 연결 설정을 XML이나 자동 설정(Spring Boot)으로 한다.

#### 이미지 목록 + 페이지 (HomePanel)

```java
pan.setLayout(new GridLayout(3, 4, 5, 5));      // 3행 4열 = 한 페이지 12개

List<FoodVO> list = dao.foodListData(curpage);
for (int i = 0; i < list.size(); i++) {
    FoodVO vo = list.get(i);
    URL url = new URI("https://www.menupan.com" + vo.getPoster()).toURL();   // DB에는 경로만 저장되어 있다
    Image image = ImageChange.getImage(new ImageIcon(url), 130, 180);       // 크기 맞추기
    imgs[i] = new JLabel(new ImageIcon(image));
    imgs[i].setToolTipText(vo.getName() + "(" + vo.getNo() + ")");           // 번호를 툴팁에 같이 넣어둔다
    pan.add(imgs[i]);
    imgs[i].addMouseListener(this);
}
```

- 한 페이지가 12개라 DAO도 12개 단위로 나눠야 한다. (`OFFSET ? ROWS FETCH NEXT 12 ROWS ONLY`, `CEIL(COUNT(*) / 12.0)`)
- 페이지 이동: `pan.removeAll()`로 이미지를 다 지우고 다시 print()
- 더블클릭: 툴팁 문자열의 괄호 안 번호를 꺼내서 상세 데이터를 가져온다. `no.substring(no.lastIndexOf("(") + 1, no.lastIndexOf(")"))`
- 마우스를 올리면 빨간 테두리: mouseEntered에서 `setBorder(new LineBorder(Color.red, 5))`, mouseExited에서 `setBorder(null)`
- `new URL(문자열)`은 Java 20부터 deprecated라서 `new URI(문자열).toURL()`로 만든다.

#### 인기 Top10: JTable 칸에 이미지 넣기

```java
model = new DefaultTableModel(row, col) {               // 익명 클래스로 바로 오버라이딩
    @Override
    public boolean isCellEditable(int row, int column) {
        return false;                                   // 더블클릭해도 편집 안 되게
    }
    @Override
    public Class<?> getColumnClass(int columnIndex) {
        return getValueAt(0, columnIndex).getClass();   // 값이 ImageIcon이면 이미지로 그린다
    }
};
model.addRow(new Object[] { new ImageIcon(image), vo.getName(), vo.getHit() });
```

- JTable은 기본으로 값을 글자로 그린다. getColumnClass가 ImageIcon.class를 돌려주는 칸은 이미지로 그린다.
- 익명 클래스: 클래스를 따로 만들지 않고 한 번 쓸 오버라이딩을 바로 적는다. (31번) / `Class<?>`: 어떤 타입이든 받는 와일드카드 (43번)
- 헤더 고정: `getTableHeader().setReorderingAllowed(false)` (컬럼 이동 막기), `setResizingAllowed(false)` (크기 조절 막기)
- 컬럼 너비: `table.getColumnModel().getColumn(i).setPreferredWidth(100)`
- Top10은 Top-N 쿼리다. (14번) `SELECT ... FROM (SELECT no, name, poster, hit FROM food ORDER BY hit DESC) WHERE ROWNUM <= 10`

#### 상세보기 (FoodDetailPanel)

- `detailPrint(mode, vo)`: mode는 어느 화면에서 왔는지 (홈, 검색, 예약). 목록 버튼이 돌아갈 화면을 정하는 데 쓴다.
- JTextPane `setEnabled(false)`: 내용 수정 막기
- 목록 버튼: `cp.hp.topPrint()`로 Top10을 다시 그리고 HOME으로 간다. 상세보기를 하면서 조회수 순위가 바뀌었을 수 있어서다.

</details>
<details>
<summary>22. PL/SQL (1) 개념, 블록 구조, 변수 (12.07)</summary>

SQL에 변수, 조건문, 반복문, 예외 처리를 붙인 절차적 언어 (Procedural Language). 만든 프로그램은 오라클에 저장되고, 지우기 전까지 이름으로 불러서 재사용한다. (자바의 메소드 역할)

| 종류 | 역할 | 자바로 치면 | 호출 |
|---|---|---|---|
| FUNCTION | 값을 계산해서 1개 리턴. SELECT 안에서 사용 (계산, 변환, 조회) | 리턴형 있는 메소드 | `SELECT getDname(deptno) FROM emp` |
| PROCEDURE | 작업 수행 (INSERT, UPDATE, DELETE + COMMIT). 리턴형 없음 | void 메소드 | `CALL 이름(값)`, 자바는 CallableStatement |
| TRIGGER | INSERT, UPDATE, DELETE가 일어나면 자동 실행 | 이벤트 (actionPerformed) | 직접 호출 안 함 |

- 장점: SQL 여러 개를 오라클 안에서 한 번에 처리 (호출 간단, 재사용), SQL문이 밖에 안 보여서 보안, 트랜잭션을 한 곳에서 처리
- 단점: 자바 코드에 SQL이 안 보여서 분석하기 어렵다, 웹 개발자가 고치기 어렵다
- 주로 쓰는 곳: ERP처럼 보안이 중요한 시스템 / 웹에서는 댓글, 좋아요, 찜하기 같은 공통 기능

#### 블록 구조

```sql
SET SERVEROUTPUT ON;                 -- 출력이 보이게 (접속할 때마다 한 번)

DECLARE                              -- 선언부: 변수 선언
    vename emp.ename%TYPE;
    vempno emp.empno%TYPE := &empno; -- := 대입 (=는 비교), &는 실행할 때 값 입력받기 (Scanner)
BEGIN                                -- 구현부: SQL, 제어문
    SELECT ename INTO vename         -- SELECT 결과를 변수에 담는다
    FROM emp
    WHERE empno = vempno;

    DBMS_OUTPUT.PUT_LINE('이름:' || vename);   -- System.out.println
EXCEPTION                            -- 예외 처리 (try-catch)
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('오류 발생');
END;
/                                    -- 블록 끝, 실행
```

- PL/SQL 안의 SELECT는 반드시 INTO로 변수에 담는다. 결과가 0행이면 NO_DATA_FOUND, 2행 이상이면 TOO_MANY_ROWS 에러. 여러 행은 CURSOR (23번)
- DECLARE로 시작하는 블록은 저장되지 않는 연습용이다. 저장해서 재사용하는 건 FUNCTION, PROCEDURE

#### 변수 종류

| 종류 | 선언 | 설명 |
|---|---|---|
| 스칼라 변수 | `vempno NUMBER(4);` | 일반 변수 |
| %TYPE | `vempno emp.empno%TYPE;` | 컬럼의 데이터형을 그대로 가져온다. 가장 많이 쓴다 |
| %ROWTYPE | `vemp emp%ROWTYPE;` | 테이블 한 행 전체 (VO). 테이블 1개만 |
| RECORD | `TYPE 이름 IS RECORD(...)` | 직접 만드는 데이터형. 테이블 여러 개 (JOIN) |
| CURSOR | `CURSOR cur IS SELECT ...;` | 여러 행 저장 (ResultSet, ArrayList) |

CURSOR 말고는 전부 행 1개만 받는다.

```sql
-- %ROWTYPE: SELECT *를 통째로 받아서 변수.컬럼으로 꺼낸다
DECLARE
    vcustomer customer%ROWTYPE;
BEGIN
    SELECT * INTO vcustomer FROM customer WHERE custid = 2;
    DBMS_OUTPUT.PUT_LINE(vcustomer.name || ' ' || vcustomer.address);
END;
/

-- RECORD: emp + dept 조인 결과 받기
DECLARE
    TYPE empdept IS RECORD (
        ename emp.ename%TYPE,
        sal   emp.sal%TYPE,
        dname dept.dname%TYPE,
        loc   dept.loc%TYPE
    );
    ed empdept;                      -- 만든 타입으로 변수 선언
BEGIN
    SELECT ename, sal, dname, loc INTO ed
    FROM emp JOIN dept ON emp.deptno = dept.deptno
    WHERE empno = &사번;
    DBMS_OUTPUT.PUT_LINE(ed.ename || ' ' || ed.dname);
END;
/
```

</details>

<details>
<summary>23. PL/SQL (2) 조건문, 반복문, CURSOR (12.07)</summary>

자바와 같은 제어문인데 `{ }` 대신 `THEN ... END IF`, `LOOP ... END LOOP`로 감싼다. 변수 초기값도 `:=` (`no NUMBER := 1;`)

#### 조건문

```sql
IF vdeptno = 10 THEN
    vdname := '영업부';
ELSIF vdeptno = 20 THEN          -- ELSE IF가 아니라 ELSIF
    vdname := '개발부';
ELSE
    vdname := '신입';
END IF;

-- CASE (switch): 값에 따라 골라서 대입
vdname := CASE vdeptno
              WHEN 10 THEN '영업부'
              WHEN 20 THEN '개발부'
              ELSE '신입'
          END;
```

IF를 여러 개 따로 쓰면 조건을 전부 검사한다. IF ~ ELSIF는 맞는 조건을 찾으면 나머지는 건너뛴다.

#### 반복문

```sql
-- LOOP (do-while): 먼저 실행하고, EXIT WHEN 조건이 참이면 종료
LOOP
    DBMS_OUTPUT.PUT_LINE(sno);
    sno := sno + 1;                  -- ++ 없다
    EXIT WHEN sno > 10;
END LOOP;

-- WHILE
WHILE no <= 10 LOOP
    DBMS_OUTPUT.PUT_LINE(no);
    no := no + 1;
END LOOP;

-- FOR: 1..10 = for(int i=1; i<=10; i++), i는 따로 선언하지 않는다
FOR i IN 1..10 LOOP
    DBMS_OUTPUT.PUT_LINE(i);
END LOOP;

FOR i IN REVERSE 1..10 LOOP          -- 10부터 1까지 거꾸로
    DBMS_OUTPUT.PUT_LINE(i);
END LOOP;
```

```sql
-- 1~100 전체합, 짝수합, 홀수합
DECLARE
    total NUMBER := 0;
    even  NUMBER := 0;
    odd   NUMBER := 0;
BEGIN
    FOR i IN 1..100 LOOP
        total := total + i;
        IF MOD(i, 2) = 0 THEN
            even := even + i;
        ELSE
            odd := odd + i;
        END IF;
    END LOOP;
    DBMS_OUTPUT.PUT_LINE('총합:' || total || ' 짝수합:' || even || ' 홀수합:' || odd);
END;
/
```

#### CURSOR: 여러 행 받기

```sql
DECLARE
    CURSOR cur IS
        SELECT empno, ename, job FROM emp;   -- SELECT 결과를 커서에 저장 (ResultSet)
BEGIN
    FOR vemp IN cur LOOP                     -- 한 행씩 꺼낸다 (while(rs.next()), for-each)
        DBMS_OUTPUT.PUT_LINE(vemp.empno || ' ' || vemp.ename || ' ' || vemp.job);
    END LOOP;
END;
/
```

`FOR 변수 IN 커서`의 변수(vemp)는 자동으로 만들어져서 따로 선언하지 않아도 된다.

</details>

<details>
<summary>24. PL/SQL (3) FUNCTION, PROCEDURE (12.07)</summary>

#### FUNCTION: 리턴값 1개, SELECT 안에서 사용

```sql
CREATE OR REPLACE FUNCTION getDname(pDeptno dept.deptno%TYPE)
RETURN VARCHAR2                      -- 리턴 데이터형 (크기는 안 적는다)
IS
    pDname dept.dname%TYPE;          -- 지역변수
BEGIN
    SELECT dname INTO pDname FROM dept WHERE deptno = pDeptno;
    RETURN pDname;
END;
/

-- 스칼라 서브쿼리 대신 함수로 짧게 (getLoc도 같은 방식)
SELECT empno, ename, getDname(deptno), getLoc(deptno) FROM emp;

-- 학생 총점 (studentAvg도 같은 방식)
CREATE OR REPLACE FUNCTION studentTotal(pHakbun NUMBER)
RETURN NUMBER
IS
    pTotal NUMBER := 0;
BEGIN
    SELECT kor + eng + math INTO pTotal FROM student WHERE hakbun = pHakbun;
    RETURN pTotal;
END;
/
SELECT hakbun, name, studentTotal(hakbun), studentAvg(hakbun) FROM student;

DROP FUNCTION getDname;
```

- 복잡한 SQL을 함수로 만들어서 SELECT를 짧게 한다. 리턴은 1개뿐이라 값 여러 개를 받으려면 PROCEDURE의 OUT
- SELECT 안에서 부를 함수에는 INSERT, UPDATE, DELETE를 넣지 않는다. (에러)
- 행마다 함수가 실행돼서 행이 많으면 JOIN보다 느릴 수 있다. 장점은 속도보다 간결함, 재사용

#### PROCEDURE: 작업 수행, 리턴 없음

```sql
CREATE TABLE student (
    hakbun NUMBER,
    name   VARCHAR2(51) CONSTRAINT std_name_nn NOT NULL,
    kor    NUMBER(3),
    eng    NUMBER(3),
    math   NUMBER(3),
    CONSTRAINT std_hakbun_pk PRIMARY KEY(hakbun),     -- 제약조건 이름: 테이블_컬럼_종류
    CONSTRAINT std_kor_ck CHECK(kor >= 0)
);
CREATE SEQUENCE std_hakbun_seq START WITH 1 INCREMENT BY 1 NOCYCLE NOCACHE;

-- 추가
CREATE OR REPLACE PROCEDURE studentInsert(
    pName student.name%TYPE,
    pKor  student.kor%TYPE,
    pEng  student.eng%TYPE,
    pMath student.math%TYPE
)
IS
BEGIN
    INSERT INTO student VALUES(std_hakbun_seq.NEXTVAL, pName, pKor, pEng, pMath);
    COMMIT;
END;
/
CALL studentInsert('홍길동', 90, 80, 70);

-- 수정, 삭제도 같은 방식
CALL studentUpdate('홍길수', 90, 90, 90, 1);   -- UPDATE ... WHERE hakbun = pHakbun
CALL studentDelete(1);                        -- DELETE ... WHERE hakbun = pHakbun

DROP PROCEDURE studentDelete;
```

- CREATE부터 `/`까지 통째로 실행하면 저장(컴파일)만 된다. CALL(또는 EXEC)할 때 안의 SQL이 실행된다.
- 오류가 나면 바로 아래에서 `SHOW ERRORS;` → 몇 번째 줄이 왜 틀렸는지 나온다.
- 자바에서는 SQL 대신 프로시저 이름만 부른다. 그래서 SQL문이 자바 코드에 안 보인다. (CallableStatement)

#### 매개변수 IN, OUT, IN OUT

| 모드 | 뜻 |
|---|---|
| IN (생략 가능) | 값을 넣는다. SQL에 쓸 값 |
| OUT | 값을 받아온다. 리턴이 없는 프로시저에서 결과를 받는 방법 (Call By Reference) |
| IN OUT | 넣고 받기 둘 다 |

```sql
CREATE OR REPLACE PROCEDURE studentSelect(
    pHakbun student.hakbun%TYPE,
    pName   OUT student.name%TYPE,
    pKor    OUT student.kor%TYPE
)
IS
BEGIN
    SELECT name, kor INTO pName, pKor FROM student WHERE hakbun = pHakbun;   -- OUT 변수에 결과를 채운다
END;
/

-- SQL Developer에서 OUT 값 확인
VARIABLE pName VARCHAR2(51);
VARIABLE pKor NUMBER;
EXECUTE studentSelect(2, :pName, :pKor);
PRINT pName;
PRINT pKor;
```

</details>

<details>
<summary>25. PL/SQL (4) TRIGGER - 입고, 출고, 재고 (12.07)</summary>

INSERT, UPDATE, DELETE가 일어나면 오라클이 자동으로 실행한다. 자바에는 코드가 없다. (입고 → 재고 증가, 출고 → 재고 감소, 좋아요 → 맛집 좋아요 수 증가)

```sql
CREATE OR REPLACE TRIGGER 트리거명
AFTER INSERT ON 테이블명             -- BEFORE 또는 AFTER / INSERT OR UPDATE OR DELETE
FOR EACH ROW                         -- 행마다 실행
DECLARE
    -- 변수 선언
BEGIN
    -- 처리
END;
/
```

- `:NEW.컬럼`: 새로 들어온 값 (INSERT, UPDATE) / `:OLD.컬럼`: 바뀌기 전 값 (UPDATE, DELETE)
- 트리거 안에서는 COMMIT을 못 쓴다. 트리거 작업은 트리거를 일으킨 INSERT와 한 묶음이라, 그 INSERT를 COMMIT하면 같이 저장되고 ROLLBACK하면 같이 취소된다.
- 행 단위 트리거 안에서 트리거가 걸린 테이블 자신을 조회, 수정하면 에러(ORA-04091)가 날 수 있다. 그래서 보통 다른 테이블(재고)을 바꾸는 데 쓴다.

#### 입고 → 재고

```sql
CREATE OR REPLACE TRIGGER 입고_trigger
AFTER INSERT ON 입고
FOR EACH ROW
DECLARE
    v_cnt NUMBER;
BEGIN
    SELECT COUNT(*) INTO v_cnt FROM 재고 WHERE 품번 = :NEW.품번;

    IF v_cnt = 0 THEN                -- 재고에 없는 상품 → 새로 추가
        INSERT INTO 재고 VALUES(:NEW.품번, :NEW.수량, :NEW.금액, :NEW.수량 * :NEW.금액);
    ELSE                             -- 있는 상품 → 수량, 누적금액 증가
        UPDATE 재고 SET
            수량 = 수량 + :NEW.수량,
            누적금액 = 누적금액 + (:NEW.수량 * :NEW.금액)
        WHERE 품번 = :NEW.품번;
    END IF;
END;
/

INSERT INTO 입고 VALUES(100, 3, 1500);   -- 재고에 자동 반영
COMMIT;
```

#### 출고 → 재고

```sql
CREATE OR REPLACE TRIGGER 출고_trigger
AFTER INSERT ON 출고
FOR EACH ROW
DECLARE
    v_cnt NUMBER;
BEGIN
    SELECT 수량 INTO v_cnt FROM 재고 WHERE 품번 = :NEW.품번;

    IF :NEW.수량 > v_cnt THEN        -- 재고보다 많이 출고하면 막기 (출고 INSERT도 취소된다)
        RAISE_APPLICATION_ERROR(-20001, '재고 부족');
    ELSIF :NEW.수량 = v_cnt THEN     -- 남은 걸 다 출고 → 재고에서 삭제
        DELETE FROM 재고 WHERE 품번 = :NEW.품번;
    ELSE                             -- 일부 출고 → 수량, 누적금액 감소
        UPDATE 재고 SET
            수량 = 수량 - :NEW.수량,
            누적금액 = 누적금액 - (:NEW.수량 * :NEW.금액)
        WHERE 품번 = :NEW.품번;
    END IF;
END;
/
```

- 재고에 없는 상품을 출고하면 SELECT INTO에서 NO_DATA_FOUND가 나서 출고 INSERT도 취소된다.
- `RAISE_APPLICATION_ERROR(번호, 메시지)`: 직접 에러를 내는 것 (Java의 throw). 번호는 -20000 ~ -20999

</details>
<details>
<summary>26. 데이터베이스 설계 (1) 요구사항 분석, ER 모델 (12.08)</summary>

#### 설계 순서

요구사항 수집, 분석 → 개념적 설계 → 논리적 설계 → 물리적 설계 → 구현 → 검증 → 운영, 유지보수

| 단계 | 하는 일 | 결과 |
|---|---|---|
| 요구사항 분석 | 만들 서비스의 기능을 문장으로 적는다 (번호를 붙인다). 비슷한 사이트 벤치마킹 | 요구사항 명세 |
| 개념적 설계 | 엔티티(테이블), 속성(컬럼), 관계를 뽑는다 | ER 다이어그램 (ERD) |
| 논리적 설계 | ER을 테이블 구조로 바꾸고 PK, FK 정하기, 정규화(중복 제거) | `학생(학번, 이름, ...)` 같은 테이블 정의 |
| 물리적 설계 | 실제 DBMS에 맞게 데이터형, 인덱스, 시퀀스 결정 | CREATE TABLE |

#### 요구사항 문장에서 뽑아내기

명사 → 엔티티(테이블) 또는 속성(컬럼) / 동사 → 관계

```
1) 회원은 회원 가입을 할 수 있다             → 엔티티: 회원
2) 회원은 이름, ID 등을 등록한다             → 회원의 속성
3) 음식점은 이름, 주소, 전화번호를 관리한다    → 엔티티: 음식점
4) 음식점은 여러 개의 메뉴를 가진다           → 엔티티: 메뉴, 관계: 음식점 1 : N 메뉴
5) 회원은 음식점을 예약할 수 있다             → 관계: 예약
6) 회원은 음식점에 리뷰를 작성할 수 있다       → 관계: 리뷰
```

맛집 시스템 엔티티: 회원, 음식점, 메뉴, 예약, 리뷰

#### ER 다이어그램 기호

| 기호 | 뜻 |
|---|---|
| 사각형 | 엔티티 (테이블) |
| 타원 | 속성 (컬럼). 기본키는 밑줄 |
| 마름모 | 관계 |

#### 카디널리티 (관계의 개수)

| 관계 | 뜻 | 예 |
|---|---|---|
| 1:1 | 한쪽 하나에 다른 쪽도 하나 | 회원 - 회원 상세정보 |
| 1:N | 한쪽 하나에 다른 쪽 여러 개 | 부서 - 사원, 음식점 - 메뉴, 회원 - 리뷰 |
| N:M | 양쪽 다 여러 개 | 학생 - 과목, 회원 - 책(대출), 레시피 - 재료 |

- FK는 N 쪽 테이블에 둔다. (사원 테이블에 deptno)
- N:M은 테이블 두 개로는 표현할 수 없다. 가운데에 관계 테이블(매핑 테이블)을 만들어 1:N 두 개로 쪼갠다. 관계 테이블은 양쪽 PK를 FK로 가진다.

```
[학생] 1 ---- N <수강> N ---- 1 [과목]

학생(학번 PK, 이름, 학년, 전공)
과목(과목코드 PK, 과목명, 학점)
수강(학번 FK, 과목코드 FK, 성적)      -- PK는 (학번, 과목코드) 복합키 또는 수강번호를 따로
```

#### 예제

```
도서관:  [회원] 1 --- N <대출> N --- 1 [책]
         대출(대출번호 PK, 회원번호 FK, 책ID FK, 대출일자, 반납예정일, 반납일자)

쇼핑몰:  [고객] 1 --- N <주문> N --- 1 [상품]
         주문(주문번호 PK, 고객ID FK, 상품번호 FK, 수량, 주문일자)

맛집:    [회원] 1 --- N <예약> N --- 1 [음식점]
         예약(예약번호 PK, 회원ID FK, 음식점번호 FK, 예약일, 시간, 인원, 상태, 등록일)

         [회원] 1 --- N <리뷰> N --- 1 [음식점]
         리뷰(리뷰번호 PK, 회원ID FK, 음식점번호 FK, 내용, 평점, 작성일)
```

- 대출일자, 성적, 수량처럼 어느 한쪽이 아니라 둘이 만났을 때 생기는 값은 관계 테이블의 컬럼이다.
- 설계를 먼저 하는 이유: 테이블 구조와 관계를 미리 파악해서 중복, 오류를 막는다.

</details>
<details>
<summary>27. 데이터베이스 설계 (2) 요구사항 명세, 정규화 (12.09)</summary>

전체 흐름: 벤치마킹 → 요구사항 분석 → ER 모델 → 테이블 변환 → 정규화 → 키, 제약조건 → SQL (26번)

#### 데이터베이스 생명주기

요구사항 분석 → 벤치마킹 (데이터 수집, 기능 분석) → 설계 → 구현 → 호스팅 (AWS, CI/CD) → 유지보수 (개선, 감시)

- 요구사항 분석의 목적: 어떤 데이터를 다룰지 정하기. 비슷한 사이트를 참고하고, 거기 없는 기능(찜하기, 예약, 추천)을 더한다.
- 산출물: 요구사항 명세서, 유스케이스 다이어그램, 클래스 다이어그램, 시퀀스 다이어그램, ERD, 플로우차트

#### 요구사항 명세서

| 구분 | 뜻 | 예 (음악 사이트) |
|---|---|---|
| 기능 요구사항 (FR) | 사용자가 쓰는 기능 | 회원가입(일반, 소셜 로그인), 마이페이지, 스트리밍, 통합 검색, 추천, 좋아요, 결제, 구독 |
| 비기능 요구사항 (NFR) | 기능이 아닌 품질 조건 | 응답 속도(성능), 확장성, 호환성(반응형), 보안 |

| ID | 기능 | 설명 | 우선순위 |
|---|---|---|---|
| FR-01 | 로그인 | 카카오, 네이버, 구글 로그인 | 상 |
| FR-02 | 검색 | 가수, 곡명, 앨범 통합 검색 | 상 |
| NFR-01 | 응답 속도 | 2초 안에 응답 | 하 |

#### 성능(비기능)을 위한 SQL 습관

```sql
SELECT empno, ename, sal FROM emp WHERE sal >= 2000000;   -- * 대신 필요한 컬럼만

-- 컬럼에 함수를 씌우면 인덱스를 못 쓴다 → 비교하는 값 쪽을 변환한다
WHERE hiredate >= TO_DATE('26/01/01', 'YY/MM/DD')         -- O
WHERE TO_CHAR(hiredate, 'YY/MM/DD') >= '26/01/01'         -- X
```

숫자 컬럼에 `no = '2'`처럼 문자를 비교하면 값 쪽('2')만 숫자로 바뀌어서 괜찮다. 반대로 문자 컬럼에 숫자를 비교하면 컬럼 전체가 TO_NUMBER로 바뀌어서 인덱스를 못 쓴다. 데이터형을 맞춰서 비교한다.

#### 정규화

테이블을 나눠서 중복을 없애는 과정. 목적: 중복 최소화, 이상 현상 방지, 일관성과 무결성 유지, 관리 편의

| 이상 현상 | 뜻 |
|---|---|
| 삽입 이상 | 넣고 싶은 데이터만 넣을 수 없다 (사원이 없으면 새 부서를 못 넣는다) |
| 수정 이상 | 중복된 데이터 중 일부만 고치면 값이 서로 달라진다 (부서명을 바꾸면 그 부서 사원 행을 전부 고쳐야 한다) |
| 삭제 이상 | 하나를 지우면 필요한 다른 정보까지 지워진다 (부서의 마지막 사원을 지우면 부서 정보도 사라진다) |

| 단계 | 규칙 | 하는 일 |
|---|---|---|
| 1정규화 | 한 칸에 값 하나 (원자값) | `'노트북,마우스,키보드'`를 행 3개로 나눈다 |
| 2정규화 | 부분 종속 제거 | 기본키가 복합키일 때, 키의 일부에만 종속된 컬럼을 다른 테이블로 뺀다 |
| 3정규화 | 이행 종속 제거 | 기본키가 아닌 컬럼에 종속된 컬럼을 다른 테이블로 뺀다 |

```
-- 1정규화 전: 한 칸에 여러 값 → 특정 상품 검색, 수정, 삭제가 어렵다
O001  홍길동  노트북,마우스,키보드

-- 1정규화 후: 값 하나씩 (기본키: 주문번호 + 상품명)
O001  홍길동  노트북
O001  홍길동  마우스
O001  홍길동  키보드

-- 2정규화: 고객명은 주문번호에만 종속 (부분 종속) → 분리
회원(ID PK, 이름)
상품(상품ID PK, 상품명)
주문(주문ID PK, ID FK, 주문일)
주문상세(주문ID FK, 상품ID FK, 수량)     -- PK는 (주문ID, 상품ID)
```

```
-- 3정규화 전: 사번 → 부서번호 → 부서명 (이행 종속)
S001  박문수  D01  개발부
S002  홍길동  D01  개발부      -- 부서명을 바꾸면 여러 행을 고쳐야 한다

-- 3정규화 후: emp, dept처럼 나눈다
사원(사번 PK, 사원명, 부서번호 FK)
부서(부서번호 PK, 부서명)
```

정리: 한 칸에는 값 하나 → 다른 것에 딸린 정보는 테이블을 나눈다 → 나눈 테이블은 FK로 연결하고, 조회할 때 JOIN

</details>
<details>
<summary>28. 데이터베이스 설계 (3) 정리, 답변형 게시판 테이블 (12.10)</summary>

#### 프로젝트 구조

아키텍트 → PM (프로젝트 관리) → PL (파트 리더) → 파트별 개발자: DB, 화면(View), 백엔드

데이터베이스 설계는 요구사항을 분석해서 데이터를 체계적으로 구조화하는 일이다.

#### 설계 5단계 정리

| 단계 | 하는 일 |
|---|---|
| 요구사항 분석 | 필요한 기능(메뉴, 버튼)과 저장할 데이터(화면에 출력할 것) 파악 |
| 벤치마킹 | 비슷한 서비스 여러 개를 조사해서 기능, 데이터, 화면 참고 |
| 개념적 설계 | 엔티티, 속성, 관계, 식별자(PK) → ER 모델 |
| 논리적 설계 | 엔티티를 테이블로 변환, 컬럼, PK, FK 결정, 정규화 |
| 물리적 설계 | 데이터형, 인덱스, 보안(뷰), 시퀀스 |

| 비기능 요구사항 | 예 |
|---|---|
| 성능 | 상품 검색을 빠르게 → 인덱스 |
| 보안 | 비밀번호 암호화 |
| 확장성 | 사용자, 데이터가 늘어나도 대응 |
| 가용성 | 장애가 나도 서비스 유지, 백업과 복구 |

#### 답변형 게시판 (글에 글로 답하는 계층형)

```
                        group_id  group_step  group_tab  no  root  depth
AAAAA                      2          0           0       1    0     3
  └ RRRRRR                 2          1           1       9    1     0
  └ BBBBBB                 2          2           1       2    1     1
      └ CCCCCC             2          3           2       3    2     0
  └ DDDDDD                 2          4           1       4    1     1
      └ PPPPPP             2          5           2       5    4     0
TTTTTT                     1          0           0       6    0     1
  └ UUUUUU                 1          1           1       7    6     1
      └ OOOOOO             1          2           2       8    7     0
```

| 컬럼 | 뜻 |
|---|---|
| group_id | 원글과 그 답글들이 같은 번호를 가진다 |
| group_step | 그룹 안에서 출력 순서 |
| group_tab | 들여쓰기 단계 (원글 0, 답글 1, 답글의 답글 2) |
| root | 바로 위 글(부모) 번호 |
| depth | 바로 아래 달린 답글 수 (답글이 있는 글을 지울 때 확인용) |

- 목록 출력: `ORDER BY group_id DESC, group_step ASC` → 최신 원글이 위, 그 아래 답글이 순서대로
- 답글 달 때 순서 (SQL 여러 개가 한 묶음이라 트랜잭션으로 처리한다, 29번)
  1. 부모 글의 group_id, group_step, group_tab 조회
  2. 같은 그룹에서 부모보다 뒤에 있는 글의 group_step을 +1 (자리 만들기)
  3. 답글 INSERT: group_id는 부모와 같게, group_step과 group_tab은 부모 + 1, root는 부모 번호
  4. 부모 글의 depth + 1

```sql
CREATE TABLE QnABoard (
    no         NUMBER,
    name       VARCHAR2(51)   CONSTRAINT qb_name_nn NOT NULL,
    subject    VARCHAR2(4000) CONSTRAINT qb_sub_nn NOT NULL,
    content    CLOB           CONSTRAINT qb_content_nn NOT NULL,
    pwd        VARCHAR2(10)   CONSTRAINT qb_pwd_nn NOT NULL,
    regdate    DATE   DEFAULT SYSDATE,
    hit        NUMBER DEFAULT 0,
    group_id   NUMBER,
    group_step NUMBER DEFAULT 0,
    group_tab  NUMBER DEFAULT 0,
    root       NUMBER DEFAULT 0,
    depth      NUMBER DEFAULT 0,
    CONSTRAINT qb_no_pk PRIMARY KEY(no)
);
```

#### 댓글형: 게시판 + 댓글 테이블 (FK)

```sql
CREATE TABLE reply (
    no      NUMBER,
    rno     NUMBER,                  -- 어느 게시글의 댓글인지
    id      VARCHAR2(20),            -- 누가 썼는지
    name    VARCHAR2(51) CONSTRAINT reply_name_nn NOT NULL,
    msg     CLOB         CONSTRAINT reply_msg_nn NOT NULL,
    regdate DATE DEFAULT SYSDATE,
    CONSTRAINT reply_no_pk PRIMARY KEY(no),
    CONSTRAINT reply_rno_fk FOREIGN KEY(rno) REFERENCES replyboard(no),
    CONSTRAINT reply_id_fk  FOREIGN KEY(id)  REFERENCES member(id)
);
```

- FK가 참조하는 테이블(replyboard, member)이 먼저 있어야 하고, 참조하는 컬럼은 PK나 UNIQUE여야 한다.
- 댓글이 달린 게시글을 지우면 "자식 레코드가 발견되었습니다" 에러가 난다. 게시글을 지울 때 댓글도 같이 지우려면 `REFERENCES replyboard(no) ON DELETE CASCADE`

#### 데이터 사전: 오라클이 객체 정보를 저장해둔 곳

| 뷰 | 내용 |
|---|---|
| user_tables | 테이블 |
| user_constraints | 제약조건 |
| user_sequences | 시퀀스 |
| user_views | 뷰 |
| user_indexes | 인덱스 |
| user_source | 함수, 프로시저, 트리거 소스 |

```sql
SELECT constraint_name, constraint_type
FROM user_constraints
WHERE table_name = 'QNABOARD';       -- 이름은 대문자
```

constraint_type: P = PRIMARY KEY, R = FOREIGN KEY, U = UNIQUE, C = CHECK, NOT NULL

</details>

<details>
<summary>29. 트랜잭션 COMMIT, ROLLBACK, SAVEPOINT (12.10)</summary>

하나의 논리적인 작업을 이루는 SQL 묶음. 전부 성공하면 저장(COMMIT), 하나라도 실패하면 전부 취소(ROLLBACK)

```
계좌 이체 = A 계좌 -10만 원 + B 계좌 +10만 원
→ 둘 다 성공해야 정상. A에서만 빠지고 B에 안 들어가면 안 된다
```

- DML(INSERT, UPDATE, DELETE)에만 적용된다. DDL은 자동 COMMIT (18번)
- 금융, 공공기관처럼 데이터 정확성이 중요한 곳에서 특히 중요하다.

| ACID | 뜻 |
|---|---|
| 원자성 (Atomicity) | 전부 성공하거나 전부 실패 |
| 일관성 (Consistency) | 트랜잭션 전후로 데이터가 규칙(제약조건)을 지킨다 |
| 격리성, 고립성 (Isolation) | 동시에 실행되는 트랜잭션끼리 간섭하지 않는다 |
| 지속성 (Durability) | COMMIT된 데이터는 영구 보존 |

| 명령어 | 하는 일 |
|---|---|
| COMMIT | 지금까지 작업 저장. 이후로는 ROLLBACK 안 된다 |
| ROLLBACK | 마지막 COMMIT 이후 작업 전부 취소 |
| SAVEPOINT 이름 | 중간 지점 표시 |
| ROLLBACK TO 이름 | 그 지점 이후 작업만 취소 (트랜잭션은 계속 열려 있다) |

```sql
UPDATE product SET stock = stock - 1 WHERE id = 1;   -- 노트북
SAVEPOINT A;
UPDATE product SET stock = stock - 2 WHERE id = 2;   -- 마우스
SAVEPOINT B;
UPDATE product SET stock = stock - 3 WHERE id = 3;   -- 키보드

ROLLBACK TO B;     -- 키보드만 취소 → 노트북, 마우스 유지
-- ROLLBACK TO A;  -- 이걸 쓰면 마우스, 키보드 취소 → 노트북만 유지
COMMIT;            -- 남은 작업 확정. 안 하면 다음 ROLLBACK 때 같이 취소된다
```

- COMMIT 안 한 데이터는 다른 접속(자바)에서 안 보인다.
- DELETE는 ROLLBACK 가능, TRUNCATE는 자동 COMMIT이라 불가능

#### 자바에서 트랜잭션

JDBC는 자동 커밋이라 SQL 하나 실행할 때마다 바로 저장된다. 여러 SQL을 한 묶음으로 처리하려면 자동 커밋을 끈다.

```java
try {
    conn.setAutoCommit(false);    // 자동 커밋 끄기
    // SQL 1 executeUpdate()
    // SQL 2 executeUpdate()
    conn.commit();                // 전부 성공하면 저장
} catch (Exception ex) {
    conn.rollback();              // 하나라도 실패하면 전부 취소
} finally {
    conn.setAutoCommit(true);     // 원래대로
    // disConnection()
}   // rollback, setAutoCommit의 try-catch 생략
```

</details>
<details>
<summary>56. 람다식, 함수형 인터페이스 (12.14)</summary>

메소드를 이름 없이 `(매개변수) -> 실행문`으로 짧게 쓰는 방법 (JDK 1.8부터). 익명 클래스(31번)를 짧게 쓴 것이라고 보면 된다.

```java
// 익명 클래스
Runnable r1 = new Runnable() {
    public void run() { System.out.println("실행"); }
};
// 람다
Runnable r2 = () -> System.out.println("실행");
```

#### 문법

| 경우 | 람다 |
|---|---|
| 매개변수 없음 | `() -> System.out.println("hi")` |
| 매개변수 1개 | `s -> System.out.println(s)` (괄호 생략 가능) |
| 매개변수 2개 | `(a, b) -> a + b` |
| 실행문 여러 줄 | `(a, b) -> { int c = a + b; return c; }` |

리턴: 한 줄이면 `{ }`와 return을 같이 생략한다. `{ }`를 쓰면 return이 꼭 있어야 한다. (`(a, b) -> { a + b }`는 에러)

#### 함수형 인터페이스: 람다를 담는 타입

추상 메소드가 딱 1개인 인터페이스. `@FunctionalInterface`를 붙이면 2개 이상일 때 컴파일 에러로 알려준다. default, static 메소드는 있어도 된다.

```java
@FunctionalInterface
interface Calc {
    int calc(int a, int b);                           // 추상 메소드 1개
    default int sum(int a, int b) { return a + b; }   // default는 있어도 된다
}

Calc add = (a, b) -> a + b;              // calc()를 구현한 것
Calc div = (a, b) -> a / b;
System.out.println(add.calc(10, 20));    // 30
System.out.println(div.sum(10, 3));      // 13 (default 메소드 호출)
```

직접 만드는 일은 드물고, 자바에 이미 있는 걸 쓴다. (java.util.function)

| 인터페이스 | 메소드 | 하는 일 | 예 |
|---|---|---|---|
| `Consumer<T>` | `accept(T)` | 받기만 하고 리턴 없음 (소비) | `s -> System.out.println(s)` |
| `Supplier<T>` | `get()` | 매개변수 없이 값을 돌려줌 (공급) | `() -> 100` |
| `Function<T, R>` | `apply(T)` | 받아서 다른 값으로 바꿔 리턴 (변환) | `n -> n * 2` |
| `Predicate<T>` | `test(T)` | 조건 검사, boolean 리턴 | `n -> n >= 60` |

스트림(57번)의 filter는 Predicate, map은 Function, forEach는 Consumer를 받는다.

#### 메소드 참조 `::`

람다가 메소드 하나만 부를 때 더 짧게 쓴다.

| 람다 | 메소드 참조 |
|---|---|
| `s -> System.out.println(s)` | `System.out::println` |
| `u -> u.getName()` | `User::getName` |
| `(a, b) -> a.compareTo(b)` | `String::compareTo` |
| `(a, b) -> Integer.sum(a, b)` | `Integer::sum` |

#### 주의

람다 안에서 바깥 지역변수는 읽기만 되고 바꿀 수 없다. (한 번도 안 바뀌는 변수 = 사실상 final)

```java
int num = 10;
Runnable r1 = () -> System.out.println(num);   // O 읽기
Runnable r2 = () -> { num = 20; };             // X 컴파일 에러
```

- 익명 클래스와 차이: 익명 클래스는 `클래스$1.class` 파일이 따로 생기고 람다는 안 생긴다. 람다 안의 `this`는 람다를 감싼 바깥 객체다.
- 장점: 코드가 짧다, 컬렉션 처리가 편하다 / 단점: 길어지면 읽기 어렵다, 디버깅과 예외 처리가 불편하다

</details>

<details>
<summary>57. 스트림 Stream (12.14)</summary>

컬렉션 데이터를 for + if 없이 처리하는 방법. 람다는 코드를 짧게, 스트림은 데이터 처리를 짧게 한다.

```
컬렉션.stream()  →  중간 연산 (filter, map ...)  →  최종 연산 (forEach, collect ...)
  데이터 꺼내기         조건, 변환 (여러 개 연결)          출력, 모으기
```

```java
List<Integer> list = Arrays.asList(1, 2, 3, 4, 5, 6, 7);

// for + if
for (int i : list) {
    if (i % 2 == 0) {                  // filter
        System.out.println(i * i);     // map + forEach
    }
}
// 스트림
list.stream()
    .filter(n -> n % 2 == 0)           // 짝수만 (조건)
    .map(n -> n * n)                   // 제곱으로 바꾸기 (변환)
    .forEach(System.out::println);     // 4 16 36
```

| 중간 연산 | 하는 일 | SQL로 치면 |
|---|---|---|
| `filter(조건)` | 조건에 맞는 것만 | WHERE |
| `map(변환)` | 값을 바꾸기 (king → KING, 객체 → 이름) | SELECT 컬럼, 함수 |
| `sorted()` | 정렬 | ORDER BY |
| `distinct()` | 중복 제거 | DISTINCT |
| `skip(n)`, `limit(n)` | 앞에서 n개 건너뛰기, n개만 | OFFSET, FETCH |

| 최종 연산 | 하는 일 |
|---|---|
| `forEach(동작)` | 하나씩 처리 |
| `collect(Collectors.toList())` | 결과를 List로 모으기 |
| `count()` | 개수 |
| `reduce(초기값, 누적식)` | 누적 계산 (합계) |
| `max(비교기)`, `min(비교기)` | 최대, 최소 (Optional로 리턴) |

- 최종 연산을 호출해야 중간 연산이 실제로 실행된다. (지연 실행)
- 스트림은 한 번 쓰면 끝이다. 다시 쓰려면 `list.stream()`을 새로 만든다.
- 페이지 나누기: `.skip((page - 1) * 10).limit(10)`

#### 예제 (회원, 주문)

```java
// 성인 회원만 List로 모으기
List<User> adults = users.stream()
                         .filter(u -> u.getAge() >= 18)
                         .collect(Collectors.toList());

// 이름만 뽑기
List<String> names = users.stream()
                          .map(User::getName)
                          .collect(Collectors.toList());

// 특정 회원 주문만 (WHERE name = ?)
List<Order> myOrders = orders.stream()
                             .filter(o -> o.getUserName().equals(name))
                             .collect(Collectors.toList());

// 총 주문 금액 (SUM)
int total = orders.stream()
                  .map(Order::getPrice)
                  .reduce(0, Integer::sum);      // 0부터 시작해서 하나씩 더한다
// orders.stream().mapToInt(Order::getPrice).sum(); 도 같다

// 회원별 주문 합계 (GROUP BY name + SUM)
Map<String, Integer> result = orders.stream()
        .collect(Collectors.groupingBy(Order::getUserName,
                                       Collectors.summingInt(Order::getPrice)));

// 가장 큰 주문 1건 (MAX)
Optional<Order> maxOrder = orders.stream()
                                 .max(Comparator.comparing(Order::getPrice));
maxOrder.ifPresent(o -> System.out.println(o.getPrice()));   // 값이 있을 때만 실행

// 정렬: compareTo는 앞이 작으면 음수, 크면 양수, 같으면 0 → 가나다순
List<String> list = Arrays.asList("박문수", "이순신", "홍길동");
list.sort(String::compareTo);
```

- `Optional`: 결과가 없을 수도(null) 있는 값을 감싼 것. `ifPresent`로 값이 있을 때만 꺼내서 NullPointerException을 막는다.
- 회원 5명 합계를 for문 + 변수 5개로 따로 구하던 코드가 groupingBy 한 줄이 된다.

#### List 만들기

| 방법 | 특징 |
|---|---|
| `Arrays.asList(1, 2, 3)` | 크기 고정. 값 변경, 정렬은 되고 add, remove는 에러 |
| `List.of(1, 2, 3)` | 완전히 변경 불가. 정렬도 에러 |
| `new ArrayList<>(List.of(1, 2, 3))` | 자유롭게 추가, 삭제 가능 |

#### 활용: 파일, 웹 데이터 + 스트림

```java
class MusicManager {
    static List<Music> list = new ArrayList<>();
    static {               // static 블록: 클래스가 처음 쓰일 때 한 번 실행 → 데이터를 미리 읽어둔다
        // 파일을 한 줄씩 읽어서 | 로 자르고 Music에 담아 list에 추가
    }
}

// 제목 검색
MusicManager.list.stream()
    .filter(m -> m.getTitle().contains(title))
    .forEach(m -> System.out.println(m.getNo() + "." + m.getTitle()));
```

웹에서 JSON 읽기 (영화진흥위원회 박스오피스, json-simple 라이브러리)

```java
URL url = new URI(strUrl).toURL();
HttpURLConnection conn = (HttpURLConnection) url.openConnection();
BufferedReader br = new BufferedReader(new InputStreamReader(conn.getInputStream()));
// 한 줄씩 읽어서 문자열 하나로 합친다

JSONParser jp = new JSONParser();
JSONArray root = (JSONArray) jp.parse(data);         // [ ] → 배열
for (int i = 0; i < root.size(); i++) {
    JSONObject obj = (JSONObject) root.get(i);       // { } → 객체 하나
    m.setRank((int) (long) obj.get("rank"));         // 숫자는 Long으로 들어온다
    m.setMovieNm((String) obj.get("movieNm"));
}

// 장르에 애니메이션이 들어간 영화만
list.stream()
    .filter(m -> m.getGenre().contains("애니메이션"))
    .forEach(m -> System.out.println(m.getMovieNm()));
```

- JSON `[{"rank":1, "movieNm":"..."}, {...}]`: `[ ]`는 배열(ArrayList, CURSOR), `{ }`는 객체 하나(VO, ROW)
- static 변수는 `MusicManager.list`처럼 클래스 이름으로 쓴다. 객체를 안 만들어도 static 블록은 실행된다.

</details>

</details>

<details>
<summary><b>Web</b></summary>

<details>
<summary>01. 인터넷과 웹, HTML 기본 구조 (12.16)</summary>

#### 인터넷과 웹

| 구분 | 뜻 |
|---|---|
| 인터넷 | 전 세계 컴퓨터를 연결하는 통신망 (TCP/IP 기반) |
| 웹 (WWW) | 인터넷 위에서 동작하는 정보 서비스. 하이퍼링크로 문서를 연결한다 |
| IP 주소 | 네트워크 장치의 구분 번호 |
| DNS | 도메인 이름(naver.com)을 IP 주소로 바꿔준다 |
| HTTP / HTTPS | 브라우저와 서버가 데이터를 주고받는 규칙 (HTTPS는 암호화) |

- HTML은 뼈대, CSS는 디자인, JavaScript는 동작을 맡는다.
- 웹 표준: 브라우저(크롬, 엣지, 사파리 등)가 같은 문법을 따르도록 정한 규칙. HTML, CSS는 정해진 태그와 속성만 쓸 수 있다.
- 클라이언트(브라우저)가 요청하면 서버(자바)가 처리해서 HTML로 응답한다.

| HTTP 상태 코드 | 뜻 |
|---|---|
| 200 | 정상 |
| 400 | 잘못된 요청 (보낸 데이터가 다름) |
| 401 / 403 | 인증 필요 / 접근 거부 |
| 404 | 파일 없음 (경로 오류) |
| 500 | 서버 내부 오류 (자바 코드 에러) |

#### HTML5

이전 태그를 그대로 쓰면서 의미 있는 태그를 추가했다. 시맨틱 태그(`header`, `nav`, `section`), `video`, `audio`, `canvas`, 웹 스토리지(localStorage, sessionStorage), 드래그 앤 드롭

#### 기본 구조

```html
<!DOCTYPE html>                  <!-- HTML5 문서 -->
<html>
<head>                           <!-- 설정. 화면에 안 나온다 -->
  <meta charset="UTF-8">         <!-- 한글 설정 -->
  <title>탭 이름</title>
  <style> h1 { color: red; } </style>                 <!-- 디자인 (CSS) -->
  <script> function click1() { alert("클릭"); } </script>  <!-- 동작 (JS) -->
</head>
<body>                           <!-- 화면에 출력되는 부분 -->
  <button onclick="click1()">Hello HTML5</button>
</body>
</html>
```

| 용어 | 뜻 | 자바로 치면 |
|---|---|---|
| 태그 | `<h1>`, `</h1>` 같은 명령어 | 클래스 |
| 속성 | 태그에 주는 값 (`<a href="주소">`) | 멤버변수 |
| 요소 | 여는 태그 + 내용 + 닫는 태그 (`<h1>제목</h1>`) | 객체 |

- 단독 태그(닫는 태그 없음): `<br>`, `<hr>`, `<img>`, `<input>`
- 태그와 속성은 소문자, 속성 값은 큰따옴표로 감싼다.
- CSS, JS를 넣는 위치: 인라인(`style=""`, `onclick=""`) / 내부(`<style>`, `<script>`) / 외부 파일(`<link>`, `<script src="">`)
- HTML, CSS는 틀려도 에러 없이 화면만 이상해진다. JS 에러는 F12 → Console에서 확인

</details>

<details>
<summary>02. HTML 태그 - 글자, 링크, 이미지, 동영상, 목록 (12.16)</summary>

#### block과 inline

| 종류 | 출력 | 예 |
|---|---|---|
| block | 한 줄 전체를 차지 (println) | `h1~h6`, `p`, `pre`, `hr`, `ul`, `ol`, `table`, `div`, `blockquote` |
| inline | 내용 크기만큼만 차지 (print) | `a`, `b`, `strong`, `span`, `img`, `input`, `iframe` |

#### 글자 태그

| 태그 | 쓰임 |
|---|---|
| `<h1>` ~ `<h6>` | 제목 (주로 h1, h3) |
| `<br>` | 줄바꿈 |
| `<p>` | 문단 |
| `<pre>` | 쓴 그대로 출력 (줄바꿈, 공백 유지) → 상세보기, 줄거리 |
| `<hr>` | 가로선 |
| `<b>`, `<strong>` | 굵게 / 중요한 내용 강조 |
| `<i>`, `<em>` | 기울임 / 강조 |
| `<sup>`, `<sub>` | 위첨자(new, 특가), 아래첨자 |
| `<del>`, `<ins>` | 취소선(할인 전 가격), 밑줄 |
| `<mark>`, `<small>` | 형광 표시, 작은 글씨 |
| `<blockquote>`, `<address>` | 인용문, 연락처 정보 |

`<font>`, `<marquee>`는 HTML5에서 더 이상 쓰지 않는 태그다. 색, 크기, 글꼴은 CSS(`style="color:red"`)로 바꾼다.

#### 특수 문자

| 코드 | 문자 | 쓰임 |
|---|---|---|
| `&nbsp;` | 공백 | 버튼 사이 띄우기, 답글 들여쓰기 |
| `&lt;` `&gt;` | `<` `>` | 이전 / 다음 |
| `&laquo;` `&raquo;` | « » | 페이지 나누기 (이전 10, 다음 10) |
| `&amp;` | & | |

#### 링크 `<a>`

```html
<a href="https://www.naver.com" target="_blank">네이버</a>   <!-- _blank: 새 창, _self: 현재 창(기본) -->

<a href="#b">B로 이동</a>  ...  <pre id="b">...</pre>        <!-- 같은 페이지 안에서 id 위치로 이동 -->
```

- 화면 UI에서 가장 많이 쓴다. GET 방식으로만 이동한다. (JS는 `location.href`, 자바는 `sendRedirect`)
- CSS로 밑줄 없애기: `a { text-decoration: none; }`, 마우스 올리면 `a:hover { ... }`

#### 이미지, 동영상

```html
<img src="../images/r1.jpg">                                  <!-- 프로젝트 폴더 안 이미지 -->
<img src="https://recipe1.ezmember.co.kr/...jpg">             <!-- 원격 이미지 (크롤링한 주소) -->
<img src="..." onerror="this.src='no-image.jpg'">             <!-- 이미지가 없을 때 대체 -->

<iframe src="https://www.youtube.com/embed/유튜브키" width="500" height="450"></iframe>   <!-- 유튜브 -->
<iframe src="html_10.html" width="700" height="600"></iframe>                          <!-- 다른 HTML 포함 -->
```

- `<iframe>`은 닫는 태그 `</iframe>`가 꼭 있어야 한다.
- 다른 화면을 포함하는 기능은 나중에 JSP `<jsp:include>`, Thymeleaf로 한다.

#### 목록

```html
<ul>                <!-- 순서 없음 → 메뉴 -->
  <li>홍길동</li>
  <li>박문수</li>
</ul>

<ol>                <!-- 순서 있음 (1, 2, 3) → 시험 보기 -->
  <li>자바</li>
  <li>오라클</li>
</ol>

<dl>                <!-- 제목 + 설명 → 상세보기 -->
  <dt>자바</dt>
  <dd>데이터 관리 (오라클, 브라우저 연동)</dd>
</dl>
```

`<li>` 안에 다른 목록을 넣으면 중첩 목록이 된다.

#### 다음에 배울 태그

표 `<table>`, 입력 `<input>`(text, password, radio, checkbox, file, date ...), `<textarea>`, `<select>`, 화면 분할 `<div>`, `<span>`

</details>

<details>
<summary>03. 목록 보충, 테이블 (12.17)</summary>

#### 목록 보충

```html
<ol type="A">          <!-- A, B, C 순서 (type="1", "a", "I"도 있다) -->
  <li>벤치마킹</li>
  <li>요구사항 분석</li>
</ol>

<ol reversed>          <!-- 3, 2, 1 거꾸로 -->
  <li>3단계</li>
  <li>2단계</li>
</ol>

<!-- 가로 메뉴: li는 block이라 세로로 나오는데, inline으로 바꾸면 한 줄로 -->
<ul>
  <li style="display: inline;">홈</li>
  <li style="display: inline;">회원가입</li>
  <li style="display: inline;">커뮤니티</li>
</ul>
```

#### 테이블: 목록 출력에 가장 많이 쓴다

| 태그 | 뜻 |
|---|---|
| `<table>` | 표 전체 |
| `<tr>` | 한 줄 (행) |
| `<th>` | 제목 칸 (굵게, 가운데 정렬) |
| `<td>` | 데이터 칸 |
| `<thead>`, `<tbody>`, `<tfoot>` | 제목 / 내용 / 요약 부분 나누기 |

```html
<table border="1">
  <thead>
    <tr>
      <th>이름</th><th>주소</th><th>전화</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td>홍길동</td><td>서울</td><td>010-1111-1111</td>
    </tr>
  </tbody>
  <tfoot>
    <tr>
      <td colspan="3" style="text-align: right;"><a href="#">홈으로</a></td>   <!-- 칸 3개를 가로로 합치기 -->
    </tr>
  </tfoot>
</table>

<table border="1">
  <tr>
    <td rowspan="2">월요일</td>    <!-- 칸 2개를 세로로 합치기 -->
    <td>9시</td><td>html</td>
  </tr>
  <tr>
    <td>13시</td><td>css</td>       <!-- 위에서 합쳐졌으니 요일 칸은 안 쓴다 -->
  </tr>
</table>
```

- colspan: 가로 합치기 / rowspan: 세로 합치기. 합쳐진 만큼 다음 줄의 `<td>` 개수를 줄인다.
- 정렬은 CSS로: 가로 `text-align: left / center / right`, 세로 `vertical-align: top / middle / bottom`

</details>

<details>
<summary>04. JSP - 맛집 목록, 상세보기 (12.17)</summary>

JSP = HTML 안에 자바 코드를 넣은 파일. 서버(Tomcat)가 자바를 실행해서 결과를 HTML로 만들어 브라우저에 보낸다. 오라클 데이터는 기존 FoodDAO, FoodVO(21번)를 그대로 쓴다.

| 문법 | 뜻 |
|---|---|
| `<%@ page import="java.util.*, com.sist.dao.*" %>` | 지시자. 인코딩, import 설정 |
| `<% 자바 코드 %>` | 스크립트릿. 자바 실행 (변수, for, if) |
| `<%= 값 %>` | 표현식. 값을 화면에 출력 (`out.print`) |

#### 목록 (list.jsp)

```jsp
<%
    String strPage = request.getParameter("page");   // list.jsp?page=2 → "2"
    if (strPage == null)                             // 처음 들어오면 page가 없다
        strPage = "1";
    int curpage = Integer.parseInt(strPage);
    List<FoodVO> list = FoodDAO.getInstance().foodListData(curpage);
%>
<div class="row">
<% for (FoodVO vo : list) { %>                      <!-- 자바 for문 안에 HTML 반복 -->
  <div class="col-md-3">
    <a href="detail.jsp?no=<%= vo.getNo() %>">        <!-- 클릭하면 번호를 들고 상세보기로 -->
      <img src="http://menupan.com<%= vo.getPoster() %>" style="width:245px; height:200px">
      <p><%= vo.getName() %></p>
    </a>
  </div>
<% } %>
</div>
```

- `request.getParameter("이름")`: 주소 뒤 `?이름=값`(쿼리스트링)이나 form으로 보낸 값을 받는다. 항상 String으로 온다.
- 자바 Swing에서 JLabel에 이미지를 넣던 목록(21번)이 브라우저에서는 `<img>` 반복이 된다.

#### 상세보기 (detail.jsp)

```jsp
<%
    String no = request.getParameter("no");          // detail.jsp?no=5
    FoodVO vo = FoodDAO.getInstance().foodDetailData(Integer.parseInt(no));
%>
<table class="table">
  <tr>
    <td rowspan="8"><img src="http://menupan.com<%= vo.getPoster() %>"></td>
    <td colspan="2"><h3><%= vo.getName() %> <span style="color:orange"><%= vo.getScore() %></span></h3></td>
  </tr>
  <tr>
    <th>주소</th><td><%= vo.getAddress() %></td>
  </tr>
  ...
</table>
<button onclick="history.back()">목록</button>     <!-- 뒤로가기 -->
```

- 포스터 칸은 rowspan="8"로 세로 8줄을 합치고, 오른쪽에 정보를 한 줄씩 넣는다.

#### Bootstrap, 카카오 지도

- Bootstrap: CSS를 직접 안 짜고 class 이름으로 디자인한다. `<link>`로 불러온 뒤 `container`, `row`, `col-md-3`(한 줄 12칸 중 3칸 → 4개씩), `thumbnail`, `table`, `btn` 같은 class를 쓴다.
- 카카오 지도 API: 주소로 좌표를 찾아서 지도에 마커를 표시한다. 주소 자리에 `'<%= vo.getAddress() %>'`를 넣어서 가게마다 지도가 바뀐다.

```javascript
geocoder.addressSearch('<%= vo.getAddress() %>', function(result, status) {
    if (status === kakao.maps.services.Status.OK) {
        var coords = new kakao.maps.LatLng(result[0].y, result[0].x);   // 주소 → 좌표
        new kakao.maps.Marker({ map: map, position: coords });            // 마커 표시
        map.setCenter(coords);                                            // 지도 중심 이동
    }
});
```

- 글자 넘치면 ...으로 자르기: `overflow: hidden; white-space: nowrap; text-overflow: ellipsis;`
- 지금은 JSP 안에 자바 코드가 섞여 있다. 나중에 MVC, Spring에서는 자바 처리와 화면을 나눈다.

</details>
<details>
<summary>05. id와 class, figure, 입력 태그 (12.18)</summary>

#### 모든 태그가 가지는 속성

| 속성 | 뜻 | CSS, jQuery, Jsoup에서 |
|---|---|---|
| `id` | 태그 구분자. 한 페이지에 하나만 (중복 X) | `#a` |
| `class` | 태그 구분자. 여러 태그에 같은 이름 가능 | `.b` |
| `style` | 그 태그에만 CSS 적용 | |

자바 크롤링에서 쓰던 `doc.select("table.list-wrap")`의 `.`이 이 class다.

#### img 속성, figure

| 속성 | 뜻 |
|---|---|
| `src` | 이미지 경로 (폴더 또는 원격 주소) |
| `alt` | 이미지가 안 나올 때 대신 보이는 글자 (시각장애인용 화면 낭독기도 읽는다) |
| `title` | 마우스를 올리면 뜨는 풍선 도움말 |
| `width`, `height` | 크기 |

```html
<figure>                                   <!-- 이미지 + 설명을 하나로 묶기 → 상품 목록 -->
  <img src="https://recipe1.ezmember.co.kr/...jpg" alt="레시피">
  <figcaption>애호박 볶음 레시피</figcaption>
</figure>
```

#### 입력 태그

| 태그 | 모양 |
|---|---|
| `<input type="text">` | 한 줄 입력 (ID, 이름, 주소) |
| `<input type="password">` | 비밀번호 (●●●) |
| `<input type="email">` | 이메일. 전송할 때 형식 검사 |
| `<input type="radio">` | 하나만 선택 (성별) |
| `<input type="checkbox">` | 여러 개 선택 (취미) |
| `<input type="date">` | 달력 |
| `<input type="file">` | 파일 업로드 |
| `<input type="number" min="1" max="100">` | 숫자 증감 (Spinner) |
| `<input type="range" min="1" max="100">` | 슬라이더 |
| `<input type="hidden">` | 화면에 안 보이고 값만 보낼 때 (글 번호 등) |
| `<textarea rows="10" cols="50"></textarea>` | 여러 줄 입력 |
| `<select>` + `<option>` | 선택 목록 (콤보박스) |

```html
<!-- radio는 name이 같아야 그중 하나만 선택된다. name이 없으면 둘 다 선택되고 해제도 안 된다 -->
<input type="radio" name="sex" checked>남자     <!-- checked: 처음부터 선택 -->
<input type="radio" name="sex">여자

<select multiple>                    <!-- multiple: 여러 개 선택 -->
  <option>자바</option>
  <option>오라클</option>
</select>

<select>
  <optgroup label="백엔드">           <!-- 선택 목록 그룹 나누기 -->
    <option>자바</option>
    <option>스프링부트</option>
  </optgroup>
  <optgroup label="프론트엔드">
    <option>HTML</option>
  </optgroup>
</select>

<fieldset>                           <!-- 입력창을 테두리로 묶기 -->
  <legend>기본 정보</legend>          <!-- 테두리 위 제목 -->
  이름: <input type="text" placeholder="이름 입력">   <!-- placeholder: 비어 있을 때 보이는 안내 글자 -->
</fieldset>
```

| 버튼 | 하는 일 |
|---|---|
| `<input type="submit">`, `<button type="submit">` | form 안의 값을 서버로 전송 |
| `<input type="reset">`, `<button type="reset">` | form 안의 입력값 전부 지우기 |
| `<input type="button">`, `<button type="button">` | 아무 동작 없음. JS로 기능을 붙인다 (중복체크) |

`<button>`은 type을 안 적으면 submit이다.

</details>

<details>
<summary>06. 회원가입 폼, jQuery 테이블 검색 (12.18)</summary>

#### 회원가입 폼 (Bootstrap + table)

```html
<form>
<table class="table">
  <tr>
    <th class="text-center">아이디</th>
    <td>
      <input type="text" name="id" size="20" class="input-sm">
      <button type="button">중복체크</button>
    </td>
  </tr>
  <tr>
    <th class="text-center">성별</th>
    <td>
      <label><input type="radio" name="sex" checked> 남자</label>   <!-- label: 글자를 눌러도 선택된다 -->
      <label><input type="radio" name="sex"> 여자</label>
    </td>
  </tr>
  <tr>
    <th class="text-center">우편번호</th>
    <td>
      <input type="text" name="post" size="10" readonly>        <!-- readonly: 직접 입력 못 함 → 주소검색으로만 채운다 -->
      <button type="button">주소검색</button>
    </td>
  </tr>
  ...
  <tr>
    <td colspan="2" class="text-center">
      <button type="submit">회원가입</button>
      <button type="reset">취소</button>
    </td>
  </tr>
</table>
</form>
```

- 입력창은 `<form>` 안에 있어야 submit 버튼으로 전송된다.
- 서버(JSP)에서 `request.getParameter("id")`로 받으려면 입력창에 `name`이 있어야 한다. name이 없는 입력창은 값이 안 넘어간다.
- `readonly`는 수정만 막고 값은 전송된다. `disabled`는 값도 전송되지 않는다.

#### jQuery로 테이블 검색

검색창에 글자를 칠 때마다 이름 칸에 그 글자가 있는 행만 보여준다. (서버 없이 브라우저에서 처리)

```html
<script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
<script>
$(function() {                                    // 페이지가 다 읽힌 뒤 실행
    $('#keyword').keyup(function() {              // id="keyword" 입력창에서 키를 뗄 때마다
        let k = $(this).val();                    // 입력한 글자
        $('#user-table > tbody > tr').hide();     // 모든 행 숨기기
        $('#user-table > tbody > tr > td:nth-child(2):contains("' + k + '")')   // 2번째 칸(이름)에 k가 들어간 칸
            .parent().show();                     // 그 칸의 행(tr)만 다시 보이기
    });
});
</script>

<input type="text" id="keyword">
<table id="user-table">
  <thead> <tr><th>사번</th><th>이름</th><th>직위</th><th>입사일</th><th>급여</th></tr> </thead>
  <tbody> <tr><td>1001</td><td>김민준</td>...</tr> ... </tbody>
</table>
```

- `$('선택자')`: CSS 선택자로 태그를 찾는다. `#keyword` = id, `>` = 바로 아래 자식
- 검색창을 비우면 `contains("")`가 모든 칸에 맞아서 전체가 다시 보인다.

</details>
<details>
<summary>07. CSS 기초, 기본 선택자, 속성 선택자, 관계 선택자 (12.21)</summary>

#### HTML 정리 보충

| 속성 | 쓰는 곳 |
|---|---|
| `name` | 입력값을 자바(서버)로 보낼 때 이름 (`request.getParameter("name값")`) |
| `id`, `class` | CSS, JavaScript에서 태그를 찾을 때 |
| `value` | 입력창의 값 |
| `disabled`, `autofocus` | 비활성화 / 페이지 열리면 바로 커서 |

시맨틱 태그(레이아웃용): `<header>`, `<nav>`(메뉴), `<section>`, `<article>`, `<aside>`, `<footer>`. 모양은 div랑 같고 이름으로 역할을 알려준다.

#### CSS 개념

HTML = 화면 구조, CSS = 디자인(색, 글꼴, 여백, 테두리, 배치, 반응형), JavaScript = 동작(이벤트, 검색)

| 적용 방법 | 쓰는 법 | 쓰임 |
|---|---|---|
| 외부 CSS | `<link rel="stylesheet" href="파일.css">` | 사이트 공통 디자인 |
| 내부 CSS | `<head>` 안 `<style> ... </style>` | 그 페이지만 |
| 인라인 CSS | `<태그 style="color:red">` | 그 태그 하나만 |

```css
선택자 {
    속성: 값;          /* 여러 개 가능, 끝마다 ; */
    속성: 값;
}
/* CSS 주석은 이것만 된다 */
```

#### 기본 선택자

| 선택자 | 예 | 고르는 것 |
|---|---|---|
| `*` | `* { margin:0; padding:0; }` | 전체 (기본 여백 초기화에 쓴다) |
| 태그명 | `h3 { }` | 모든 h3 |
| `#id` | `#red { }` | id="red" 하나 (id는 페이지에서 중복 X) |
| `.class` | `.red { }` | class="red" 전부 (여러 태그 가능) |
| `A, B` | `h1, h2 { }` | 여러 선택자에 같은 스타일 |

같은 태그에 여러 스타일이 겹치면 id > class > 태그명 순서로 이긴다.

#### 속성 선택자

| 선택자 | 뜻 | 자바로 치면 |
|---|---|---|
| `input[type="text"]` | 값이 같은 것 | equals |
| `img[src*="logo"]` | 값에 포함 | contains |
| `a[href^="https"]` | 값이 이걸로 시작 | startsWith |
| `img[src$="jpg"]` | 값이 이걸로 끝남 | endsWith |
| `input:not([type="text"])` | 아닌 것 | ! |

id, class 없이도 태그를 고를 수 있어서 크롤링(Jsoup), jQuery에서도 같은 문법을 쓴다.

#### 관계 선택자

```
div.box
 ├ h1
 ├ p         ← 자손 (바로 아래)
 ├ p
 └ section
    └ p      ← 후손 (자손의 자손까지)
```

| 선택자 | 뜻 | 예 |
|---|---|---|
| `A B` (공백) | A 안의 모든 B (후손) | `.box p` → p 4개 전부 |
| `A > B` | A 바로 아래 B만 (자손) | `.box > p` → section 안 p는 제외 |
| `A + B` | A 바로 다음 B 하나 (인접 형제) | `h1 + p` → 첫 번째 p |
| `A ~ B` | A 뒤에 오는 모든 B (일반 형제) | `h1 ~ p` → h1 뒤 p 전부 |

HTML은 브라우저 안에서 이런 트리 구조(DOM)로 저장된다. CSS, JavaScript 모두 이 구조로 태그를 찾는다.

</details>

<details>
<summary>08. CSS 선택자 - 반응, 상태, 구조, 링크 (12.21)</summary>

#### 반응 선택자

| 선택자 | 적용되는 때 | 쓰임 |
|---|---|---|
| `:hover` | 마우스를 올렸을 때 | 버튼, 메뉴, 이미지 카드 |
| `:active` | 마우스를 누르고 있는 동안 | 버튼 눌리는 느낌 |
| `:focus` | 입력창에 커서가 있을 때 | 입력창 테두리 강조 |

```css
img:hover { opacity: 0.3; border: 3px solid green; }   /* opacity: 0.0(투명) ~ 1.0 */

nav a {
    display: inline-block;
    padding: 15px 20px;        /* 위아래 15, 좌우 20 (값 4개면 위 오른쪽 아래 왼쪽, 시계방향) */
    color: #334155;            /* 색: 이름(red), rgb(255,255,255), 16진수(#334155) */
    text-decoration: none;     /* 밑줄 제거 */
}
nav a:active { background: #dbeafe; }
```

#### 상태 선택자

| 선택자 | 적용되는 때 |
|---|---|
| `:checked` | 체크박스, 라디오, `<option>`이 선택됐을 때 |
| `:enabled` / `:disabled` | 사용 가능 / disabled 속성이 있을 때 |

```css
input[type="checkbox"]:checked + span { color: #2563eb; font-weight: bold; }   /* 체크하면 옆 글자 강조 */
input[type="radio"]:checked { accent-color: #2563eb; }                          /* 체크 표시 색 */

button:enabled { background: rgb(89, 69, 205); cursor: pointer; }   /* cursor: pointer → 손가락 모양 */
button:disabled { background: #cbd5e1; }
```

쓰임: 약관 동의, 상품 옵션, 마이페이지/관리자 페이지 전체 선택

#### 구조 선택자

| 선택자 | 고르는 것 |
|---|---|
| `:first-child`, `:last-child` | 부모의 첫 번째 / 마지막 자식 |
| `:nth-child(n)` | 부모의 n번째 자식 (1부터) |
| `:nth-child(odd)`, `:nth-child(even)` | 홀수, 짝수 번째 → 게시판 줄마다 색 바꾸기 |
| `:nth-child(3n)` | 3, 6, 9 ... |
| `:nth-child(3n+1)` | 1, 4, 7 ... (n은 0부터 대입, 3 = 간격, 1 = 시작 위치) |
| `:first-of-type`, `:last-of-type`, `:nth-of-type(n)` | 같은 태그끼리만 세서 고른다 |

`p:first-child`는 "첫 번째 자식이 p일 때만" 고른다. `.box`처럼 첫 자식이 h1이면 아무것도 안 골라진다. 그럴 때는 `p:first-of-type`을 쓴다.

#### 링크 선택자, 문자 선택자

```css
a:link    { color: blue; }      /* 방문 전 */
a:visited { color: magenta; }   /* 방문한 링크 */
a:hover   { color: white; background: orange; }
a:active  { color: red; }       /* 순서를 link → visited → hover → active로 써야 다 적용된다 */
```

`::before`, `::after`(태그 앞뒤에 내용 추가), `::first-letter`, `::first-line`, `::selection`(드래그한 부분)

#### 자주 쓰는 것

기본(`*`, 태그, `#id`, `.class`), 속성(`[=]`, `[*=]`, `[^=]`, `[$=]`), 후손(공백), 자손(`>`), `:hover`, `:checked`, `:nth-child()`, `::before`, `::after`

</details>
<details>
<summary>09. CSS 박스 모델, 주요 속성 (12.22)</summary>

#### 박스 모델

```
┌──────────── margin (바깥 여백: 태그와 태그 사이) ────────────┐
│  ┌───────── border (테두리) ─────────────────────────┐      │
│  │  ┌────── padding (안쪽 여백: 테두리와 내용 사이) ─┐ │      │
│  │  │              내용 (width × height)            │ │      │
│  │  └──────────────────────────────────────────────┘ │      │
│  └───────────────────────────────────────────────────┘      │
└─────────────────────────────────────────────────────────────┘
```

#### margin, padding 값 쓰는 법 (시계 방향: 위 → 오른쪽 → 아래 → 왼쪽)

| 쓰는 법 | 위 | 오른쪽 | 아래 | 왼쪽 |
|---|---|---|---|---|
| `margin: 10px;` | 10 | 10 | 10 | 10 |
| `margin: 10px 20px;` | 10 | 20 | 10 | 20 |
| `margin: 10px 20px 30px;` | 10 | 20 | 30 | 20 |
| `margin: 10px 20px 30px 40px;` | 10 | 20 | 30 | 40 |

- 한 방향만: `margin-top`, `margin-right`, `margin-bottom`, `margin-left` (padding도 같다)
- 가운데 정렬: `margin: 0 auto;` → 좌우 여백을 자동으로 똑같이 나눈다. width가 정해진 block 태그에서만 된다.

```css
* { margin: 0; padding: 0; box-sizing: border-box; }   /* 브라우저 기본 여백 없애기 */

div {
    width: 200px;
    height: 100px;
    padding: 20px;
}
/* box-sizing 없음(content-box): 실제 크기 = 200 + 20 + 20 = 240px */
/* box-sizing: border-box: padding, border까지 포함해서 200px 그대로 */
```

#### border

```css
border: 2px solid green;              /* 두께, 모양, 색 (순서 상관없음) */
border-bottom: 2px solid #dbeafe;     /* 한 변만 */
border-radius: 10px;                  /* 모서리 둥글게, 50%면 원 */
```

| border-style | 모양 |
|---|---|
| `solid` | 실선 |
| `dotted` | 점선 |
| `dashed` | 짧은 선 |
| `double` | 두 줄 |
| `groove`, `inset`, `outset` | 입체 |

`border-radius: 50px 40px 20px 10px;`는 모서리 순서다. 왼쪽 위 → 오른쪽 위 → 오른쪽 아래 → 왼쪽 아래

#### 주요 속성 (다음에 자세히)

| 분류 | 속성 |
|---|---|
| 표시 | `display: none / block / inline / inline-block / flex` |
| 배경 | `background`, `background-color`, `background-image`, `background-size` |
| 글자 | `font-size`, `font-family`, `font-weight: bold` |
| 문단 | `text-align`(가로 정렬), `vertical-align`(세로 정렬), `text-decoration`(밑줄), `line-height`(줄 간격), `letter-spacing`(자간), `white-space`(공백, 줄바꿈 처리) |
| 위치 | `position: static(기본) / relative(원래 자리 기준) / absolute(부모 기준) / fixed(화면에 고정, 상단 메뉴)` |
| 배치 | `float: left / right` + `clear`, `z-index`(겹칠 때 위아래 순서) |
| 그림자 | `box-shadow: 0 4px 15px rgba(0,0,0,0.05);` |
| 반응형 | `@media(max-width: 600px) { ... }` → 화면이 600px 이하일 때만 적용 |

- 색: 이름(`red`), 16진수(`#f4f6fa`), `rgb(255,255,255)`, `rgba(0,0,0,0.5)`(마지막 값이 투명도 0.0~1.0)
- 글자 크기 단위: `px`(고정), `em`(부모 글자 크기의 배수. 브라우저 기본은 16px → `2em` = 32px)
- 같은 우선순위면 나중에 쓴 CSS가 적용된다. CSS 라이브러리: Bootstrap, Tailwind

</details>

<details>
<summary>10. JSP 게시판 - 글쓰기, 목록 페이징 (12.22)</summary>

```
insert.jsp (입력 폼) → 등록 버튼 → insert_ok.jsp (DB에 INSERT) → list.jsp로 이동
```

#### 글쓰기 폼 (insert.jsp)

```html
<form action="insert_ok.jsp" method="post">      <!-- 어디로, 어떤 방식으로 보낼지 -->
    <label>작성자</label>
    <input type="text" name="name" required>      <!-- required: 비어 있으면 전송 안 됨 -->
    <input type="password" name="pwd" required>
    <input type="text" name="subject" required>
    <textarea name="content" required></textarea>

    <button type="submit">등록하기</button>
    <button type="button" onclick="location.href='list.jsp'">취소</button>
</form>
```

| method | 보내는 방식 | 쓰임 |
|---|---|---|
| GET | 주소 뒤에 붙인다 (`list.jsp?page=2`) | 목록, 검색, 상세보기 |
| POST | 주소에 안 보이게 보낸다 | 글쓰기, 로그인, 회원가입 |

- `name`이 서버에서 받을 이름이다. name이 없으면 값이 안 넘어간다.
- `required`는 브라우저에서만 막는다. 서버에서도 확인하는 게 안전하다.

#### 받아서 저장 (insert_ok.jsp)

화면 없이 처리만 하고 다른 페이지로 넘긴다.

```jsp
<%
    request.setCharacterEncoding("UTF-8");           // POST 한글 깨짐 방지 (getParameter보다 먼저)
    String name = request.getParameter("name");      // input의 name="name" 값
    String subject = request.getParameter("subject");
    ...
    BoardVO vo = new BoardVO();
    vo.setName(name);
    vo.setSubject(subject);
    ...
    new BoardDAO().boardInsert(vo);                  // 오라클에 INSERT (19번 DAO 그대로)
    response.sendRedirect("list.jsp");               // 목록으로 이동
%>
```

자바 Swing 게시판(19번)에서 화면 → VO → DAO로 넘기던 흐름이, 웹에서는 form → request → VO → DAO가 된다.

#### 목록 페이징 (list.jsp)

```jsp
<%
    String strPage = request.getParameter("page");
    if (strPage == null) strPage = "1";
    int curpage = Integer.parseInt(strPage);

    BoardDAO dao = new BoardDAO();
    List<BoardVO> list = dao.boardListData(curpage);
    int count = dao.boardRowCount();                    // 전체 글 수
    int totalpage = (int) Math.ceil(count / 10.0);      // 총 페이지
    count = count - ((curpage - 1) * 10);               // 이 페이지 첫 번호 (최신 글이 큰 번호)
%>
<% for (BoardVO vo : list) { %>
  <tr>
    <td><%= count-- %></td>                            <!-- 출력하고 1씩 감소 → 번호가 빈칸 없이 이어진다 -->
    <td><a href="detail.jsp?no=<%= vo.getNo() %>"><%= vo.getSubject() %></a></td>
    ...
  </tr>
<% } %>
```

- 글을 지워도 번호가 1, 2, 3 ... 끊기지 않게 하려고 DB의 no 대신 count로 번호를 계산한다.

**블록 페이징: [1][2][3][4][5] 다음 [6]...[10]**

```jsp
<%
    final int BLOCK = 5;
    int startPage = ((curpage - 1) / BLOCK * BLOCK) + 1;    // 1~5페이지 → 1, 6~10페이지 → 6
    int endPage   = ((curpage - 1) / BLOCK * BLOCK) + BLOCK; // 1~5페이지 → 5, 6~10페이지 → 10
    if (endPage > totalpage) endPage = totalpage;
%>
<% if (startPage > 1) { %> <a href="list.jsp?page=<%= startPage - 1 %>">«</a> <% } %>
<% for (int i = startPage; i <= endPage; i++) { %>
    <a href="list.jsp?page=<%= i %>" class="<%= i == curpage ? "active" : "" %>"><%= i %></a>
<% } %>
<% if (endPage < totalpage) { %> <a href="list.jsp?page=<%= endPage + 1 %>">»</a> <% } %>
```

- `(curpage - 1) / BLOCK`은 정수 나눗셈이라 소수점이 버려진다. 7페이지면 (6 / 5) × 5 + 1 = 6
- JSP 주석은 `<%-- --%>`. HTML 주석(`<!-- -->`)과 달리 브라우저 소스 보기에도 안 나온다.

</details>
<details>
<summary>11. CSS 가시 속성, display, 레이아웃 태그 (12.23)</summary>

#### 숨기는 방법 3가지

| 속성 | 화면 | 자리(공간) |
|---|---|---|
| `display: none` | 안 보임 | 없어진다 (뒤 요소가 당겨 올라옴) |
| `visibility: hidden` | 안 보임 | 그대로 남는다 |
| `opacity: 0` | 투명해서 안 보임 (0.0~1.0) | 그대로 남고, 클릭도 된다 |

쓰임: 로그인한 본인 글에만 수정, 삭제 버튼 보이기 / 메뉴 열기, 닫기

#### display

| 값 | 배치 | width, height |
|---|---|---|
| `block` | 한 줄 전체 차지, 다음 요소는 아래로 (println) | 지정 가능 |
| `inline` | 내용만큼만 차지, 옆으로 (print) | 적용 안 됨 |
| `inline-block` | 옆으로 + 크기 지정 | 지정 가능 |
| `none` | 화면에서 제거 | |

- 기본이 block: `div`, `h1~h6`, `p`, `hr`, `ul`, `ol`, `dl`, `table`, `form`
- 기본이 inline: `span`, `a`, `b`, `strong`, `sup`, `del`, `label`
- `img`, `input`, `select`, `textarea`, `iframe`은 inline처럼 옆으로 놓이지만 width, height가 적용된다.
- 메뉴 버튼(`a`)을 가로로 놓고 크기도 주고 싶을 때 → `display: inline-block`

```css
.box {
    display: inline-block;
    width: 200px;
    height: 50px;
    text-align: center;     /* 가로 가운데 */
    line-height: 50px;      /* 높이와 같게 주면 한 줄 글자가 세로 가운데 */
}
```

#### JavaScript로 보이기, 숨기기

```html
<button onclick="showMenu()">메뉴 열기</button>
<button onclick="hideMenu()">메뉴 닫기</button>
<div id="menu" class="menu">...</div>      <!-- CSS에서 처음엔 display: none -->

<script>
function showMenu() { document.getElementById("menu").style.display = 'block'; }
function hideMenu() { document.getElementById("menu").style.display = 'none'; }
</script>
```

`document.getElementById("id")`: id로 태그를 찾는다. `.style.속성`으로 CSS를 바꾼다.

#### 시맨틱 태그로 레이아웃 나누기

```
┌──────────── header (로고, 검색창) ────────────┐
├──────────── nav (메뉴) ───────────────────────┤
│  section (본문)                 │ aside       │
│                                │ (로그인,    │
│                                │  공지, 인기) │
├──────────── footer (개인정보 방침, 회사 정보) ──┤
```

모양은 div랑 같고, 이름으로 어느 부분인지 알려준다. (검색엔진, 화면 낭독기가 구조를 이해한다)

</details>

<details>
<summary>12. CSS 배경 속성, 글자 속성 (12.23)</summary>

#### 배경 속성

| 속성 | 값 | 뜻 |
|---|---|---|
| `background-color` | `skyblue`, `#ffcc99`, `rgb(255,0,0)` | 배경색 |
| `background-image` | `url("이미지 주소")` | 배경 이미지 (위에 글자를 올릴 수 있다) |
| `background-repeat` | `repeat`(기본), `repeat-x`, `repeat-y`, `no-repeat` | 반복 |
| `background-size` | `auto`(원본), `cover`, `contain`, `100% 100%` | 크기 |
| `background-position` | `center`, `left top` ... | 위치 |
| `background-attachment` | `scroll`(기본), `fixed` | 스크롤해도 배경 고정 |
| `background-origin` | `padding-box`(기본), `border-box`, `content-box` | 이미지가 시작하는 기준 |
| `background-clip` | `border-box`(기본), `padding-box`, `content-box`, `text` | 배경이 칠해지는 범위 |
| `background` | 위 속성을 한 줄로 | 통합 |

| background-size | 결과 |
|---|---|
| `cover` | 영역을 꽉 채운다. 비율 유지, 넘치는 부분은 잘린다 → 배너 |
| `contain` | 이미지 전체가 보이게 맞춘다. 비율 유지, 빈 공간이 생길 수 있다 |
| `100% 100%` | 영역 크기에 맞게 늘린다. 비율이 깨질 수 있다 |

```css
.banner {
    width: 300px;
    height: 150px;
    background-image: url("https://...jpg");
    background-repeat: no-repeat;
    background-size: cover;
    background-position: center;
}
```

#### 글자 속성

| 속성 | 예 | 뜻 |
|---|---|---|
| `font-family` | `"Noto Sans KR", sans-serif` | 글꼴 (앞 글꼴이 없으면 다음 것) |
| `font-size` | `16px`, `2em`, `2rem` | 크기 |
| `font-weight` | `normal`, `bold`, `100~900` | 굵기 |
| `font-style` | `normal`, `italic` | 기울임 |
| `color` | `red`, `#333`, `rgb()` | 글자색 |
| `text-align` | `left`, `center`, `right`, `justify` | 가로 정렬 |
| `vertical-align` | `top`, `middle`, `bottom` | 세로 정렬 (td, th, inline 요소) |
| `text-decoration` | `none`, `underline`, `overline` | 밑줄, 윗줄 |
| `text-indent` | `20px` | 첫 줄 들여쓰기 |
| `letter-spacing` / `word-spacing` | `2px` | 글자 간격(자간) / 단어 간격 |
| `line-height` | `1.6`, `80px` | 줄 간격(행간) |

**px, em, rem**

| 단위 | 기준 | 예 |
|---|---|---|
| `px` | 고정 크기. 부모 영향 없음 | |
| `em` | 부모 글자 크기 × 배수 | 부모 20px → 자식 2em = 40px → 손자 2em = 80px (중첩되면 계속 커진다) |
| `rem` | html(root) 글자 크기 × 배수 | html 16px → 2rem = 32px (어디서 써도 같다) |

브라우저 기본 글자 크기는 16px이다.

**구글 폰트:** fonts.google.com에서 고른 뒤 `<link>`를 `<head>`에 붙이고 `font-family: "Noto Sans KR", sans-serif;`로 쓴다.

#### 글자가 넘칠 때

```css
.title {
    width: 180px;
    white-space: nowrap;        /* 줄바꿈 안 함 */
    overflow: hidden;           /* 넘친 부분 숨김 */
    text-overflow: ellipsis;    /* 끝을 ...으로 (clip이면 그냥 자름) */
}
```

| white-space | 공백, 줄바꿈 |
|---|---|
| `normal` | 연속 공백을 하나로 합치고, 칸이 차면 자동 줄바꿈 (기본) |
| `nowrap` | 자동 줄바꿈 안 함 |
| `pre-wrap` | 쓴 그대로 공백, 줄바꿈 유지 + 칸이 차면 자동 줄바꿈 → 게시글 내용 |

`<pre>`는 쓴 그대로 나오지만 긴 줄이 안 꺾여서 표 밖으로 삐져나간다. `white-space: pre-wrap`을 주면 칸 안에서 줄바꿈된다.

</details>
<details>
<summary>13. CSS 위치 속성 position (12.24)</summary>

태그를 원하는 위치에 놓거나, 겹치거나, 화면에 고정할 때 쓴다. `position`으로 기준을 정하고 `top`, `bottom`, `left`, `right`로 거리를 준다.

| 값 | 기준 | 원래 자리 | 쓰임 |
|---|---|---|---|
| `static` | HTML 작성 순서 (기본값) | - | 일반 문서. top, left가 안 먹는다 (margin으로 이동) |
| `relative` | 원래 자기 위치 | 남아 있다 | absolute의 기준이 되는 부모 |
| `absolute` | position이 있는 가장 가까운 부모 | 없어진다 | 이미지 위에 글자, 배지 |
| `fixed` | 브라우저 화면 | 없어진다 | 상담 버튼, 퀵메뉴, TOP 버튼 |
| `sticky` | 스크롤하다 지정한 위치에 닿으면 고정 | 남아 있다 | 상단 메뉴 |

#### relative + absolute: 이미지 위에 NEW 표시

```html
<style>
.back { position: relative; width: 300px; }      /* 부모: 기준점 */
.back img { width: 100%; }
.new {
    position: absolute;                          /* 부모의 오른쪽 위에서 10px */
    top: 10px;
    right: 10px;
    background: red;
    color: white;
    padding: 5px 10px;
}
</style>

<div class="back">
  <img src="back.jpg">
  <span class="new">NEW</span>
</div>
```

부모에 position이 없으면(static) 더 위의 부모를 찾아 올라가고, 끝까지 없으면 페이지 전체가 기준이 된다. 그래서 부모에 `position: relative`를 꼭 준다.

#### fixed, sticky

```css
.chat { position: fixed; right: 20px; bottom: 20px; }   /* 스크롤해도 화면 오른쪽 아래 고정 */
.menu { position: sticky; top: 0; }                     /* 스크롤하면 맨 위에 붙는다 */
```

- sticky는 `top` 같은 위치 값이 있어야 동작하고, 부모 영역 안에서만 붙어 있는다.

#### z-index: 겹칠 때 순서

- 숫자가 클수록 위에 보인다. (팝업, 상담창)
- 지정하지 않으면 HTML에서 나중에 쓴 태그가 위로 온다.
- position이 static이면 적용되지 않는다. (flex, grid 안의 요소는 예외)

</details>

<details>
<summary>14. CSS 유동 속성 float, overflow, 화면 분할 (12.24)</summary>

#### float: 왼쪽, 오른쪽으로 붙이기

```css
img { float: left; margin-right: 20px; }   /* 이미지는 왼쪽, 글자가 옆을 채운다 */
li  { float: left; width: 120px; }         /* 세로 메뉴를 가로로 */
.footer { clear: both; }                   /* float 옆에 붙지 않고 아래 줄에서 시작 */
```

쓰임: 뉴스, 블로그(이미지 + 글), 가로 메뉴, 상품 카드, 화면 분할

**float한 자식만 있으면 부모 높이가 0이 된다.** 부모의 테두리, 배경이 자식을 감싸지 못하고 다음 내용이 옆으로 올라온다. 부모에 `overflow: hidden;`을 주면 자식 높이만큼 감싼다.

#### overflow: 내용이 영역을 넘칠 때

| 값 | 결과 |
|---|---|
| `visible` | 밖으로 삐져나온다 (기본값) |
| `hidden` | 넘친 부분을 자른다 → 이미지 영역 |
| `scroll` | 스크롤바가 항상 있다 |
| `auto` | 넘칠 때만 스크롤바가 생긴다 |

- `overflow-y: auto`: 세로만 → 목록, 팝업, 채팅창
- `overflow-x: auto`: 가로만 → 가로로 긴 표

#### 화면 분할: 맛집 예약 페이지

```
┌─────────────── container (1200px) ───────────────┐
│ .top     맛집 32%  │  예약일 36%  │  예약 정보 28% │
│ .bottom  시간 65%             │  인원 33%         │
└──────────────────────────────────────────────────┘
```

```css
* { box-sizing: border-box; }                  /* padding, border를 포함해서 너비 계산 */
.container { width: 1200px; margin: 20px auto; }

.top    { overflow: hidden; margin-bottom: 20px; }   /* float한 카드 3개를 감싼다 */
.food   { width: 32%; margin-right: 2%; float: left; }
.days   { width: 36%; margin-right: 2%; float: left; }
.info   { width: 28%; float: left; }

.bottom { clear: both; }
.times  { width: 65%; margin-right: 2%; float: left; }
.inwons { width: 33%; float: left; }
```

- 한 줄의 너비와 margin 합이 100%를 넘으면 마지막 칸이 아래로 떨어진다. (32 + 2 + 36 + 2 + 28 = 100)
- 요즘 레이아웃은 float보다 FLEX, GRID를 많이 쓴다.

</details>
<details>
<summary>15. CSS 레이아웃 - FLOAT, FLEX, GRID (12.28)</summary>

#### 비교

| | float | flex | grid |
|---|---|---|---|
| 가로 배치 | 가능 | 가능 | 가능 |
| 세로 배치 | 제한적 | 가능 | 가능 |
| 행과 열 동시에 | 어렵다 | 1차원 (한 방향) | 2차원 (행 + 열) |
| 정렬 | 제한적 | 편리 | 편리 |
| 쓰임 | 이미지 + 글 | 메뉴, 좌우 분할 | 카드 목록, 전체 화면 |

flex, grid는 **부모**에 적용하면 자식들이 배치된다. float, clear가 필요 없다.

#### FLEX

| 속성 | 쓰는 곳 | 뜻 |
|---|---|---|
| `display: flex` | 부모 | 자식을 가로로 배치 |
| `flex-direction: row / column` | 부모 | 가로(기본) / 세로 |
| `gap: 10px` | 부모 | 자식 사이 간격 |
| `flex: 1` | 자식 | 남은 공간을 전부 차지 |

```html
<style>
.container { display: flex; flex-direction: column; width: 800px; height: 640px; }  /* 전체는 세로 */
header, footer { height: 100px; }
.content { display: flex; flex: 1; }     /* 가운데는 가로. 높이는 남은 440px */
aside    { width: 200px; }
section  { flex: 1; }                    /* 너비는 남은 600px */
</style>

<div class="container">
  <header></header>
  <div class="content">
    <aside></aside>
    <section></section>
  </div>
  <footer></footer>
</div>
```

방향이 바뀌는 곳마다 div로 한 번 더 묶고 `display: flex`를 준다.

#### GRID

| 속성 | 뜻 |
|---|---|
| `grid-template-columns: 200px 600px` | 열 너비 (2칸) |
| `grid-template-rows: 100px 440px 100px` | 행 높이 (3줄) |
| `grid-template-columns: repeat(3, 1fr)` | 같은 크기로 3칸 |
| `grid-template-areas` | 칸에 이름을 붙여서 그림처럼 배치 |

`fr`: 남은 공간을 나누는 비율. `1fr 1fr` = 1/2씩, `1fr 2fr` = 1/3 + 2/3, `1fr 3fr` = 1/4 + 3/4

```css
/*  a a
    b c
    b d
    e e  */
.container {
    display: grid;
    width: 800px;
    height: 640px;
    grid-template-columns: 200px 600px;
    grid-template-rows: 100px 220px 220px 100px;
    grid-template-areas:
        "a a"
        "b c"
        "b d"
        "e e";              /* 같은 이름이 이어지면 칸이 합쳐진다 */
}
.a { grid-area: a; }        /* 자식마다 들어갈 칸 이름 지정 */
.b { grid-area: b; }
.c { grid-area: c; }
.d { grid-area: d; }
.e { grid-area: e; }
```

같은 화면을 flex로 만들면 div를 두 번 더 묶어야 하는데, grid는 묶지 않아도 된다.

</details>

<details>
<summary>16. 반응형 웹 @media (12.28)</summary>

화면 크기에 맞게 배치와 크기를 바꾸는 기술. PC, 태블릿, 모바일을 HTML 하나로 처리한다.

```html
<meta name="viewport" content="width=device-width, initial-scale=1.0">   <!-- head에 꼭 넣는다 -->
```

이 태그가 없으면 휴대폰이 화면 너비를 980px 정도로 계산해서 `max-width: 600px` 조건이 적용되지 않는다.

```css
@media screen and (max-width: 600px) {
    /* 화면 너비가 600px 이하일 때만 적용. 바꿀 속성만 적는다 */
}
```

- 자주 쓰는 기준: 960px, 768px(태블릿), 480px(모바일)
- 기본 CSS보다 **아래에** 쓴다. 여러 개면 큰 화면 → 작은 화면 순서 (나중에 쓴 CSS가 적용되기 때문)

#### FLEX: 가로 → 세로

```css
.container { display: flex; gap: 10px; }
aside   { width: 200px; height: 400px; }
section { flex: 1; height: 400px; }

@media screen and (max-width: 600px) {
    .container { flex-direction: column; }
    aside   { width: 100%; height: 100px; }
    section { flex: none; height: 300px; }     /* flex: 1을 풀어야 height가 적용된다 */
}
```

#### GRID: 3칸 → 1칸

```css
.container { display: grid; grid-template-columns: repeat(3, 1fr); gap: 15px; }

@media screen and (max-width: 600px) {
    .container { grid-template-columns: 1fr; }   /* 한 줄에 하나 */
}
```

#### FLOAT: float 풀기

```css
#nav     { width: 300px; float: left; }
#section { width: 660px; float: right; }

@media screen and (max-width: 768px) {
    #nav, #section { width: auto; float: none; }
}
```

직접 만들지 않고 Bootstrap 같은 CSS 라이브러리를 쓰면 `col-md-3` 같은 class로 처리된다. (04번)

</details>
<details>
<summary>17. JSP 기본 문법 - 지시자, 에러 페이지, 스크립트 (12.29)</summary>

#### page 지시자: JSP 파일의 기본 정보

```jsp
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"
    import="java.util.*,java.text.*"
    buffer="16kb" errorPage="error.jsp" %>
```

| 속성 | 뜻 |
|---|---|
| `contentType` | 브라우저에 보내는 문서 형식과 인코딩 |
| `pageEncoding` | JSP 파일 자체의 인코딩 |
| `import` | 자바 클래스 가져오기. 이 속성만 여러 번 쓸 수 있다 |
| `buffer` | 만든 HTML을 모아두는 공간 (기본 8kb) |
| `autoFlush` | 버퍼가 차면 자동으로 브라우저에 보내고 비운다 (기본 true) |
| `errorPage` | 에러가 나면 대신 보여줄 페이지 |
| `isErrorPage` | 이 파일이 에러 페이지인지 (기본 false). true면 `exception` 객체를 쓸 수 있다 |
| `info`, `session` | 파일 설명 / 세션 사용 여부 |

#### 에러 페이지

```jsp
<%-- basic_1.jsp --%>
<%@ page errorPage="error.jsp" %>
<% int a = 10 / 0; %>                       <%-- 에러 발생 → error.jsp 화면이 나온다 --%>

<%-- error.jsp --%>
<%@ page isErrorPage="true" %>
<h1>시스템에 문제가 발생하였습니다</h1>
<h2><%= exception.getMessage() %></h2>       <%-- / by zero --%>
```

에러가 나면 버퍼에 모아둔 HTML을 버리고 에러 페이지로 바꾼다. 그래서 에러 위쪽에서 출력한 내용도 안 보인다.

#### 스크립트릿 안의 변수

`<% %>` 안에서 선언한 변수는 지역변수라 자동 초기화가 안 된다. (`int sum = 0;`처럼 직접 초기화)

```jsp
<%
    int sum = 0, odd = 0, even = 0;
    for (int i = 1; i <= 100; i++) {
        sum += i;
        if (i % 2 == 0) even += i;
        else odd += i;
    }
%>
총합: <%= sum %><br>          <%-- 5050 --%>
짝수합: <%= even %><br>        <%-- 2550 --%>
홀수합: <%= odd %>             <%-- 2500 --%>
```

#### 구구단: for문 + 테이블

```jsp
<% for (int i = 1; i <= 9; i++) { %>          <%-- 줄: 곱하는 수 --%>
  <tr>
  <% for (int j = 2; j <= 9; j++) { %>        <%-- 칸: 단 --%>
    <td><%= j + "*" + i + "=" + (j * i) %></td>
  <% } %>
  </tr>
<% } %>
```

#### JSTL: 자바 코드 대신 태그로 반복

```jsp
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<c:forEach var="i" begin="2" end="9" step="1">     <%-- for (int i = 2; i <= 9; i++) --%>
  <th>${i}단</th>                                  <%-- ${ }: 값 출력 (EL) --%>
</c:forEach>
```

- `<% %>`를 여닫지 않아서 HTML이 읽기 쉽다. JSTL 라이브러리(jar)를 `WEB-INF/lib`에 넣어야 쓸 수 있다.
- `${i}`는 `<% int i %>`로 만든 지역변수를 읽지 못한다. JSTL의 `var`나 request에 담은 값을 읽는다.

#### form 값을 자기 자신에게 보내기

```jsp
<%
    String sel = request.getParameter("color");   // 처음 열면 null
    if (sel == null) sel = "흰색";
    String color = "white";
    if (sel.equals("파란색")) color = "blue";
    else if (sel.equals("빨강색")) color = "red";
%>
<body style="background: <%= color %>">
  <form method="post" action="basic_4.jsp">       <%-- 자기 자신 --%>
    <select name="color">
      <option>파란색</option>
      <option>빨강색</option>
    </select>
    <button>전송</button>
  </form>
</body>
```

처음 열 때는 값이 없어서 null 처리가 꼭 필요하다. 안 하면 `sel.equals()`에서 NullPointerException

</details>

<details>
<summary>18. JSP 카드 목록 - 맛집, 레시피 (12.29)</summary>

CSS를 `card.css` 파일로 빼서 맛집, 레시피 목록이 같은 디자인을 쓴다. (`<link rel="stylesheet" href="../css/card.css">`)

```jsp
<div class="container">
<% for (RecipeBean vo : list) { %>
  <div class="card">
    <img src="<%= vo.getPoster() %>">
    <div class="content">
      <h3><%= vo.getTitle() %></h3>
      <p><%= vo.getChef() %></p>
      <a href="#" class="btn">상세보기</a>
    </div>
  </div>
<% } %>
</div>

<a href="recipe_list.jsp?page=<%= curpage > 1 ? curpage - 1 : curpage %>" class="btn">이전</a>
<%= curpage %> page / <%= totalpage %> pages
<a href="recipe_list.jsp?page=<%= curpage < totalpage ? curpage + 1 : curpage %>" class="btn">다음</a>
```

```css
.container {
    display: grid;
    grid-template-columns: repeat(4, 1fr);      /* 한 줄에 4개 */
    gap: 20px;
}
.card {
    border-radius: 12px;
    overflow: hidden;                           /* 이미지도 둥근 모서리에 맞춰 잘린다 */
    transition: 0.3s;                           /* 변화를 0.3초 동안 부드럽게 */
}
.card img {
    width: 100%;
    height: 200px;
    object-fit: cover;                          /* 비율을 지키면서 칸을 채운다 */
}
.card:hover { transform: translateY(-5px); }    /* 마우스를 올리면 위로 5px */

@media (max-width: 768px) {
    .container { grid-template-columns: repeat(2, 1fr); }   /* 화면이 작으면 2개 */
}
```

#### 테이블 CSS

```css
.table { border-collapse: collapse; }                      /* 칸 사이 틈 없애기 */
.table tbody tr:nth-child(even) { background: #f3faff; }   /* 짝수 줄 색 */
.table tbody tr:hover { background: #e0f7ff; }             /* 마우스 올린 줄 */
```

</details>
<details>
<summary>19. JSP request, response - 값 받기, 화면 이동 (12.30)</summary>

#### form 값 보내기

```html
<form action="output.jsp" method="get">
  <input type="text" name="name">
  <input type="radio" name="sex" value="남자" checked>남자
  <input type="radio" name="sex" value="여자">여자
  <input type="checkbox" name="hobby" value="낚시">낚시      <!-- 여러 개 선택: name을 같게 -->
  <input type="checkbox" name="hobby" value="운동">운동
  <button type="submit">전송</button>
</form>
```

- `action`: 값을 받을 JSP / `method`: 보내는 방식 (안 쓰면 GET)
- `name`이 있는 input, select, textarea의 값만 전송된다.
- radio, checkbox는 `value`가 전송된다. value가 없으면 `on`이 넘어간다.

#### 값 받기

```jsp
<%
    request.setCharacterEncoding("UTF-8");                  // POST 한글 처리
    String name = request.getParameter("name");             // 값 1개
    String[] hobby = request.getParameterValues("hobby");   // 값 여러 개 (checkbox, select multiple)
%>
<% if (hobby != null) {
       for (String h : hobby) { %>
         <li><%= h %></li>
<%     }
   } else { %>
     <span style="color:red">취미가 없습니다</span>
<% } %>
```

checkbox를 하나도 선택하지 않으면 빈 배열이 아니라 **null**이 온다.

| 주소 | getParameter("id") |
|---|---|
| `output2.jsp?id=admin` | `"admin"` |
| `output2.jsp?id=` | `""` (빈 문자열) |
| `output2.jsp` | `null` |

주소의 `?`, `=`, `&` 앞뒤에는 공백을 넣지 않는다. `? id=admin`이라고 쓰면 이름이 `" id"`가 돼서 `id`로 받으면 null이다.

#### request가 알려주는 정보

`http://localhost:8080/JSPBasicProject_4/exam/output.jsp?name=...`로 접속했을 때

| 메소드 | 결과 |
|---|---|
| `getRequestURL()` | `http://localhost:8080/JSPBasicProject_4/exam/output.jsp` |
| `getRequestURI()` | `/JSPBasicProject_4/exam/output.jsp` (MVC에서 요청을 구분할 때 쓴다) |
| `getContextPath()` | `/JSPBasicProject_4` (프로젝트 경로) |
| `getServerName()`, `getServerPort()` | `localhost`, `8080` |
| `getRemoteAddr()` | 접속한 사용자의 IP (IP당 조회수 한 번만 올리기 등) |
| `getMethod()` | `GET` 또는 `POST` |

#### 화면 이동: sendRedirect와 forward

```
send.jsp  →  middle.jsp?id=admin  →  result.jsp
```

```jsp
<% response.sendRedirect("result.jsp"); %>     <%-- result.jsp에서 id = null --%>
<% pageContext.forward("result.jsp"); %>       <%-- result.jsp에서 id = admin --%>
```

| | sendRedirect | forward |
|---|---|---|
| 이동하는 곳 | 브라우저가 새 주소로 다시 요청 | 서버 안에서 다른 JSP로 넘김 |
| 주소창 | `result.jsp`로 바뀐다 | `middle.jsp` 그대로 |
| request 값 | 사라진다 (새 request) | 유지된다 |
| 쓰임 | 글쓰기, 수정, 삭제 후 목록으로 | 처리한 결과를 화면 JSP로 넘길 때 (MVC) |

글쓰기 후에 forward를 쓰면 새로고침할 때 글이 또 등록될 수 있다. 그래서 sendRedirect를 쓴다.

</details>

<details>
<summary>20. DBCP, Bootstrap 게시판 (12.30)</summary>

#### DBCP (DataBase Connection Pool)

DB 연결 객체(Connection)를 풀(Pool)에 보관해두고 빌려 쓰고 반납하는 기술

| | DBCP 없이 | DBCP |
|---|---|---|
| 요청마다 | 새로 연결하고 끊는다 | 풀에서 빌리고 반납한다 |
| 속도 | 연결할 때 시간이 많이 걸린다 | 만들어둔 연결을 써서 빠르다 |
| 사용자가 많을 때 | 연결 수가 계속 늘어 DB에 부담 | 최대 개수를 제한한다 |

```
사용자 요청 → 풀에서 Connection 빌리기 → SQL 실행 → 반납 → 다음 사용자가 재사용
```

#### 설정: context.xml의 Resource (관리는 톰캣)

```xml
<Resource
    name="jdbc/oracle"
    auth="Container"
    type="javax.sql.DataSource"
    driverClassName="oracle.jdbc.driver.OracleDriver"
    url="jdbc:oracle:thin:@localhost:1521:xe"
    username="계정"
    password="비밀번호"
    maxTotal="10"
    maxIdle="10"
    maxWaitMillis="-1"
/>
```

| 속성 | 뜻 |
|---|---|
| `name` | 찾을 때 쓰는 이름 (별칭) |
| `auth` | 관리하는 곳. Container = 톰캣 |
| `type` | 연결을 꺼내 주는 객체 (DataSource) |
| `maxTotal` | 동시에 쓸 수 있는 최대 연결 수 |
| `maxIdle` | 쓰지 않을 때 풀에 남겨두는 최대 연결 수 |
| `maxWaitMillis` | 연결이 모두 사용 중일 때 기다리는 시간. -1은 무한정 |

톰캣 7까지는 `maxTotal`이 `maxActive`, `maxWaitMillis`가 `maxWait`였다.

#### DAO에서 연결 얻기

```java
public void getConnection() {
    try {
        Context init = new InitialContext();
        Context c = (Context) init.lookup("java:comp/env");    // 톰캣이 관리하는 이름 저장소
        DataSource ds = (DataSource) c.lookup("jdbc/oracle");  // Resource의 name
        conn = ds.getConnection();                             // 풀에서 빌리기
    } catch (Exception ex) {
        ex.printStackTrace();
    }
}
```

- `conn.close()`는 연결을 끊는 게 아니라 풀에 **반납**하는 것이 된다.
- finally에서 close를 빠뜨리면 반납이 안 된다. 10개를 다 쓰면 다음 사용자는 계속 기다리게 된다.
- SQL을 실행하는 코드는 그대로고 연결을 얻는 부분만 바뀐다. JSP도 바뀌지 않는다.

#### Bootstrap 게시판에서 쓴 class

| class | 모양 |
|---|---|
| `table`, `table-hover` | 표 / 마우스 올린 줄 강조 |
| `danger` (tr, th) | 연한 빨간 배경 |
| `text-center` | 가운데 정렬 |
| `input-sm` | 작은 입력창 |
| `btn btn-sm btn-primary` | 버튼 + 작은 크기 + 파란색 (`btn-info`, `btn-success`, `btn-warning`) |

글쓰기 → 저장 → 목록 흐름은 10번과 같다.

</details>
</details>
