<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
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
  width: 600px;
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
     <h3>글쓰기</h3>
     <form method="post" action="insert_ok.jsp">
     <table class="table">
       <tbody>
         <tr>
           <th class="text-center danger" width=15%>이름</th>
           <td width=85%>
            <input type=text name=name size=20 class="input-sm" required>
           </td>
         </tr>
         <tr>
           <th class="text-center danger" width=15%>제목</th>
           <td width=85%>
            <input type=text name=subject size=60 class="input-sm" required> 
           </td>
         </tr>
         <tr>
           <th class="text-center danger" width=15%>내용</th>
           <td width=85%>
             <textarea rows="10" cols="62" name=content required></textarea>
           </td>
         </tr>
         <tr>
           <th class="text-center danger" width=15%>비밀번호</th>
           <td width=85%>
             <input type="password" name=pwd width=10 class="input-sm" required>
           </td>
         </tr>
         <tr>
           <td class="text-center" colspan="2">
             <button type=submit class="btn-sm btn-info">전송</button>
             <button type=button class="btn-sm btn-success"
              onclick="javascript:history.back()"
             >취소</button>
           </td>
         </tr>
       </tbody>
     </table>
     </form>
    </div>
  </div>
</body>
</html>