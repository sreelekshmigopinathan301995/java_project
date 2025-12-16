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
<link rel="stylesheet" type="text/css" href="Css/table.css">
</head>

<body>
<%@include file="UserHeader.jsp" %>


<table>
<tr>
<th>Product ID</th>
<th>Product Name</th>
<th>Category</th>
<th>Price</th>
<th>Status</th>
<th>Add To Cart<img alt="no image found" src="images/cart3.png" style=height:20px;width:20px;vertical-align:middle;></th>

</tr>

<%String name=request.getParameter("search"); 
if (name == null) {
    name = "";
}

%>
<%

Connection con=ConnectionPrivider.getConnection();
try{
PreparedStatement stmt =con.prepareStatement("select * from products where LOWER(name) like ? and active='yes'");
stmt.setString(1,"%" + name.toLowerCase() + "%");
ResultSet rs=stmt.executeQuery();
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
<%@include file="UserFooter.jsp" %>
</body>
</html>