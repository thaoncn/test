/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Model;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
/**
 *
 * @author WINDOWS 11
 */
public class SanPhamDAO {
    Connection cnn = null;
    PreparedStatement ps=null;
    public List<SanPham> getAll() throws SQLException{
        if(cnn==null){
            cnn=new dbConnection().getConnection();
        }
        String sql = "SELECT * FROM sanpham";
        ps=cnn.prepareStatement(sql);
        ResultSet rs = ps.executeQuery();
        List<SanPham> pList = new ArrayList<>();
        while(rs.next()){
            SanPham p = new SanPham();
            p.setMa(rs.getInt("Ma"));
            p.setTen(rs.getString("Ten"));
            p.setThongSoKT(rs.getString("ThongSoKT"));
            p.setGia(rs.getLong("Gia"));
            p.setLoai(rs.getString("Loai"));
            pList.add(p);
        }
        return pList;
    }
    public SanPham getByID(int Ma) throws SQLException{
        if(cnn==null){
            cnn=new dbConnection().getConnection();
        }
        String sql ="SELECT * FROM sanpham WHERE Ma=?";
        ps=cnn.prepareStatement(sql);
        ps.setInt(1, Ma);
        ResultSet rs = ps.executeQuery();
        if(rs.next()){
            SanPham p = new SanPham();
            p.setMa(rs.getInt("Ma"));
            p.setTen(rs.getString("Ten"));
            p.setThongSoKT(rs.getString("ThongSoKT"));
            p.setGia(rs.getLong("Gia"));
            p.setLoai(rs.getString("Loai"));
            return p;
        }
        return null;
    }
    public boolean add(SanPham p) throws SQLException{
        if(cnn==null){
            cnn=new dbConnection().getConnection();
        }
        String sql = "INSERT INTO sanpham(Ma, Ten, ThongSoKT, Gia, Loai) VALUES (?,?,?,?,?)";
        ps=cnn.prepareStatement(sql);
        ps.setInt(1, p.getMa());
        ps.setString(2, p.getTen());
        ps.setString(3, p.getThongSoKT());
        ps.setLong(4, p.getGia());
        ps.setString(5, p.getLoai());
        return ps.executeUpdate()>0;
    }
    public boolean delete(int Ma) throws SQLException{
        if(cnn==null){
            cnn=new dbConnection().getConnection();
        }
        String sql="DELETE FROM sanpham WHERE Ma=?";
        ps=cnn.prepareStatement(sql);
        ps.setInt(1, Ma);
        return ps.executeUpdate()>0;
    }
    public boolean update(SanPham p) throws SQLException{
        if(cnn==null){
           cnn=new dbConnection().getConnection();
    }
        String sql="UPDATE sanpham SET Ten=?,ThongSoKT=?,Gia=?,Loai=? WHERE Ma=?";
        ps=cnn.prepareStatement(sql);
       
        ps.setString(1, p.getTen());
        ps.setString(2, p.getThongSoKT());
        ps.setLong(3, p.getGia());
        ps.setString(4, p.getLoai());
        ps.setInt(5, p.getMa());
        return ps.executeUpdate()>0;
    }
}
