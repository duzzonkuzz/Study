<%--
      JSP 
       |-- a.jsp => a_jsp.java => a_jsp.class => 실행 => HTML 메모리 저장
                                                           |
                                                       브라우저에 읽어 출력
           실행 내부 
             | = _jspInit() : web.xml , server.xml 등록된 내용 읽기
                 ---------- 한번만 호출 
               = _jspService() : 요청 처리 => 요청시마다 호출 
               = _jspDestroy() : 메모리 해제 => 새로고침 , 다른 페이지 이동 
       JSP 페이지 만들기 
           지시자 : 정보 => <%@ ~ %>
                  page / taglib / include 
           page : JSP 페이지의 기본 설정을 지정 
           include : JSP의 특정위치에 다른 JSP를 포함 
           taglib : 제어문 , 메소드를 태그형으로 제작 => EL / JSTL
                    => 자바코딩이 없어진다 => MVC 구조에서 주로 사용 
           -------------------------------------------------
           page 속성 
             contentType : 브라우저에 전송할 데이터형식
                                        --------- XML/HTML/JSON
                           html : text/html
                           xml : text/xml
                           json : text/plain
             pageEncoding : JSP파일의 문자 인코딩 => UTF-8
             import : 사용할 클래스를 불러온다 => 유일하게 여러번 사용이 가능 
             buffer : JSP 실행시에 HTML을 메모리에 저장 
                                       ----------- 메모리 크기
                                        8kb가 default => 크기를 재설정
                                        => 출력버퍼 
             errorPage : 오류 발생시에 이동할 JSP 페이지 
             isErrorPage : 현재 페이지가 오류 처리 페이지인지 설정 
             isELIgnored : EL표현식 사용 여부 설정 => ${} <%=%>
          
          내장 객체 => 9개  => 미리 객체를 생성해서 사용할 수 있게 만든 것
          ***HttpServletRequest request : 
                     클라이언트가 서버로 보내는 요청 정보
          ***HttpServletResponse response : 서버가 클라이언트로 응답하는 정보 
                                         => HTML / Cookie 
                                         화면 이동 정보
          ***PageContext pageContext : 웹 흐름 정보 
                                    => include / forward
                                    => 다른 JSP를 포함 / 화면 이동 
                                                      => URL 변경없이
                           액션 태그 : <jsp:include>
                                     <jsp:forward>
                           => request의 정보 
          ***HttpSession session : 서버에 필요한 정보를 저장 
                                => 프로그램 종료시까지 유지 
                                클라이언트에 필요한 정보 저장 : cookie 
          ***ServletContext application : 서버 정보를 관리 
          ServletConfig config : 환경 설정 관리 => web.xml
          ***JspWriter out : 출력 버퍼 관리 => 화면 출력 <%= %>
          Object page = this => 자신의 객체 사용 
          Exception exception : 예외처리 
          
       request / response 
        요청        응답 
         |          |
       브라우저      서버 
       
       request : HttpServletRequest 
       주요 메소드 
        ***1. getParameter() : 입력값 1개 가지고 오기 
        2. getParameterValues() : 압력값 여러개 
        3. getParameterNames() : 전달된 매개변수 ?no=1&id=admin&pwd=1234
        4. getMethod() : 요청 방식 확인 => GET / POST
        5. getRequestURI() : /JSPBasicProject_4/board/list.jsp
        6. getContextPath() : /JSPBasicProject_4
        7. getRequestURL()
        8. getRemoteAddr() : 요청한 클라이언트의 IP 
        
        http://localhost/JSPBasicProject_4/board/list.jsp 
        --------------------------------------------------getRequestURL()
                        ----------------------------------getRequestURI()
                        ------------------getContextPath() 
        => URL / URI => ?... : 포함이 안된다 
                        | 톰캣에 의해 request에 포함 
        getParameterNames() => Spring에서 주로 사용 
        ?no=1&id=admin&pwd=1234
        public String aaa(int no,String id,String pwd)
        
        response : 서버 => 클라이언트로 결과값 응답 
        주요 메소드 
          1. sendRedirect() : GET방식 => 화면 이동 
          2. setContentType() : 응답 형식 (html,xml,json) 
          3. setHeader() : 다운로드 / 업로드 
                           파일명 / 파일크기 => 먼저 보내준다 
          4. addCookie() : Cookie전송 (서버에서 생성 => 클라이언트 브라우저로 전송)
         
 --%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

</body>
</html>