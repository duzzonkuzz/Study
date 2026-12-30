<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
 <%@ taglib prefix="c" uri="jakarta.tags.core"%>
    
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" href="../css/table.css">
<style type="text/css">
.table {
width: 800px;
margin: 20px auto;
}
</style>
</head>
<body>
	<h1>구구단</h1>
	<table class="table">
		<thead>
			<tr>
			 <c:forEach var="i" begin="2" end="9" step="1">
			 	<th>${i}단</th>
			 
			 </c:forEach>
			</tr>
		</thead>
		<tbody>
			<%
			for(int i=1;i<=9;i++)
			{
				%>
				<tr>
				<% 
				for(int j=2;j<=9;j++)
				{
					%>
					<td><%= j+"*"+i+(j*i) %></td>
					<% 
				}
				%>
				</tr>
				<% 
			}
			%>
		</tbody>
		
		</table>
</body>
</html>