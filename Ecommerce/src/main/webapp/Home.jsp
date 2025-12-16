<%@page import="java.sql.ResultSet"%>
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
<link rel="stylesheet" type="text/css" href="Css/userHeader.css">
<link rel="stylesheet" type="text/css" href="Css/UserFooter.css">
<link rel="stylesheet" type="text/css" href="Css/table.css">
</head>
<body style=" padding-bottom: 60px;">
<%@include file="UserHeader.jsp" %>

<h1 style="text-align:center;">Home<img alt="no image found" src="images/home3.png" style="height:20px;width:20px;vertical-align:middle;"> </h1>



<form action="AddtoCart.jsp" method="post">
<table >
<tr>
<th>Product ID</th>
<th>Product Name</th>
<th>Category</th>
<th>Price</th>
<th>Status</th>
<th>Add To Cart<img alt="no image found" src="images/cart3.png" style=height:20px;width:20px;vertical-align:middle;></th>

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
	  <td><a href="AddtoCart.jsp?id=<%=rs.getInt("id") %>" style=" text-decoration: none;color:red;">Add to Cart<img alt="no image found" src="images/cart5.png" style=height:20px;width:25px;vertical-align:middle;></a></td>
	  
	  </tr>
  <%  }
  }
  catch(Exception e){
	  e.printStackTrace();
  }
 
%>
</table>


</form>
  


<%@include file="UserFooter.jsp" %>
</body>
</html>