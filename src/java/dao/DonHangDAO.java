package dao;

import database.DBContext;
import model.Cart;
import model.Item;
import model.NguoiDung;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;
import model.LichSuThanhToan;

public class DonHangDAO {

    public boolean createOrder(NguoiDung user, Cart cart, String tenNguoiNhan, String diaChi, String sdt) {
        Connection conn = null;
        PreparedStatement psInsertOrder = null;
        PreparedStatement psInsertOrderDetail = null;
        PreparedStatement psUpdateStock = null; // <-- MỚI (1): Khai báo PreparedStatement cho update
        ResultSet rsKeys = null;

        try {
            conn = new DBContext().getConnection();

            conn.setAutoCommit(false); // Bắt đầu Transaction

            // --- Bước 1: Chèn vào bảng DonHang (Giữ nguyên) ---
            String sqlOrder = "INSERT INTO DonHang (UserID, TongTien, TenNguoiNhan, DiaChiGiaoHang, SoDienThoai) "
                    + "VALUES (?, ?, ?, ?, ?)";

            psInsertOrder = conn.prepareStatement(sqlOrder, Statement.RETURN_GENERATED_KEYS);
            psInsertOrder.setInt(1, user.getUserID());
            psInsertOrder.setDouble(2, cart.getTotalMoney());
            psInsertOrder.setString(3, tenNguoiNhan);
            psInsertOrder.setString(4, diaChi);
            psInsertOrder.setString(5, sdt);

            psInsertOrder.executeUpdate();

            // Lấy OrderID vừa tạo
            rsKeys = psInsertOrder.getGeneratedKeys();
            int orderID = 0;
            if (rsKeys.next()) {
                orderID = rsKeys.getInt(1);
            } else {
                throw new SQLException("Không thể lấy OrderID sau khi chèn.");
            }

            // --- Bước 2: Chèn vào bảng ChiTietDonHang (Giữ nguyên) ---
            String sqlDetail = "INSERT INTO ChiTietDonHang (OrderID, DetailID, SoLuong, GiaLucMua) "
                    + "VALUES (?, ?, ?, ?)";
            psInsertOrderDetail = conn.prepareStatement(sqlDetail);

            for (Item item : cart.getItems()) {
                psInsertOrderDetail.setInt(1, orderID);
                psInsertOrderDetail.setInt(2, item.getProduct().getDetailID());
                psInsertOrderDetail.setInt(3, item.getQuantity());
                psInsertOrderDetail.setBigDecimal(4, item.getProduct().getGia());
                psInsertOrderDetail.addBatch();
            }

            psInsertOrderDetail.executeBatch();

            // --- Bước 3: Cập nhật số lượng tồn kho trong bảng 'menu' --- // <-- MỚI (2): Thêm logic UPDATE
            String sqlUpdateStock = "UPDATE menu SET SoLuongTonKho = SoLuongTonKho - ? "
                                  + "WHERE DetailID = ? AND SoLuongTonKho >= ?"; // Thêm AND để đảm bảo không bị âm
            
            psUpdateStock = conn.prepareStatement(sqlUpdateStock);
            
            for (Item item : cart.getItems()) {
                psUpdateStock.setInt(1, item.getQuantity()); // Số lượng mua
                psUpdateStock.setInt(2, item.getProduct().getDetailID()); // ID sản phẩm
                psUpdateStock.setInt(3, item.getQuantity()); // Đảm bảo số lượng tồn >= số lượng mua
                psUpdateStock.addBatch();
            }
            
            int[] updateCounts = psUpdateStock.executeBatch();

            // (Nâng cao) Kiểm tra xem có hàng nào không được cập nhật không
            // Nếu một sản phẩm hết hàng (SoLuongTonKho < item.getQuantity()),
            // thì hàng đó sẽ trả về 0 trong updateCounts.
            for (int count : updateCounts) {
                if (count == 0) {
                    throw new SQLException("Một sản phẩm đã hết hàng hoặc không đủ số lượng.");
                }
            }
            // --- Hết Bước 3 ---


            conn.commit(); // Hoàn tất Transaction
            return true;

        } catch (Exception e) {
            System.err.println("!!! LỖI TẠO ĐƠN HÀNG (Transaction): " + e.getMessage());
            try {
                if (conn != null) {
                    conn.rollback(); // Hoàn tác tất cả thay đổi nếu có lỗi
                }
            } catch (SQLException e2) {
                e2.printStackTrace();
            }
            return false;
        } finally {
            try {
                if (rsKeys != null) {
                    rsKeys.close();
                }
                if (psInsertOrder != null) {
                    psInsertOrder.close();
                }
                if (psInsertOrderDetail != null) {
                    psInsertOrderDetail.close();
                }
                if (psUpdateStock != null) { // <-- MỚI (3): Đóng PreparedStatement
                    psUpdateStock.close();
                }
                if (conn != null) {
                    conn.setAutoCommit(true); // Trả lại trạng thái tự động commit
                    conn.close();
                }
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }

    public List<LichSuThanhToan> getOrderByMaDonHang(String maDonHang) throws Exception {
        // ... (phần code này giữ nguyên, không thay đổi) ...
        List<LichSuThanhToan> orderItems = new ArrayList<>();
        String sql = "SELECT * FROM lichsuthanhtoan WHERE maDonHang = ?";
        try (Connection conn = new DBContext().getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, maDonHang);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    LichSuThanhToan item = new LichSuThanhToan();
                    item.setId(rs.getInt("id"));
                    item.setMaDonHang(rs.getString("maDonHang"));
                    item.setTenKhachHang(rs.getString("tenkhachhang"));
                    item.setEmail(rs.getString("email"));
                    item.setTenSanPham(rs.getString("tenanpham")); 
                    item.setSoLuong(rs.getInt("soluong"));
                    item.setDonGia(rs.getBigDecimal("dongia"));
                    item.setTongTien(rs.getBigDecimal("tongtien"));
                    item.setNgayThanhToan(rs.getTimestamp("ngaythanhtoan"));
                    orderItems.add(item);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
            throw new Exception("Lỗi khi lấy chi tiết đơn hàng: " + e.getMessage());
        }
        return orderItems;
    }
}