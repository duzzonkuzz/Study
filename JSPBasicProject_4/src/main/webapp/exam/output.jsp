<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
    request.setCharacterEncoding("UTF-8");
    // 버전이 낮은 브라우저는 한글이 깨진다 
    String name=request.getParameter("name");
    String sex=request.getParameter("sex");
    String loc=request.getParameter("loc");
    String content=request.getParameter("content");
    String[] hobby=request.getParameterValues("hobby");
    // checkbox / select => getParameterValues()
    // select => <select> <select multiple>
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
  <h1>클라이언트에서 보낸 값</h1>
  이름: <%=name %><br>
  성별: <%=sex %><br>
  지역: <%=loc %><br>
  소개: <%=content %><br>
  취미:
  <ul>
    <%
       try
       {
    	   for(String h:hobby)
    	   {
    %>
              <li><%= h %>
    <%
    	   }
       }catch(Exception e)
       {
    %>
          <span style="color:red">취미가 없습니다</span>
    <%
       }
    %>  
  </ul>
  <h1>클라이언트 정보</h1>
  IP : ***<%= request.getRemoteAddr() %>: 조회수 한번<br>
  PORT : <%= request.getLocalPort() %><br>
  서버 : <%= request.getServerName() %><br>
  서버 PORT: <%=request.getServerPort() %><br>
  URL: ***<%=request.getRequestURL() %><br>
  URI: ***<%=request.getRequestURI() %>: MVC에서 구분자<br>
  ContextPath: ***<%=request.getContextPath() %><br>
  Method : <%= request.getMethod() %><br>
  Character: <%=request.getCharacterEncoding() %>: windows 10 자동화 처리
  
</body>
</html>


