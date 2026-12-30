<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.*,com.sist.dao.*"%>
<%
	String strPage=request.getParameter("page");
if(strPage==null)
	strPage="1";
	int curpage=Integer.parseInt(strPage);
	FoodDAO dao=FoodDAO.getInstance();
	List<FoodBean> list=dao.foodListData(curpage);
	int totalpage=dao.foodTotalPage();
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" href="../css/card.css">
</head>
<body>
<div class="container">
	<%
		for(FoodBean vo:list)
		{
	%>
		<div class="card">
			<img src="<%=vo.getPoster()%>">
			<div class="content">
				<h3><%=vo.getName()%></h3>
				<p><%=vo.getType()%></p>
				<a href="#" class="btn">상세보기</a>
			</div>
		</div>
		<%
			}
		%>
	</div>
	
		<div style="text-align: center;width: 100%;margin-top:30px">
			<a href="food_list.jsp?page=<%=curpage>1?curpage-1:curpage %>" class="btn">이전</a>
<%=curpage %> page / <%=totalpage %> pages
<a href="food_list.jsp?page=<%=curpage<totalpage?curpage+1:curpage %>" class="btn">다음</a>
	</div>
</body>
</html>