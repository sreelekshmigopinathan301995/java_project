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
double price = 0.0;
String name=request.getParameter("name");
String pricestr=request.getParameter("price");
String category=request.getParameter("category");
String active=request.getParameter("active");

try {
    String priceStr = request.getParameter("price");
    price = Double.parseDouble(priceStr);
} catch (NumberFormatException e) {
    out.println("Invalid price entered.");
}


%>

<%
Connection con=ConnectionPrivider.getConnection();
try{
PreparedStatement stmt=con.prepareStatement("insert into products (name,category,price,active) values(?,?,?,?)");
stmt.setString(1, name);
stmt.setString(2, category);
stmt.setDouble(3, price);
stmt.setString(4, active);
stmt.executeUpdate();
response.sendRedirect("addProduct.jsp?msg=sucess");

}
catch(Exception e){
	e.printStackTrace();
	response.sendRedirect("addProduct.jsp?msg=failed");
	

}

%>
</body>
</html>