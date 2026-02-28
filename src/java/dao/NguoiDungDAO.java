package dao;

import database.DBContext;
import model.NguoiDung;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class NguoiDungDAO {

    Connection conn = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    // ✅ Kiểm tra email tồn tại
    public boolean checkUserExists(String email) throws SQLException {
        String query = "SELECT * FROM nguoidung WHERE Email = ?";
        try {
            conn = new DBContext().getConnection();
            ps = conn.prepareStatement(query);
            ps.setString(1, email);
            rs = ps.executeQuery();
            return rs.next();
        } catch (SQLException e) {
            System.err.println("❌ LỖI checkUserExists: " + e.getMessage());
            throw e;
        } finally {
            closeAll();
        }
    }

    // ✅ Đăng ký tài khoản mới (mặc định role = 0 - user)
    public boolean registerUser(NguoiDung user) throws SQLException {
        String query = "INSERT INTO nguoidung (HoTen, Email, SoDienThoai, DiaChiChinh, PasswordHash, Role) "
                     + "VALUES (?, ?, ?, ?, ?, 0)";
        boolean isSuccess = false;

        try {
            conn = new DBContext().getConnection();
            ps = conn.prepareStatement(query);
            ps.setString(1, user.getHoTen());
            ps.setString(2, user.getEmail());
            ps.setString(3, user.getSoDienThoai());
            ps.setString(4, user.getDiaChiChinh());
            ps.setString(5, user.getPasswordHash());

            int rowsAffected = ps.executeUpdate();
            isSuccess = rowsAffected > 0;
        } catch (SQLException e) {
            System.err.println("❌ LỖI registerUser: " + e.getMessage());
            throw e;
        } finally {
            closeAll();
        }
        return isSuccess;
    }

    // ✅ Đăng nhập
    public NguoiDung login(String email, String password) throws SQLException {
        NguoiDung user = null;
        String query = "SELECT * FROM nguoidung WHERE Email = ? AND PasswordHash = ?";

        try {
            conn = new DBContext().getConnection();
            ps = conn.prepareStatement(query);
            ps.setString(1, email);
            ps.setString(2, password);
            rs = ps.executeQuery();

            if (rs.next()) {
                user = new NguoiDung(
                        rs.getString("HoTen"),
                        rs.getString("Email"),
                        rs.getString("SoDienThoai"),
                        rs.getString("DiaChiChinh"),
                        rs.getString("PasswordHash"),
                        rs.getInt("Role")  // ✅ lấy role từ DB
                );
                user.setUserID(rs.getInt("UserID"));
            }
        } catch (SQLException e) {
            System.err.println("❌ LỖI login: " + e.getMessage());
            throw e;
        } finally {
            closeAll();
        }
        return user;
    }

    // ✅ Hàm đóng kết nối tiện dụng
    private void closeAll() {
        try {
            if (rs != null) rs.close();
            if (ps != null) ps.close();
            if (conn != null) conn.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}
