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
String idstr=request.getParameter("id");
int id=0;
try{
	id=Integer.parseInt(idstr);
	out.print(id);
}
catch(NumberFormatException e){
	e.printStackTrace();
}
Connection con=ConnectionPrivider.getConnection();

PreparedStatement stmt=con.prepareStatement("delete from cart where id=?");
stmt.setInt(1, id);
int rows = stmt.executeUpdate();

if (rows > 0) {
    out.println("Item deleted successfully.");
} else {
    out.println("No item found with id: " + id);
}

response.sendRedirect("AddtoCart.jsp");

%>
</body>
</html>