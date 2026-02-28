package model;

import java.math.BigDecimal;
import java.sql.Timestamp; // Hoặc java.util.Date tùy vào kiểu dữ liệu của bạn

// Model này khớp với các cột trong bảng lichsuthanhtoan của bạn
public class LichSuThanhToan {

    private int id;
    private String maDonHang;
    private String tenKhachHang;
    private String email;
    private String tenSanPham; // Đổi từ "tenanpham"
    private int soLuong;
    private BigDecimal donGia; // Đổi từ "dongia"
    private BigDecimal tongTien; // Đổi từ "tongtien"
    private Timestamp ngayThanhToan; // Đổi từ "ngaythanhtoan"

    // (Thêm constructor rỗng)
    public LichSuThanhToan() {
    }

    // (Thêm constructor đầy đủ - tùy chọn)
    public LichSuThanhToan(int id, String maDonHang, String tenKhachHang, String email, String tenSanPham, int soLuong, BigDecimal donGia, BigDecimal tongTien, Timestamp ngayThanhToan) {
        this.id = id;
        this.maDonHang = maDonHang;
        this.tenKhachHang = tenKhachHang;
        this.email = email;
        this.tenSanPham = tenSanPham;
        this.soLuong = soLuong;
        this.donGia = donGia;
        this.tongTien = tongTien;
        this.ngayThanhToan = ngayThanhToan;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getMaDonHang() {
        return maDonHang;
    }

    public void setMaDonHang(String maDonHang) {
        this.maDonHang = maDonHang;
    }

    public String getTenKhachHang() {
        return tenKhachHang;
    }

    public void setTenKhachHang(String tenKhachHang) {
        this.tenKhachHang = tenKhachHang;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getTenSanPham() {
        return tenSanPham;
    }

    public void setTenSanPham(String tenSanPham) {
        this.tenSanPham = tenSanPham;
    }

    public int getSoLuong() {
        return soLuong;
    }

    public void setSoLuong(int soLuong) {
        this.soLuong = soLuong;
    }

    public BigDecimal getDonGia() {
        return donGia;
    }

    public void setDonGia(BigDecimal donGia) {
        this.donGia = donGia;
    }

    public BigDecimal getTongTien() {
        return tongTien;
    }

    public void setTongTien(BigDecimal tongTien) {
        this.tongTien = tongTien;
    }

    public Timestamp getNgayThanhToan() {
        return ngayThanhToan;
    }

    public void setNgayThanhToan(Timestamp ngayThanhToan) {
        this.ngayThanhToan = ngayThanhToan;
    }
    
    
}