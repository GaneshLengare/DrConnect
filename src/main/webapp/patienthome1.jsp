<!DOCTYPE html>
<%@page import="dbconnection.DbConnection"%>
<%@page import="java.sql.*"%>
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
        	<li><a href="patienthome1.jsp">Home</a></li>
								
								<li><a href="status.jsp" >View Status</a></li>
								<li><a href="dreply.jsp" >Doctor Reply</a></li>
								<li><a href="logoutServlet" >Logout</a></li>
        </ul>
      </div>
      <div class="clr"></div>
    </div>
  </div>
  <br>
  <br>
  
  				<h2 align="center"><font color="black">Welcome To City Hospital!</font></h2>
								
				<form action="Iterative" name="drpatiententry" method="post">
					

		 
		<center>
		
		<strong>Select Area</strong> <select name="area" required="required">
				 
				<option value="">---Select---</option>
					<option value="akurdi">Akurdi</option>
					<option value="deccan">Deccan</option>
					<option value="katraj">Katraj</option>
					<option value="shivajinagar">Shivaji Nagar</option>
				</select>
				</center>
				<br>
	        <table  align="center" border="5" cellspacing="10" cellpadding="10">
			<tr>
			<td><strong>Symptom1</strong></td>
			<td>
			
			<select name="s1" required>
			
			<%
		
			Connection con = DbConnection.getConnection();
			PreparedStatement ps = con.prepareStatement("SELECT * FROM `symptomskey`");
			ResultSet rs = ps.executeQuery();
			while(rs.next())
			{
				String symptomkey = rs.getString("symptomkey");
				String symptomname = rs.getString("symptomname");
				
			%>
			<option value="<%=symptomkey%>,<%=symptomname %>"><%=symptomname %></option>
		<%-- 	<input type="hidden" name="s1val" value="<%=symptomname%>"> --%>
			
			<%
			}
			%>

			</td>
			<td><strong>Symptom2</strong></td>
			<td>
			<select name="s2" required>
			
			<%
			//Connection con = DbConnection.getConnection();
			PreparedStatement ps2 = con.prepareStatement("SELECT * FROM `symptomskey`");
			ResultSet rs2 = ps2.executeQuery();
			while(rs2.next())
			{
				String symptomkey = rs2.getString("symptomkey");
				String symptomname = rs2.getString("symptomname");
				
			%>
			<option value="<%=symptomkey%>,<%=symptomname %>"><%=symptomname %></option>
			
			
			<%
			}
			%>
			</select>
			</td>
			</tr>
			<tr>
			<td><strong>Symptom3</strong></td>
			<td>
			<select name="s3" required>
			
			<%
			//Connection con = DbConnection.getConnection();
			PreparedStatement ps3 = con.prepareStatement("SELECT * FROM `symptomskey`");
			ResultSet rs3 = ps3.executeQuery();
			while(rs3.next())
			{
				String symptomkey = rs3.getString("symptomkey");
				String symptomname = rs3.getString("symptomname");
				
			%>
			<option value="<%=symptomkey%>,<%=symptomname %>"><%=symptomname %></option>
			
			
			<%
			}
			%>
			</select>
			</td>
			<td><strong>Symptom4</strong></td>
			<td>
			<select name="s4" required>
			
			<%
			//Connection con = DbConnection.getConnection();
			PreparedStatement ps4 = con.prepareStatement("SELECT * FROM `symptomskey`");
			ResultSet rs4 = ps4.executeQuery();
			while(rs4.next())
			{
				String symptomkey = rs4.getString("symptomkey");
				String symptomname = rs4.getString("symptomname");
				
			%>
			<option value="<%=symptomkey%>,<%=symptomname %>"><%=symptomname %></option>
			
			
			<%
			}
			%>
			</select>
			</td>
			</tr>
			<tr>
			<td><strong>Symptom5</strong></td>
			<td>
			<select name="s5" required>
			
			<%
			//Connection con = DbConnection.getConnection();
			PreparedStatement ps5 = con.prepareStatement("SELECT * FROM `symptomskey`");
			ResultSet rs5 = ps5.executeQuery();
			while(rs5.next())
			{
				String symptomkey = rs5.getString("symptomkey");
				String symptomname = rs5.getString("symptomname");
				
			%>
			<option value="<%=symptomkey%>,<%=symptomname %>"><%=symptomname %></option>
			
			
			<%
			}
			%>
			</select>
			</td>
			
			<td><strong>Symptom6</strong></td>
			<td>
			<select name="s6" required>
			
			<%
			//Connection con = DbConnection.getConnection();
			PreparedStatement ps6 = con.prepareStatement("SELECT * FROM `symptomskey`");
			ResultSet rs6 = ps6.executeQuery();
			while(rs6.next())
			{
				String symptomkey = rs6.getString("symptomkey");
				String symptomname = rs6.getString("symptomname");
				
			%>
			<option value="<%=symptomkey%>,<%=symptomname %>"><%=symptomname %></option>
			
			
			<%
			}
			%>
			</select>
			</td>
			
			
			</tr>
			<tr>
			<td><strong>Symptom7</strong></td>
			<td>
			<select name="s7" required>
			
			<%
			//Connection con = DbConnection.getConnection();
			PreparedStatement ps7 = con.prepareStatement("SELECT * FROM `symptomskey`");
			ResultSet rs7 = ps7.executeQuery();
			while(rs7.next())
			{
				String symptomkey = rs7.getString("symptomkey");
				String symptomname = rs7.getString("symptomname");
				
			%>
			<option value="<%=symptomkey%>,<%=symptomname %>"><%=symptomname %></option>
			
			
			<%
			}
			%>
			</select>
			</td>
			<td><strong>Symptom8</strong></td>
			<td>
			<select name="s8" required>
			
			<%
			//Connection con = DbConnection.getConnection();
			PreparedStatement ps8 = con.prepareStatement("SELECT * FROM `symptomskey`");
			ResultSet rs8 = ps8.executeQuery();
			while(rs8.next())
			{
				String symptomkey = rs8.getString("symptomkey");
				String symptomname = rs8.getString("symptomname");
				
			%>
			<option value="<%=symptomkey%>,<%=symptomname %>"><%=symptomname %></option>
			
			
			<%
			}
			%>
			</select>
			</td>
			</tr>
			<tr>
			<td><strong>Symptom9</strong></td>
			<td>
			<select name="s9" required>
			
			<%
			//Connection con = DbConnection.getConnection();
			PreparedStatement ps9 = con.prepareStatement("SELECT * FROM `symptomskey`");
			ResultSet rs9 = ps9.executeQuery();
			while(rs9.next())
			{
				String symptomkey = rs9.getString("symptomkey");
				String symptomname = rs9.getString("symptomname");
				
			%>
			<option value="<%=symptomkey%>,<%=symptomname %>"><%=symptomname %></option>
			
			
			<%
			}
			%>
			</select>
			</td>
			<td><strong>Symptom10</strong></td>
			<td>
			<select name="s10" required>
			
			<%
			//Connection con = DbConnection.getConnection();
			PreparedStatement ps10 = con.prepareStatement("SELECT * FROM `symptomskey`");
			ResultSet rs10 = ps10.executeQuery();
			while(rs10.next())
			{
				String symptomkey = rs10.getString("symptomkey");
				String symptomname = rs10.getString("symptomname");
				
			%>
			<option value="<%=symptomkey%>,<%=symptomname %>"><%=symptomname %></option>
			
			
			<%
			}
			
			String result = (String)session.getAttribute("result");
			System.out.println("result : "+result);
			
			%>
			</select>
			</td>
			</tr>
			</table>

	        <table  align="center" border="5" cellspacing="10" cellpadding="10">
			<tr align="center">
			<td><input type="submit" value="Check"/> </td>
			<td><input type="reset" /> </td>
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
