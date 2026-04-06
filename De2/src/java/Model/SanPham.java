/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Model;

/**
 *
 * @author WINDOWS 11
 */
public class SanPham {
    private int Ma;
    private String Ten;
    private String ThongSoKT;
    private long Gia;
    private String Loai;

    public SanPham() {
    }

    public SanPham(int Ma, String Ten, String ThongSoKT, long Gia, String Loai) {
        this.Ma = Ma;
        this.Ten = Ten;
        this.ThongSoKT = ThongSoKT;
        this.Gia = Gia;
        this.Loai = Loai;
    }

    public SanPham(String Ten, String ThongSoKT, long Gia, String Loai) {
        this.Ten = Ten;
        this.ThongSoKT = ThongSoKT;
        this.Gia = Gia;
        this.Loai = Loai;
    }

    public int getMa() {
        return Ma;
    }

    public void setMa(int Ma) {
        this.Ma = Ma;
    }

    public String getTen() {
        return Ten;
    }

    public void setTen(String Ten) {
        this.Ten = Ten;
    }

    public String getThongSoKT() {
        return ThongSoKT;
    }

    public void setThongSoKT(String ThongSoKT) {
        this.ThongSoKT = ThongSoKT;
    }

    public long getGia() {
        return Gia;
    }

    public void setGia(long Gia) {
        this.Gia = Gia;
    }

    public String getLoai() {
        return Loai;
    }

    public void setLoai(String Loai) {
        this.Loai = Loai;
    }
    
}
