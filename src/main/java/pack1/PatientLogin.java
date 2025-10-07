package pack1;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import dbconnection.DbConnection;

/**
 * Servlet implementation class PatientLogin
 */
@WebServlet("/PatientLogin")
public class PatientLogin extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public PatientLogin() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		String checkup = request.getParameter("checkup");
		HttpSession session = request.getSession();
		String pid = session.getAttribute("patientid").toString();
		Connection con = DbConnection.getConnection();
		String test = "";
		try {
			PreparedStatement ps = con.prepareStatement("select * from doctorrequest where pid=? order by id desc limit 1");
			ps.setString(1, pid );
			ResultSet rs = ps.executeQuery();
			if(rs.next())
			{
				String tes = rs.getString("t1");
				test = tes;
			}
		} catch (Exception e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		//String test = session.getAttribute("test").toString();
		 System.out.println(test);
		 System.out.println(checkup);
		 System.out.println(session.getAttribute("flag"));
		
		if(test.equals("checkup") && checkup.equals("bloodtest") && session.getAttribute("flag").equals("0"))
		{
			
			session.setAttribute("flag", "1");
			response.sendRedirect("CT_Scan.jsp?checkup="+checkup);
			
		}
		
		else if(test.equals("checkup") && checkup.equals("checkup") && session.getAttribute("flag").equals("0"))
		{
			response.sendRedirect("patienthome.jsp?depends");
		}
		else if(checkup.equals(test) || (session.getAttribute("flag").equals("1") && test.equals(checkup)))
		{
			response.sendRedirect("CT_Scan.jsp?checkup="+checkup);
		}
		
		else{
			//response.sendRedirect("patienthome.jsp?wrong");
			response.sendRedirect("CT_Scan.jsp?checkup="+checkup);
		}
		
		
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		HttpSession session = request.getSession();
		PrintWriter out = response.getWriter();
		String uname=request.getParameter("uname");
		String pass=request.getParameter("pass");
		Connection con = DbConnection.getConnection();
		try {
			Statement st = con.createStatement();
			ResultSet rs = st.executeQuery("select * from patientreg where uname='"+uname+"' and pass='"+pass+"'");
			if(rs.next())
			{
				String email=rs.getString("email");
				
				String fname=rs.getString("fname");
				String lname=rs.getString("lname");
				String age=rs.getString("age");
				String gender = rs.getString("gender");
				session.setAttribute("fname",fname);
				session.setAttribute("lname",lname);
				session.setAttribute("age", age);
				session.setAttribute("gender", gender);
				session.setAttribute("email", email);
				session.setAttribute("flag", "0");
				int uid=rs.getInt(1);
				String uid_s=String.valueOf(uid);
				session.setAttribute("patientid",uid_s);
				
			    RequestDispatcher rd=request.getRequestDispatcher("patienthome.jsp?email=correct");
				//rd.forward(request,response);
			    response.sendRedirect("patienthome1.jsp?email=correct");  

				
			}
			else
			{
				
				RequestDispatcher rd=request.getRequestDispatcher("patientlogin.jsp?login='incorrect'");
				rd.forward(request,response);
			}
		} catch (SQLException e) {
			
			e.printStackTrace();
		}

	}

}
