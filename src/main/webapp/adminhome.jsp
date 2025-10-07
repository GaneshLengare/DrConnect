<!DOCTYPE html>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="dbconnection.DbConnection"%>
<%@page import="java.sql.Connection"%>
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<title>City Hospital</title>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<link href="css/style.css" rel="stylesheet" type="text/css" />
<link rel="stylesheet" type="text/css" href="css/coin-slider.css" />
<script type="text/javascript" src="js/cufon-yui.js"></script>
<script type="text/javascript" src="js/cufon-titillium-600.js"></script>
<script type="text/javascript" src="js/jquery-1.4.2.min.js"></script>
<script type="text/javascript" src="js/script.js"></script>
<script type="text/javascript" src="js/coin-slider.min.js"></script>
</head>
<body>
<div class="main">
  <div class="header">
    <div class="header_resize">
      
      <div class="searchform">
        <form id="formsearch" name="formsearch" method="post" action="#">
          <span>
          <input name="editbox_search" class="editbox_search" id="editbox_search" maxlength="80" value="Search our ste:" type="text" />
          </span>
          <input name="button_search" src="images/search.gif" class="button_search" type="image" />
        </form>
      </div>
      <div class="clr"></div>
      <div class="slider">
        <div id="coin-slider"> <a href="#"><img src="images/d2.jpg" width="940" height="310" alt="" /> </a> <a href="#"><img src="images/d1.jpg" width="940" height="310" alt="" /> </a> <a href="#"><img src="images/d3.jpg" width="940" height="310" alt="" /> </a> </div>
        <div class="clr"></div>
      </div>
      <div class="clr"></div>
      <div class="menu_nav">
        <ul>
         <li><a href="adminhome.jsp" >Home</a></li>
							
								<li><a href="logoutServlet" >Logout</a></li>
        </ul>
      </div>
      <div class="clr"></div>
    </div>
  </div>
  <br>
  <br>
  
  				<h2 align="center">Admin Home...! </h2>
        	
        	<%
        	String department = session.getAttribute("department").toString();
        	%>
	        <table  align="center" border="5" cellspacing="10" cellpadding="10">
				<tr>
				<td>Srno</td>
				<td>Name</td>
				<td>Email</td>
				<td>Age</td>
				<td>Description</td>
				</tr>
				<%
				int srno=1;
				Connection con = DbConnection.getConnection();
			    PreparedStatement ps = con.prepareStatement("select * from emergency where department=? and status='waiting'");
			    ps.setString(1, department);
			    ResultSet rs = ps.executeQuery();
			       while(rs.next())
			       {
			    	   %>
			    	   <tr>
			    	   <td><%=srno++ %></td>
			    	   <td><%=rs.getString("pname") %></td>
			    	   <td><%=rs.getString("email") %></td>
			    	   <td><%=rs.getString("age") %></td>
			    	   <td><%=rs.getString("description") %></td>
			    	   <td><a href="adminhome.jsp?status=accept&pname=<%=rs.getString("pname")%>&email=<%=rs.getString("email")%>&gender=<%=rs.getString("gender")%>&age=<%=rs.getString("age")%>&department=<%=rs.getString("department")%>&id=<%=rs.getString("id")%>&fee=<%=rs.getString("fee")%>">Accept</a></td>
			    	   <td><a href="emergencyresponse1?status=reject&id=<%=rs.getString("id")%>&department=<%=rs.getString("department")%>">Reject</a></td>
			    	   <%
			       }
				%>
				</table>
				
  
      <div class="col c3">
        <h2 align="right"><span>Contact</span> Us</h2>
       
        <p class="contact_info" align="right"> <span>Address:</span>Pune<br />
          <span>Telephone:</span> +123-1234-5678<br />
          <span>FAX:</span> +458-4578<br />
          <span>Others:</span> +301 - 0125 - 01258<br />
          <span>E-mail:</span> <a href="#">city@gmail.com</a> </p>
      </div>
      <div class="clr"></div>
    </div>
  
  <div class="footer">
    <div class="footer_resize">
      <p class="lf">&copy; Copyright All rights reserved</p>
     <div style="clear:both;"></div>
    </div>
  </div>

</body>
</html>
