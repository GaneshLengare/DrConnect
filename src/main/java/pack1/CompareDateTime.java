package pack1;
import java.text.DateFormat;
import java.util.Date;
import java.text.SimpleDateFormat;
import org.joda.time.Days;
import org.joda.time.ReadableInstant;
public class CompareDateTime {

	public static void main(String[] args)throws Exception
    {
        String date = "2017/12/20 11:50";
        String dat = "2017/12/20 12:30";
         
         String current = "2017/12/20 12:00";
        SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy/MM/dd kk:mm");
        Date date1 = dateFormat.parse(date);
        Date date2 = dateFormat.parse(dat);
        String str = dateFormat.format(date1);
        String str2 = dateFormat.format(date2);
        //System.out.println(str);
        int flag = CompareDateTime.dateDiffernce(str);
        int flag1 = CompareDateTime.dateDiffernce(str2);
        System.out.println(flag);
        System.out.println(flag1);
     
        long difference = date2.getTime() - date1.getTime();
	       float daysBetween = (difference / (1000*60*60*24));
               System.out.println(daysBetween);
                       
        
        
    }
    
    public static int dateDiffernce(String new1)throws Exception
    {
        DateFormat dateFormat = new SimpleDateFormat("yyyy/MM/dd kk:mm");
Date date = new Date();
//System.out.println(dateFormat.format(date));
  //System.out.println(new1);  
     SimpleDateFormat sdf = new SimpleDateFormat("yyyy/MM/dd kk:mm");
        Date date1 =  sdf.parse(new1);
        Date date2 =  sdf.parse(dateFormat.format(date));

        System.out.println("date1 : " + sdf.format(date1));
        System.out.println("date2 : " + sdf.format(date2));
        //System.out.println(date1.compareTo(date2));
        if (date1.compareTo(date2) > 0) {
            System.out.println("Date1 is after Date2");
        } else if (date1.compareTo(date2) < 0) {
            System.out.println("Date1 is before Date2");
        } else if (date1.compareTo(date2) == 0) {
            System.out.println("Date1 is equal to Date2");
        } else {
            System.out.println("How to get here?");
        }
        
          return date1.compareTo(date2);
        }
}

