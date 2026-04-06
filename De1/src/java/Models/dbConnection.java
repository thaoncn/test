/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Models;
import java.sql.*;
/**
 *
 * @author WINDOWS 11
 */
public class dbConnection {
    public Connection getConnection(){
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            String cnString = "jdbc:mysql://localhost:3306/qlnhanvien";
            return DriverManager.getConnection(cnString,"root","");
        } catch (Exception e) {
            return null;
        }
    }
}
