<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.Connection"%>
<%@page import="packag.ConnectionPrivider"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<%
String name=request.getParameter("name");
String email=request.getParameter("email");
String moblieNumber = request.getParameter("moblieNumber");
String security=request.getParameter("security");
String securityQuestion=request.getParameter("securityQuestion");
String answer=request.getParameter("answer");
String password=request.getParameter("password");
String address="";
String city="";
String state="";
String country="";;

try{
	Connection con=ConnectionPrivider.getConnection();
	PreparedStatement stmt=con.prepareStatement("insert into users(name,email,moblieNumber,securityQuestion,answer,password,address,city,state,country)values(?,?,?,?,?,?,?,?,?,?)");
	stmt.setString(1, name);
	stmt.setString(2, email);
	stmt.setString(3, moblieNumber);
	stmt.setString(4, securityQuestion);
	stmt.setString(5, answer);
	stmt.setString(6, password);
	stmt.setString(7,address);
	stmt.setString(8, city);
	stmt.setString(9, state);
	stmt.setString(10, country);
	stmt.executeUpdate();
	response.sendRedirect("signup.jsp?msg=valid");
	
	
}
catch(Exception e){
	e.printStackTrace();
	response.sendRedirect("signup.jsp?msg=invalid");
}

%>

</body>
</html>