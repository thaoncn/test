/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Models;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
/**
 *
 * @author WINDOWS 11
 */
public class NhanVienDAO {
    Connection cnn = null;
    PreparedStatement ps = null;
    public List<NhanVien> getAll() throws SQLException{
        if(cnn==null){
            cnn=new dbConnection().getConnection();
        }
        String sql="SELECT * FROM nhanvien";
        ps=cnn.prepareStatement(sql);
        ResultSet rs = ps.executeQuery();
        List<NhanVien> pList = new ArrayList<>();
        while(rs.next()){
            NhanVien p = new NhanVien();
            p.setMaNV(rs.getInt("MaNV"));
            p.setHoTen(rs.getString("HoTen"));
            p.setNgaySinh(rs.getDate("NgaySinh"));
            p.setGioiTinh(rs.getBoolean("GioiTinh"));
            p.setDienThoai(rs.getString("DienThoai"));
            pList.add(p);
        }
        return pList;
    }
    public NhanVien getByID(int MaNV) throws SQLException{
        if(cnn==null){
            cnn=new dbConnection().getConnection();
        }
        String sql="SELECT * FROM nhanvien WHERE MaNV=?";
        ps=cnn.prepareStatement(sql);
        ps.setInt(1, MaNV);
        ResultSet rs = ps.executeQuery();
        if(rs.next()){
            NhanVien p = new NhanVien();
            p.setMaNV(rs.getInt("MaNV"));
            p.setHoTen(rs.getString("HoTen"));
            p.setNgaySinh(rs.getDate("NgaySinh"));
            p.setGioiTinh(rs.getBoolean("GioiTinh"));
            p.setDienThoai(rs.getString("DienThoai"));
            return p;
        }
        return null;
    }
    public boolean add(NhanVien p) throws SQLException{
        if(cnn==null){
            cnn=new dbConnection().getConnection();
        }
        String sql ="INSERT INTO nhanvien(MaNV, HoTen, NgaySinh, GioiTinh, DienThoai) VALUES (?,?,?,?,?)";
        ps=cnn.prepareStatement(sql);
        ps.setInt(1, p.getMaNV());
        ps.setString(2, p.getHoTen());
        ps.setDate(3, p.getNgaySinh());
        ps.setBoolean(4, p.isGioiTinh());
        ps.setString(5, p.getDienThoai());
        return ps.executeUpdate()>0;
    }
    public boolean delete(int MaNV) throws SQLException{
        if(cnn==null){
            cnn=new dbConnection().getConnection();
        }
        String sql = "DELETE FROM nhanvien WHERE MaNV=?";
        ps=cnn.prepareStatement(sql);
        ps.setInt(1, MaNV);
        return ps.executeUpdate()>0;
    }
    public boolean update(NhanVien p) throws SQLException{
        if(cnn==null){
            cnn=new dbConnection().getConnection();
        }
        String sql = "UPDATE nhanvien SET HoTen=?,NgaySinh=?,GioiTinh=?,DienThoai=? WHERE MaNV=?";
        ps=cnn.prepareStatement(sql);
        ps.setString(1, p.getHoTen());
        ps.setDate(2, p.getNgaySinh());
        ps.setBoolean(3, p.isGioiTinh());
        ps.setString(4, p.getDienThoai());
        ps.setInt(5, p.getMaNV());
        return ps.executeUpdate()>0;
    }
}
