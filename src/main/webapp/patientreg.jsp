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

   

     if(document.getElementById("fname").value == ""){
     alert("Enter Correct FirstName");
     document.addnewuser.fname.focus();
     return false;
     }
    ///////password 

    if(document.getElementById("lname").value == ""){
     alert("Enter LastName");
     document.addnewuser.lname.focus();
     return false; 

     }
    if(document.getElementById("gender").value == "0"){
        document.addnewuser.gender.focus();
       alert("Please select gender");
       return false; 
    }
     
    
     if(document.getElementById("contactNo").value == ""){
         alert("Enter ContactNumber");
         document.addnewuser.contactNo.focus();
         return false; 

         }
     if(document.getElementById("email").value == ""){
         alert("Enter Email");
         document.addnewuser.email.focus();
         return false; 

         }
     
     if(document.getElementById("password").value == ""){
     alert("Enter Password");
     document.addnewuser.password.focus();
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
  
  
  				<h2 align="center">Patient Registration Form...! </h2>
        	
        	<form action="PatientRegistration" name="uRegi" method="post" onsubmit="return Regvalidation()">
			 
	        <table  align="center" border="5" cellspacing="10" cellpadding="10">
				<tr>
					<td><strong>First Name</strong></td>
					<td>
					<input type="text" name="fname" id="fname" placeholder="first name" maxlength="10" required/>
					
					<td><strong>Last Name</strong></td>
					<td><input type="text" name="lname" id="lname" placeholder="last name" maxlength="20" required/></td>
				
					
					<td><strong>Gender</strong></td>
					<td><select name="gender" id="gender" required>
					<option value=default>-----Select Gender------</option>
					<option name="male" value="Male">Male</option>
					<option name="female" value="FeMale">FeMale</option>
					</select></td>
				</tr>
				
				<tr>
					
					<td><strong>Contact No.</strong></td>
					<td><input type="text" name="cno" pattern="[7|8|9][0-9]{9}" id="contactNo" placeholder="1234567890" maxlength="10" required /></td>
			
					<td><strong>Email</strong></td>
					<td><input type="email" name="email" id="email" placeholder="abc@gmail.com" maxlength="50" required/></td>
				
					<td><strong>Age</strong></td>
					<td><input type="number" name="age"  maxlength="20" required/></td>
				</tr>
				<tr>
					<td><strong>Address</strong></td>
					<td><input type="text" name="add"  maxlength="20" required/></td>
				
					<td><strong>Blood Group</strong></td>
					<td><input type="text" name="bg"  maxlength="20" required/></td>
				
					<td><strong>User Name</strong></td>
					<td><input type="text" name="uname" id="passwords"  maxlength="20" required/></td>
				</tr>
				<tr>
					<td><strong>Account Number</strong></td>
					<td><input type="text" name="accno" id="accno"   required/></td>
				
					<td><strong>Amount</strong></td>
					<td><input type="number" name="amount" id="amount"  required/></td>
				
					<td><strong>Password</strong></td>
					<td><input type="password" name="pass" id="passwords"  maxlength="20" required/></td>
				
				</tr>
				<tr>
					<td><input type="submit" value="Register" name="submit" /></div></td>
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
