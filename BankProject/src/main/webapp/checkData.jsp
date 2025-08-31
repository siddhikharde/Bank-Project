<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<%
  String x,y;
   x=request.getParameter("uname");
   y=request.getParameter("psw");
   if(x.equals("Mayur")&& (y.equals("Mayur@123"))){
	   out.println("<script>");
	   out.println("alert('Login succesfull..')");
	   out.println("window.location.href='dash.jsp'");
	   out.println("</script>");
   }
   else{
	   out.println("<script>");
	   out.println("alert('Login Faild try again..')");
	   out.println("window.location.href='login.jsp'");
	   out.println("</script>");
   }
%>

</body>
</html>