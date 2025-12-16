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
<link rel="stylesheet" type="text/css" href="../Css/adminHeader.css">
<link rel="stylesheet" type="text/css" href="../Css/adminFooter.css">
<link rel="stylesheet" type="text/css" href="../Css/messageReceived.css">
</head>
<body style="background-color:#e3f2fd ;padding-bottom: 60px;">

  <%@include file="AdminHeader.jsp" %>
  <h3 style="text-align:center; margin-top: 60px;font-size:60px;"><b>Messages</b></h3>
  <%
  
  String firstName="";
   String lastName="";
   String message="";
   
  %>
  
  <div class="table">
  <table>
  <tr>
  <th>Id</th>
  <th>First Name</th>
   <th>Last Name</th>
    <th>Message</th>
  </tr>
  <%
  try{
  Connection con=ConnectionPrivider.getConnection();
  PreparedStatement stmt=con.prepareStatement("select * from message ");
  
  ResultSet rs=stmt.executeQuery();
  while(rs.next()){%>
  <tr>
	  <td><%=rs.getString("id")%></td>
	  <td><%=rs.getString("firstname")%></td>
	  <td><%=rs.getString("lastname")%></td>
	  <td><%=rs.getString("message")%></td>
	  </tr>
  <% }
 }
  catch(Exception e){
	  e.printStackTrace();
  }
  %>
  
  
  
  </table>
  </div>
  
  <%@include file="AdminFooter.jsp" %>
</body>
</html>