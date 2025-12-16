<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
<link rel="stylesheet" type="text/css" href="Css/userHeader.css">
<link rel="stylesheet" type="text/css" href="Css/UserFooter.css">
<link rel="stylesheet" type="text/css" href="Css/messageUs.css">
</head>
<body style=" padding-bottom: 60px;">
<%@include file="UserHeader.jsp" %>
<div class="main">
<h1>Contact Us<img alt="no image found" src="images/message.png" style="height:20px;width:20px;vertical-align:middle;"> </h1>
</div>
<%String message=request.getParameter("message");
if("sucess".equals(message)){%>
	<script>alert("message send sucessfully.")</script>
<% }if("failed".equals(message)){%>
	<script>alert("message sending failed.")</script>
<% }
%>

<div class="sub">
<form action="messageUsAction.jsp.jsp" method="post">
<input type="text" name="firstName" placeholder="first name">
<input type="text" name="lastName" placeholder="last name">
<input type="email" name="email" placeholder="email">
<input type="text" name="message" placeholder="message">
<input type="submit" value="send a message">
</form>
</div>
<%@include file="UserFooter.jsp" %>
</body>
</html>