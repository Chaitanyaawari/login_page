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