package pack1;


import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;



import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import dbconnection.DbConnection;

/**
 * Servlet implementation class emergencyresponse
 */
@WebServlet("/request")
public class Request extends HttpServlet {
	private static final long serialVersionUID = 1L;
	String newTime,newTime1,newTime2;
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Request() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String uid = request.getParameter("uid");
		String did = request.getParameter("did");
		String disease = request.getParameter("disease");
		HttpSession session = request.getSession();
		try{
			
			Connection con = DbConnection.getConnection();
				 PreparedStatement pss = con.prepareStatement("INSERT INTO `doctorrequest`(`id`, `pid`,`did`, `disease`,`area`) VALUES "
								+ "(null,'"+uid+"','"+did+"','"+disease+"','"+session.getAttribute("area")+"')");
					int r1 = pss.executeUpdate();
					System.out.println("r1"+r1);
					if(r1>0)
					{
						response.sendRedirect("patienthome1.jsp?done='done'");	
					}
					else{
				        
						response.sendRedirect("patienthome1.jsp");
						}
				
			}
			catch (Exception e) {
			e.printStackTrace();
		}
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
	}
	
	
	
}
