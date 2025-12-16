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
String firstName=request.getParameter("firstName");
String lastName=request.getParameter("lastName");
String email=request.getParameter("email");
String message=request.getParameter("message");
%>
<%
try{
Connection con=ConnectionPrivider.getConnection();
PreparedStatement stmt=con.prepareStatement("insert into message(firstName,lastName,email,message)values(?,?,?,?)");
 stmt.setString(1, firstName);
 stmt.setString(2, lastName);
 stmt.setString(3, email);
 stmt.setString(4, message);
  stmt.executeUpdate();
  response.sendRedirect("messageUs.jsp?message=sucess");

}

catch(Exception e){
	e.printStackTrace();
	response.sendRedirect("messageUs.jsp?message=failed");
}
%>
</body>
</html>