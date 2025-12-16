<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="packag.ConnectionPrivider"%>
<%@page import="java.sql.Connection"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
<link rel="stylesheet" type="text/css" href="../Css/adminHeader.css">
<link rel="stylesheet" type="text/css" href="../Css/adminFooter.css">
<link rel="stylesheet" type="text/css" href="../Css/table.css">
</head>
<body style="background-color:#e3f2fd">
<%@include file="AdminHeader.jsp" %>
<div style="text-align:center;color:red;font-weight: bold;margin-top:2%;">
<h1 >All Products & Edit Products</h1>
</div>

<form action="allProductEditProduct.jsp" method="post">
<table >
<tr>
<th>Product ID</th>
<th>Product Name</th>
<th>Category</th>
<th>Price</th>
<th>Status</th>
<th>Edit</th>

</tr>
<%
double price = 0.0;
int id=0;
String idStr=request.getParameter("id");
String name=request.getParameter("name");
String pricestr=request.getParameter("price");
String category=request.getParameter("category");
String active=request.getParameter("active");

if (idStr != null && pricestr != null) {
    try {
        id = Integer.parseInt(idStr);
        price = Double.parseDouble(pricestr);
    } catch (NumberFormatException e) {
        out.println("Invalid price entered.");
    }
}
%>
<%

Connection con=ConnectionPrivider.getConnection();
  Statement stmt=con.createStatement();
  try{
   ResultSet rs=stmt.executeQuery("select * from products");
   while(rs.next()){%>
   <tr>
	  <td><%=rs.getInt("id") %> </td>
	  <td><%= rs.getString("name")%></td>
	  <td><%= rs.getString("category") %></td>
	   <td><%=rs.getDouble("price")%></td>
	  <td><%=rs.getString("active") %> </td>
	  <td><a href="EditProduct.jsp?id=<%=rs.getInt("id") %>" style=" text-decoration: none;">Edit</a></td>
	  
	  </tr>
  <%  }
  }
  catch(Exception e){
	  e.printStackTrace();
  }
 
%>
</table>


</form>
   <%@include file="AdminFooter.jsp" %>
</body>
</html>