<%@page import="com.sist.vo.BoardVO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="com.sist.dao.*"%>
<%
String name=request.getParameter("name");
String pwd=request.getParameter("pwd");
String subject=request.getParameter("subject");
String content=request.getParameter("content");

BoardVO vo=new BoardVO();
vo.setName(name);
vo.setSubject(subject);
vo.setPwd(pwd);
vo.setContent(content);

BoardDAO dao=new BoardDAO();
dao.boardInsert(vo);

response.sendRedirect("list.jsp");


%>
