<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<div class="wrap">

<h1>Online Shopping</h1>

<div class="menuItems">

<div class="menu1"><a > <img src="images/4.png" alt="no image found" style="width:20px; height:20px; vertical-align:middle; margin-right:5px;"><%=session.getAttribute("email").toString() %></a>
</div>
<div class="menu2"><a onclick="window.location='Home.jsp'">Home</a></div>
<div class="menu3"><a onclick="window.location='AddtoCart.jsp'">My Cart</a></div>
<div class="menu4"><a>My Orders</a></div>
<div class="menu5"><a onclick="window.location='updateProfile.jsp'">Change Details</a></div>
<div class="menu6"><a onclick="window.location='messageUs.jsp'">Message Us</a></div>
<div class="menu7"><a onclick="window.location='AboutUs.jsp'">About</a></div>
<div class="menu8"><a onclick="window.location='userLogout.jsp'">Logout</a></div>
<div class="menu9 search-Container">
<form action="searchHome.jsp" method="post">

<input type="text" name="search" placeholder="search here">
<button type="submit"><img src="images/search.png" alt="no image found" style="width:20px; height:20px; vertical-align:middle;"></button>


</form>
</div>
</div>
</div>
