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
        	<li><a href="doctorhome.jsp">Home</a></li>
				 
								<li><a href="logoutServlet" >Logout</a></li>
        </ul>
      </div>
      <div class="clr"></div>
    </div>
  </div>
  <br>
  <br>
  
  				<h2 align="center"><font color="black">Welcome To City Hospital!</font></h2>
	       
					<table  align="center" border="5" cellspacing="10" cellpadding="10">
					<tr>
						<th width="15%" style="text-align: center; border: 1px solid">Name</th>
						<th width="15%" style="text-align: center; border: 1px solid">Email ID</th>
						<th width="15%" style="text-align: center; border: 1px solid">Mobile No</th>
						<th width="15%" style="text-align: center; border: 1px solid">Address</th>
						<th width="15%" style="text-align: center; border: 1px solid">Disease</th>
						
						<th width="15%" style="text-align: center; border: 1px solid">Recommend Test</th>

					</tr>
					<%
					
					Connection con = DbConnection.getConnection();
					PreparedStatement ps = con.prepareStatement("SELECT * FROM `doctorrequest` where did='"+session.getAttribute("doctorid")+"' ");
					ResultSet rs = ps.executeQuery();
					while(rs.next())
					{
						String id=rs.getString("id");
						String pid=rs.getString("pid");
						String disease = rs.getString("disease");
						PreparedStatement ps1 = con.prepareStatement("SELECT * FROM `patientreg` where uid='"+pid+"' ");
						ResultSet rs1 = ps1.executeQuery();
						while(rs1.next())
						{
						String name = rs1.getString("fname");
						String emailid = rs1.getString("email");
						String mobile = rs1.getString("cno");
						String address = rs1.getString("add");
						
						
					%>
					<tr>
						<td style="text-align: center; border: 1px solid"><%=name%>
						</td>
						<td style="text-align: center; border: 1px solid"><%=emailid%>
						</td>
						<td style="text-align: center; border: 1px solid"><%=mobile%>
						</td>
						<td style="text-align: center; border: 1px solid"><%=address%>
						</td>
						<td style="text-align: center; border: 1px solid"><%=disease%>
						</td>
						<td style="text-align: center; border: 1px solid">
						<form action="recommend" name="rec" method="get">
						<input type="hidden" name="id" value=<%=id%> />
						<input type="checkbox" name="chk" value="Check UP" />Check UP 
						<br></br><input type="checkbox" name="chk" value="Blood Test" />Blood Test
						<br></br><input type="checkbox" name="chk" value="CT Scan"/> CT Scan
						<br></br><input type="checkbox" name="chk" value="MRI"/> MRI
						<br></br><textarea rows="5" cols="" name="medicine" placeholder="Prescribe Medicine" required="required"></textarea>
						<br></br><input type="submit" value="Recoomend Test"
								style="width: 130px; height: 40px" />
								</form>
							
	</td>

					</tr>
					<%
						}}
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
