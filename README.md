login.html = > 
 <!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Login Page</title>
</head>
<body style="margin:0; padding:0; font-family:Arial, sans-serif; background:linear-gradient(135deg, #667eea, #764ba2); height:100vh; display:flex; justify-content:center; align-items:center;">

     <form action="loginprocess.jsp" method="post">
        <div id="container1" 
         style="background:white;
                width:40%;
                min-width:320px;
                padding:30px;
                border-radius:12px;
                box-shadow:0px 10px 25px rgba(0,0,0,0.2);
                text-align:center;">

        <h2 style="color:#764ba2; margin-bottom:25px; font-size:28px;">
            Welcome, User
        </h2>

        <p style="margin-bottom:15px;">
            <input type="text" name="fname" placeholder="Enter Username"
                   style="width:90%;
                          padding:10px;
                          border-radius:6px;
                          border:1px solid #ccc;
                          font-size:16px;">
        </p>

        <p style="margin-bottom:20px;">
            <input type="password" name="fpass" placeholder="Enter Password"
                   style="width:90%;
                          padding:10px;
                          border-radius:6px;
                          border:1px solid #ccc;
                          font-size:16px;">
        </p>

        <input type="submit" value="Login"
               style="width:95%;
                      padding:10px;
                      background:#667eea;
                      color:white;
                      border:none;
                      border-radius:6px;
                      font-size:16px;
                      cursor:pointer;
                      margin-bottom:15px;">

        <p style="font-size:14px;">
            Don’t have an account?
            <a href="registration.jsp" 
               style="color:#667eea; text-decoration:none; font-weight:bold;">
                Register here
            </a>
        </p>

    </div>
     </form>

</body>
</html>


 login process.jsp= >


 <%@page import="java.io.PrintWriter"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.Connection"%>
<% 
 

 

String name = request.getParameter("fname");
String pass = request.getParameter("fpass");

try
{
	  Class.forName("oracle.jdbc.driver.OracleDriver");
	  
	  Connection c = DriverManager.getConnection
			  ("jdbc:oracle:thin:@localhost:1521:xe","system","system");
	  
	  PreparedStatement ps = c.prepareStatement("select * from login where name=? and  password=?");
	  ps.setString(1, name);
	  ps.setString(2, pass);
	  
	 ResultSet rs = ps.executeQuery();
	  
	  if(rs.next())
	  {
		  response.sendRedirect("welcome.jsp");
	  }
	  else
	  {
		  RequestDispatcher rd = request.getRequestDispatcher("error.jsp");
		  rd.include(request, response);
	  }
	    
}
catch (Exception e)
{
	out.println(e);
}

%>


registration.jsp = >


 <%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Registration</title>
</head>

<body style="
margin:0;
height:100vh;
display:flex;
justify-content:center;
align-items:center;
font-family:Arial, sans-serif;
background:linear-gradient(135deg,#43cea2,#185a9d);
">

<form action="registrationprocess.jsp" method="post"
      style="
      background:white;
      padding:30px;
      width:380px;
      border-radius:12px;
      box-shadow:0 10px 25px rgba(0,0,0,0.2);
      ">

<h2 style="text-align:center; color:#185a9d; margin-bottom:20px;">
Registration Form
</h2>

<input type="text" name="fname" placeholder="Enter your name"
style="width:100%; padding:10px; margin-bottom:12px;
border:1px solid #ccc; border-radius:6px;">

<input type="password" name="fpass" placeholder="Enter password"
style="width:100%; padding:10px; margin-bottom:12px;
border:1px solid #ccc; border-radius:6px;">

<input type="text" name="femail" placeholder="Enter email"
style="width:100%; padding:10px; margin-bottom:12px;
border:1px solid #ccc; border-radius:6px;">

<input type="text" name="fage" placeholder="Enter age"
style="width:100%; padding:10px; margin-bottom:12px;
border:1px solid #ccc; border-radius:6px;">

<input type="text" name="fbranch" placeholder="Enter branch"
style="width:100%; padding:10px; margin-bottom:20px;
border:1px solid #ccc; border-radius:6px;">

<input type="submit" value="Register"
style="
width:100%;
padding:10px;
background:#43cea2;
color:white;
border:none;
border-radius:6px;
font-size:16px;
cursor:pointer;
">

</form>

</body>
</html>


 registrationprocess.jsp = >

  <%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.Connection"%>
<% 
 
   String name = request.getParameter("fname");
   String pass = request.getParameter("fpass");
   String email = request.getParameter("femail");
   String age = request.getParameter("fage");
   String branch = request.getParameter("fbranch");
   
   try
   {
	  Class.forName("oracle.jdbc.driver.OracleDriver");
	  
	  Connection c = DriverManager.getConnection
			  ("jdbc:oracle:thin:@localhost:1521:xe","system","system");
	  
	  PreparedStatement ps = c.prepareStatement("insert into login values(?,?,?,?,?)");
	  ps.setString(1, name);
	  ps.setString(2, pass);
	  ps.setString(3, email);
	  ps.setString(4, age);
	  ps.setString(5, branch);
	  
	  int a = ps.executeUpdate();
	  
	  if(a>0)
	  {
		  out.println("registration completed sucessfully..!!");
		  out.println("<a href='login.html'>go to login page..</a>" );
		  
	  }
	  else
	  {
		  out.println("<h3 style='color:red;'>something went wrong..?</h3>");
	  }
	  
	  
   }
   catch(Exception e)
   {
	   out.println(e);
   }
 
 %>
 
     welcome.jsp => 

      <%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Welcome</title>
</head>

<body bgcolor="#f2f2f2">

<center>
    <br><br><br><br>

    <table border="0" width="50%" bgcolor="white" cellpadding="20">
        <tr>
            <td align="center">
                <h2 style="color:blue;">
                    Hi, welcome to my website..!!
                </h2>

                <p style="color:gray;">
                    Your registration was successful.
                </p>
            </td>
        </tr>
    </table>
    
    <a href="login.html">go to login page</a>
</center>



</body>
</html>



 error.jsp = >

  <%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Error</title>
</head>

<body bgcolor="#ffe6e6">

<center>
    <br><br><br>

    <table width="50%" bgcolor="white" cellpadding="20">
        <tr>
            <td align="center">
                <h2 style="color:red;">
                    ❌ Error Occurred
                </h2>

                <p style="color:red;">
                   Invalid UserName And Password . Please try again.
                </p>

                <br>
 
            </td>
        </tr>
    </table>
    <a href="login.html">go to login page</a>
</center>

</body>
</html>
 
