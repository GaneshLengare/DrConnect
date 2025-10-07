package pack1;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import dbconnection.DbConnection;

/**
 * Servlet implementation class admin
 */
@WebServlet("/admin")
public class admin extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public admin() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {


		String uname=request.getParameter("uname");
		String pass=request.getParameter("pass");
		String department=request.getParameter("checkup");
		System.out.println(uname);
		System.out.println(pass);
		
		try {
			Connection con = DbConnection.getConnection();
			PreparedStatement ps = con.prepareStatement("select * from admin where username=? and password=?");
			ps.setString(1, uname);
			ps.setString(2, pass);
			ResultSet rs = ps.executeQuery();
			HttpSession session = request.getSession();
			if(rs.next())
			{
				session.setAttribute("department", department);
				response.sendRedirect("adminhome.jsp");
				
			}
			else
			{
				response.sendRedirect("admin.jsp?fail");
			}
			
		} catch (Exception e) {
			e.printStackTrace();
		}
		
	}
public static String GetTest(String disease)throws Exception
{
	String test="";
	Connection con = DbConnection.getConnection();
	PreparedStatement ps = con.prepareStatement("select * from datainfo where disease=?");
	ps.setString(1, disease);
	ResultSet rs = ps.executeQuery();
	if(rs.next())
	{
		test = rs.getString("test");
	}
	return test;
}


public static String GetSpecialist(String disease)throws Exception
{
	String specialist="";
	Connection con = DbConnection.getConnection();
	PreparedStatement ps = con.prepareStatement("select * from specialist where Disease=?");
	ps.setString(1, disease);
	ResultSet rs = ps.executeQuery();
	if(rs.next())
	{
		specialist = rs.getString("Specialist");
	}
	return specialist;
}
}
