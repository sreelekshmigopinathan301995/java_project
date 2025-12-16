<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
<link rel="stylesheet" type="text/css" href="Css/Login.css">
</head>
<body>
<div class="container">
<div class="main">
<form action="LoginAction.jsp" method="post">
Enter Email<input type="email" name="email" placeholder="enter your email"/><br/>
Enter password<input type="password" name="password" placeholder="enter your password"/><br/>
<input type="submit" value="submit"/>

</form>
<a href="signup.jsp">signup</a><br/>
<a href="forgot.jsp">Forgot Password?</a>
</div>
<div class="rightside">
<%String msg=request.getParameter("msg");%>
<%if("sucess".equals(msg)){ %>
	<h1>login sucessfull....</h1>
<%} %>
<%if("notexist".equals(msg)){%>
	<h1>login failed....</h1>
	
<% }%>


<h2>Online Shopping</h2>
<p><b>The online shopping sytem is the application that allows the users to shop online without going to the shops to buy them.</b></p>
</div>
</div>


</body>
</html>