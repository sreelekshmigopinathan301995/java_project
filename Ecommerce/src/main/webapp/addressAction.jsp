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
  String email = (String) session.getAttribute("email");

String address=request.getParameter("address");
String city=request.getParameter("city");
String state=request.getParameter("state");
String country=request.getParameter("country");

 try{
	 Connection con=ConnectionPrivider.getConnection();
	 PreparedStatement stmt=con.prepareStatement("update users set address=?,city=?,state=?,country=? where email=?");
	
	 stmt.setString(1, address);
	 stmt.setString(2, city);
	 stmt.setString(3, state);
	 stmt.setString(4, country);
	 stmt.setString(5, email);
	 int updated= stmt.executeUpdate();  
 
	 if (updated > 0) {
	        response.sendRedirect("paymentMethod.jsp"); 
	    } else {
	        out.println("<p style='color:red;'>Failed to update address. Try again.</p>");
	    }
 
 }
 catch(Exception e){
	 e.printStackTrace();
 }

%>
</body>
</html>