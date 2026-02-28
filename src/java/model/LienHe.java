package model;

public class LienHe {

    private int contactID;
    private String hoTen;
    private String email;
    private String tieuDe;
    private String noiDung;

    public LienHe(String hoTen, String email, String tieuDe, String noiDung) {
        this.hoTen = hoTen;
        this.email = email;
        this.tieuDe = tieuDe;
        this.noiDung = noiDung;
    }

    public int getContactID() {
        return contactID;
    }

    public void setContactID(int contactID) {
        this.contactID = contactID;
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

    public String getTieuDe() {
        return tieuDe;
    }

    public void setTieuDe(String tieuDe) {
        this.tieuDe = tieuDe;
    }

    public String getNoiDung() {
        return noiDung;
    }

    public void setNoiDung(String noiDung) {
        this.noiDung = noiDung;
    }
}
