<!DOCTYPE html>
<%@page import="dbconnection.DbConnection"%>
<%@page import="java.sql.*"%>
<%@page import="java.util.ArrayList"%>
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

<%
		if(request.getParameter("done")!=null)
		{
			out.println("<script> alert('Success....')</script>");
		}
		%>
		
		<%
		if(request.getParameter("exist")!=null)
		{
			out.println("<script>alert('You Have already send Request.....')</script>");
		}
		if(request.getParameter("fail")!=null)
		{
			out.println("<script>alert('Insufficient Balance in your account.....')</script>");
		}
		if(request.getParameter("emerg")!=null)
		{
			out.println("<script>alert('Successfully submited Emeregency request to department admin.....')</script>");
		}
		if(request.getParameter("present")!=null)
		{
			out.println("<script>alert('You Have already send Request.....')</script>");
		}
		if(request.getParameter("close")!=null)
		{
			out.println("<script>alert('Sorry It's Closing Time.....Come Tomorrow')</script>");
		}
		%>
<div class="main">
  <div class="header">
    <div class="header_resize">
      <!-- <div class="logo">
        <h1><a href="index.html">International<span>biz</span> <small>Company Slogan Here</small></a></h1>
      </div> -->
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
        	<li><a href="patienthome.jsp">Home</a></li>
								
								<li><a href="status.jsp" >View Status</a></li>
								
								<li><a href="logoutServlet" >Logout</a></li>
        </ul>
      </div>
      <div class="clr"></div>
    </div>
  </div>
  <br>
  <br>
  
  				<h2 align="center"><font color="black">Predicted Disease(s)</font></h2>
					
					<form action="Knn" name="dreg" method="post" >
				
				<table border="1" align="center">
				<tr>
				<td><strong>Disease Name</strong> </td>
				<td><strong>Symptom1</strong> </td>
				<td><strong>Symptom2</strong> </td>
				<td><strong>Symptom3</strong> </td>
				<td><strong>Symptom4</strong> </td>
				<td><strong>Symptom5</strong> </td>
				<td><strong>Symptom6</strong> </td>
				<td><strong>Symptom7</strong> </td>
				<td><strong>Symptom8</strong> </td>
				<td><strong>Symptom9</strong> </td>
				<td><strong>Symptom10</strong> </td>
				
				</tr>
				<%
				ArrayList<String> disease = new ArrayList<String>();
				
				disease = (ArrayList)session.getAttribute("disease");
				
				for (String res : disease){
				System.out.println("Disease==="+res);
				
				Connection con = DbConnection.getConnection();
				PreparedStatement ps = con.prepareStatement("SELECT * FROM `datainfo` WHERE disease='"+res+"'");
				ResultSet rs = ps.executeQuery();
				while(rs.next()){
				
				%>
				<tr>
				<td><%=res %> </td>
				<td><%=rs.getString("s1") %></td>
				<td><%=rs.getString("s2") %></td>
				<td><%=rs.getString("s3") %></td>
				<td><%=rs.getString("s4") %></td>
				<td><%=rs.getString("s5") %></td>
				<td><%=rs.getString("s6") %></td>
				<td><%=rs.getString("s7") %></td>
				<td><%=rs.getString("s8") %></td>
				<td><%=rs.getString("s9") %></td>
				<td><%=rs.getString("s10") %></td>
				
					</tr>
				
				<% 
				}
				}
				
				%>
				
				</table>
				<table align="center">
				<tr>
				<td ><input type="submit" value="Predict Disease"/></td>
				</tr>
				</table>		
						</form> 			
  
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
  </div>
  <div class="footer">
    <div class="footer_resize">
      <p class="lf">&copy; Copyright All rights reserved</p>
<!--       <p class="rf">Design by Dream <a href="http://www.dreamtemplate.com/">Web Templates</a></p>
 -->      <div style="clear:both;"></div>
    </div>
  </div>
</div>
</body>
</html>
