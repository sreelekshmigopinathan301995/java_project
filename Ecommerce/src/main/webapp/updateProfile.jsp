<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="packag.ConnectionPrivider"%>
<%@page import="java.sql.Connection"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
<link rel="stylesheet" type="text/css" href="Css/userHeader.css">
<link rel="stylesheet" type="text/css" href="Css/UserFooter.css">
<link rel="stylesheet" type="text/css" href="Css/updateUserprofile.css">

</head>


<body style=" padding-bottom: 60px;">
<%@include file="UserHeader.jsp" %>

<%

String name="";
long moblieNumber=0;
String email=(String)session.getAttribute("email");
Connection con=ConnectionPrivider.getConnection();
PreparedStatement stmt=con.prepareStatement("select * from  users where email=?");
stmt.setString(1, email);
ResultSet rs=stmt.executeQuery();
while(rs.next()){
	
	name=rs.getString("name");
	email=rs.getString("email");
	moblieNumber=rs.getLong("moblieNumber");
}
%>
<div class="update-profile-page">
<div class="container">
<div class="head">
  <h1>Edit Your Profile</h1>  
  </div>
    <!-- Left Section: Sign-Up Form -->
    <div class="left-section">
<form action="updateProfileAction.jsp" method="post"><br/>
Enter Name<input type="text" name="name" placeholder=" your Name" value="<%=name%>"><br/>

Enter Mobile Number<input type="number" name="moblieNumber" placeholder="Your phonenumber " value="<%=moblieNumber%>"/><br/>

<input type="submit" Value="Edit"><br/>


</form>
</div>
</div>
</div>
<%@include file="UserFooter.jsp" %>
</body>
</html>