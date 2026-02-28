package dao;

import database.DBContext;
import model.LienHe;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

public class LienHeDAO {

    Connection conn = null;
    PreparedStatement ps = null;

    public boolean insertContact(LienHe contact) throws SQLException {
        String query = "INSERT INTO LienHe (HoTen, Email, TieuDe, NoiDung) VALUES (?, ?, ?, ?)";
        boolean isSuccess = false;

        try {
            conn = new DBContext().getConnection();
            ps = conn.prepareStatement(query);
            ps.setString(1, contact.getHoTen());
            ps.setString(2, contact.getEmail());
            ps.setString(3, contact.getTieuDe());
            ps.setString(4, contact.getNoiDung());

            int rowsAffected = ps.executeUpdate();
            if (rowsAffected > 0) {
                isSuccess = true;
            }

        } catch (SQLException e) {
            System.err.println("!!! LỖI INSERT LienHeDAO: " + e.getMessage());
            throw e;
        } finally {
            try {
                if (ps != null) {
                    ps.close();
                }
                if (conn != null) {
                    conn.close();
                }
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
        return isSuccess;
    }
}
