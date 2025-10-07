package pack1;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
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
 * Servlet implementation class doctologin
 */
@WebServlet("/doctologin")
public class doctologin extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public doctologin() {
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

		HttpSession session = request.getSession();
		PrintWriter out = response.getWriter();
		String uname=request.getParameter("uname");
		String pass=request.getParameter("pass");
		Connection con = DbConnection.getConnection();
		try {
			Statement st = con.createStatement();
			ResultSet rs = st.executeQuery("select * from dregister where email='"+uname+"' and password='"+pass+"'");
			if(rs.next())
			{
				String email=rs.getString("email");
				
				String fname=rs.getString("fname");
				//String lname=rs.getString("lname");
				//String age=rs.getString("age");
				String area=rs.getString("area");
				//String gender = rs.getString("gender");
				session.setAttribute("fname",fname);
				//session.setAttribute("lname",lname);
				//session.setAttribute("age", age);
				//session.setAttribute("gender", gender);
				session.setAttribute("email", email);
				session.setAttribute("area", area);
				session.setAttribute("flag", "0");
				int uid=rs.getInt(1);
				String uid_s=String.valueOf(uid);
				session.setAttribute("doctorid",uid_s);
				
			    //RequestDispatcher rd=request.getRequestDispatcher("patienthome.jsp?email=correct");
				//rd.forward(request,response);
			    response.sendRedirect("doctorhome.jsp?email=correct");  

				
			}
			else
			{
				
				RequestDispatcher rd=request.getRequestDispatcher("doctor.jsp?login='incorrect'");
				rd.forward(request,response);
			}
		} catch (SQLException e) {
			
			e.printStackTrace();
		}

	}

}
