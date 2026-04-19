package model;

public class NguoiDung {

    private int userID;
    private String hoTen;
    private String email;
    private String soDienThoai;
    private String diaChiChinh;
    private String passwordHash;
    private int role;

    public NguoiDung() {
    }

    public NguoiDung(String hoTen, String email, String soDienThoai, String diaChiChinh, String passwordHash, int role) {
        this.hoTen = hoTen;
        this.email = email;
        this.soDienThoai = soDienThoai;
        this.diaChiChinh = diaChiChinh;
        this.passwordHash = passwordHash;
        this.role = role;
    }

    public int getUserID() {
        return userID;
    }

    public void setUserID(int userID) {
        this.userID = userID;
    }

    public String getHoTen() {
        return hoTen;
    }

    public void setHoTen(String hoTen) {
        this.hoTen = hoTen;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getSoDienThoai() {
        return soDienThoai;
    }

    public void setSoDienThoai(String soDienThoai) {
        this.soDienThoai = soDienThoai;
    }

    public String getDiaChiChinh() {
        return diaChiChinh;
    }

    public void setDiaChiChinh(String diaChiChinh) {
        this.diaChiChinh = diaChiChinh;
    }

    public String getPasswordHash() {
        return passwordHash;
    }

    public void setPasswordHash(String passwordHash) {
        this.passwordHash = passwordHash;
    }

    public int getRole() {
        return role;
    }

    public void setRole(int role) {
        this.role = role;
    }

    public boolean isAdmin() {
        return role == 1;
    }

    public boolean isUser() {
        return role == 0;
    }
}
