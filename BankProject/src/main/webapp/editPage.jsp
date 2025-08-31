<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ page import="java.sql.*" %>
   
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.0.0/dist/css/bootstrap.min.css" integrity="sha384-Gn5384xqQ1aoWXA+058RXPxPg6fy4IWvTNh0E263XmFcJlSAwiGgFAW/dAiS6JXm" crossorigin="anonymous">
<script src="https://code.jquery.com/jquery-3.2.1.slim.min.js" integrity="sha384-KJ3o2DKtIkvYIK3UENzmM7KCkRr/rE9/Qpg6aAZGJwFDMVNA/GpGFF93hXpG5KkN" crossorigin="anonymous"></script>
<script src="https://cdn.jsdelivr.net/npm/popper.js@1.12.9/dist/umd/popper.min.js" integrity="sha384-ApNbgh9B+Y1QKtv3Rn7W3mgPxhU9K/ScQsAP7hUibX39j7fakFPskvXusvfa0b4Q" crossorigin="anonymous"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@4.0.0/dist/js/bootstrap.min.js" integrity="sha384-JZR6Spejh4U02d8jOt6vLEHfe/JQGiRRSQQxSfFWpi1MquVdAyjUar5+76PVCmYl" crossorigin="anonymous"></script>
<title></title>
<style>
.container{
 display:flex;
 flex-direction:column;
 align-items:center;
 justify-content:start;
 background-color:white;
 border-radius:8px;
 width:300px;
 padding:30px 25px;
 margin-top:30px;
 border:2px solid #052c65;
}
.form{
 display:flex;
 flex-direction:column;
 align-items:center;
 justify-content:center;
 gap:20px;
}
input{
margin-bottom:20px;
border-radius:5px;
width:100%;
padding:5px;
border:1px solid #052c65;
}
p{
width:100%;
padding:10px;
text-align:start;
font-sixe:32px;
color:#052c65;
font-weight:700;
}
.btn-costom{
background-color:#052c65;
color:white;

}
.btn-container{
 display:flex;
 align-items:center;
 justify-content:space-between;
}
a{
 text-decoration:none;
 color:#052c65;
 font-weight:500;
}
</style>
</head>
<body>
<%
  int a;

 a=Integer.parseInt(request.getParameter("x"));
 Class.forName("org.postgresql.Driver");
 Connection con=DriverManager.getConnection("jdbc:postgresql://localhost:5432/BankProject","postgres","Siddhi@2005");
 PreparedStatement ps=con.prepareStatement("Select * from users where uid='"+a+"'");
 ResultSet rs=ps.executeQuery();
 while(rs.next()){
	 %>
	 
	  <div class="container">
   <p>Edit Form</p>
   <form action="UpdateData.jsp" method="post">
    <input type="hidden" name="uid" value="<%=rs.getString(1)%>" placeholder="Name">
   <input type="text" name="uname" value="<%=rs.getString(5)%>" placeholder="Name">
   <input type="text" name="uemail" value="<%=rs.getString(2)%>" placeholder="Email">
   <input type="text" name="upass" value="<%=rs.getString(3)%>" placeholder="Password">
   <input type="text" name="ucpass" value="<%=rs.getString(4)%>" placeholder="Confirm Password">
   <div class="btn-container">
     <button type="submit"class="btn btn-costom " >Update</button>
    
   </div>
    
  </form>
 </div>
	 
	 
	<% 
 }

%>

</body>
</html>