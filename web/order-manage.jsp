<%@ page import="java.sql.*, java.text.DecimalFormat, java.util.*, java.util.Date" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="model.NguoiDung" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
    NguoiDung user = (NguoiDung) session.getAttribute("account");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    if (!user.isAdmin()) {
        response.sendRedirect("home.jsp");
        return;
    }

    String dbUrl = "jdbc:mysql://localhost:3306/ban?useSSL=false&serverTimezone=UTC";
    String dbUser = "root";
    String dbPass = "";

    Connection conn = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    String message = "";

    String keyword = request.getParameter("keyword");
    String fromDate = request.getParameter("fromDate");
    String toDate = request.getParameter("toDate");

    double totalRevenue = 0;
    int totalOrders = 0;
    int totalProductsSold = 0;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(dbUrl, dbUser, dbPass);

        String action = request.getParameter("action");
        if ("delete".equals(action)) {
            String idStr = request.getParameter("id");
            if (idStr != null && !idStr.isEmpty()) {
                int id = Integer.parseInt(idStr);
                PreparedStatement psDelete = conn.prepareStatement("DELETE FROM lichsuthanhtoan WHERE id=?");
                psDelete.setInt(1, id);
                int rowsAffected = psDelete.executeUpdate();
                if (rowsAffected > 0) {
                    message = "✅ Xóa đơn hàng thành công!";
                } else {
                    message = "❌ Không tìm thấy đơn hàng để xóa!";
                }
                psDelete.close();
            }
        }

        StringBuilder sqlBuilder = new StringBuilder("SELECT * FROM lichsuthanhtoan WHERE 1=1");
        List<Object> params = new ArrayList<>();

        if (keyword != null && !keyword.trim().isEmpty()) {
            sqlBuilder.append(" AND (tenkhachhang LIKE ? OR tenanpham LIKE ?)");
            String searchPattern = "%" + keyword.trim() + "%";
            params.add(searchPattern);
            params.add(searchPattern);
        }

        if (fromDate != null && !fromDate.isEmpty()) {
            sqlBuilder.append(" AND ngaythanhtoan >= ?");
            params.add(fromDate + " 00:00:00");
        }

        if (toDate != null && !toDate.isEmpty()) {
            sqlBuilder.append(" AND ngaythanhtoan <= ?");
            params.add(toDate + " 23:59:59");
        }

        sqlBuilder.append(" ORDER BY ngaythanhtoan DESC");

        ps = conn.prepareStatement(sqlBuilder.toString());
        for (int i = 0; i < params.size(); i++) {
            ps.setObject(i + 1, params.get(i));
        }

        rs = ps.executeQuery();

    } catch (Exception e) {
        message = "❌ Lỗi hệ thống: " + e.getMessage();
        e.printStackTrace();
    }
%>

<%!
    private String formatCurrency(double amount) {
        DecimalFormat df = new DecimalFormat("#,### ₫");
        return df.format(amount);
    }

    private String formatDate(java.sql.Timestamp timestamp) {
        if (timestamp == null) {
            return "";
        }
        SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy HH:mm:ss");
        return sdf.format(timestamp);
    }
%>

<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <title>📋 Quản lý Đơn hàng</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
        <style>
            .order-table th {
                background-color: #343a40;
                color: white;
                text-align: center;
                vertical-align: middle;
            }
            .order-table td {
                vertical-align: middle;
            }
            .status-badge {
                font-size: 0.8em;
                padding: 4px 8px;
            }
            .action-buttons .btn {
                margin: 2px;
            }
            .total-amount {
                font-weight: bold;
                color: #dc3545;
            }
            .customer-info {
                font-weight: 500;
            }
            .product-info {
                max-width: 200px;
            }
            .table-responsive {
                border-radius: 8px;
                overflow: hidden;
            }
            .search-box {
                max-width: 400px;
            }
        </style>
    </head>

    <body class="bg-light">

        <div class="container py-4">

            <div class="d-flex justify-content-between align-items-center mb-4">
                <h3><i class="fas fa-clipboard-list me-2"></i>Quản lý Đơn hàng</h3>
                <div class="d-flex gap-2">
                    <a href="admin-dashboard.jsp" class="btn btn-secondary">
                        <i class="fas fa-arrow-left me-2"></i>Quay lại Dashboard
                    </a>
                </div>
            </div>

            <% if (!message.isEmpty()) {%>
            <div class="alert alert-info alert-dismissible fade show">
                <%= message%>
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
            <% }%>

            <div class="card mb-4 shadow-sm">
                <div class="card-header bg-primary text-white">
                    <strong><i class="fas fa-filter me-2"></i>Bộ lọc & Tìm kiếm</strong>
                </div>
                <div class="card-body">
                    <form action="order-manage.jsp" method="GET">
                        <div class="row g-3">
                            <div class="col-md-6">
                                <label class="form-label">Tìm kiếm theo tên khách hàng hoặc sản phẩm</label>
                                <div class="input-group">
                                    <input type="text" name="keyword" class="form-control" 
                                           placeholder="Nhập tên khách hàng hoặc sản phẩm..."
                                           value="<%= (keyword != null) ? keyword : ""%>">
                                    <button class="btn btn-outline-primary" type="submit">
                                        <i class="fas fa-search"></i>
                                    </button>
                                </div>
                            </div>
                            <div class="col-md-3">
                                <label class="form-label">Từ ngày</label>
                                <input type="date" name="fromDate" class="form-control"
                                       value="<%= (fromDate != null) ? fromDate : ""%>">
                            </div>
                            <div class="col-md-3">
                                <label class="form-label">Đến ngày</label>
                                <input type="date" name="toDate" class="form-control"
                                       value="<%= (toDate != null) ? toDate : ""%>">
                            </div>
                        </div>
                        <div class="mt-3">
                            <button class="btn btn-primary" type="submit">
                                <i class="fas fa-filter me-2"></i>Lọc dữ liệu
                            </button>
                            <a href="order-manage.jsp" class="btn btn-outline-secondary">
                                <i class="fas fa-redo me-2"></i>Reset
                            </a>
                        </div>
                    </form>
                </div>
            </div>

            <div class="row mb-4">
                <div class="col-md-3">
                    <div class="card bg-primary text-white">
                        <div class="card-body d-flex justify-content-between">
                            <div>
                                <h4 class="card-title" id="displayTotalOrders">0</h4>
                                <p class="card-text">Tổng đơn hàng</p>
                            </div>
                            <i class="fas fa-shopping-cart fa-2x align-self-center"></i>
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="card bg-success text-white">
                        <div class="card-body d-flex justify-content-between">
                            <div>
                                <h4 class="card-title" id="displayTotalRevenue">0 ₫</h4>
                                <p class="card-text">Tổng doanh thu</p>
                            </div>
                            <i class="fas fa-money-bill-wave fa-2x align-self-center"></i>
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="card bg-info text-white">
                        <div class="card-body d-flex justify-content-between">
                            <div>
                                <h4 class="card-title" id="displayTotalProducts">0</h4>
                                <p class="card-text">Tổng SP đã bán</p>
                            </div>
                            <i class="fas fa-box fa-2x align-self-center"></i>
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="card bg-warning text-dark">
                        <div class="card-body d-flex justify-content-between">
                            <div>
                                <h4 class="card-title" id="displayAvgOrder">0 ₫</h4>
                                <p class="card-text">Giá trị TB/Đơn</p>
                            </div>
                            <i class="fas fa-chart-line fa-2x align-self-center"></i>
                        </div>
                    </div>
                </div>
            </div>

            <div class="card shadow">
                <div class="card-header bg-dark text-white d-flex justify-content-between align-items-center">
                    <strong><i class="fas fa-list me-2"></i>Danh sách Đơn hàng</strong>
                    <button class="btn btn-sm btn-light" onclick="exportToExcel()">
                        <i class="fas fa-file-excel me-2"></i>Xuất Excel
                    </button>
                </div>
                <div class="card-body p-0">
                    <div class="table-responsive">
                        <table class="table table-bordered table-striped align-middle mb-0 order-table">
                            <thead>
                                <tr>
                                    <th width="50">ID</th>
                                    <th width="150">Khách hàng</th>
                                    <th width="150">Email</th>
                                    <th width="200">Sản phẩm</th>
                                    <th width="100">Số lượng</th>
                                    <th width="120">Đơn giá</th>
                                    <th width="140">Tổng tiền</th>
                                    <th width="180">Ngày thanh toán</th>
                                    <th width="120">Hành động</th>
                                </tr>
                            </thead>
                            <tbody id="orderTableBody">
                                <%
                                    if (rs != null) {
                                        while (rs.next()) {
                                            int orderId = rs.getInt("id");
                                            String maDonHang = rs.getString("madonhang");
                                            String tenKhachHang = rs.getString("tenkhachhang");
                                            String email = rs.getString("email");
                                            String tenSanPham = rs.getString("tenanpham");
                                            int soLuong = rs.getInt("soluong");
                                            double donGia = rs.getDouble("dongia");
                                            double tongTien = rs.getDouble("tongtien");
                                            java.sql.Timestamp ngayThanhToan = rs.getTimestamp("ngaythanhtoan");

                                            String ngayDisplay = formatDate(ngayThanhToan);
                                            String maDonHangDisplay = (maDonHang != null) ? maDonHang : "N/A";
                                            String tenKhachDisplay = (tenKhachHang != null) ? tenKhachHang : "";
                                            String emailDisplay = (email != null) ? email : "";

                                            totalRevenue += tongTien;
                                            totalOrders++;
                                            totalProductsSold += soLuong;
                                %>
                                <tr>
                                    <td class="text-center"><strong>#<%= orderId%></strong></td>
                                    <td><div class="customer-info"><%= tenKhachDisplay%></div></td>
                                    <td><small class="text-muted"><%= emailDisplay%></small></td>
                                    <td><div class="product-info"><%= tenSanPham%></div></td>
                                    <td class="text-center"><span class="badge bg-primary status-badge"><%= soLuong%></span></td>
                                    <td class="text-end"><strong><%= formatCurrency(donGia)%></strong></td>
                                    <td class="text-end total-amount"><strong><%= formatCurrency(tongTien)%></strong></td>
                                    <td class="text-center"><small class="text-muted"><%= ngayDisplay%></small></td>
                                    <td class="text-center action-buttons">
                                        <button type="button" class="btn btn-sm btn-info"
                                                onclick="viewOrderDetail(this)"
                                                title="Xem chi tiết"
                                                data-ma="<%= maDonHangDisplay%>"
                                                data-customer="<%= tenKhachDisplay%>"
                                                data-email="<%= emailDisplay%>"
                                                data-product="<%= tenSanPham%>"
                                                data-quantity="<%= soLuong%>"
                                                data-price="<%= formatCurrency(donGia)%>"
                                                data-total="<%= formatCurrency(tongTien)%>"
                                                data-date="<%= ngayDisplay%>">
                                            <i class="fas fa-eye"></i>
                                        </button>

                                        <a href="order-manage.jsp?action=delete&id=<%= orderId%>" class="btn btn-sm btn-danger"
                                           onclick="return confirm('Bạn có chắc muốn xóa đơn hàng #<%= orderId%>?')" 
                                           title="Xóa đơn hàng">
                                            <i class="fas fa-trash"></i>
                                        </a>
                                    </td>
                                </tr>
                                <%
                                        }
                                    }
                                %>
                                <% if (totalOrders == 0) { %>
                                <tr><td colspan="9" class="text-center py-4 text-muted">Không tìm thấy dữ liệu</td></tr>
                                <% } %>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>

        </div>

        <div class="modal fade" id="orderDetailModal" tabindex="-1">
            <div class="modal-dialog modal-lg">
                <div class="modal-content">
                    <div class="modal-header bg-info text-white">
                        <h5 class="modal-title"><i class="fas fa-eye me-2"></i>Chi tiết Đơn hàng</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                    </div>
                    <div class="modal-body">
                        <div class="row">
                            <div class="col-md-6">
                                <h6>Thông tin khách hàng</h6>
                                <table class="table table-bordered">
                                    <tr><td><strong>Tên khách hàng:</strong></td><td id="detailCustomerName"></td></tr>
                                    <tr><td><strong>Email:</strong></td><td id="detailEmail"></td></tr>
                                </table>
                            </div>
                            <div class="col-md-6">
                                <h6>Thông tin đơn hàng</h6>
                                <table class="table table-bordered">
                                    <tr><td><strong>Mã đơn hàng:</strong></td><td id="detailmaDonHang"></td></tr>
                                    <tr><td><strong>Ngày thanh toán:</strong></td><td id="detailPaymentDate"></td></tr>
                                </table>
                            </div>
                        </div>
                        <div class="row mt-3">
                            <div class="col-12">
                                <h6>Chi tiết sản phẩm</h6>
                                <table class="table table-bordered">
                                    <thead class="table-light">
                                        <tr>
                                            <th class="text-center">Sản phẩm</th>
                                            <th class="text-center">Số lượng</th>
                                            <th class="text-center">Đơn giá</th>
                                            <th class="text-center">Thành tiền</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <tr>
                                            <td class="text-center" id="detailTenSanPham"></td>
                                            <td class="text-center" id="detailSoLuong"></td>
                                            <td class="text-center" id="detailDonGia"></td>
                                            <td class="text-center" id="detailThanhTien"></td>
                                        </tr>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
                            <i class="fas fa-times me-2"></i>Đóng
                        </button>
                    </div>
                </div>
            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
        <script>
            <% double avgOrder = (totalOrders > 0) ? totalRevenue / totalOrders : 0;%>
                                       document.getElementById('displayTotalOrders').textContent = '<%= totalOrders%>';
                                       document.getElementById('displayTotalRevenue').textContent = '<%= formatCurrency(totalRevenue)%>';
                                       document.getElementById('displayTotalProducts').textContent = '<%= totalProductsSold%>';
                                       document.getElementById('displayAvgOrder').textContent = '<%= formatCurrency(avgOrder)%>';

                                       function viewOrderDetail(button) {
                                           const ma = button.dataset.ma;
                                           const customerName = button.dataset.customer;
                                           const email = button.dataset.email;
                                           const productName = button.dataset.product;
                                           const quantity = button.dataset.quantity;
                                           const price = button.dataset.price;
                                           const total = button.dataset.total;
                                           const date = button.dataset.date;

                                           document.getElementById('detailCustomerName').textContent = customerName;
                                           document.getElementById('detailEmail').textContent = email;
                                           document.getElementById('detailmaDonHang').textContent = ma;
                                           document.getElementById('detailPaymentDate').textContent = date;
                                           document.getElementById('detailTenSanPham').textContent = productName;
                                           document.getElementById('detailSoLuong').textContent = quantity;
                                           document.getElementById('detailDonGia').textContent = price;
                                           document.getElementById('detailThanhTien').textContent = total;

                                           const modal = new bootstrap.Modal(document.getElementById('orderDetailModal'));
                                           modal.show();
                                       }

                                       function exportToExcel() {
                                           alert('Tính năng xuất Excel sẽ được triển khai!');
                                       }
        </script>
    </body>
</html>

<%
    if (rs != null) try {
        rs.close();
    } catch (SQLException e) {
    }
    if (ps != null) try {
        ps.close();
    } catch (SQLException e) {
    }
    if (conn != null) try {
        conn.close();
    } catch (SQLException e) {
    }
%>