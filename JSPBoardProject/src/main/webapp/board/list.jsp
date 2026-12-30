<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%@ page import="com.sist.dao.*" %>
<%
   // 사용자로부터 페이지번호를 받는다 
   // list.jsp?page=2
   String strPage=request.getParameter("page");
   if(strPage==null)
	   strPage="1";
   int curpage=Integer.parseInt(strPage);
   // 데이터베이스에 있는 데이터를 DAO를 통해서 읽기 
   BoardDAO dao=BoardDAO.getInstance();
   List<BoardVO> list=dao.boardListData(curpage);
   int totalpage=dao.boardTotalPage();
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.1/css/bootstrap.min.css">
<style type="text/css">
.container {
  margin-top: 50px;
}
.row {
  width: 850px;
  margin: 0px auto;
}
h3 {
  text-align: center;
}
</style>
</head>
<body>
  <div class="container">
    <div class="row">
      <h3>자유게시판</h3>
      <table class="table">
        <tbody>
          <tr>
           <td>
            <a href="insert.jsp" class="btn btn-sm btn-primary">새글</a>
           </td>
          </tr>
        </tbody>
      </table>
      <table class="table table-hover">
       <thead>
        <tr class="danger">
          <th class="text-center" width=10%>번호</th>
          <th class="text-center" width=45%>제목</th>
          <th class="text-center" width=15%>이름</th>
          <th class="text-center" width=20%>작성일</th>
          <th class="text-center" width=10%>조회수</th>
        </tr>
        </thead>
        <tbody><%-- tbody tr:hover --%>
        <%
            for(BoardVO vo:list)
            {
        %>
                <tr>
                 <td class="text-center" width=10%><%= vo.getNo()%></td>
                 <td width=45%><%=vo.getSubject() %></td>
                 <td class="text-center" width=15%><%= vo.getName() %></td>
                 <td class="text-center" width=20%><%= vo.getRegdate().toString() %></td>
                 <td class="text-center" width=10%><%=vo.getHit() %></td>
                </tr>
        <%
            }
        %>
        </tbody>
      </table>
    </div>
    <div class="row text-center" style="margin-top: 10px">
       <a href="list.jsp?page=<%=curpage>1?curpage-1:curpage %>" class="btn btn-sm btn-warning">이전</a>
       <%= curpage %> page / <%=totalpage %> pages
       <a href="list.jsp?page=<%=curpage<totalpage?curpage+1:curpage %>" class="btn btn-sm btn-warning">다음</a>
    </div>
  </div>

</body>
</html>