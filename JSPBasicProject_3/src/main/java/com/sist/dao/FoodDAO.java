package com.sist.dao;
import java.util.*;
import java.sql.*;
public class FoodDAO {
private Connection conn;
private PreparedStatement ps;
private final String URL="jdbc:oracle:thin:@localhost:1521:xe";
private static FoodDAO dao;

// 다라이버 등록
 public FoodDAO()
 {
	 try
	 {
		 Class.forName("oracle.jdbc.driver.OracleDriver");
	 }catch(Exception ex)
	 {
		 ex.printStackTrace();
	 }
 }
 
 //연결
 public void getConnection()
 {
	 try
	 {
		 conn=DriverManager.getConnection(URL,"hr","happy");
	 }catch(Exception ex)
	 {
		 ex.printStackTrace();
	 }
 }
 //해제
 public void disConnection()
 {
	 try
	 {
		 if(ps!=null) ps.close();
		 if(conn!=null) conn.close();
	 }catch(Exception ex) {}
 }
 //싱글턴
 public static FoodDAO getInstance()
 {
	 if(dao==null)
		 dao=new FoodDAO();
	 return dao;
 }
 //기능 목록 / 총페이지
 public List<FoodBean> foodListData(int page)
 {
	 List<FoodBean> list=new ArrayList<FoodBean>();
	 try
	 {
		 getConnection();
		 String sql="SELECT no,poster,name,time,type "
				 +"FROM food "
				 +"ORDER BY no ASC "
				 +"OFFSET ? ROWS FETCH NEXT 12 ROWS ONLY";
		 ps=conn.prepareStatement(sql);
		 ps.setInt(1, (page-1)*12);
		 ResultSet rs=ps.executeQuery();
		 while(rs.next())
		 {
			 FoodBean vo=new FoodBean();
			 vo.setNo(rs.getInt(1));
			 vo.setPoster("http://menupan.com"+rs.getString(2));
			 vo.setName(rs.getString(3));
			 vo.setTime(rs.getString(4));
			 vo.setType(rs.getString(5));
			 list.add(vo);
		 }
	 }catch(Exception ex)
	 {
		 ex.printStackTrace();
	 }
	 finally {
		 disConnection();
	}
	 return list;
 }
 public int foodTotalPage()
 {
	 int total=0;
	 try
	 {
		 getConnection();
		 String sql="SELECT CEIL(COUNT(*)/12) FROM food";
		 ps=conn.prepareStatement(sql);
		 ResultSet rs=ps.executeQuery();
		 rs.next();
		 total=rs.getInt(1);
		 rs.close();
	 }catch(Exception ex)
	 {
		 ex.printStackTrace();
	 }
	 finally
	 {
		 disConnection();
	 }
	 return total;
 }
}
