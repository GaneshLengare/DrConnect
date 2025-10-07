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
@WebServlet("/PatientRegistration")
public class PatientRegistration extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public PatientRegistration() {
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
		String lname=request.getParameter("lname");
		String gender=request.getParameter("gender");
		String cno=request.getParameter("cno");
		
		String email=request.getParameter("email");
		String age=request.getParameter("age");
		String add=request.getParameter("add");
		String bg=request.getParameter("bg");
		String uname=request.getParameter("uname");
		String pass=request.getParameter("pass");
		String accno=request.getParameter("accno");
		String amount=request.getParameter("amount");
		Connection cn=DbConnection.getConnection();
		PreparedStatement stmt;
		try {
			stmt = cn.prepareStatement("INSERT INTO `patientreg` (`uid`, `fname`, `lname`, `gender`, `cno`, `email`, `age`,`add`,`bgroup`, `uname`, `pass`, `accno`, `amount`) "
					+ "VALUES (null, '"+fname+"', '"+lname+"', '"+gender+"', '"+cno+"',  '"+email+"', '"+age+"', '"+add+"', '"+bg+"', '"+uname+"', '"+pass+"', '"+accno+"', '"+amount+"')");
			stmt.executeUpdate();
			RequestDispatcher rd=request.getRequestDispatcher("patientlogin.jsp?done=done");
			rd.forward(request,response);
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	
	}

}
