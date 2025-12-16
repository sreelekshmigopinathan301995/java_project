<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
<link rel="stylesheet" type="text/css" href="Css/signUp.css">
</head>
<body>
<div class="container">
    
    <!-- Left Section: Sign-Up Form -->
    <div class="left-section">
<form action="signupAction.jsp" method="post"><br/>
Enter Name<input type="text" name="name" placeholder=" your Name" /><br/>
Enter Email<input type="email" name="email" id="email" placeholder=" your Email" /><br/>
Enter Mobile Number<input type="number" name="moblieNumber" placeholder="Your phonenumber "/><br/>
<select name="securityQuestion">
<option value="What was your first car?">What was your first car?</option>
<option value="What is the name of your first pet?">What is the name of your first pet?</option>
<option value="What elementary school did you attend">What elementary school did you attend</option>
<option value="What is the name of the town you were born?">What is the name of the town you were born?</option>

</select><br/>
answer<input type="text" name="answer" placeholder=" enter your answer" /><br/>
password<input type="password" name="password" id="password" placeholder=" enter your password" /><br/>

<input type="submit" Value="signup"><br/>
<a href="login.jsp">Login</a>
</form>
    </div>
    
    <!-- Right Section: Info -->
    <div class="right-section">
    <%
String msg=request.getParameter("msg");
if("valid".equals(msg))
	
{%>
<h1>Sucessfully Registered</h1>
<% }%>
<%
if("invalid".equals(msg))
{
	%>	
	<h1>Some thing went wrong!.</h1>
<% }%>
<h3>Online Shopping</h3>
<p>The online shopping sytem is the application that allows the users to shop online without going to the shops to buy them.</p>
</div>
</div>
</body>
</html>