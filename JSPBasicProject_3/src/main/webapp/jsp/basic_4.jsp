<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
	String color="";
	// 값 받기
	String sel=request.getParameter("color");
	if(sel==null)
			sel="흰색";
	if(sel.equals("파란색"))
		color="blue";
	else if(sel.equals("빨강색"))
		color="red";
	else if(sel.equals("검정색"))
		color="black";
	else if(sel.equals("노랑색"))
		color="yellow";
	else if(sel.equals("녹색"))
		color="green";
	else
		color="white"; 
	
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	<form method="post" action="basic_4.jsp">
		<select name="color">
			<option>파란색</option>
			<option>빨강색</option>
			<option>노랑색</option>
			<option>녹색</option>
			<option>검정색</option>
		</select>
		<button>전송</button>
	</form>
</body>
</html>