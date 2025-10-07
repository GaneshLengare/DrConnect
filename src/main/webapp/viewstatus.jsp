<!DOCTYPE html>
<%@page import="java.util.Date"%>
<%@page import="java.text.SimpleDateFormat"%>
<%@page import="pack1.CompareDateTime"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="dbconnection.DbConnection"%>
<%@page import="java.sql.Connection"%>
<%@page import="java.util.Calendar"%>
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
         <li><a href="patienthome1.jsp">Home</a></li>
								
								<li><a href="status.jsp" >View Status</a></li>
								
								<li><a href="logoutServlet" >Logout</a></li>
        </ul>
      </div>
      <div class="clr"></div>
    </div>
  </div>
  <br>
  <br>
  
  			<%
						String check = request.getParameter("check");
						%>
							
								<h2 align="center"><font color="black">Welcome To City Hospital!</font></h2>
								<form action="PreCheck?check=<%=check%>" method="post">
	        					<table  align="center" border="5" cellspacing="10" cellpadding="10">
								<tr>
								<td>Patient Name</td>
								<td>Gender</td>
								<td>Age</td>
								<td>Department</td>
								<td>Start Time</td>
								<td>End Time</td>
								<td>End Of Week</td>
								
								</tr>
								<%
								String email = (String)session.getAttribute("email");
								
								String day="";
								Calendar calendar = Calendar.getInstance();
								int day1 = calendar.get(Calendar.DAY_OF_WEEK); 

								switch (day1) {
								    case Calendar.SUNDAY:
								        // Current day is Sunday
								    	System.out.println("Today Day=====SUNDAY");
								    	day="Sunday";
								    	break;
								    case Calendar.MONDAY:
								        // Current day is Monday
								    	System.out.println("Today Day=====MONDAY");
								    	day="Monday";
										break;
								    case Calendar.TUESDAY:
								    	System.out.println("Today Day=====TUESDAY");
								    	day="Tuesday";
								    	break;
								    case Calendar.WEDNESDAY:
								    	System.out.println("Today Day=====WEDNESDAY");
								    	day="Wednesday";
								    	break;
								    case Calendar.THURSDAY:
								    	System.out.println("Today Day=====THURSDAY");
								    	day="Thursday";
								    	break;
								    case Calendar.FRIDAY:
								    	System.out.println("Today Day=====Friday");
								    	day="Friday";
								    	break;
								    case Calendar.SATURDAY:
								    	System.out.println("Today Day=====Saturday");
								    	day="Saturday";
								    	break;
								    
								}    
								
								
								
								/* String check = request.getParameter("check"); */
									SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy/MM/dd kk:mm");
								        Date date1;
								        Date date2;
								        String str;
								        String str2;
										 int flag;
								        int flag1;
								System.out.println("Check up ===="+check);
								
								if(check.equalsIgnoreCase("bloodtest")){
								System.out.println("Test......");	
							Connection con = DbConnection.getConnection();
							//PreparedStatement ps = con.prepareStatement("SELECT * FROM ct_scan WHERE department ='checkup' AND dayofweek = '"+day+"' AND email !='"+email+"' ");
							PreparedStatement ps = con.prepareStatement("SELECT * FROM ct_scan WHERE department ='bloodtest' AND dayofweek = '"+day+"' order by endtime ");
							ResultSet rs = ps.executeQuery();
							while(rs.next()){
								
								
								String pname = rs.getString("pname");
								System.out.println("Pname===="+pname);
								
							%>
							<tr>
							<td><%=rs.getString("pname")%></td>
							<td><%=rs.getString("gender")%></td>
							<td><%=rs.getString("age")%></td>
							<td><%=rs.getString("department")%></td>
							<td><%=rs.getString("starttime")%></td>
							<td><%=rs.getString("endtime")%></td>
							<td><%=rs.getString("dayofweek")%></td>
							<%
							 date1 = dateFormat.parse(rs.getString("starttime"));
					         date2 = dateFormat.parse(rs.getString("endtime"));
					         str = dateFormat.format(date1);
					         str2 = dateFormat.format(date2);
							  flag = CompareDateTime.dateDiffernce(str);
					         flag1 = CompareDateTime.dateDiffernce(str2);

					        
							if(session.getAttribute("email").equals(rs.getString("email")) && flag==-1 && flag1==1){ %>
							<td><a href="Done?id=<%=rs.getString("id") %>&pname=<%=rs.getString("pname")%>&gender=<%=rs.getString("gender")%>&age=<%=rs.getString("age")%>&starttime=<%=rs.getString("starttime")%>&endtime=<%=rs.getString("endtime")%>&dept=<%=rs.getString("department")%>&day=<%=rs.getString("dayofweek")%>" style="color: white; background: navy;">Done</a></td>
							<%} %>
							</tr>	
							<%	
							if(rs.getString("email").equals(session.getAttribute("email").toString()))
							{
								break;
							}
							}
							}
								else if(check.equalsIgnoreCase("checkup")){
									System.out.println("Test......");	
								Connection con = DbConnection.getConnection();
								//PreparedStatement ps = con.prepareStatement("SELECT * FROM ct_scan WHERE department ='checkup' AND dayofweek = '"+day+"' AND email !='"+email+"' ");
								PreparedStatement ps = con.prepareStatement("SELECT * FROM ct_scan WHERE department ='checkup' AND dayofweek = '"+day+"' order by endtime ");
								ResultSet rs = ps.executeQuery();
								while(rs.next()){
									
									
									String pname = rs.getString("pname");
									System.out.println("Pname===="+pname);
									
								%>
								<tr>
								<td><%=rs.getString("pname")%></td>
								<td><%=rs.getString("gender")%></td>
								<td><%=rs.getString("age")%></td>
								<td><%=rs.getString("department")%></td>
								<td><%=rs.getString("starttime")%></td>
								<td><%=rs.getString("endtime")%></td>
								<td><%=rs.getString("dayofweek")%></td>
								<%
								 date1 = dateFormat.parse(rs.getString("starttime"));
						         date2 = dateFormat.parse(rs.getString("endtime"));
						         str = dateFormat.format(date1);
						         str2 = dateFormat.format(date2);
								  flag = CompareDateTime.dateDiffernce(str);
						         flag1 = CompareDateTime.dateDiffernce(str2);

						        
								if(session.getAttribute("email").equals(rs.getString("email")) && flag==-1 && flag1==1){ %>
								<td><a href="Done?id=<%=rs.getString("id") %>&pname=<%=rs.getString("pname")%>&gender=<%=rs.getString("gender")%>&age=<%=rs.getString("age")%>&starttime=<%=rs.getString("starttime")%>&endtime=<%=rs.getString("endtime")%>&dept=<%=rs.getString("department")%>&day=<%=rs.getString("dayofweek")%>" style="color: white; background: navy;">Done</a></td>
								<%} %>
								</tr>	
								<%	
								if(rs.getString("email").equals(session.getAttribute("email").toString()))
								{
									break;
								}
								}
								}
								else
									if(check.equalsIgnoreCase("ctscan")){
										System.out.println("Test......");	
									Connection con = DbConnection.getConnection();
									//PreparedStatement ps = con.prepareStatement("SELECT * FROM ct_scan WHERE department ='ctscan' AND dayofweek = '"+day+"' AND email !='"+email+"'");
									PreparedStatement ps = con.prepareStatement("SELECT * FROM ct_scan WHERE department ='ctscan' AND dayofweek = '"+day+"'  order by endtime");
									ResultSet rs = ps.executeQuery();
									while(rs.next()){
										
										String pname = rs.getString("pname");
										System.out.println("Pname===="+pname);
										
									%>
									<tr>
									<td><%=rs.getString("pname")%></td>
									<td><%=rs.getString("gender")%></td>
									<td><%=rs.getString("age")%></td>
									<td><%=rs.getString("department")%></td>
									<td><%=rs.getString("starttime")%></td>
									<td><%=rs.getString("endtime")%></td>
									<td><%=rs.getString("dayofweek")%></td>
									<%
									date1 = dateFormat.parse(rs.getString("starttime"));
							         date2 = dateFormat.parse(rs.getString("endtime"));
							         str = dateFormat.format(date1);
							         str2 = dateFormat.format(date2);
									  flag = CompareDateTime.dateDiffernce(str);
							         flag1 = CompareDateTime.dateDiffernce(str2);
									if(session.getAttribute("email").equals(rs.getString("email")) && flag==-1 && flag1==1){ %>
								<td><a href="Done?id=<%=rs.getString("id") %>&pname=<%=rs.getString("pname")%>&gender=<%=rs.getString("gender")%>&age=<%=rs.getString("age")%>&starttime=<%=rs.getString("starttime")%>&endtime=<%=rs.getString("endtime")%>&dept=<%=rs.getString("department")%>&day=<%=rs.getString("dayofweek")%>" style="color: white; background: navy;">Done</a></td>
								<%} %>
									</tr>	
									<%	
									}
									}
									else
										if(check.equalsIgnoreCase("mrscan")){
											System.out.println("Test......");	
										Connection con = DbConnection.getConnection();
										//PreparedStatement ps = con.prepareStatement("SELECT * FROM ct_scan WHERE department ='mrscan' AND dayofweek = '"+day+"' AND email !='"+email+"'");
										PreparedStatement ps = con.prepareStatement("SELECT * FROM ct_scan WHERE department ='mrscan' AND dayofweek = '"+day+"'  order by endtime");
										ResultSet rs = ps.executeQuery();
										while(rs.next()){
											
											String pname = rs.getString("pname");
											System.out.println("Pname===="+pname);
											
										%>
										<tr>
										<td><%=rs.getString("pname")%></td>
										<td><%=rs.getString("gender")%></td>
										<td><%=rs.getString("age")%></td>
										<td><%=rs.getString("department")%></td>
										<td><%=rs.getString("starttime")%></td>
										<td><%=rs.getString("endtime")%></td>
										<td><%=rs.getString("dayofweek")%></td>
										<%
										date1 = dateFormat.parse(rs.getString("starttime"));
								         date2 = dateFormat.parse(rs.getString("endtime"));
								         str = dateFormat.format(date1);
								         str2 = dateFormat.format(date2);
										  flag = CompareDateTime.dateDiffernce(str);
								         flag1 = CompareDateTime.dateDiffernce(str2);
										if(session.getAttribute("email").equals(rs.getString("email")) && flag==-1 && flag1==1){ %>
								<td><a href="Done?id=<%=rs.getString("id") %>&pname=<%=rs.getString("pname")%>&gender=<%=rs.getString("gender")%>&age=<%=rs.getString("age")%>&starttime=<%=rs.getString("starttime")%>&endtime=<%=rs.getString("endtime")%>&dept=<%=rs.getString("department")%>&day=<%=rs.getString("dayofweek")%>" style="color: white; background: navy;">Done</a></td>
								<%} %>
										</tr>	
										<%	
										}
										}
										else
											if(check.equalsIgnoreCase("tcmpharmacy")){
												System.out.println("Test......");	
											Connection con = DbConnection.getConnection();
											//PreparedStatement ps = con.prepareStatement("SELECT * FROM ct_scan WHERE department ='tcmpharmacy' AND dayofweek = '"+day+"' AND email !='"+email+"'");
											PreparedStatement ps = con.prepareStatement("SELECT * FROM ct_scan WHERE department ='tcmpharmacy' AND dayofweek = '"+day+"'  order by endtime");
											ResultSet rs = ps.executeQuery();
											while(rs.next()){
												
												String pname = rs.getString("pname");
												System.out.println("Pname===="+pname);
												
											%>
											<tr>
											<td><%=rs.getString("pname")%></td>
											<td><%=rs.getString("gender")%></td>
											<td><%=rs.getString("age")%></td>
											<td><%=rs.getString("department")%></td>
											<td><%=rs.getString("starttime")%></td>
											<td><%=rs.getString("endtime")%></td>
											<td><%=rs.getString("dayofweek")%></td>
										<%
										date1 = dateFormat.parse(rs.getString("starttime"));
								         date2 = dateFormat.parse(rs.getString("endtime"));
								         str = dateFormat.format(date1);
								         str2 = dateFormat.format(date2);
										  flag = CompareDateTime.dateDiffernce(str);
								         flag1 = CompareDateTime.dateDiffernce(str2);
								        System.out.println("===================="+flag);
								        System.out.println(flag1);
										if(session.getAttribute("email").equals(rs.getString("email")) && flag==-1 && flag1==1){ %>
								<td><a href="Done?id=<%=rs.getString("id") %>&pname=<%=rs.getString("pname")%>&gender=<%=rs.getString("gender")%>&age=<%=rs.getString("age")%>&starttime=<%=rs.getString("starttime")%>&endtime=<%=rs.getString("endtime")%>&dept=<%=rs.getString("department")%>&day=<%=rs.getString("dayofweek")%>" style="color: white; background: navy;">Done</a></td>
								<%} %>
											</tr>	
											<%	
											}
											}
										
							
								%>

								</table>
	        <table  align="center" border="2" cellspacing="10" cellpadding="10">
								<tr>
								<td><input type="submit"> </td>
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
