package com.sist.dao;
import java.util.*;
import java.sql.*;
import javax.sql.*;
import javax.naming.*;
public class EmpDAO {
   private Connection conn;
   private PreparedStatement ps;
   private static EmpDAO dao;
   
   // POOL안에서 미리 연결된 Connection 객체를 빌려온다 
   public void getConnection()
   {
	   try
	   {
		   // POOL안에서 Connection 객체 가지고 오기 
		   Context init=new InitialContext();
		   // 탐색기 열기 
		   // JNDI => Java Naming Directory Interface 
		   // => java://comp/env => root 폴더 
		   Context c=(Context)init.lookup("java://comp/env");
		   // => jdbc/oracle => Connection 저장 
		   DataSource ds=(DataSource)c.lookup("jdbc/oracle");
		   
		   conn=ds.getConnection();
	   }catch(Exception ex)
	   {
		   ex.printStackTrace();
	   }
   }
   // 사용후에 Connection 객체를 POOL로 반환 
   public void disConnection()
   {
	   try
	   {
		   if(ps!=null) ps.close();
		   if(conn!=null) conn.close();
	   }catch(Exception ex) {}
   }
   
   public static EmpDAO getInstance()
   {
	   if(dao==null)
		   dao=new EmpDAO();
	   return dao;
   }
   
   public List<EmpVO> empListData()
   {
	   List<EmpVO> list=
			   new ArrayList<EmpVO>();
	   try
	   {
		   // 1. POOL 안에 Connection객체 주소값 빌려온다 
		   getConnection();
		   String sql="SELECT empno,ename,job,hiredate,sal "
				     +"FROM emp "
				     +"ORDER BY empno ASC";
		   ps=conn.prepareStatement(sql);
		   ResultSet rs=ps.executeQuery();
		   while(rs.next())
		   {
			   EmpVO vo=new EmpVO();
			   vo.setEmpno(rs.getInt(1));
			   vo.setEname(rs.getString(2));
			   vo.setJob(rs.getString(3));
			   vo.setHiredate(rs.getDate(4));
			   vo.setSal(rs.getInt(5));
			   list.add(vo);
		   }
		   rs.close();
	   }catch(Exception ex)
	   {
		    ex.printStackTrace();
	   }
	   finally
	   {
		   disConnection();// 사용후 POOL 반환
	   }
	   return list;
   }
}
