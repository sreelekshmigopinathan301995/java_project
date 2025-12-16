<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
<link rel="stylesheet" type="text/css" href="../Css/adminHeader.css">
<link rel="stylesheet" type="text/css" href="../Css/adminFooter.css">
<link rel="stylesheet" type="text/css" href="../Css/addProduct.css">
</head>
<body>
 <%@include file="AdminHeader.jsp" %>
 <div style="margin-top:5%">
<h1  style="text-align:center" >Add new Product</h1>
<%
String msg=request.getParameter("msg");
if("sucess".equals(msg)){%>
	<script>
    alert("Product added successfully!");
</script>
<%}


if("failed".equals(msg)){ %>
<script>
    alert("Something went wrong. Please try again.");
</script>
<%} %>
</div>
<form action="addproductAction.jsp" method="post">
<div class="form-container">
 <div class="form-left">
Enter Product Name<input type="text" name="name" placeholder="Enter product Name">
Enter Price<input type="text" name="price" placeholder="Enter price">
</div>
<div class="form-right">
Enter Category<input type="text" name="category" placeholder="Enter Category">
Active<select  name="active" >
<option >No</option>
<option >Yes</option>
</select>
</div>
</div>
<div class="form-submit ">
<input type="submit" value="submit">


</div>


</form>






   <%@include file="AdminFooter.jsp" %>
</body>
</html>