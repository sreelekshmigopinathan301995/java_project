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
</head>
<body>
<%
String name=request.getParameter("name");
String email=request.getParameter("email");
String moblieNumber = request.getParameter("moblieNumber");

String securityQuestion=request.getParameter("securityQuestion");
String answer=request.getParameter("answer");
String password=request.getParameter("password");

try{
	int z=0;
	Connection con=ConnectionPrivider.getConnection();
	 Statement stmt=con.createStatement();
       ResultSet rs=stmt.executeQuery("select * from users where name='"+name+"' AND email='"+email+"'AND moblieNumber='"+moblieNumber+"' AND securityQuestion='"+securityQuestion+"'AND answer='"+answer+"'");
	while(rs.next()){
		z=1;
		PreparedStatement stmt1=con.prepareStatement("update users set password=? where email=?");
		 stmt1.setString(1, password);
		 stmt1.setString(2, email);
		stmt1.executeUpdate();
		response.sendRedirect("login.jsp");
	}
}
 catch(Exception e){
	 e.printStackTrace();
 }


%>
</body>
</html>