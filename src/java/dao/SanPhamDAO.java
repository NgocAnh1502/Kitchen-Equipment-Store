package dao;

import database.DBContext;
import java.math.BigDecimal;
import model.SanPham;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class SanPhamDAO {
    
    public List<SanPham> getAllProducts() throws SQLException {
        List<SanPham> list = new ArrayList<>();
        
        String query = "SELECT "
                + "    ProductID, "
                + "    DetailID, "
                + "    CONCAT(TenSanPham, ' (', TenChiTiet, ')') AS FullName, "
                + "    Gia, "
                + "    HinhAnh "
                + "FROM menu";

        try (Connection conn = new DBContext().getConnection();
             PreparedStatement ps = conn.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                list.add(new SanPham(
                        rs.getInt("ProductID"),
                        rs.getInt("DetailID"),
                        rs.getString("FullName"),
                        rs.getBigDecimal("Gia"),
                        rs.getString("HinhAnh")
                ));
            }
        } catch (SQLException e) {
            System.err.println("!!! LỖI TRUY VẤN getAllProducts: " + e.getMessage());
            throw e;
        }
        return list;
    }

    public SanPham getProductByDetailID(int detailID) throws SQLException {
        SanPham product = null;
        
        String query = "SELECT "
                + "    ProductID, "
                + "    DetailID, "
                + "    CONCAT(TenSanPham, ' (', TenChiTiet, ')') AS FullName, "
                + "    Gia, "
                + "    HinhAnh, "
                + "    MoTa " 
                + "FROM menu "
                + "WHERE DetailID = ?";

        try (Connection conn = new DBContext().getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            
            ps.setInt(1, detailID);
            
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    product = new SanPham(
                            rs.getInt("ProductID"),
                            rs.getInt("DetailID"),
                            rs.getString("FullName"),
                            rs.getBigDecimal("Gia"),
                            rs.getString("HinhAnh"),
                            rs.getString("MoTa")
                    );
                }
            }
        } catch (SQLException e) {
            System.err.println("!!! LỖI TRUY VẤN getProductByDetailID: " + e.getMessage());
            throw e;
        }
        return product;
    }

    public List<SanPham> getProductsByCategoryID(int categoryID) throws SQLException {
        List<SanPham> list = new ArrayList<>();
        
        String query = "SELECT "
                + "    m.ProductID, "
                + "    m.DetailID, "
                + "    CONCAT(m.TenSanPham, ' (', m.TenChiTiet, ')') AS FullName, "
                + "    m.Gia, "
                + "    m.HinhAnh "
                + "FROM menu m " 
                + "JOIN DanhMuc dm ON m.CategoryID = dm.CategoryID " 
                + "WHERE m.CategoryID = ? OR dm.ParentCategoryID = ?"; 

        try (Connection conn = new DBContext().getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            
            ps.setInt(1, categoryID);
            ps.setInt(2, categoryID);
            
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(new SanPham(
                            rs.getInt("ProductID"),
                            rs.getInt("DetailID"),
                            rs.getString("FullName"),
                            rs.getBigDecimal("Gia"),
                            rs.getString("HinhAnh")
                    ));
                }
            }
        } catch (SQLException e) {
            System.err.println("!!! LỖI TRUY VẤN getProductsByCategoryID: " + e.getMessage());
            throw e;
        }
        return list;
    }

    public List<SanPham> searchProducts(String searchQuery) throws SQLException {
        List<SanPham> list = new ArrayList<>();
        
        String query = "SELECT "
                + "    ProductID, "
                + "    DetailID, "
                + "    CONCAT(TenSanPham, ' (', TenChiTiet, ')') AS FullName, "
                + "    Gia, "
                + "    HinhAnh "
                + "FROM menu " 
                + "WHERE TenSanPham LIKE ?";
        try (Connection conn = new DBContext().getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            
            ps.setString(1, "%" + searchQuery + "%");
            
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(new SanPham(
                            rs.getInt("ProductID"),
                            rs.getInt("DetailID"),
                            rs.getString("FullName"),
                            rs.getBigDecimal("Gia"),
                            rs.getString("HinhAnh")
                    ));
                }
            }
        } catch (SQLException e) {
            System.err.println("!!! LỖI TRUY VẤN searchProducts: " + e.getMessage());
            throw e;
        }
        return list;
    }

    public List<SanPham> filterByPrice(double minPrice, double maxPrice) throws SQLException {
        List<SanPham> list = new ArrayList<>();

        StringBuilder queryBuilder = new StringBuilder(
                "SELECT "
                + "    ProductID, "
                + "    DetailID, "
                + "    CONCAT(TenSanPham, ' (', TenChiTiet, ')') AS FullName, "
                + "    Gia, "
                + "    HinhAnh "
                + "FROM menu " 
                + "WHERE 1=1 "
        );

        List<Double> params = new ArrayList<>();

        if (minPrice > 0) {
            queryBuilder.append(" AND Gia >= ? "); 
            params.add(minPrice);
        }

        if (maxPrice < Double.MAX_VALUE) {
            queryBuilder.append(" AND Gia <= ? "); 
            params.add(maxPrice);
        }

        String query = queryBuilder.toString();

        try (Connection conn = new DBContext().getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            
            int paramIndex = 1;
            for (Double param : params) {
                ps.setDouble(paramIndex++, param);
            }

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(new SanPham(
                            rs.getInt("ProductID"),
                            rs.getInt("DetailID"),
                            rs.getString("FullName"),
                            rs.getBigDecimal("Gia"),
                            rs.getString("HinhAnh")
                    ));
                }
            }
        } catch (SQLException e) {
            System.err.println("!!! LỖI TRUY VẤN filterByPrice: " + e.getMessage());
            throw e;
        }
        return list;
    }
    

    public int countTotalProducts(String searchQuery, Integer categoryID, BigDecimal minPrice, BigDecimal maxPrice) {

        String sql = "SELECT COUNT(DISTINCT m.DetailID) " 
                + "FROM menu m " 
                + "LEFT JOIN DanhMuc dm ON m.CategoryID = dm.CategoryID " 
                + "WHERE 1=1 "; 

        if (searchQuery != null && !searchQuery.isEmpty()) {
            sql += " AND m.TenSanPham LIKE ? ";
        }
        if (categoryID != null) {
            sql += " AND (m.CategoryID = ? OR dm.ParentCategoryID = ?) ";
        }
        if (minPrice != null && minPrice.compareTo(BigDecimal.ZERO) > 0) {
            sql += " AND m.Gia >= ? ";
        }
        if (maxPrice != null) {
            sql += " AND m.Gia <= ? ";
        }

        try (Connection conn = new DBContext().getConnection(); 
             PreparedStatement ps = conn.prepareStatement(sql)) {

            int paramIndex = 1;
            if (searchQuery != null && !searchQuery.isEmpty()) {
                ps.setString(paramIndex++, "%" + searchQuery + "%");
            }
            if (categoryID != null) {
                ps.setInt(paramIndex++, categoryID);
                ps.setInt(paramIndex++, categoryID); 
            }
            if (minPrice != null && minPrice.compareTo(BigDecimal.ZERO) > 0) {
                ps.setBigDecimal(paramIndex++, minPrice);
            }
            if (maxPrice != null) {
                ps.setBigDecimal(paramIndex++, maxPrice);
            }

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1); 
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0; 
    }

    public List<SanPham> getPaginatedProducts(String searchQuery, Integer categoryID, BigDecimal minPrice, BigDecimal maxPrice, int page, int pageSize) {
        List<SanPham> list = new ArrayList<>();

        String sql = "SELECT "
                + "  m.ProductID, "
                + "  m.DetailID, "
                + "  CONCAT(m.TenSanPham, ' (', m.TenChiTiet, ')') AS FullName, "
                + "  m.Gia, "
                + "  m.HinhAnh "
                + "FROM menu m "
                + "LEFT JOIN DanhMuc dm ON m.CategoryID = dm.CategoryID "
                + "WHERE 1=1 "; 

        if (searchQuery != null && !searchQuery.isEmpty()) {
            sql += " AND m.TenSanPham LIKE ? ";
        }
        if (categoryID != null) {
            sql += " AND (m.CategoryID = ? OR dm.ParentCategoryID = ?) ";
        }
        if (minPrice != null && minPrice.compareTo(BigDecimal.ZERO) > 0) {
            sql += " AND m.Gia >= ? ";
        }
        if (maxPrice != null) {
            sql += " AND m.Gia <= ? ";
        }

        sql += " ORDER BY m.DetailID \n"
                + " LIMIT ?, ?"; 

        try (Connection conn = new DBContext().getConnection(); 
             PreparedStatement ps = conn.prepareStatement(sql)) {

            int paramIndex = 1;
            if (searchQuery != null && !searchQuery.isEmpty()) {
                ps.setString(paramIndex++, "%" + searchQuery + "%");
            }
            if (categoryID != null) {
                ps.setInt(paramIndex++, categoryID);
                ps.setInt(paramIndex++, categoryID);
            }
            if (minPrice != null && minPrice.compareTo(BigDecimal.ZERO) > 0) {
                ps.setBigDecimal(paramIndex++, minPrice);
            }
            if (maxPrice != null) {
                ps.setBigDecimal(paramIndex++, maxPrice);
            }

            int offset = (page - 1) * pageSize;
            ps.setInt(paramIndex++, offset);     
            ps.setInt(paramIndex++, pageSize);  

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(new SanPham(
                            rs.getInt("ProductID"),
                            rs.getInt("DetailID"),
                            rs.getString("FullName"),
                            rs.getBigDecimal("Gia"),
                            rs.getString("HinhAnh")
                    ));
                }
            }

        } catch (Exception e) {
            e.printStackTrace(); 
        }
        return list; 
    }
}