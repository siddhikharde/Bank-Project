<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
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
body{
  margin:0;
  padding:0;
  box-sizing:border-box;
}
*{
 box-sizing:border-box;
}
.header{
  width:100%;
  display:flex;
  align-items:center;
  justify-content:space-between;
  padding:0px 40px;
}

.links{
  display:flex;
  align-items:center;
  justify-content:space-around;
  background-color:#052c65;
  padding:10px;
}
</style>
</head>
<body>
<div class="header">
    <img src="sbi-logo2.png" height=80px>
    <img  src="sbi-logo.png" height=80px>
  </div>
  <div class="links">
  <a href="display.jsp" class="btn btn-outline-light">View Users</a>
   <a href="" class="btn btn-outline-light">Home</a>
   <a href="" class="btn btn-outline-light">About Us</a>
   <a href="" class="btn btn-outline-light">Contact Us</a>
   <a href="userRegister.jsp"class="btn btn-outline-light">User Register</a>
   <a href="login.jsp"class="btn btn-outline-light">User Login</a>
  </div>

</body>
</html>