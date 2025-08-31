<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<%
 int a;
String b,c,d,e;
a=Integer.parseInt(request.getParameter("uid"));
b=request.getParameter("uname");
c=request.getParameter("uemail");
d=request.getParameter("upass");
e=request.getParameter("ucpass");
Class.forName("org.postgresql.Driver");
Connection con=DriverManager.getConnection("jdbc:postgresql://localhost:5432/BankProject","postgres","Siddhi@2005");
PreparedStatement ps =con.prepareStatement("update users set uname='"+b+"', uemail='"+c+"',upass='"+d+"',ucpass='"+e+"' Where uid='"+a+"'");
ps.executeUpdate();
out.println("<script>");
out.println("alert('Information updated Successfully..')");
out.println("window.location.href='dash.jsp'");
out.println("</script>");
%>

</body>
</html>