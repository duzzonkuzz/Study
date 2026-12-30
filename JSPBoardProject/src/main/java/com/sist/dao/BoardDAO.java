package com.sist.dao;
import java.util.*;
import java.sql.*;
import javax.naming.*;
import javax.sql.*;
public class BoardDAO {
	private Connection conn;
	private PreparedStatement ps;
	private static BoardDAO dao;
	
	// POOL안에 Connection 객체 가지고 오기
	public void getConnection()
	{
		try
		{
			//jndi 탐색기화 동일하게 이름으로 제공
			Context init=new InitialContext();
			Context c=(Context)init.lookup("java://comp/env");
			DataSource ds=(DataSource)c.lookup("jdbc/oracle");
			//저장
			conn=ds.getConnection();
		}catch (Exception e) {
			// TODO: handle exception
			e.printStackTrace();
		}
	}
	
	public void disConnection()
	{
		
		try
		{
			if(ps!=null) ps.close();
			if(conn!=null) conn.close();
		}catch (Exception e) {
			// TODO: handle exception
		}
	}
	//싱글터ㅗㄴ
	public static BoardDAO getInstance()
	{
		if(dao==null)
			dao=new BoardDAO();
		return dao;
	}
	
	// 기능
	// 1. 목록
	public List<BoardVO> boardListData(int page)
	{
		List<BoardVO> list=
				new ArrayList<BoardVO>();
		try
		{
			// connection 빌리기
			getConnection();
			// sql 제작
			String sql="SELECT /*+ INDEX_DESC(jspBoard jb_no_pk)*/no,subject,name,regdate,hit "
					+"FROM jspBoard "
					+"OFFSET ? ROWS FETCH NEXT 10 ROWS ONLY";
			
			// 오라클 전송
			ps=conn.prepareStatement(sql);
			// 3-1 ? 값 채우기
			ps.setInt(1, (page-1)*10);
			
			//실행 결과
			ResultSet rs=ps.executeQuery();
			// 리스트에 담기
			while(rs.next())
			{
				BoardVO vo=new BoardVO();
				vo.setNo(rs.getInt(1));
				vo.setSubject(rs.getString(2));
				vo.setName(rs.getString(3));
				vo.setRegdate(rs.getDate(4));
				vo.setHit(rs.getInt(5));
				
				list.add(vo);
			}
		}catch(Exception e)
		{
			e.printStackTrace();
		}
		finally
		{
			disConnection();
		}
		return list;
	}
	// 1-1 총페이지
	public int boardTotalPage()
	{
		int total=0;
		try
		{
			// connection 주소
			getConnection();
			//sql
			String sql="SELECT CEIL(COUNT(*)/10) FROM jspBoard";
			ps=conn.prepareStatement(sql);
			// 실행
			ResultSet rs=ps.executeQuery();
			// 첫번째 데이터 출력 위치에 커서 이동
			rs.next();
			total=rs.getInt(1);
			rs.close();
		}catch (Exception e) {
			// TODO: handle exception
		e.printStackTrace();
		}
		finally
		{
			// 반환 connection 재사용
			disConnection();
		}
		return total;
	}
	// 2 글ㅆ흐기
	public void boardInsert(BoardVO vo)
	{
		try
		{
			getConnection();
			String sql="INSERT INTO jsp(no,name,subject,content,pwd) "
					+"VALUES(jb_no_seq.nextval,?,?,?,?)";
			ps=conn.prepareStatement(sql);
			// ?에 값 채우기
			ps.setString(1, vo.getName());
			ps.setString(1, vo.getSubject());
			ps.setString(1, vo.getContend());
			ps.setString(1, vo.getPwd());
			
			// 실행요청
			ps.executeUpdate(); // commit 추가
			
		}catch (Exception e) {
			// TODO: handle exception
			e.printStackTrace();
		}
		finally {
			disConnection();
		}
	}
	// 상세보기
	public BoardVO boardDetailData(int no)
	{
		BoardVO vo=new BoardVO();
		try
		{
			getConnection();
			String sql="UPDATE jspBoard SET "
					+"hit=hit+1 "
					+"WHERE no=?";
			ps=conn.prepareStatement(sql);
			ps.setInt(1, no);
			ps.executeUpdate();
			
			sql="SELECT no,name,subject,content,regdate,hit "
					+"FROM jspBoard "
					+"WHERE no=?";
			
			ps=conn.prepareStatement(sql);
			ps.setInt(1, no);
			
			ResultSet rs=ps.executeQuery();
			rs.next();
			vo.setNo(rs.getInt(1));
			vo.setName(rs.getString(2));
			vo.setSubject(rs.getString(3));
			vo.setContend(rs.getString(4));
			vo.setRegdate(rs.getDate(5));
			vo.setHit(rs.getInt(6));
			rs.close();
		}catch (Exception e) {
			// TODO: handle exception
			e.printStackTrace();
		}
		finally {
			disConnection();
		}
		return vo;
	}
	// 수정
	//삭제





















}
