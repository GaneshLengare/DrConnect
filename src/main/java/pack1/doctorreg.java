package pack1;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import dbconnection.DbConnection;

/**
 * Servlet implementation class PatientRegistration
 */
@WebServlet("/doctorreg")
public class doctorreg extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public doctorreg() {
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
		String fname=request.getParameter("fname");
		String mobile=request.getParameter("mobile");
		String email=request.getParameter("email");
		String pass=request.getParameter("pass");
		String speciatity=request.getParameter("speciality");
		String area=request.getParameter("area");
		
		Connection cn=DbConnection.getConnection();
		PreparedStatement stmt;
		try {
			stmt = cn.prepareStatement("INSERT INTO `dregister` (`id`, `fname`, `mobile`, `email`, `password`, `speciality`,`area`) "
					+ "VALUES (null, '"+fname+"', '"+mobile+"',  '"+email+"', '"+pass+"', '"+speciatity+"','"+area+"')");
			stmt.executeUpdate();
			RequestDispatcher rd=request.getRequestDispatcher("doctor.jsp?done=done");
			rd.forward(request,response);
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	
	}

}
