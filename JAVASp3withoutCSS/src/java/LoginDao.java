
//import com.sun.jdi.connect.spi.Connection;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class LoginDao {
    
    public boolean check(String uname, String upass){
    
        String sql = "select * from loginData where uname=? and upass=?";
        String url = "jdbc:mysql://localhost:3306/learning?useSSl=false&serverTimezone=UTC";
        String username = "root";
        String password = "root";
        try{
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection(url, username, password);
        PreparedStatement st = con.prepareStatement(sql);
        st.setString(1, uname);
        st.setString(2, upass);
        ResultSet rs = st.executeQuery();
        if(rs.next()){
            return true;
        }
        
        }catch(Exception e){
            e.printStackTrace();
        }
    return false;
    }

    
    // ✅ SIGNUP METHOD (ADD THIS)
    public boolean register(String uname, String upass){

        String url = "jdbc:mysql://localhost:3306/learning?useSSL=false&serverTimezone=UTC";
        String username = "root";
        String password = "root";

        try{
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(url, username, password);

            // 🔍 Check if user already exists
            PreparedStatement check = con.prepareStatement(
                "select * from loginData where uname=?");
            check.setString(1, uname);
            ResultSet rs = check.executeQuery();

            if(rs.next()){
                return false; // user already exists
            }

            // ✅ Insert new user
            PreparedStatement st = con.prepareStatement(
                "insert into loginData(uname, upass) values(?, ?)");
            st.setString(1, uname);
            st.setString(2, upass);

            int i = st.executeUpdate();

            if(i > 0){
                return true;
            }

        }catch(Exception e){
            e.printStackTrace();
        }

        return false;
    }
}
