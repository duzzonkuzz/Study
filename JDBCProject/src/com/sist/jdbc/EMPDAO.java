package com.sist.jdbc;
/*
 *   1. VO : 데이터베이스 테이블 매칭 => 데이터형
 *   2. DAO : 데이터 베이스 연결
 *   3. MANAGER : 외불 ㅏ이브러리 = Jsoup OPEN API
 *   4. Service 윈도우 / 브라우저로 전송
 */
import java.util.*;
import java.sql.*;
public class EMPDAO {
private Connection conn; // 오라클 연결 => Socket
private PreparedStatement ps; 
private final String URL="Jdbc:oracle:thin:@localhost:1521:XE";

// 1. 드라이버 설정 \
public EMPDAO()
{
	try
	{
		Class.forName("oracle.jdbc.driver.OracleDriver");
	}catch (Exception ex) {
		// TODO: handle exception
	}
}
// 2. 오라클 연결
public void getConnection()
{
	try
	{
		conn=DriverManager.getConnection(URL,"hr","happy");
		// 오라클 conn hr/happy
	}catch (Exception ex) {
		// TODO: handle exception
	}
}
// 3. 오라클 닫기
public void disConnection()
{
	try
	{
		if(ps!=null)
			ps.close();
		if(conn!=null)
			conn.close();
	}catch (Exception ex) {
		// TODO: handle exception
	}
}
// 4. SQL 전송 => 결과값 받기
public List<EmpVO> empListData()
{
	List<EmpVO> list=
			new ArrayList<EmpVO>();
	try
	{
		// 연결
		getConnection();
		//요청
		String sql="SELECT empno,ename,job,sal "
		+"FROM emp";
		ps=conn.prepareStatement(sql);
		// 값 저장
		ResultSet rs=ps.executeQuery(); // in.readLine()
		
		while(rs.next())
		{
			EmpVO vo=new EmpVO();
			vo.setEmpno(rs.getInt(1));
			vo.setEname(rs.getString(2));
			vo.setJob(rs.getString(3));
			vo.setSal(rs.getInt(4));
			list.add(vo);
		}
		rs.close();
	}catch (Exception ex) {
	
		ex.printStackTrace();
	}
	finally
	{
		disConnection();
	}
	return list;
	
}
}
