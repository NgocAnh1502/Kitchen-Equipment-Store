<%@ page import="model.NguoiDung, java.sql.*, java.text.DecimalFormat, java.util.*, java.text.SimpleDateFormat" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
    // ==========================================
    // KIỂM TRA QUYỀN TRUY CẬP
    // ==========================================
    NguoiDung user = (NguoiDung) session.getAttribute("account");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    if (!user.isAdmin()) {
        response.sendRedirect("home.jsp");
        return;
    }

    // ==========================================
    // KHAI BÁO BIẾN
    // ==========================================
    final String DB_URL = "jdbc:mysql://localhost:3306/ban?useSSL=false&serverTimezone=UTC";
    final String DB_USER = "root";
    final String DB_PASS = "";
    
    List<Map<String, Object>> importHistory = new ArrayList<>();
    DecimalFormat df = new DecimalFormat("#,###");
    // Định dạng ngày giờ VN
    SimpleDateFormat sdf = new SimpleDateFormat("HH:mm:ss 'ngày' dd/MM/yyyy");

    // ==========================================
    // XỬ LÝ DỮ LIỆU
    // ==========================================
    Connection conn = null;
    Statement st = null;
    
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);
        st = conn.createStatement();
        
        String query = "SELECT * FROM lichsunhapkho ORDER BY ngay_nhap ASC";
        
        try (ResultSet rs = st.executeQuery(query)) {
            while (rs.next()) {
                Map<String, Object> historyEntry = new HashMap<>();
                historyEntry.put("id", rs.getInt("id"));
                historyEntry.put("ten_sanpham", rs.getString("ten_sanpham"));
                historyEntry.put("soluong_nhap", rs.getInt("soluong_nhap"));
                historyEntry.put("don_gia_nhap", rs.getDouble("don_gia_nhap")); // THÊM MỚI
                historyEntry.put("ten_nguoidung", rs.getString("ten_nguoidung"));
                historyEntry.put("ghi_chu", rs.getString("ghi_chu")); // THÊM MỚI
                
                // Format lại ngày giờ
                Timestamp ts = rs.getTimestamp("ngay_nhap");
                historyEntry.put("ngay_nhap", sdf.format(ts));
                
                importHistory.add(historyEntry);
            }
        }
        
    } catch (Exception e) {
        out.print("<div class='alert alert-danger'>Lỗi: " + e.getMessage() + "</div>");
    } finally {
        if (st != null) try { st.close(); } catch (SQLException e) {}
        if (conn != null) try { conn.close(); } catch (SQLException e) {}
    }
%>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Lịch Sử Nhập Hàng</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
         .table th {
            background-color: #f8f9fa;
        }
    </style>
</head>
<body class="bg-light">
    <div class="container py-5">
        <div class="row mb-3 align-items-center">
             <div class="col-md-8">
                <h1 class="display-6 fw-bold text-primary">
                    <i class="fas fa-history me-3"></i>Lịch Sử Nhập Hàng
                </h1>
                <p class="lead">Theo dõi tất cả các hoạt động nhập kho.</p>
            </div>
            <div class="col-md-4 text-end">
                <a href="admin-dashboard.jsp" class="btn btn-outline-primary">
                    <i class="fas fa-arrow-left me-2"></i>Về Dashboard
                </a>
            </div>
        </div>

        <div class="card shadow">
            <div class="card-body p-0">
                <div class="table-responsive">
                    <table class="table table-hover table-striped mb-0">
                        <thead class="table-light">
                            <tr>
                                <th>ID</th>
                                <th>Tên Sản Phẩm</th>
                                <th class="text-center">SL Nhập</th>
                                <th class="text-end">Đơn Giá Nhập (₫)</th>
                                <th class="text-end">Tổng Tiền Nhập (₫)</th>
                                <th>Người Nhập</th>
                                <th>Ghi chú</th>
                                <th class="text-end">Thời Gian Nhập</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% for (Map<String, Object> entry : importHistory) { 
                                // Tính toán tổng tiền
                                int soluong = (Integer) entry.get("soluong_nhap");
                                double donGia = (Double) entry.get("don_gia_nhap");
                                double tongTien = soluong * donGia;
                            %>
                            <tr>
                                <td><%= entry.get("id") %></td>
                                <td><%= entry.get("ten_sanpham") %></td>
                                <td class="text-center">
                                    <span class="badge bg-success rounded-pill fs-6">
                                        + <%= df.format(soluong) %>
                                    </span>
                                </td>
                                <td class="text-end"><%= df.format(donGia) %></td>
                                <td class="text-end fw-bold text-success"><%= df.format(tongTien) %></td>
                                <td><%= entry.get("ten_nguoidung") %></td>
                                <td><%= entry.get("ghi_chu") != null ? entry.get("ghi_chu") : "" %></td>
                                <td class="text-end text-muted"><%= entry.get("ngay_nhap") %></td>
                            </tr>
                            <% } %>
                            
                            <% if (importHistory.isEmpty()) { %>
                            <tr>
                                <td colspan="8" class="text-center p-5"> <h5 class="text-muted">Chưa có lịch sử nhập hàng nào.</h5>
                                </td>
                            </tr>
                            <% } %>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>