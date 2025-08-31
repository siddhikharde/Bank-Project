<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ include file="index.html" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<style>
    * {
  box-sizing: border-box;
  border: none;
  text-decoration: none;
  padding: 0;
  accent-color: #1b51ff;
}

.container {
  margin-top:35px;
  background-color:white;
  padding: 25px;
  width: 275px;
  border:2px solid #052c65;
  display: flex;
  flex-direction: column;
  align-items: center;
  border-radius: 5px;
  box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
}
.header {
  text-align: center;
  margin-bottom: 20px;
}
.header h1 {
  font-size: 24px;
  font-weight: 700;
}
h1 > .l {
  font-size: 30px;
  color:#052c65;
}
label {
  font-weight: 500;
  font-size: 16px;
}
.inp {
  font-weight: 400;
  width: 100%;
  padding: 2.5px 3.75px;
  margin: 8px 0;
  display: inline-block;
  border: 2px solid #132;
  border-top: 0;
  border-left: 0;
  border-right: 0;
}
.inp,
.inp:focus {
  outline: none;
}
button {
  background-color: #052c65;
  color: white;
  padding: 12px 20px;
  margin: 8px 0;
  width: 100%;
  border: none;
  border-radius: 5px;
  cursor: pointer;
  opacity: 0.875;
}
button:hover {
  opacity: 1;
}
.signup {
  font-weight: 500;
  width: 250px;
  padding: 0 7.5px;
  text-align: center;
  margin-top: 20px;
  display: flex;
  justify-content: space-between;
}
.signup a {
  color: #052c65;
  text-decoration: none;
}
.signup a:hover {
  text-decoration: underline;
}
</style>
</head>
<body>
    <div class="bgc">
   <div class="container">
    <div class="header">
      <h1><span class="l">L</span>OGIN</h1>
    </div>
    <form action="checkData.jsp" method="post">
      <label for="uname">Username</label>
      <input type="text" class="inp" name="uname" required>
      <label for="pass">Password</label>
      <input type="text" class="inp" name="psw" required>
      <button type="submit">Enter</button>
    </form>
    <div class="signup">
      <b>Don't have account?</b>
      <a href="userRegister.jsp 
      ">Sign up</a>
    </div>
  </div>
</div>

</body>
</html>