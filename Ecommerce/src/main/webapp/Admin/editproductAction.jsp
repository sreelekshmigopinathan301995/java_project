<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.Statement"%>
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
String idStr=request.getParameter("id");
String name=request.getParameter("name");
String category=request.getParameter("category");
String priceStr=request.getParameter("price");
String active=request.getParameter("active");
int id=0;
double price=0.0;



try{
	
	id=Integer.parseInt(idStr);
	price=Double.parseDouble(priceStr);
	}
    catch(NumberFormatException e){
    	 out.println("Invalid price entered.");

}



%>

<%
Connection con=ConnectionPrivider.getConnection();
try{
 PreparedStatement stmt=con.prepareStatement("update products set name=?,category=?,price=?,active=? where id=?");
  stmt.setString(1, name);
  stmt.setString(2, category);
  stmt.setDouble(3, price);
  stmt.setString(4, active);
  stmt.setInt(5, id);
  stmt.executeUpdate();
  response.sendRedirect("EditProduct.jsp?msg=sucess");
  
}
catch(Exception e){
	e.printStackTrace();
	response.sendRedirect("EditProduct.jsp?msg=failed");
}
%>
</body>
</html>