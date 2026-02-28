package model;

import java.math.BigDecimal;

public class SanPham {

    private int productID;
    private int detailID;
    private String tenSanPham;
    private BigDecimal gia;
    private String hinhAnh;
    private String moTa;

    public SanPham(int productID, int detailID, String tenSanPham, BigDecimal gia, String hinhAnh) {
        this.productID = productID;
        this.detailID = detailID;
        this.tenSanPham = tenSanPham;
        this.gia = gia;
        this.hinhAnh = hinhAnh;
    }

    public SanPham(int productID, int detailID, String tenSanPham, BigDecimal gia, String hinhAnh, String moTa) {
        this.productID = productID;
        this.detailID = detailID;
        this.tenSanPham = tenSanPham;
        this.gia = gia;
        this.hinhAnh = hinhAnh;
        this.moTa = moTa;
    }

    public String getMoTa() {
        return moTa;
    }

    public void setMoTa(String moTa) {
        this.moTa = moTa;
    }

    public int getProductID() {
        return productID;
    }

    public void setProductID(int productID) {
        this.productID = productID;
    }

    public int getDetailID() {
        return detailID;
    }

    public void setDetailID(int detailID) {
        this.detailID = detailID;
    }

    public String getTenSanPham() {
        return tenSanPham;
    }

    public void setTenSanPham(String tenSanPham) {
        this.tenSanPham = tenSanPham;
    }

    public BigDecimal getGia() {
        return gia;
    }

    public void setGia(BigDecimal gia) {
        this.gia = gia;
    }

    public String getHinhAnh() {
        return hinhAnh;
    }

    public void setHinhAnh(String hinhAnh) {
        this.hinhAnh = hinhAnh;
    }
}
