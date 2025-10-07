package pack1;

import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.concurrent.TimeUnit;

public class CalculateTime {
	public static String calculateRemainTime(String scheduled_date){
		long diffence_in_minute=0;
	    // date format
	    SimpleDateFormat format = new SimpleDateFormat("yyyy/MM/dd hh:mm a");
	    // two dates
	    java.util.Date scheduledDate;
	    Calendar current = Calendar.getInstance();
	    java.util.Date currentDate;
	    String current_date = format.format(current.getTime());
	        try {
	            scheduledDate = format.parse(scheduled_date);
	            currentDate = format.parse(current_date);
	            long diffInMillies = scheduledDate.getTime() - currentDate.getTime();
	             diffence_in_minute = TimeUnit.MINUTES.convert(diffInMillies,TimeUnit.MILLISECONDS);
	            System.out.println("================"+diffence_in_minute);
	        } catch (Exception e) {
	            e.printStackTrace();
	        }
			return diffence_in_minute+" min";
	}
	
	
	public static void main(String[] args) {
	String ss=	calculateRemainTime("2017/11/15 05:22 PM");
	System.out.println(ss);
	}
}

