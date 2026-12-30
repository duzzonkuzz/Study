<!-- 
chapter 01 -> 웹 프로그램의 이해
개념/ 동작원리 / 간다예제 / 핵심 정리

웹 동적 컨텐츠
-------
1. 웹의 동작
   클라이언트 /; 서버 구성
    | 브라우저   | 웹서버 톱캣
    
       
        1) 웹 페이지의 요청 url의 마지막은 반드시 파읾영이 존재한다
     브라우저 ----------- 웹서버
                     요청 파일 목록 -> 없는 경우 40
            -----------
                    2) 서버 응답
                  | 전송 시에 html 전송 : jsp servlet
                         브라우저엣 바로 ㅅ힐행
                  클라이언트 서버로 서비스 요청 = 브라우저
                  서버      요청 처리후 응답 = 웹서버
                                           텀캣 / 레진
                  요청       클라이언트가 보내는 데이터
                  응답       서버에서 클라이언트로 결과물
                  http   클라이언트 서버가 통신하는 규칙
         2) 동작 과정
                  1. 클라이언트
                        사용자가 ndex.jpg 요청 ->주소창
                  2. 웹 서버 (톰캣) 50명 정도 수용할 수 ㅣㅅ는 웹 서버를 가지고 잇다
                     -> 스프링 부트에서는 내장 톰캣을 사요여한다
                  3. index.jsp 찾는다
                     | java 파일로 변환
                     | index_jsp.java -> 컴파일 -> index_jsp.class
                     | 인터프리터 -> .class 한줄ㅋ식 읽어서 출력
                     | 메모라에 out.write 출력 -> html
                  4. 저장된 메모리의 html을 읽어ㅓ서 브라우저에 출력
                요청 : http xxxxxx.jsp
                
               *** 브라우저는 jsp 코드를 직접 실행 할 수 없다
                             ------ 컴파일 
                             
      19page
      3) 정적페이지 / 동적페이지
         
         정적페이지
           미릴 작성된 html 파일을 그래도 클라이언트에 전달
           특징) 
             html 파일을 그대로 출력
             사용자에 따라 내용이 자동으로 변경되지 ㅏㅇㄶ는ㄴ다
             서버 실행이 없어도 실행한다
             html / css
             
          동적페이지
            사용자의 요청에 따라 데이터를 변경해서 실행이 가능
            트깅) 
               사용자에 따라 결과값이 다란진다 : 검색
               데이터베이스 ㅕㄴ동이 가능
               java 프로그램을 싱핼할 수 있다
               jsp servlet javascript
          4) jsp란 무엇인가
             1. 개념
                jsp 
                 = java 기반으로 서버에서 동적 페이지를 생서앟느 기술
                 = html 안에서 java 코드 작성해서 사용자에게 보여줄 웹 페이즈를 만드는 기술
              
             2. jsp 시작
              page : 지시자 -> 파일에 대한 정보
              charset=UTF-8 한그 ㄹ깨짐 방지
              
              <%@ %>  지시자 -> jsp 페이지 설정
                       page 파일정보
                       include 특정 영역에 다른 jsp를 처뭅
                       taglib 자바 문법 -> 태그로 설정
                      
              <% %>
              
          
 -->
 <%-- --%>

<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head> 
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
 <h1>jsp 시작</h1>
 <%
 /// 변수 메소드 -> 무조건 자바 문법
 String msg="Hello JSP";
 %>
 <p>
 <%= msg %>
</body>
</html>