<%--
     1. JSP의 동작 과정 
        a.jsp 
          |----------------------
        a_jsp.java 
          |
        a_jsp.class
          |
        Servlet 실행 
          |
        브라우저로 응답 ------------- 톰캣 담당 
     2. JSP 생명주기 : 생성 - 소멸 
        a.jsp => a_jsp.class
                 |
                 _jspInit() : 초기화 (환경 설정 초기화) 
                    => web.xml / server.xml 
                 _jspService() : 요청이 들어올때마다 호출 
                    => 내용을 채워주는 파일 : JSP
                 _jspDestory() : 메모리 해제 
                    => 화면 변경 / 새로고침  
     
 --%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%!
     public void jspInit(){
	     System.out.println("JSP 초기화"); // init()
     }
     public void jspDestroy(){
    	 System.out.println("JSP 종료"); // destroy()
     }
%>
<%
     // service()
     System.out.println("JSP 서비스 실행");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
  <h1>JSP 생명주기 확인</h1>
</body>
</html>