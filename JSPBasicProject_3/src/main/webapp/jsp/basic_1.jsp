<%--
	1. 지시자
		jsp의 기본 정보를 저장하고 있다
		지시자 : <%@ 지시자명 속성=값 ... %>
		<%@ page %>
		    info
		    language
		    **contetnType 브라우저에 보내는 문서 형식과 인코딩
		    extends
		    import
		    session
		    *** bugffer 메모리에 html 저장하는 공간
		         기본 : 8kb 화면이 전체 줄력을 못하는 경우
		                16kb
		    autoFlush buffer에 저장된 html을 화면에 출력하면 자동으로
		              이전의 html을 지운다 : true
		              ** 접속자마다 buffer가 한개만 생ㄱ니다
		    isThreeadSafe : 쓰레드 사용 여부 확인 : default : true
		    ***isErrorPage 에러페이지 여부 확인 : fasle  
		                      => 어떤 에러가 발생했는지 확인이 가능
		    ***pageEncoding
		    *** import외는 반드시 한번만 사용이 가능
		<%@  %>
		<%@  %>

 --%>


<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" info="jsp 기본문법 홍길동 26/12/29"
    import="java.util.*,java.text.*"
    buffer="16kb" errorPage="error.jsp"
    
    %>
    <%
    	Date date=new Date();
    	SimpleDateFormat sdf=new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
    	String today=sdf.format(date);
    %>
    
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	오늘은 <%=today %> 입니다<br>
	현재 버퍼의 크기 <%= out.getBufferSize()-out.getRemaining() %><br>
	<%
		int a=10/0;
	%>
</body>
</html>