<%@page import="java.sql.PreparedStatement"%>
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
<link rel="stylesheet" type="text/css" href="../Css/EditProduct.css">
</head>
<body style="background-color:#e3f2fd">
 <%@include file="AdminHeader.jsp" %>
<div style="margin-top:5%">
<h1  style="text-align:center" >Edit Product</h1>
</div>

<%
String msg=request.getParameter("msg");
if("sucess".equals(msg)){
	

%>
<script >
 alert("Product updated successfully!");
</script>

<%}if("failed".equals(msg)){%>
	<script >
 alert("Product updation failed!");
</script>
<%}

	%>
	
	
}
<%
double price = 0.0;
String name = "";
String category = "";
String active = "";
int id=0;
String idStr = request.getParameter("id");

if (idStr != null ) {
    try {
        id = Integer.parseInt(idStr);
       
    } catch (NumberFormatException e) {
        out.println("Invalid price entered.");
    }
}
%>
<%
Connection con= ConnectionPrivider.getConnection();
try{
PreparedStatement  stmt=con.prepareStatement("select * from products where id=?");
stmt.setInt(1, id);

	
ResultSet rs=stmt.executeQuery();
while(rs.next()){
	
	name = rs.getString("name");
    category = rs.getString("category");
    price = rs.getDouble("price");
    active = rs.getString("active");
}

}
catch(Exception e){
	e.printStackTrace();
}
%>
<form action="editproductAction.jsp" method="get">
<div class="form-container">
 <div class="form-left">
 <input type="hidden" name="id" value=<%=id %>>
Enter Product Name<input type="text" name="name" placeholder="Enter product Name" value="<%=name %>">
Enter Price<input type="text" name="price" placeholder="Enter price" value="<%=price %>">
</div>
<div class="form-right">
Enter Category<input type="text" name="category" placeholder="Enter Category" value="<%=category %>">
Active<select name="active" >
  <option value="No" <%= "No".equals(active) ? "selected" : "" %> >No</option>
  <option value="Yes" <%= "Yes".equals(active) ? "selected" : "" %> >Yes</option>
</select>
</div>
</div>
<div class="form-submit ">
<input type="submit" value="Edit">


</div>


</form>






   <%@include file="AdminFooter.jsp" %>
</body>
</html>