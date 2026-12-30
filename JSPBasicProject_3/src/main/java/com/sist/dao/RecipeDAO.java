package com.sist.dao;
import java.util.*;
import java.sql.*;
public class RecipeDAO {
private Connection conn;
private PreparedStatement ps;
private final String URL= "jdbc:oracle:thin:@localhost:1521:xe";
private static RecipeDAO dao;

// 드라이버 등록
private RecipeDAO()
{
	try
	{
		Class.forName("oracle.jdbc.driver.OracleDriver");
	}catch(Exception ex)
	{
		ex.printStackTrace();
	}
}
// 2. 연결
public void getConnection() {
    try {
        conn = DriverManager.getConnection(URL, "hr", "happy");
    } catch (Exception ex) {
        ex.printStackTrace();
    }
}

// 3. 해제
public void disConnection() {
    try {
        if (ps != null) ps.close();
        if (conn != null) conn.close();
    } catch (Exception ex) {}
}

// 4. 싱글턴
public static RecipeDAO getInstance() {
    if (dao == null)
        dao = new RecipeDAO();
    return dao;
}

public List<RecipeBean> recipeDataList(int page)
{
	List<RecipeBean> list= new ArrayList<RecipeBean>();
	
	try
	{
		getConnection();
		String sql="SELECT no,poster,title,chef,hit "
				+"FROM recipe "
				+"ORDER BY no ASC "
				+"OFFSET ? ROWS FETCH NEXT 12 ROWS ONLY";
		ps=conn.prepareStatement(sql);
		ps.setInt(1, (page-1)*12);
		ResultSet rs=ps.executeQuery();
		
		 while (rs.next())
	        {
	            RecipeBean vo = new RecipeBean();
	            vo.setNo(rs.getInt(1));
	            vo.setPoster(rs.getString(2));
	            vo.setTitle(rs.getString(3));
	            vo.setChef(rs.getString(4));
	            vo.setHit(rs.getInt(5));
	            list.add(vo);
	        }
	        rs.close();
	}catch(Exception ex)
	{
		ex.printStackTrace();
	}
	finally
	{
		disConnection();
	}
	return list;
	
}

public int recipeTotalPage()
{
	int total=0;
	try
	{
		getConnection();
		String sql="SELECT CEIL(COUNT(*)/12) "
				+"FROM recipe";
		ps=conn.prepareStatement(sql);
		 ResultSet rs=ps.executeQuery();
		 rs.next();
		 total=rs.getInt(1);
		 rs.close();
		
	}catch (Exception e) {
		// TODO: handle exception
		e.printStackTrace();
	}
	finally
	{
		disConnection();
	}
	return total;
}





}

