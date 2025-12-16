<%@page import="java.sql.Statement"%>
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
<link rel="stylesheet" type="text/css" href="Css/AddtoCart.css">
</head>
<body style=" padding-bottom: 60px;">
<%@include file="UserHeader.jsp" %>

<div class="wrapper"> 
<%

String email = session.getAttribute("email").toString();
String idStr = request.getParameter("id");
String name="";
if (idStr != null && !idStr.isEmpty()) {
    int productId = Integer.parseInt(idStr);
    if (productId > 0) {
    int quantity = 1;

    Connection con = ConnectionPrivider.getConnection();
    try {
       
        PreparedStatement ps1 = con.prepareStatement("SELECT * FROM products WHERE id = ? AND active = 'yes'");
        ps1.setInt(1, productId);
        ResultSet rs1 = ps1.executeQuery();

        if (rs1.next()) {
            double price = rs1.getDouble("price");
            double totalPrice = price * quantity;
             name=rs1.getString("name");
           
            PreparedStatement ps2 = con.prepareStatement("SELECT * FROM cart WHERE email = ? AND product_id = ?");
            ps2.setString(1, email);
            ps2.setInt(2, productId);
            ResultSet rs2 = ps2.executeQuery();

            if (rs2.next()) {
          
                int existingQty = rs2.getInt("quantity");
                int newQty = existingQty + 1;
                double newTotal = newQty * price;

                PreparedStatement psUpdate = con.prepareStatement(
                    "UPDATE cart SET quantity = ?, total = ? WHERE email = ? AND product_id = ?"
                );
                psUpdate.setInt(1, newQty);
                psUpdate.setDouble(2, newTotal);
                psUpdate.setString(3, email);
                psUpdate.setInt(4, productId);
                psUpdate.executeUpdate();
%>
                <p style="color:green;">Quantity updated in cart successfully.</p>
<%
            } else {
                
                PreparedStatement psInsert = con.prepareStatement(
                    "INSERT INTO cart (email, product_id, quantity, price, total) VALUES (?, ?, ?, ?, ?)"
                );
                psInsert.setString(1, email);
                psInsert.setInt(2, productId);
                psInsert.setInt(3, quantity);
                psInsert.setDouble(4, price);
                psInsert.setDouble(5, totalPrice);
                psInsert.executeUpdate();
%>
                <p style="color:green;">Product added to cart successfully.</p>
<%
            }
        } else {
%>
            <p style="color:red;">Product not found or not active.</p>
<%
        }
    } catch (Exception e) {
        e.printStackTrace();
%>
        <p style="color:red;">An error occurred: <%= e.getMessage() %></p>
<%
    }
} else {
%>
    <p style="color:red;">Invalid product ID.</p>
<%
}
}
%>
<%
Connection con=ConnectionPrivider.getConnection();
try{
	PreparedStatement stmt = con.prepareStatement(
	        "DELETE c FROM cart c " +
	        "JOIN products p ON c.product_id = p.id " +
	        "WHERE p.active = 'No' AND (c.adress IS NULL OR c.adress = '')"
	    );
	 int deleted = stmt.executeUpdate();
	    System.out.println(deleted + " inactive items removed from cart.");
	    
}
catch(Exception e){
	e.printStackTrace();
}
%>

<h1>My Cart</h1>
<table>
<tr>

<th>Product Id</th>
<th>Product Name</th>
<th>Quantity</th>
<th>product price</th>
<th>Total Price</th>
<th>Remove</th>
</tr>
<%
Connection Con = ConnectionPrivider.getConnection();
double cartTotal=0;
try {
	PreparedStatement psCart = Con.prepareStatement(
		    "SELECT c.id,c.product_id, c.quantity, c.price, c.total, p.name FROM cart c JOIN products p ON c.product_id = p.id WHERE c.email = ?");
    psCart.setString(1, email);
    ResultSet rsCart = psCart.executeQuery();
   
    while (rsCart.next()) {
    	cartTotal+=rsCart.getDouble("total");
%>
<tr>
   
    <td><%= rsCart.getInt("product_id") %></td>
     <td><%= rsCart.getString("name") %></td> 
    <td><%= rsCart.getInt("quantity") %></td>
    <td><%= rsCart.getDouble("price") %></td>
    <td><%= rsCart.getDouble("total") %></td>
<td><a href="deleteitem.jsp?id=<%=rsCart.getInt("id") %>" style="text-decoration: none;">Remove</a></td>


</tr>


<%
    }
} catch (Exception e) {
    e.printStackTrace();
}
%>



</table>
<h1>Price Details</h1>
<h1><%= cartTotal%></h1>

</div>
<div class="button">
<form action="Address.jsp" method="post">
<input type="submit" value="place order">
</form>
</div>






<%@include file="UserFooter.jsp" %>
</body>

</html>
