<%--
 웹 동작
 ------
 client(브라우저)        server(톰캣)
   | 파일 요청             | 파일을 찾아서 실행된 결과를 보내준다
   *** 모든 요청은 주소창을 이용한다
                 ----- 유일하게 서버와 연결된다
   *** 반드시 맨 뒤에 파일명을 요청
                 
   파일명ㅇ을 생략 (첫페이지) welcome files 등록
      index.html / index.jsp => 자동실행
   파일 확장자 생략 / 새로운 파일명
   /main , /main.naver / .do
   pathvariable
   /admin/12343
   ----------ㅡmvc 구조
   
   사용 도구
     브라우저 / 웹 서버 / 웹 애플리케이셔 / 데이터베이스
                         | 내장 웹 서버가 잌ㅅ다
    정적 페이ㅣㅈ : html css
    동적 페이지 javascript jsp servlet 
           => 사용자의 값을 입력받아서 새로운 데이터를 출력
    서블릿
    servlet => server + let => 서버에서 실행되는ㄱ ㅏ벼운 프로그램
      => 확장자 => .java (java기반의 웹 프로그램)
        단점 : 소스 변경시마다 컴파일을 한다 
        장점 : 보안 뛰어나다
        ----------
        보안이 필요한 소스  : serverlet
        화면에 출력시에는 jsp
        스프링 라이브러리 => 서블릿
        
       jsp
        java + html => 동시에 사용 : 복잡하다 (구분을 잘해야 된다)
        --------- 분리 / mvc
        => html 으로만 만든 파일 : thymeLeaf 
        
       jsp 
        1. 지시자
        2. 자바와 html 분리
        3. 내장객체
        4. 액션태그 / 자바빈즈
        5. 상태 유지 : 변수값 유지
        6. 데이터베이스 연동
        7. 사이트 제작 방법
 --%>


<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

</body>
</html>