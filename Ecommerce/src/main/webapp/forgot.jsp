<%@page import="java.sql.Connection"%>
<%@page import="packag.ConnectionPrivider"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
<link rel="stylesheet" type="text/css" href="Css/forgot.css">
</head>
<body>
<div class="container">
    
    <!-- Left Section: Sign-Up Form -->
    <div class="left-section">
<form action="formAction.jsp" method="post">
Enter Name<input type="text" name="name" placeholder=" your Name" />
Enter Email<input type="email" name="email" id="email" placeholder=" your Email" />
Enter Mobile Number<input type="number" name="moblieNumber" placeholder="Your phonenumber "/>
<select name="securityQuestion">
<option value="What was your first car?">What was your first car?</option>
<option value="What is the name of your first pet?">What is the name of your first pet?</option>
<option value="What elementary school did you attend">What elementary school did you attend</option>
<option value="What is the name of the town you were born?">What is the name of the town you were born?</option>

</select>
answer<input type="text" name="answer" placeholder=" enter your answer" />
password(new)<input type="password" name="password" id="password" placeholder=" enter your password" />

<input type="submit" Value="reset">
<a href="login.jsp"><h3>Login</h3></a>
</form>
    </div>
    
    <!-- Right Section: Info -->
    <div class="right-section">

<h3>Online Shopping</h3>
<p>The online shopping sytem is the application that allows the users to shop online without going to the shops to buy them.</p>
</div>
</body>
</html>