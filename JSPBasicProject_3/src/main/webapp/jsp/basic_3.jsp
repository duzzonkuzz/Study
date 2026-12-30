

<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	<%
		// 1~100 사이의 짝수합 홀수합 총합
		// 선언되는 변수 -> 지역변수
		int sum=0,odd=0,even=0;
		for(int i=1;i<=100;i++)
		{
			sum+=i;
			if(i%2==0)
				even+=i;
			else
				odd+=i;
			
		}
	%>
	<%= "1~100까지 사이의 총합:"+sum %><br>
	<%= "1~100까지 사이의 짝수:"+even %><br>
	<%= "1~100까지 사이의 홀수:"+odd %><br>
</body>
</html>