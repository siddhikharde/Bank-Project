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
  String a,b,c,d;
  a=request.getParameter("uname");
  b=request.getParameter("uemail");
  c=request.getParameter("upass");
  d=request.getParameter("ucpass");
  Class.forName("org.postgresql.Driver");
  Connection con=DriverManager.getConnection("jdbc:postgresql://localhost:5432/BankProject","postgres","Siddhi@2005");
  PreparedStatement ps =con.prepareStatement("INSERT INTO users (uname, uemail, upass, ucpass) values ('"+a+"','"+b+"','"+c+"','"+d+"')");
 if(c.equals(d)){
	 ps.executeUpdate();
	 out.println("<script>");
	 out.println("alert('Registration Successfull')");
	 out.println("window.location.href='index.html'");
	 out.println("</script>");
 }
 else{
	 out.println("<script>");
	 out.println("alert('Password not matched')");
	 out.println("window.location.href='userRegister.jsp'");
	 out.println("</script>");
 }
	 
%>

</body>
</html>