<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
<link rel="stylesheet" type="text/css" href="Css/userHeader.css">
<link rel="stylesheet" type="text/css" href="Css/UserFooter.css">
<link rel="stylesheet" type="text/css" href="Css/Address.css">
</head>
<body style=" padding-bottom: 60px;">
<%@include file="UserHeader.jsp" %>

<div class="main">
<form action="addressAction.jsp" method="post">
Address:<input type="text" name="address" >
City:<input type="text" name="city" >
State:<select name="state" >
<option value="">----Select state-----</option>
<option>Kerala</option>
<option>Tamilnadu</option>
<option>Manipur</option>
<option>Karnataka</option>
<option>Nagaland</option>
<option>Rajasthan</option>
<option>Uttar Pradesh</option>
<option>Uttarakhand</option>
<option>other</option>

</select>


<select name="country" id="country">
  <option value="">----Select Country----</option>
  <option>India</option>
  <option>United States</option>
  <option>United Kingdom</option>
  <option>Canada</option>
  <option>Australia</option>
  <option>Germany</option>
  <option>France</option>
  <option>China</option>
  <option>Japan</option>
  <option>Brazil</option>
  
</select>
<div class="btn">
<input type="submit" value="submit">
</div>
</form>
</div>
<%@include file="UserFooter.jsp" %>
</body>
</html>