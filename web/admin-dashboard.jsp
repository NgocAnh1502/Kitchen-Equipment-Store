<%@ page import="model.NguoiDung, java.sql.*, java.text.DecimalFormat, java.util.*, java.text.SimpleDateFormat" %>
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
    final String DB_URL = "jdbc:mysql://localhost:3306/ban?useSSL=false&serverTimezone=UTC";
    final String DB_USER = "root";
    final String DB_PASS = "";
    int totalProducts = 0;
    int totalOrders = 0;
    int totalUsers = 0;
    double totalRevenue = 0.0;

    DecimalFormat df = new DecimalFormat("#,###");
    List<Map<String, Object>> topUsers = new ArrayList<>();
    List<Map<String, Object>> topProducts = new ArrayList<>();
    List<Map<String, Object>> contacts = new ArrayList<>();
    Map<String, Double> revenueWeek = new LinkedHashMap<>();
    Map<String, Double> revenueMonth = new LinkedHashMap<>();
    Map<String, Double> revenueQuarter = new LinkedHashMap<>();

    Connection conn = null;
    Statement st = null;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);
        st = conn.createStatement();

        try (ResultSet rs = st.executeQuery("SELECT COUNT(DISTINCT tenanpham) FROM lichsuthanhtoan")) {
            if (rs.next()) {
                totalProducts = rs.getInt(1);
            }
        }

        try (ResultSet rs = st.executeQuery("SELECT COUNT(DISTINCT id) FROM lichsuthanhtoan")) {
            if (rs.next()) {
                totalOrders = rs.getInt(1);
            }
        }

        try (ResultSet rs = st.executeQuery("SELECT COUNT(DISTINCT tenkhachhang) FROM lichsuthanhtoan")) {
            if (rs.next()) {
                totalUsers = rs.getInt(1);
            }
        }

        try (ResultSet rs = st.executeQuery("SELECT IFNULL(SUM(tongtien), 0) FROM lichsuthanhtoan")) {
            if (rs.next()) {
                totalRevenue = rs.getDouble(1);
            }
        }

        String topUsersQuery
                = "SELECT tenkhachhang, email, SUM(tongtien) AS totalSpent "
                + "FROM lichsuthanhtoan "
                + "GROUP BY tenkhachhang, email "
                + "ORDER BY totalSpent DESC LIMIT 5";

        try (ResultSet rs = st.executeQuery(topUsersQuery)) {
            while (rs.next()) {
                Map<String, Object> userData = new HashMap<>();
                userData.put("name", rs.getString("tenkhachhang"));
                userData.put("email", rs.getString("email"));
                userData.put("spent", rs.getDouble("totalSpent"));
                topUsers.add(userData);
            }
        }

        String topProductsQuery
                = "SELECT tenanpham, SUM(soluong) AS totalSold, "
                + "AVG(dongia) AS avgPrice, SUM(tongtien) AS totalAmount "
                + "FROM lichsuthanhtoan "
                + "GROUP BY tenanpham "
                + "ORDER BY totalSold DESC LIMIT 5";

        try (ResultSet rs = st.executeQuery(topProductsQuery)) {
            while (rs.next()) {
                Map<String, Object> productData = new HashMap<>();
                productData.put("name", rs.getString("tenanpham"));
                productData.put("sold", rs.getInt("totalSold"));
                productData.put("avgPrice", rs.getDouble("avgPrice"));
                productData.put("totalAmount", rs.getDouble("totalAmount"));
                topProducts.add(productData);
            }
        }

        String contactsQuery
                = "SELECT ContactID, HoTen, Email, TieuDe, NoiDung, NgayGui, IsRead "
                + "FROM lienhe "
                + "ORDER BY NgayGui DESC";

        try (ResultSet rs = st.executeQuery(contactsQuery)) {
            while (rs.next()) {
                Map<String, Object> contactData = new HashMap<>();
                contactData.put("id", rs.getInt("ContactID"));
                contactData.put("name", rs.getString("HoTen"));
                contactData.put("email", rs.getString("Email"));
                contactData.put("title", rs.getString("TieuDe"));
                contactData.put("content", rs.getString("NoiDung"));
                contactData.put("date", rs.getTimestamp("NgayGui"));
                contactData.put("isRead", rs.getBoolean("IsRead"));
                contacts.add(contactData);
            }
        }

        try (ResultSet rs = st.executeQuery(
                "SELECT DATE(ngaythanhtoan) AS sale_date, SUM(tongtien) AS revenue "
                + "FROM lichsuthanhtoan "
                + "WHERE ngaythanhtoan >= DATE_SUB(CURDATE(), INTERVAL 7 DAY) "
                + "GROUP BY DATE(ngaythanhtoan) "
                + "ORDER BY sale_date DESC")) {
            while (rs.next()) {
                String dateStr = new SimpleDateFormat("dd/MM").format(rs.getDate("sale_date"));
                revenueWeek.put(dateStr, rs.getDouble("revenue"));
            }
        }

        try (ResultSet rs = st.executeQuery(
                "SELECT CONCAT('Tuần ', WEEK(ngaythanhtoan)) AS week_label, SUM(tongtien) AS revenue "
                + "FROM lichsuthanhtoan "
                + "WHERE ngaythanhtoan >= DATE_SUB(CURDATE(), INTERVAL 30 DAY) "
                + "GROUP BY WEEK(ngaythanhtoan) "
                + "ORDER BY WEEK(ngaythanhtoan) DESC")) {
            while (rs.next()) {
                revenueMonth.put(rs.getString("week_label"), rs.getDouble("revenue"));
            }
        }

        try (ResultSet rs = st.executeQuery(
                "SELECT CONCAT('Tháng ', MONTH(ngaythanhtoan)) AS month_label, SUM(tongtien) AS revenue "
                + "FROM lichsuthanhtoan "
                + "WHERE QUARTER(ngaythanhtoan) = QUARTER(CURDATE()) AND YEAR(ngaythanhtoan) = YEAR(CURDATE()) "
                + "GROUP BY MONTH(ngaythanhtoan) "
                + "ORDER BY MONTH(ngaythanhtoan) DESC")) {
            while (rs.next()) {
                revenueQuarter.put(rs.getString("month_label"), rs.getDouble("revenue"));
            }
        }

    } catch (ClassNotFoundException e) {
        out.print("<div class='alert alert-danger'>Lỗi: Không tìm thấy driver database.</div>");
    } catch (SQLException e) {
        out.print("<div class='alert alert-danger'>Lỗi database: " + e.getMessage() + "</div>");
    } finally {
        if (st != null) {
            try {
                st.close();
            } catch (SQLException e) {
                /* Log error */ }
        }
        if (conn != null) {
            try {
                conn.close();
            } catch (SQLException e) {
                /* Log error */ }
        }
    }
%>

<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Bảng điều khiển Quản trị viên</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
        <style>
            .stat-card {
                transition: transform 0.2s ease-in-out;
                border: none;
                border-radius: 15px;
            }
            .stat-card:hover {
                transform: translateY(-5px);
            }
            .nav-tabs .nav-link {
                font-weight: 500;
            }
            .table th {
                background-color: #f8f9fa;
                border-bottom: 2px solid #dee2e6;
            }
            .admin-header {
                background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                border-radius: 15px;
                padding: 2rem;
                color: white;
                margin-bottom: 2rem;
            }
            .quick-action-btn {
                transition: all 0.3s ease;
                border-radius: 10px;
                padding: 1rem 1.5rem;
            }
            .quick-action-btn:hover {
                transform: translateY(-3px);
                box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            }
            .contact-unread {
                background-color: #fff3cd !important;
                font-weight: 600;
            }
            .contact-read {
                background-color: white;
            }
            .badge-new {
                background-color: #dc3545;
            }
            .content-preview {
                max-width: 300px;
                white-space: nowrap;
                overflow: hidden;
                text-overflow: ellipsis;
            }
        </style>
    </head>
    <body class="bg-light">
        <div class="container-fluid py-4">
            <div class="admin-header">
                <div class="row align-items-center">
                    <div class="col-md-8">
                        <h1 class="display-6 fw-bold">
                            <i class="fas fa-crown me-3"></i>Bảng điều khiển Quản trị viên
                        </h1>
                        <p class="lead mb-0">Xin chào, <strong><%= user.getHoTen()%></strong></p>
                    </div>
                    <div class="col-md-4 text-end">
                        <a href="login?action=logout" class="btn btn-light btn-lg">
                            <i class="fas fa-sign-out-alt me-2"></i>Đăng xuất
                        </a>
                    </div>
                </div>
            </div>
            <div class="row mb-5">
                <div class="col-12 mb-4">
                    <h3 class="fw-bold text-primary">
                        <i class="fas fa-chart-bar me-2"></i>Tổng quan
                    </h3>
                </div>

                <div class="col-xl-3 col-md-6 mb-4">
                    <div class="card stat-card text-bg-primary shadow">
                        <div class="card-body">
                            <div class="d-flex justify-content-between align-items-center">
                                <div>
                                    <h6 class="card-title text-white-50">Tổng sản phẩm</h6>
                                    <h2 class="fw-bold"><%= totalProducts%></h2>
                                </div>
                                <i class="fas fa-boxes fa-3x text-white-50"></i>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="col-xl-3 col-md-6 mb-4">
                    <div class="card stat-card text-bg-success shadow">
                        <div class="card-body">
                            <div class="d-flex justify-content-between align-items-center">
                                <div>
                                    <h6 class="card-title text-white-50">Tổng người dùng</h6>
                                    <h2 class="fw-bold"><%= totalUsers%></h2>
                                </div>
                                <i class="fas fa-users fa-3x text-white-50"></i>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="col-xl-3 col-md-6 mb-4">
                    <div class="card stat-card text-bg-warning shadow">
                        <div class="card-body">
                            <div class="d-flex justify-content-between align-items-center">
                                <div>
                                    <h6 class="card-title text-white-50">Tổng đơn hàng</h6>
                                    <h2 class="fw-bold"><%= totalOrders%></h2>
                                </div>
                                <i class="fas fa-shopping-cart fa-3x text-white-50"></i>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="col-xl-3 col-md-6 mb-4">
                    <div class="card stat-card text-bg-danger shadow">
                        <div class="card-body">
                            <div class="d-flex justify-content-between align-items-center">
                                <div>
                                    <h6 class="card-title text-white-50">Tổng doanh thu</h6>
                                    <h2 class="fw-bold"><%= df.format(totalRevenue)%> ₫</h2>
                                </div>
                                <i class="fas fa-money-bill-wave fa-3x text-white-50"></i>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="row mb-5">
                <div class="col-12">
                    <div class="card shadow">
                        <div class="card-header bg-white">
                            <h4 class="card-title mb-0">
                                <i class="fas fa-tachometer-alt me-2"></i>Quản lý nhanh
                            </h4>
                        </div>
                        <div class="card-body">
                            <div class="row g-3">
                                <div class="col-lg-3 col-md-6">
                                    <a href="product-manage.jsp" class="btn btn-outline-primary quick-action-btn w-100 h-100 d-flex flex-column align-items-center justify-content-center">
                                        <i class="fas fa-box fa-2x mb-2"></i>
                                        <span>Lịch Sử Nhập Hàng</span>
                                    </a>
                                </div>
                                <div class="col-lg-3 col-md-6">
                                    <a href="inventory-manage.jsp" class="btn btn-outline-info quick-action-btn w-100 h-100 d-flex flex-column align-items-center justify-content-center">
                                        <i class="fas fa-warehouse fa-2x mb-2"></i>
                                        <span>Quản lý kho</span>
                                    </a>
                                </div>
                                <div class="col-lg-3 col-md-6">
                                    <a href="order-manage.jsp" class="btn btn-outline-success quick-action-btn w-100 h-100 d-flex flex-column align-items-center justify-content-center">
                                        <i class="fas fa-receipt fa-2x mb-2"></i>
                                        <span>Quản lý đơn hàng</span>
                                    </a>
                                </div>
                                <div class="col-lg-3 col-md-6">
                                    <a href="user-manage.jsp" class="btn btn-outline-secondary quick-action-btn w-100 h-100 d-flex flex-column align-items-center justify-content-center">
                                        <i class="fas fa-user-friends fa-2x mb-2"></i>
                                        <span>Quản lý người dùng</span>
                                    </a>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="row mb-5">
                <div class="col-lg-6 mb-4">
                    <div class="card shadow">
                        <div class="card-header bg-white">
                            <h5 class="card-title mb-0 text-success">
                                <i class="fas fa-trophy me-2"></i>Top 5 người dùng chi tiêu nhiều nhất
                            </h5>
                        </div>
                        <div class="card-body p-0">
                            <div class="table-responsive">
                                <table class="table table-hover mb-0">
                                    <thead class="table-light">
                                        <tr>
                                            <th>Họ tên</th>
                                            <th>Email</th>
                                            <th class="text-end">Đã chi (₫)</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <% for (Map<String, Object> userData : topUsers) {%>
                                        <tr>
                                            <td><%= userData.get("name")%></td>
                                            <td><%= userData.get("email")%></td>
                                            <td class="text-end fw-bold text-success">
                                                <%= df.format(userData.get("spent"))%>
                                            </td>
                                        </tr>
                                        <% } %>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-lg-6 mb-4">
                    <div class="card shadow">
                        <div class="card-header bg-white">
                            <h5 class="card-title mb-0 text-primary">
                                <i class="fas fa-chart-line me-2"></i>Top 5 sản phẩm bán chạy
                            </h5>
                        </div>
                        <div class="card-body p-0">
                            <div class="table-responsive">
                                <table class="table table-hover mb-0">
                                    <thead class="table-light">
                                        <tr>
                                            <th>Sản phẩm</th>
                                            <th class="text-center">SL bán</th>
                                            <th class="text-end">Giá TB</th>
                                            <th class="text-end">Tổng tiền</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <% for (Map<String, Object> product : topProducts) {%>
                                        <tr>
                                            <td><%= product.get("name")%></td>
                                            <td class="text-center">
                                                <span class="badge bg-primary rounded-pill">
                                                    <%= product.get("sold")%>
                                                </span>
                                            </td>
                                            <td class="text-end"><%= df.format(product.get("avgPrice"))%> ₫</td>
                                            <td class="text-end fw-bold text-danger">
                                                <%= df.format(product.get("totalAmount"))%> ₫
                                            </td>
                                        </tr>
                                        <% } %>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="row">
                <div class="col-lg-6 mb-4">
                    <div class="card shadow">
                        <div class="card-header bg-white">
                            <h4 class="card-title mb-0 text-purple">
                                <i class="fas fa-chart-pie me-2"></i>Báo cáo doanh thu gần nhất
                            </h4>
                        </div>
                        <div class="card-body">
                            <ul class="nav nav-tabs" id="revenueTab" role="tablist">
                                <li class="nav-item" role="presentation">
                                    <button class="nav-link active" id="week-tab" data-bs-toggle="tab" 
                                            data-bs-target="#week" type="button" role="tab">
                                        <i class="fas fa-calendar-week me-2"></i>7 ngày qua
                                    </button>
                                </li>
                                <li class="nav-item" role="presentation">
                                    <button class="nav-link" id="month-tab" data-bs-toggle="tab" 
                                            data-bs-target="#month" type="button" role="tab">
                                        <i class="fas fa-calendar-alt me-2"></i>30 ngày qua
                                    </button>
                                </li>
                                <li class="nav-item" role="presentation">
                                    <button class="nav-link" id="quarter-tab" data-bs-toggle="tab" 
                                            data-bs-target="#quarter" type="button" role="tab">
                                        <i class="fas fa-calendar me-2"></i>Quý này
                                    </button>
                                </li>
                            </ul>

                            <div class="tab-content mt-4" id="revenueTabContent">
                                <div class="tab-pane fade show active" id="week" role="tabpanel">
                                    <div class="d-flex justify-content-between align-items-center mb-3">
                                        <h6 class="mb-0 text-muted">Doanh thu 7 ngày gần nhất</h6>
                                        <%
                                            double weekTotal = 0;
                                            for (Double value : revenueWeek.values()) {
                                                weekTotal += value;
                                            }
                                        %>
                                        <span class="badge bg-primary">Tổng: <%= df.format(weekTotal)%> ₫</span>
                                    </div>
                                    <div class="table-responsive">
                                        <table class="table table-striped">
                                            <thead>
                                                <tr>
                                                    <th>Ngày</th>
                                                    <th class="text-end">Doanh thu (₫)</th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <% for (Map.Entry<String, Double> entry : revenueWeek.entrySet()) {%>
                                                <tr>
                                                    <td><%= entry.getKey()%></td>
                                                    <td class="text-end fw-bold">
                                                        <%= df.format(entry.getValue())%>
                                                    </td>
                                                </tr>
                                                <% } %>
                                            </tbody>
                                        </table>
                                    </div>
                                </div>
                                <div class="tab-pane fade" id="month" role="tabpanel">
                                    <div class="d-flex justify-content-between align-items-center mb-3">
                                        <h6 class="mb-0 text-muted">Doanh thu 30 ngày gần nhất</h6>
                                        <%
                                            double monthTotal = 0;
                                            for (Double value : revenueMonth.values()) {
                                                monthTotal += value;
                                            }
                                        %>
                                        <span class="badge bg-success">Tổng: <%= df.format(monthTotal)%> ₫</span>
                                    </div>
                                    <div class="table-responsive">
                                        <table class="table table-striped">
                                            <thead>
                                                <tr>
                                                    <th>Tuần</th>
                                                    <th class="text-end">Doanh thu (₫)</th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <% for (Map.Entry<String, Double> entry : revenueMonth.entrySet()) {%>
                                                <tr>
                                                    <td><%= entry.getKey()%></td>
                                                    <td class="text-end fw-bold">
                                                        <%= df.format(entry.getValue())%>
                                                    </td>
                                                </tr>
                                                <% } %>
                                            </tbody>
                                        </table>
                                    </div>
                                </div>

                                <div class="tab-pane fade" id="quarter" role="tabpanel">
                                    <div class="d-flex justify-content-between align-items-center mb-3">
                                        <h6 class="mb-0 text-muted">Doanh thu quý này</h6>
                                        <%
                                            double quarterTotal = 0;
                                            for (Double value : revenueQuarter.values()) {
                                                quarterTotal += value;
                                            }
                                        %>
                                        <span class="badge bg-warning text-dark">Tổng: <%= df.format(quarterTotal)%> ₫</span>
                                    </div>
                                    <div class="table-responsive">
                                        <table class="table table-striped">
                                            <thead>
                                                <tr>
                                                    <th>Tháng</th>
                                                    <th class="text-end">Doanh thu (₫)</th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <% for (Map.Entry<String, Double> entry : revenueQuarter.entrySet()) {%>
                                                <tr>
                                                    <td><%= entry.getKey()%></td>
                                                    <td class="text-end fw-bold">
                                                        <%= df.format(entry.getValue())%>
                                                    </td>
                                                </tr>
                                                <% } %>
                                            </tbody>
                                        </table>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="col-lg-6 mb-4">
                    <div class="card shadow">
                        <div class="card-header bg-white">
                            <h4 class="card-title mb-0 text-info">
                                <i class="fas fa-envelope me-2"></i>Quản lý liên hệ
                            </h4>
                        </div>
                        <div class="card-body p-0">
                            <div class="table-responsive" style="max-height: 500px; overflow-y: auto;">
                                <table class="table table-hover mb-0">
                                    <thead class="table-light sticky-top">
                                        <tr>
                                            <th>ID</th>
                                            <th>Họ tên</th>
                                            <th>Email</th>
                                            <th>Tiêu đề</th>
                                            <th>Nội dung</th>
                                            <th>Ngày gửi</th>
                                            <th class="text-center">Trạng thái</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <%
                                            SimpleDateFormat dateFormat = new SimpleDateFormat("dd/MM/yyyy HH:mm");
                                            for (Map<String, Object> contact : contacts) {
                                                String rowClass = (Boolean) contact.get("isRead") ? "contact-read" : "contact-unread";
                                        %>
                                        <tr class="<%= rowClass%>">
                                            <td class="fw-bold"><%= contact.get("id")%></td>
                                            <td>
                                                <strong><%= contact.get("name")%></strong>
                                            </td>
                                            <td>
                                                <small><%= contact.get("email")%></small>
                                            </td>
                                            <td>
                                                <div class="text-truncate" style="max-width: 150px;">
                                                    <%= contact.get("title")%>
                                                </div>
                                            </td>
                                            <td>
                                                <div class="content-preview" title="<%= contact.get("content")%>">
                                                    <%= contact.get("content")%>
                                                </div>
                                            </td>
                                            <td>
                                                <small><%= dateFormat.format(contact.get("date"))%></small>
                                            </td>
                                            <td class="text-center">
                                                <% if ((Boolean) contact.get("isRead")) { %>
                                                <span class="badge bg-success">Đã đọc</span>
                                                <% } else { %>
                                                <span class="badge bg-danger badge-new">MỚI</span>
                                                <% } %>
                                            </td>
                                        </tr>
                                        <% } %>
                                        <% if (contacts.isEmpty()) { %>
                                        <tr>
                                            <td colspan="7" class="text-center text-muted py-4">
                                                <i class="fas fa-inbox fa-2x mb-2"></i><br>
                                                Chưa có liên hệ nào
                                            </td>
                                        </tr>
                                        <% }%>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
        <script>
            var tooltipTriggerList = [].slice.call(document.querySelectorAll('[data-bs-toggle="tooltip"]'));
            var tooltipList = tooltipTriggerList.map(function (tooltipTriggerEl) {
                return new bootstrap.Tooltip(tooltipTriggerEl);
            });

            setTimeout(function () {
                window.location.reload();
            }, 300000);

            document.querySelectorAll('.content-preview').forEach(function (element) {
                element.setAttribute('data-bs-toggle', 'tooltip');
                element.setAttribute('data-bs-placement', 'top');
                element.setAttribute('title', element.textContent);
            });
        </script>
    </body>
</html>