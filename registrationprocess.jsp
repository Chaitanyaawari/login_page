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
 
     