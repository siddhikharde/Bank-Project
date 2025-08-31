<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ page import="java.sql.*" %>
    <%@ include file="dash.jsp" %> 
<!DOCTYPE html>
<html>
<head>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.0.0/dist/css/bootstrap.min.css" integrity="sha384-Gn5384xqQ1aoWXA+058RXPxPg6fy4IWvTNh0E263XmFcJlSAwiGgFAW/dAiS6JXm" crossorigin="anonymous">
<script src="https://code.jquery.com/jquery-3.2.1.slim.min.js" integrity="sha384-KJ3o2DKtIkvYIK3UENzmM7KCkRr/rE9/Qpg6aAZGJwFDMVNA/GpGFF93hXpG5KkN" crossorigin="anonymous"></script>
<script src="https://cdn.jsdelivr.net/npm/popper.js@1.12.9/dist/umd/popper.min.js" integrity="sha384-ApNbgh9B+Y1QKtv3Rn7W3mgPxhU9K/ScQsAP7hUibX39j7fakFPskvXusvfa0b4Q" crossorigin="anonymous"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@4.0.0/dist/js/bootstrap.min.js" integrity="sha384-JZR6Spejh4U02d8jOt6vLEHfe/JQGiRRSQQxSfFWpi1MquVdAyjUar5+76PVCmYl" crossorigin="anonymous"></script>
<meta charset="UTF-8">
<title>Insert title here</title>
<style>
table{
margin-top:30px;
}
</style>
</head>
<body>

<table border="1" class="table">
	   <tr>
	   <th>uId</th>
	    <th>User Name</th>
	     <th>User Email</th>
	      <th>User password</th>
	       <th>Action</th>
	   </tr>
<%
   Class.forName("org.postgresql.Driver");
   Connection con=DriverManager.getConnection("jdbc:postgresql://localhost:5432/BankProject","postgres","Siddhi@2005");
   PreparedStatement ps=con.prepareStatement("select * from users");
   ResultSet rs=ps.executeQuery();
   
   while(rs.next()){
	   %>
	   
	   <tr>
	   <td><%=rs.getInt(1) %>  </td>
	   <td><%=rs.getString(5) %>  </td>
	   <td><%=rs.getString(2) %>  </td>
	   <td><%=rs.getString(3) %>  </td>
	   <td><a href="Delete.jsp?x=<%=rs.getInt(1) %>" class="btn btn-outline-danger">Delete</a> | <a href="editPage.jsp?x=<%=rs.getInt(1) %>" class="btn btn-outline-primary">Edit</a></td>
	   </tr>
	  
	   
	<%    
   }
%>
 </table>

</body>
</html>