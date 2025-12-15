/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package loadstar.ConnectorClasses;
import java.sql.*;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 *
 * @author Nimanatha
 */
public class JConnection {
   public java.sql.Connection con;
   public PreparedStatement pst;
   public PreparedStatement pst1;
   public ResultSet rs;
    
    public void connect(){
       
      
       try {
           Class.forName("com.mysql.cj.jdbc.Driver");
       } catch (ClassNotFoundException ex) {
           Logger.getLogger(JConnection.class.getName()).log(Level.SEVERE, null, ex);
       }
       try {
           con = DriverManager.getConnection("jdbc:mysql://localhost/loadstar", "root", "");
       } catch (SQLException ex) {
           Logger.getLogger(JConnection.class.getName()).log(Level.SEVERE, null, ex);
       }
      
       
    
    }
}

    

