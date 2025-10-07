<!DOCTYPE html>

<%@page import="java.util.Collections"%>
<%@page import="pack1.CalculateTime"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="dbconnection.DbConnection"%>
<%@page import="java.sql.Connection"%>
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
        								<li><a href="patienthome.jsp" >Home</a></li>

        </ul>
      </div>
      <div class="clr"></div>
    </div>
  </div>
  <br>
  <br>
  				<h2 align="center"><font color="black">Hospital Queuing-Recommendation!</font></h2>
								<%
								ArrayList list = new ArrayList();
								Connection con = DbConnection.getConnection();
			        		String checkup="",ctscan="",mrscan="",tcmpharmacy="",bloodtest="";
			        		PreparedStatement psr = con.prepareStatement("select * from ct_scan where department='checkup' and email=?");
			        		psr.setString(1, session.getAttribute("email").toString());
			        		ResultSet rsr = psr.executeQuery();
			        		if(rsr.next())
			        		{
			        			
			        			 bloodtest = CalculateTime.calculateRemainTime(rsr.getString("starttime").toString());
			        			 bloodtest = bloodtest+"bloodtest";
			        			 list.add(checkup.replace("mincheckup", " ").trim());
			        		}
			        		
			        		PreparedStatement ps = con.prepareStatement("select * from ct_scan where department='checkup' and email=?");
			        		ps.setString(1, session.getAttribute("email").toString());
			        		ResultSet rs = ps.executeQuery();
			        		if(rs.next())
			        		{
			        			
			        			 checkup = CalculateTime.calculateRemainTime(rs.getString("starttime").toString());
			        			 checkup = checkup+"checkup";
			        			 list.add(checkup.replace("mincheckup", " ").trim());
			        		}
			        		
			        		PreparedStatement ps1 = con.prepareStatement("select * from ct_scan where department='ctscan' and email=?");
			        		ps1.setString(1, session.getAttribute("email").toString());
			        		ResultSet rs1 = ps1.executeQuery();
			        		if(rs1.next())
			        		{
			        			 ctscan = CalculateTime.calculateRemainTime(rs1.getString("starttime"));
			        			 ctscan = ctscan+"ctscan";
			        			 list.add(ctscan.replace("minctscan", " ").trim());      		
			        		}
			        		
			        		PreparedStatement ps2 = con.prepareStatement("select * from ct_scan where department='mrscan' and email=?");
			        		ps2.setString(1, session.getAttribute("email").toString());
			        		ResultSet rs2 = ps2.executeQuery();
			        		if(rs2.next())
			        		{
			        			 mrscan = CalculateTime.calculateRemainTime(rs2.getString("starttime"));
			        			 mrscan = mrscan+"mrscan";
			        			 list.add(mrscan.replace("min", " ").trim());
			        		}
			        		
			        		PreparedStatement ps3 = con.prepareStatement("select * from ct_scan where department='tcmpharmacy' and email=?");
			        		ps3.setString(1, session.getAttribute("email").toString());
			        		ResultSet rs3 = ps3.executeQuery();
			        		if(rs3.next())
			        		{
			        			 tcmpharmacy = CalculateTime.calculateRemainTime(rs3.getString("starttime"));
			        			 tcmpharmacy = tcmpharmacy+"tcmpharmacy";
			        			 list.add(tcmpharmacy.replace("mintcmpharmacy", " ").trim());
			        		}
								%>
								
								<%
								Collections.sort(list);
								for(int i=0;i<list.size();i++)
								{
									System.out.println(checkup+"=="+ list.get(i)+" mincheckup");
									if(checkup.equals(list.get(i)+" mincheckup"))
									{
										
										%>
										<h3 align="center"><a href="viewstatus.jsp?check=checkup">Check up List</a>&nbsp;&nbsp;</h3>
										<%
										if(Integer.parseInt(list.get(i).toString())>0){
											%>
											<h4 align="center">Waiting time for Checkup  <%=checkup.replace("checkup", "") %></h4>
											<%}
									}
									else if(ctscan.equals(list.get(i)+" minctscan"))
									{
										%>
										<h3 align="center"><a href="viewstatus.jsp?check=ctscan">CT_Scan List</a>&nbsp;&nbsp;<%=ctscan.replace("ctscan", "") %></h3>
										
										<%
										if(Integer.parseInt(list.get(i).toString())>0){
											%>
											<h4 align="center">Waiting time for Checkup  <%=checkup.replace("ctscan", "") %></h4>
											<%}
									}
									else if(mrscan.equals(list.get(i)+" minmrscan"))
									{
										%>
										<h3 align="center"><a href="viewstatus.jsp?check=mrscan">MR_Scan List</a>&nbsp;&nbsp;<%=mrscan.replace("mrscan", "") %></h3>
										<%
										if(Integer.parseInt(list.get(i).toString())>0){
											%>
											<h4 align="center">Waiting time for Checkup  <%=checkup.replace("mrscan", "") %></h4>
											<%}
									}
									else if(tcmpharmacy.equals(list.get(i)+" mintcmpharmacy"))
									{
										%>
										<h3 align="center"><a href="viewstatus.jsp?check=tcmpharmacy">TCM_Pharmacy List</a>&nbsp;&nbsp;<%=tcmpharmacy.replace("tcmpharmacy", "") %></h3>
										<%
										if(Integer.parseInt(list.get(i).toString())>0){
											%>
											<h4 align="center">Waiting time for Checkup  <%=checkup.replace("tcmpharmacy", "") %></h4>
											<%}
									}
								}
								{
									
								}
								
								%>
								<h3 align="center"><a href="viewstatus.jsp?check=checkup">Check up List</a>&nbsp;<%=checkup %></h3>
								<h3 align="center"><a href="viewstatus.jsp?check=ctscan">CT_Scan List</a>&nbsp;<%=ctscan %></h3>
								<h3 align="center"><a href="viewstatus.jsp?check=mrscan">MR_Scan List</a>&nbsp;<%=mrscan %></h3>
								<h3 align="center"><a href="viewstatus.jsp?check=tcmpharmacy">TCM_Pharmacy List</a>&nbsp;<%=tcmpharmacy %></h3>
												
				
  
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
