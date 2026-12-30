<%--
      DBCP = DataBase Connection Pool
                                 | 미리 만들어 놓은 저장 장소 (Connection 객체)
                      | 데이터베이스 연결 
      데이터베이스 연결 객체(Connection)를 미리 여러개 만들어 놓고 
      필요시마다 주소값을 얻어서 사용하는 기술 
      
      1. DBCP를 사용하는 이유 
         = DBCP를 사용하지 않는 경우 
           사용자가 요청할때마다 DB연결을 새롭게 생성 
           Connection conn=DriverManager.getConnection(url,user,pwd)
           사용이 종료되면 연결 종료 : conn.close()
           1) 사용자마다 DB연결을 새로 만든다 
              ------------------------- Connection 객체가 메모리 해제 => 바로 해제가 안됨
                                        Connection객체가 유지 => DDOS 공격
                                        Connection객체를 관리가 어렵다 
           2) 연결을 만들고 종료하는 작업을 반복된다 
           3) 사용자가 많아지면 DB에 부담이 커진다 
           4) 데이터베이스 연결시에 가장 시간이 많이 걸리는 부분이 연결시점 
                        --------------
         = DBCP를 사용하는 경우 (Mybatis . JPA => DBCP가 사용이 가능)
           maxIdle => POOL안에 저장 => 10개 
           미리 Connection객체를 만들어 놓고 => 사용하는 방법 
                              --------- POOL
           사용이 종료되면 반환을 한다 
           1) DB연결을 미리 설정한다 
           2) 필요시마다 Connection객체를 빌려온다 
           3) 사용이 종료시 반환 => 재사용
           4) Connection 객체를 10개 유지 
           5) 연결하는 시간을 소모하지 않는다 => 속도가 빠르다 
           6) Connection객체를 관리한다 
           7) 웹개발시 데이터베이스의 기본이다 
           8) DBCP를 만들수도 있다 / Apache제품을 많이 사용 
           
       DBCP동작 과정 
           ----------------------
                사용자 요청 
           ---------------------- 
                   |
           ----------------------
                  DBCP
                  -----
                  POOL
                -------------
                 Connection1  ==> 오라클  => false
                 Connection2  ==> 오라클  => false
                 Connection3  ==> 오라클  => false 
                 ..
                 ..
                ------------- 
                    |
                  데이터베이스 연동 (SQL) => PreparedStatement 
                    |
                  사용후에 Connection반환
           ----------------------
           
           Connection Pool : Connection 객체 저장 
           ------------------------------------ 관리는 tomcat
           
       <Resource 
           name="jdbc/oracle"
           auth="Container"
           type="javax.sql.DataSource"
           driverClassName="oracle.jdbc.driver.OracleDriver"
           url="jdbc:oracle:thin:@localhost:1521:xe"
           username="hr"
           password="happy"
           maxActive="10"
           maxIdle="10"
           maxWait="-1"
        />
        
             name="jdbc/oracle" = 주소값 (Connection 주소) => 별칭
             auth="Container" = 관리자 (Connection) = 톰캣
             type="javax.sql.DataSource" = Connection 정보 얻기
             
             driverClassName="oracle.jdbc.driver.OracleDriver"
             url="jdbc:oracle:thin:@localhost:1521:xe"
             username="hr"
             password="happy"
             
             maxActive="10" : 최대 접속자 
             maxIdle="10" : 실제 접속자을 받는 POOL안에 있는 Connection
             maxWait="-1" : 대기시간 무한.
 --%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.*,com.sist.dao.*"%>
<%
    EmpDAO dao=EmpDAO.getInstance();
    List<EmpVO> list=dao.empListData();
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" href="../css/table.css">
<style type="text/css">
.table {
   width: 800px;
   margin: 0px auto;
}
</style>
</head>
<body>
   <h1>사원 목록</h1>
   <table class="table">
     <thead>
       <tr>
         <th>사번</th>
         <th>이름</th>
         <th>직위</th>
         <th>입사일</th>
         <th>급여</th>
       </tr>
     </thead>
     <tbody>
       <%
          for(EmpVO vo:list)
          {
       %>
             <tr>
               <td><%=vo.getEmpno() %></td>
               <td><%=vo.getEname() %></td>
               <td><%=vo.getJob() %></td>
               <td><%=vo.getHiredate().toString() %></td>
               <td><%=vo.getSal() %></td>
             </tr>
       <%
          }
       %>
     </tbody>
   </table>
</body>
</html>