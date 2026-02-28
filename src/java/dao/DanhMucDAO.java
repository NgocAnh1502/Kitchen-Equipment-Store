package dao;

import database.DBContext;
import model.DanhMuc;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class DanhMucDAO {

    Connection conn = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    public List<DanhMuc> getAllCategories() {
        List<DanhMuc> list = new ArrayList<>();
        String query = "SELECT * FROM danhmuc";
        try {
            conn = new DBContext().getConnection();
            ps = conn.prepareStatement(query);
            rs = ps.executeQuery();

            while (rs.next()) {
                Integer parentID = (Integer) rs.getObject("ParentCategoryID");

                list.add(new DanhMuc(
                        rs.getInt("CategoryID"),
                        rs.getString("TenDanhMuc"),
                        parentID
                ));
            }
        } catch (SQLException e) {
            System.err.println("Lỗi khi lấy danh sách danh mục: " + e.getMessage());
        } finally {
            try {
                if (rs != null) {
                    rs.close();
                }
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
        return list;
    }
}
