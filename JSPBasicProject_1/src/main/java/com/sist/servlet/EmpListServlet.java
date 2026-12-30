package com.sist.servlet;

import jakarta.servlet.ServletConfig;
import java.util.*;
import com.sist.dao.*;
import com.sist.vo.*;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;

/*/
 * servlet
 * 1) init() 변수/ 환경설정
 * -------------------
 * method 방식
 *   - get select 요청 - 목록 상세보기
 *   - post insert 효청 - 회ㅐ원가입 글쓰기
 *   - put update
 *   -delete delete
 * 2) doGet()   실제 사용자 요청읇 ㅏㄷ아서 응답하는 역할 
 *    doPost()
 *    -------------restful
 * 3) destroy()  메모리 햐제
 * 
 * 
 */

@WebServlet("/EmpListServlet")
public class EmpListServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	
	public void init(ServletConfig config) throws ServletException {
		// TODO Auto-generated method stub
	}

	
	public void destroy() {
		// TODO Auto-generated method stub
	}
	// 사용자 요청 -> 요청 처리 -> 응답 (html,xml)

	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		response.setContentType("text/html;charset=UTF-8");
		// html : text/html,xml : text/xml, json : text/plain
		// 브라우저로 전송 => IO 
		PrintWriter out=response.getWriter(); // 브라우저 연결
	EmpDAO dao=EmpDAO.getInstance();
	List<EmpVO> list=dao.empListData();
	out.println("<html>");
	out.println("<head>");
	out.println("<link rel=stylesheet href=css/table.css>");
	out.println("<style>");
	
	out.println(".table {width:800px;margin:10px auto;}");
	out.println("</style>");
	out.println("</head>");
	out.println("<body>");
	out.println("<h1>사원목록</h1>");
	out.println("<table calss=table width=800>");
	out.println("<thead>");
	out.println("<tr>");
	out.println("<th>사번</th>");
	out.println("<th>이름</th>");
	out.println("<th>직위</th>");
	out.println("<th>입사일</th>");
	out.println("<th>급여</th>");
	
	out.println("</tr>");
	out.println("</thead>");
	out.println("<tbody>");
	for(EmpVO vo:list)
	{
		out.println("<tr>");
		out.println("<td>"+vo.getEmpno()+"</td>");
		out.println("<td>"+vo.getEname()+"</td>");
		out.println("<td>"+vo.getJob()+"</td>");
		out.println("<td>"+vo.getHiredate().toString()+"</td>");
		out.println("<td>"+vo.getSal()+"</td>");
		
		out.println("</tr>");
	}
	out.println("</tbody>");
	out.println("</table>");
	out.println("</body>");
	out.println("</html>");	
	
	}

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
