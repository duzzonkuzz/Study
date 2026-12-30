<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.*,com.sist.dao.*"%>
<%
    String strPage = request.getParameter("page");
    if (strPage == null)
        strPage = "1";
    int curpage = Integer.parseInt(strPage);

    RecipeDAO dao = RecipeDAO.getInstance();
    List<RecipeBean> list = dao.recipeDataList(curpage);
    int totalpage = dao.recipeTotalPage();
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>만개의 레시피</title>
<link rel="stylesheet" href="../css/card.css">
</head>
<body>
<div class="container">
    <%
        for (RecipeBean vo : list)
        {
    %>
        <div class="card">
            <img src="<%= vo.getPoster() %>">
            <div class="content">
                <h3><%= vo.getTitle() %></h3>
                <p><%= vo.getChef() %></p>
                <p>조회수 <%= vo.getHit() %></p>
                <a href="#" class="btn">상세보기</a>
            </div>
        </div>
    <%
        }
    %>
</div>

<div style="text-align: center; width: 100%; margin-top: 30px">
    <a href="recipe_list.jsp?page=<%= curpage>1 ? curpage-1 : curpage %>" class="btn">이전</a>
    <%= curpage %> page / <%= totalpage %> pages
    <a href="recipe_list.jsp?page=<%= curpage<totalpage ? curpage+1 : curpage %>" class="btn">다음</a>
</div>
</body>
</html>