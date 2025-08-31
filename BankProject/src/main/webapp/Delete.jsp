<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<%
   int a=Integer.parseInt(request.getParameter("x"));
   Class.forName("org.postgresql.Driver");
   Connection con=DriverManager.getConnection("jdbc:postgresql://localhost:5432/BankProject","postgres","Siddhi@2005");
   PreparedStatement ps=con.prepareStatement("Delete from users where uid='"+a+"'");
   ps.executeUpdate();
   out.println("<script>");
   out.println("alert('Information Deleted Successfully..')");
   out.println("window.location.href='dash.jsp'");
   out.println("</script>");
%>

</body>
</html>