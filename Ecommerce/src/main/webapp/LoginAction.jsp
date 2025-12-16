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
</head>
<body>
<%
String email=request.getParameter("email");
String password=request.getParameter("password");
if("admin@inmakes.com".equals(email)&& "123".equals(password))
{
	session.setAttribute("email", email);
response.sendRedirect("Admin/adminHome.jsp");
}
else
{ 
	int z=0;
	try{
		Connection con=ConnectionPrivider.getConnection();
		Statement stmt=con.createStatement();
		ResultSet rs=stmt.executeQuery("select * from users where email='"+email+"' && password='"+password+"'");
		while(rs.next()){
			z=1;
			session.setAttribute("email", email);
			response.sendRedirect("Home.jsp?msg=sucess");
		}
		if(z==0){
			response.sendRedirect("login.jsp?msg=notexist");
		}
	}
	catch(Exception e){
		e.printStackTrace();
	}
}
%>

</body>
</html>