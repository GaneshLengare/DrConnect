<!DOCTYPE html>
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

<script language="javascript">
function validation()
{

   

     if(document.getElementById("username").value == ""){
     alert("Enter email");
     document.ulogin.username.focus();
     return false;
     }
    
     if(document.getElementById("password").value == ""){
     alert("Enter Password");
     document.ulogin.password.focus();
     return false; 

     }
   
     return true;

}      
</script>
<body>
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
         <li><a href="index.jsp" >Home</a></li>
								<li><a href="patientlogin.jsp" >Patient Login</a></li>
								<li><a href="patientreg.jsp" >Patient Registration</a></li>
								<li><a href="admin.jsp" >Admin</a></li>
        </ul>
      </div>
      <div class="clr"></div>
    </div>
  </div>
  <br>
  <br>
  
  			<h2 align="center">Patient Login...! </h2>
        	
        	<form action="PatientLogin" name="HrLogin" method="post" onsubmit="return validation()" >			
	        <table  align="center" border="5" cellspacing="10" cellpadding="10">
				
				<tr>
					
					<td><strong>User Name</strong></td>
					<td><strong>:</strong></td>
					<td>
					<input type="text" name="uname" id="username" placeholder="User Name" required />
					
					</td>
				</tr>
				<tr>
					<td><strong>Password</strong></td>
					<td><strong>:</strong></td>
					<td><input  type="password" name="pass" id="password" placeholder="********" maxlength="20" required/></td>
				</tr>
				
				<tr>
					<td colspan="3" align="center"><div style="margin-right:20px">&nbsp; <input type="submit" value="Login" name="submit" /></div></td>
									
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
