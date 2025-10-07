package pack1;

import java.io.BufferedReader;
import java.io.File;
import java.io.FileReader;
import java.io.IOException;
import java.io.UnsupportedEncodingException;
import java.net.URLDecoder;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.text.DateFormat;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.Date;
import java.util.Random;

import javax.servlet.ServletContext;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;



import com.mysql.jdbc.Connection;

import dbconnection.DbConnection;

/**
 * Servlet implementation class Done
 */
@WebServlet("/Done")
public class Done extends HttpServlet {
	private static final long serialVersionUID = 1L;
	int diff;
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Done() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		
		String pname = request.getParameter("pname");
		String gender = request.getParameter("gender");
		String age = request.getParameter("age");
		String department = request.getParameter("dept");
		String starttime = request.getParameter("starttime");
		String endtime = request.getParameter("endtime");
		String day = request.getParameter("day");
		String id = request.getParameter("id");
		System.out.println(id);
		
		DateFormat dateFormat = new SimpleDateFormat("yyyy/MM/dd hh:mm a");
		Date date = new Date();
		String currenttime = dateFormat.format(date);
		
		/*try {
			String nm=getPath();			
			nm=nm.replace(".metadata\\.plugins\\org.eclipse.wst.server.core\\tmp0\\wtpwebapps\\", "");
			System.out.println("1111 "+nm);
			Random_Forest forest = new Random_Forest();
			forest.randomFores(nm,pname,department,starttime,endtime,day);
		
			
		} catch (Exception e1) {
			e1.printStackTrace();
		}*/
		try{
			
			Connection con = (Connection) DbConnection.getConnection();
			
			PreparedStatement ps = con.prepareStatement("delete from ct_scan where id=?");
			ps.setString(1, id);
			ps.executeUpdate();
			
			/*PreparedStatement pp= con.prepareStatement("select * from ct_scan where department=? and dayofweek=? limit 1");
			pp.setString(1, department);
			pp.setString(2, day);
			
			ResultSet rp=pp.executeQuery();
			if(rp.next())
			{
				String oldendtime=rp.getString("endtime");
				 diff=TimeDifference(currenttime, endtime);
			}*/
			
			diff=TimeDifference(currenttime, endtime);
			
			if (diff < 0) {
				PreparedStatement ps1 = con.prepareStatement("select * from ct_scan where department=? and dayofweek=?");
				ps1.setString(1, department);
				ps1.setString(2, day);
				ResultSet rs1 = ps1.executeQuery();
				while (rs1.next()) {
					String newid = rs1.getString("id");
					String oldendtime = rs1.getString("endtime");

					Calendar cal = Calendar.getInstance();
					Date date1 = dateFormat.parse(oldendtime);
					cal.setTime(date1);
					cal.add(Calendar.MINUTE, diff);
					String newTime = dateFormat.format(cal.getTime());

					PreparedStatement ps2 = con.prepareStatement("update ct_scan set endtime=? where id=?");
					ps2.setString(1, newTime);
					ps2.setString(2, newid);
					ps2.executeUpdate();

				}
			}
			response.sendRedirect("viewstatus.jsp?check="+department);
			
		}catch (Exception e) {
			e.printStackTrace();
		}
	
	}


public int TimeDifference(String time1,String time2) throws ParseException
{
	SimpleDateFormat format = new SimpleDateFormat("yyyy/MM/dd hh:mm a");
	Date date1 = format.parse(time1);
	Date date2 = format.parse(time2);
	long difference = date1.getTime() - date2.getTime(); 
	
	System.out.println("time1==== "+time1);
	System.out.println("time2===="+time2);
	int diff=(int) (difference/(60 * 1000) % 60);
	//System.out.println("DIff==== "+diff);
	return diff;
}



	  
public String getPath() throws UnsupportedEncodingException {
	String path = this.getClass().getClassLoader().getResource("").getPath();
	String fullPath = URLDecoder.decode(path, "UTF-8");
	String pathArr[] = fullPath.split("/WEB-INF/classes/");
	//System.out.println("1"+fullPath);
	//System.out.println("2"+pathArr[0]);
	fullPath = pathArr[0];
	String reponsePath = "";
	// to read a file from webcontent
	reponsePath = new File(fullPath).getPath() + File.separatorChar;
	reponsePath=reponsePath.replace("build\\classes","");
	return reponsePath;
	}


}

