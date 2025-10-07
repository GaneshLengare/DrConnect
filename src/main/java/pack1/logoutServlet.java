
package pack1;

import java.io.IOException;  

import javax.servlet.ServletException;  
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;  
import javax.servlet.http.HttpServletRequest;  
import javax.servlet.http.HttpServletResponse;  
import javax.servlet.http.HttpSession;  

@WebServlet("/logoutServlet")

public class logoutServlet extends HttpServlet {  
        /**
	 * 
	 */
	private static final long serialVersionUID = 1L;
	public static String impdty = "2016";

		protected void doGet(HttpServletRequest request, HttpServletResponse response)  
                                throws ServletException, IOException {  

			HttpSession session=request.getSession();
			System.out.println("2nd session id="+session.getId());
			session.invalidate();
			session=null;
			//req.getRequestDispatcher("index.jsp").forward(req, res);
			response.sendRedirect("index.jsp");
			return;
    }  
}  