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
</head>
<body>
<%
String name = request.getParameter("name");
String mobileStr = request.getParameter("moblieNumber");
long moblieNumber = Long.parseLong(mobileStr);
String email=(String)session.getAttribute("email");
try{
Connection con=ConnectionPrivider.getConnection();
PreparedStatement stmt=con.prepareStatement("update users set name=?,moblieNumber=? where email=?");
stmt.setString(1, name);
stmt.setLong(2,moblieNumber );
stmt.setString(3, email);
stmt.executeUpdate();
response.sendRedirect("Home.jsp");

}
catch(Exception e){
	e.printStackTrace();
}
%>
</body>
</html>