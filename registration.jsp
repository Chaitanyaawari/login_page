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
 