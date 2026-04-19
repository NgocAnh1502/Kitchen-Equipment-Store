<%@ page import="model.NguoiDung, java.sql.*, java.text.DecimalFormat, java.util.*" %>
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

    DecimalFormat df = new DecimalFormat("#,###");
    String message = "";
    String messageType = "";
    if ("POST".equalsIgnoreCase(request.getMethod()) && "add".equals(request.getParameter("action"))) {
        String productName = request.getParameter("productName");
        String categoryStr = request.getParameter("category");
        String priceStr = request.getParameter("price");
        String quantityStr = request.getParameter("quantity");
        String description = request.getParameter("description");
        String sku = request.getParameter("sku");
        String image = request.getParameter("image");
        String detail = request.getParameter("detail");

        try {
            double price = Double.parseDouble(priceStr);
            int quantity = Integer.parseInt(quantityStr);
            int category = Integer.parseInt(categoryStr);

            Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);

            String sql = "INSERT INTO menu (TenSanPham, MoTa, CategoryID, Gia, SoLuongTonKho, SKU, HinhAnh, TenChiTiet) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
            PreparedStatement pst = conn.prepareStatement(sql);
            pst.setString(1, productName);
            pst.setString(2, description);
            pst.setInt(3, category);
            pst.setDouble(4, price);
            pst.setInt(5, quantity);
            pst.setString(6, sku);
            pst.setString(7, image);
            pst.setString(8, detail);

            int rows = pst.executeUpdate();
            if (rows > 0) {
                message = "Thêm sản phẩm thành công!";
                messageType = "success";
            }

            pst.close();
            conn.close();
        } catch (Exception e) {
            message = "Lỗi khi thêm sản phẩm: " + e.getMessage();
            messageType = "danger";
        }
    }

    if ("POST".equalsIgnoreCase(request.getMethod()) && "update".equals(request.getParameter("action"))) {
        String productIdStr = request.getParameter("productId");
        String quantityStr = request.getParameter("quantity");

        try {
            int quantity = Integer.parseInt(quantityStr);
            int productId = Integer.parseInt(productIdStr);

            Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);
            String sql = "UPDATE menu SET SoLuongTonKho = ? WHERE ProductID = ?";
            PreparedStatement pst = conn.prepareStatement(sql);
            pst.setInt(1, quantity);
            pst.setInt(2, productId);

            int rows = pst.executeUpdate();
            if (rows > 0) {
                message = "Cập nhật số lượng thành công!";
                messageType = "success";
            }

            pst.close();
            conn.close();
        } catch (Exception e) {
            message = "Lỗi khi cập nhật số lượng: " + e.getMessage();
            messageType = "danger";
        }
    }

    if ("POST".equalsIgnoreCase(request.getMethod()) && "import".equals(request.getParameter("action"))) {
        String productIdStr = request.getParameter("productId");
        String importQuantityStr = request.getParameter("importQuantity");
        String importPriceStr = request.getParameter("importPrice");
        String note = request.getParameter("note");
        String productName = request.getParameter("productName");
        Connection conn = null;
        PreparedStatement pstUpdate = null;
        PreparedStatement pstInsertHistory = null;

        try {
            int importQuantity = Integer.parseInt(importQuantityStr);
            double importPrice = Double.parseDouble(importPriceStr);
            int productId = Integer.parseInt(productIdStr);
            int adminId = user.getUserID();
            String adminName = user.getHoTen();
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);
            conn.setAutoCommit(false);

            String updateSql = "UPDATE menu SET SoLuongTonKho = SoLuongTonKho + ? WHERE ProductID = ?";
            pstUpdate = conn.prepareStatement(updateSql);
            pstUpdate.setInt(1, importQuantity);
            pstUpdate.setInt(2, productId);
            int rowsUpdated = pstUpdate.executeUpdate();

            String historySql = "INSERT INTO lichsunhapkho (id_sanpham, ten_sanpham, soluong_nhap, don_gia_nhap, id_nguoidung, ten_nguoidung, ghi_chu) VALUES (?, ?, ?, ?, ?, ?, ?)";
            pstInsertHistory = conn.prepareStatement(historySql);
            pstInsertHistory.setInt(1, productId);
            pstInsertHistory.setString(2, productName);
            pstInsertHistory.setInt(3, importQuantity);
            pstInsertHistory.setDouble(4, importPrice);
            pstInsertHistory.setInt(5, adminId);
            pstInsertHistory.setString(6, adminName);
            pstInsertHistory.setString(7, note);
            int rowsInserted = pstInsertHistory.executeUpdate();

            if (rowsUpdated > 0 && rowsInserted > 0) {
                conn.commit();
                message = "Nhập kho thành công! Đã ghi lại lịch sử.";
                messageType = "success";
            } else {
                conn.rollback();
                message = "Lỗi khi nhập kho: Không thể cập nhật dữ liệu.";
                messageType = "danger";
            }

        } catch (Exception e) {
            if (conn != null) {
                try {
                    conn.rollback();
                } catch (SQLException ex) {
                    ex.printStackTrace();
                }
            }
            message = "Lỗi khi nhập kho: " + e.getMessage();
            messageType = "danger";
            e.printStackTrace();
        } finally {
            if (pstUpdate != null) try {
                pstUpdate.close();
            } catch (SQLException e) {
            }
            if (pstInsertHistory != null) try {
                pstInsertHistory.close();
            } catch (SQLException e) {
            }
            if (conn != null) {
                try {
                    conn.setAutoCommit(true);
                    conn.close();
                } catch (SQLException e) {
                }
            }
        }
    }

    if ("POST".equalsIgnoreCase(request.getMethod()) && "delete".equals(request.getParameter("action"))) {
        String productIdStr = request.getParameter("productId");

        try {
            int productId = Integer.parseInt(productIdStr);

            Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);
            String sql = "DELETE FROM menu WHERE ProductID = ?";
            PreparedStatement pst = conn.prepareStatement(sql);
            pst.setInt(1, productId);

            int rows = pst.executeUpdate();
            if (rows > 0) {
                message = "Xóa sản phẩm thành công!";
                messageType = "success";
            } else {
                message = "Không tìm thấy sản phẩm để xóa!";
                messageType = "warning";
            }

            pst.close();
            conn.close();
        } catch (Exception e) {
            message = "Lỗi khi xóa sản phẩm: " + e.getMessage();
            messageType = "danger";
        }
    }

    List<Map<String, Object>> products = new ArrayList<>();
    List<Map<String, Object>> lowStockProducts = new ArrayList<>();
    Map<Integer, String> categories = new HashMap<>();
    int totalProducts = 0;
    int totalQuantity = 0;
    int lowStockCount = 0;

    Connection conn = null;
    Statement st = null;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);
        st = conn.createStatement();

        try {
            ResultSet categoryRs = st.executeQuery("SELECT CategoryID, CategoryName FROM categories");
            while (categoryRs.next()) {
                categories.put(categoryRs.getInt("CategoryID"), categoryRs.getString("CategoryName"));
            }
        } catch (Exception e) {
            categories.put(1, "Dụng cụ nấu ăn");
            categories.put(2, "Đồ dùng phòng ăn");
            categories.put(3, "Nồi");
            categories.put(4, "Chảo");
            categories.put(5, "Dao,Kéo");
            categories.put(6, "Thớt");
            categories.put(7, "Bát,Đĩa");
            categories.put(8, "Đũa, Muỗng");
            categories.put(9, "Ly, Cốc");
            categories.put(10, "Đồ đựng & Bảo quản");
        }

        String productsQuery
                = "SELECT ProductID, TenSanPham, MoTa, Gia, GiaKhuyenMai, "
                + "SoLuongTonKho, SKU, HinhAnh, NgayTao, CategoryID, TenChiTiet "
                + "FROM menu "
                + "ORDER BY TenSanPham";

        try (ResultSet rs = st.executeQuery(productsQuery)) {
            while (rs.next()) {
                Map<String, Object> product = new HashMap<>();
                product.put("id", rs.getInt("ProductID"));
                product.put("name", rs.getString("TenSanPham"));
                product.put("description", rs.getString("MoTa"));

                int categoryId = rs.getInt("CategoryID");
                String categoryName = categories.get(categoryId);
                if (categoryName == null) {
                    categoryName = "Danh mục " + categoryId;
                }
                product.put("category", categoryName);
                product.put("categoryId", categoryId);

                product.put("price", rs.getDouble("Gia"));
                product.put("salePrice", rs.getDouble("GiaKhuyenMai"));
                product.put("quantity", rs.getInt("SoLuongTonKho"));
                product.put("sku", rs.getString("SKU"));
                product.put("image", rs.getString("HinhAnh"));
                product.put("createdDate", rs.getTimestamp("NgayTao"));
                product.put("detail", rs.getString("TenChiTiet"));
                products.add(product);

                totalQuantity += rs.getInt("SoLuongTonKho");

                if (rs.getInt("SoLuongTonKho") < 10) {
                    lowStockProducts.add(product);
                    lowStockCount++;
                }
            }
        }

        totalProducts = products.size();

    } catch (Exception e) {
        message = "Lỗi khi tải dữ liệu: " + e.getMessage();
        messageType = "danger";
    } finally {
        if (st != null) try {
            st.close();
        } catch (SQLException e) {
        }
        if (conn != null) try {
            conn.close();
        } catch (SQLException e) {
        }
    }
%>

<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Quản lý Kho hàng</title>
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
            .low-stock {
                background-color: #fff3cd !important;
                border-left: 4px solid #ffc107;
            }
            .out-of-stock {
                background-color: #f8d7da !important;
                border-left: 4px solid #dc3545;
            }
            .table th {
                background-color: #f8f9fa;
                border-bottom: 2px solid #dee2e6;
            }
            .nav-tabs .nav-link.active {
                font-weight: 600;
                border-bottom: 3px solid #0d6efd;
            }
            .product-image {
                width: 50px;
                height: 50px;
                object-fit: cover;
                border-radius: 5px;
            }
            .price-original {
                text-decoration: line-through;
                color: #6c757d;
                font-size: 0.9em;
            }
            .price-sale {
                color: #dc3545;
                font-weight: bold;
            }
        </style>
    </head>
    <body class="bg-light">
        <div class="container-fluid py-4">

            <div class="d-flex justify-content-between align-items-center mb-4">
                <div>
                    <h1 class="h3 fw-bold text-primary">
                        <i class="fas fa-warehouse me-2"></i>Quản lý Kho hàng
                    </h1>
                    <p class="text-muted mb-0">Xin chào, <strong><%= user.getHoTen()%></strong></p>
                </div>
                <div>
                    <a href="admin-dashboard.jsp" class="btn btn-outline-primary me-2"> <i class="fas fa-tachometer-alt me-2"></i>Bảng điều khiển
                    </a>
                    <a href="login?action=logout" class="btn btn-outline-danger">
                        <i class="fas fa-sign-out-alt me-2"></i>Đăng xuất
                    </a>
                </div>
            </div>

            <% if (!message.isEmpty()) {%>
            <div class="alert alert-<%= messageType%> alert-dismissible fade show" role="alert">
                <%= message%>
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
            <% }%>

            <div class="row mb-4">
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
                                    <h6 class="card-title text-white-50">Tổng tồn kho</h6>
                                    <h2 class="fw-bold"><%= df.format(totalQuantity)%></h2>
                                </div>
                                <i class="fas fa-cubes fa-3x text-white-50"></i>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="col-xl-3 col-md-6 mb-4">
                    <div class="card stat-card text-bg-warning shadow">
                        <div class="card-body">
                            <div class="d-flex justify-content-between align-items-center">
                                <div>
                                    <h6 class="card-title text-white-50">Sắp hết hàng</h6>
                                    <h2 class="fw-bold"><%= lowStockCount%></h2>
                                </div>
                                <i class="fas fa-exclamation-triangle fa-3x text-white-50"></i>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="col-xl-3 col-md-6 mb-4">
                    <div class="card stat-card text-bg-info shadow">
                        <div class="card-body">
                            <div class="d-flex justify-content-between align-items-center">
                                <div>
                                    <h6 class="card-title text-white-50">Hết hàng</h6>
                                    <h2 class="fw-bold">
                                        <%
                                            int outOfStockCount = 0;
                                            for (Map<String, Object> product : products) {
                                                if ((Integer) product.get("quantity") == 0) {
                                                    outOfStockCount++;
                                                }
                                            }
                                        %>
                                        <%= outOfStockCount%>
                                    </h2>
                                </div>
                                <i class="fas fa-times-circle fa-3x text-white-50"></i>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <ul class="nav nav-tabs mb-4" id="inventoryTab" role="tablist">
                <li class="nav-item" role="presentation">
                    <button class="nav-link active" id="products-tab" data-bs-toggle="tab" data-bs-target="#products" type="button" role="tab">
                        <i class="fas fa-list me-2"></i>Tất cả sản phẩm
                    </button>
                </li>
                <li class="nav-item" role="presentation">
                    <button class="nav-link" id="lowstock-tab" data-bs-toggle="tab" data-bs-target="#lowstock" type="button" role="tab">
                        <i class="fas fa-exclamation-triangle me-2"></i>Sắp hết hàng
                        <% if (lowStockCount > 0) {%>
                        <span class="badge bg-warning rounded-pill"><%= lowStockCount%></span>
                        <% }%>
                    </button>
                </li>
                <li class="nav-item" role="presentation">
                    <button class="nav-link" id="add-tab" data-bs-toggle="tab" data-bs-target="#add" type="button" role="tab">
                        <i class="fas fa-plus-circle me-2"></i>Thêm sản phẩm
                    </button>
                </li>
            </ul>

            <div class="tab-content" id="inventoryTabContent">

                <div class="tab-pane fade show active" id="products" role="tabpanel">
                    <div class="card shadow">
                        <div class="card-header bg-white d-flex justify-content-between align-items-center">
                            <h5 class="card-title mb-0">
                                <i class="fas fa-boxes me-2"></i>Danh sách sản phẩm trong kho
                            </h5>
                            <span class="badge bg-primary">Tổng: <%= totalProducts%> sản phẩm</span>
                        </div>
                        <div class="card-body p-0">
                            <div class="table-responsive">
                                <table class="table table-hover mb-0">
                                    <thead class="table-light">
                                        <tr>
                                            <th>Hình ảnh</th>
                                            <th>Tên sản phẩm</th>
                                            <th>SKU</th>
                                            <th>Danh mục</th>
                                            <th class="text-end">Giá (₫)</th>
                                            <th class="text-center">Số Lượng</th>
                                            <th class="text-center">Trạng thái</th>
                                            <th class="text-center">Thao tác</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <% for (Map<String, Object> product : products) {
                                                int quantity = (Integer) product.get("quantity");
                                                double price = (Double) product.get("price");
                                                double salePrice = product.get("salePrice") != null ? (Double) product.get("salePrice") : 0;
                                                String rowClass = "";
                                                if (quantity == 0) {
                                                    rowClass = "out-of-stock";
                                                } else if (quantity < 10) {
                                                    rowClass = "low-stock";
                                                }
                                        %>
                                        <tr class="<%= rowClass%>">
                                            <td>
                                                <% if (product.get("image") != null && !((String) product.get("image")).isEmpty()) {%>
                                                <img src="<%= product.get("image")%>" alt="<%= product.get("name")%>" class="product-image">
                                                <% } else { %>
                                                <div class="product-image bg-secondary d-flex align-items-center justify-content-center text-white">
                                                    <i class="fas fa-image"></i>
                                                </div>
                                                <% }%>
                                            </td>
                                            <td>
                                                <div class="fw-bold"><%= product.get("name")%></div>
                                                <small class="text-muted"><%= product.get("description") != null ? product.get("description") : ""%></small>
                                            </td>
                                            <td>
                                                <code><%= product.get("sku") != null ? product.get("sku") : "N/A"%></code>
                                            </td>
                                            <td>
                                                <span class="badge bg-secondary"><%= product.get("category") != null ? product.get("category") : "Chưa phân loại"%></span>
                                            </td>
                                            <td class="text-end">
                                                <% if (salePrice > 0 && salePrice < price) {%>
                                                <div class="price-original"><%= df.format(price)%></div>
                                                <div class="price-sale"><%= df.format(salePrice)%></div>
                                                <% } else {%>
                                                <div class="fw-bold text-success"><%= df.format(price)%></div>
                                                <% }%>
                                            </td>
                                            <td class="text-center">
                                                <span class="fw-bold <%= quantity == 0 ? "text-danger" : quantity < 10 ? "text-warning" : "text-success"%>">
                                                    <%= quantity%>
                                                </span>
                                            </td>
                                            <td class="text-center">
                                                <% if (quantity == 0) { %>
                                                <span class="badge bg-danger">Hết hàng</span>
                                                <% } else if (quantity < 10) { %>
                                                <span class="badge bg-warning text-dark">Sắp hết</span>
                                                <% } else { %>
                                                <span class="badge bg-success">Còn hàng</span>
                                                <% }%>
                                            </td>
                                            <td class="text-center">
                                                <div class="btn-group btn-group-sm">
                                                    <button type="button" class="btn btn-outline-primary" data-bs-toggle="modal" 
                                                            data-bs-target="#importModal" data-product-id="<%= product.get("id")%>"
                                                            data-product-name="<%= product.get("name")%>">
                                                        <i class="fas fa-arrow-down"></i>
                                                    </button>
                                                    <button type="button" class="btn btn-outline-warning" data-bs-toggle="modal" 
                                                            data-bs-target="#updateModal" data-product-id="<%= product.get("id")%>"
                                                            data-product-name="<%= product.get("name")%>"
                                                            data-current-quantity="<%= quantity%>">
                                                        <i class="fas fa-edit"></i>
                                                    </button>
                                                    <button type="button" class="btn btn-outline-danger" data-bs-toggle="modal" 
                                                            data-bs-target="#deleteModal" data-product-id="<%= product.get("id")%>"
                                                            data-product-name="<%= product.get("name")%>">
                                                        <i class="fas fa-trash"></i>
                                                    </button>
                                                </div>
                                            </td>
                                        </tr>
                                        <% } %>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="tab-pane fade" id="lowstock" role="tabpanel">
                    <div class="card shadow">
                        <div class="card-header bg-white">
                            <h5 class="card-title mb-0 text-warning">
                                <i class="fas fa-exclamation-triangle me-2"></i>Sản phẩm sắp hết hàng
                            </h5>
                        </div>
                        <div class="card-body p-0">
                            <% if (lowStockProducts.isEmpty()) { %>
                            <div class="text-center py-5">
                                <i class="fas fa-check-circle fa-3x text-success mb-3"></i>
                                <h5 class="text-muted">Không có sản phẩm nào sắp hết hàng</h5>
                            </div>
                            <% } else { %>
                            <div class="table-responsive">
                                <table class="table table-hover mb-0">
                                    <thead class="table-light">
                                        <tr>
                                            <th>Tên sản phẩm</th>
                                            <th>SKU</th>
                                            <th>Danh mục</th>
                                            <th class="text-end">Giá (₫)</th>
                                            <th class="text-center">Số Lượng</th>
                                            <th class="text-center">Mức độ</th>
                                            <th class="text-center">Thao tác</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <% for (Map<String, Object> product : lowStockProducts) {
                                                int quantity = (Integer) product.get("quantity");
                                        %>
                                        <tr class="low-stock">
                                            <td class="fw-bold"><%= product.get("name")%></td>
                                            <td>
                                                <code><%= product.get("sku") != null ? product.get("sku") : "N/A"%></code>
                                            </td>
                                            <td>
                                                <span class="badge bg-secondary"><%= product.get("category") != null ? product.get("category") : "Chưa phân loại"%></span>
                                            </td>
                                            <td class="text-end fw-bold text-success">
                                                <%= df.format(product.get("price"))%>
                                            </td>
                                            <td class="text-center">
                                                <span class="fw-bold text-warning"><%= quantity%></span>
                                            </td>
                                            <td class="text-center">
                                                <% if (quantity < 5) { %>
                                                <span class="badge bg-danger">Rất thấp</span>
                                                <% } else { %>
                                                <span class="badge bg-warning text-dark">Thấp</span>
                                                <% }%>
                                            </td>
                                            <td class="text-center">
                                                <button type="button" class="btn btn-warning btn-sm" data-bs-toggle="modal" 
                                                        data-bs-target="#importModal" data-product-id="<%= product.get("id")%>"
                                                        data-product-name="<%= product.get("name")%>">
                                                    <i class="fas fa-arrow-down me-1"></i>Nhập kho
                                                </button>
                                            </td>
                                        </tr>
                                        <% } %>
                                    </tbody>
                                </table>
                            </div>
                            <% } %>
                        </div>
                    </div>
                </div>

                <div class="tab-pane fade" id="add" role="tabpanel">
                    <div class="card shadow">
                        <div class="card-header bg-white">
                            <h5 class="card-title mb-0 text-success">
                                <i class="fas fa-plus-circle me-2"></i>Thêm sản phẩm mới
                            </h5>
                        </div>
                        <div class="card-body">
                            <form method="POST" id="addProductForm">
                                <input type="hidden" name="action" value="add">

                                <div class="row">
                                    <div class="col-md-6 mb-3">
                                        <label for="productName" class="form-label">Tên sản phẩm <span class="text-danger">*</span></label>
                                        <input type="text" class="form-control" id="productName" name="productName" required>
                                    </div>
                                    <div class="col-md-6 mb-3">
                                        <label for="sku" class="form-label">SKU <span class="text-danger">*</span></label>
                                        <input type="text" class="form-control" id="sku" name="sku" required>
                                    </div>
                                </div>

                                <div class="row">
                                    <div class="col-md-6 mb-3">
                                        <label for="category" class="form-label">Danh mục <span class="text-danger">*</span></label>
                                        <select class="form-select" id="category" name="category" required>
                                            <option value="">Chọn danh mục</option>
                                            <option value="1">Dụng cụ nấu ăn</option>
                                            <option value="2">Đồ dùng phòng ăn</option>
                                            <option value="3">Nồi</option>
                                            <option value="4">Chảo</option>
                                            <option value="5">Dao,Kéo</option>
                                            <option value="6">Thớt</option>
                                            <option value="7">Bát,Đĩa</option>
                                            <option value="8">Đũa,Muỗng</option>
                                            <option value="9">Ly,Cốc</option>
                                            <option value="10">Đồ đựng & Bảo quản</option>
                                        </select>
                                    </div>
                                    <div class="col-md-6 mb-3">
                                        <label for="price" class="form-label">Giá bán (₫) <span class="text-danger">*</span></label>
                                        <input type="number" class="form-control" id="price" name="price" min="0" step="1000" required>
                                    </div>
                                </div>

                                <div class="row">
                                    <div class="col-md-6 mb-3">
                                        <label for="quantity" class="form-label">Số lượng nhập <span class="text-danger">*</span></label>
                                        <input type="number" class="form-control" id="quantity" name="quantity" min="0" required>
                                    </div>
                                    <div class="col-md-6 mb-3">
                                        <label for="image" class="form-label">URL hình ảnh</label>
                                        <input type="text" class="form-control" id="image" name="image" placeholder="https://example.com/image.jpg">
                                    </div>
                                </div>

                                <div class="mb-3">
                                    <label for="description" class="form-label">Mô tả sản phẩm</label>
                                    <textarea class="form-control" id="description" name="description" rows="3"></textarea>
                                </div>

                                <div class="mb-3">
                                    <label for="detail" class="form-label">Chi tiết sản phẩm</label>
                                    <textarea class="form-control" id="detail" name="detail" rows="2"></textarea>
                                </div>

                                <div class="d-grid gap-2 d-md-flex justify-content-md-end">
                                    <button type="reset" class="btn btn-secondary me-md-2">
                                        <i class="fas fa-redo me-2"></i>Nhập lại
                                    </button>
                                    <button type="submit" class="btn btn-success">
                                        <i class="fas fa-save me-2"></i>Thêm sản phẩm
                                    </button>
                                </div>
                            </form>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="modal fade" id="importModal" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog">
                <div class="modal-content">
                    <form method="POST">
                        <input type="hidden" name="action" value="import">
                        <input type="hidden" name="productId" id="importProductId">
                        <input type="hidden" name="productName" id="importProductNameHidden">

                        <div class="modal-header">
                            <h5 class="modal-title">Nhập kho sản phẩm</h5>
                            <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                        </div>
                        <div class="modal-body">
                            <div class="mb-3">
                                <label class="form-label">Sản phẩm</label>
                                <input type="text" class="form-control" id="importProductName" readonly>
                            </div>
                            <div class="mb-3">
                                <label for="importQuantity" class="form-label">Số lượng nhập <span class="text-danger">*</span></label>
                                <input type="number" class="form-control" id="importQuantity" name="importQuantity" min="1" required>
                            </div>

                            <div class="mb-3">
                                <label for="importPrice" class="form-label">Đơn giá nhập (trên 1 SP) <span class="text-danger">*</span></label>
                                <input type="number" class="form-control" id="importPrice" name="importPrice" min="0" step="1000" required>
                            </div>
                            <div class="mb-3">
                                <label for="note" class="form-label">Ghi chú</label>
                                <textarea class="form-control" id="note" name="note" rows="2" placeholder="Lý do nhập kho..."></textarea>
                            </div>
                        </div>
                        <div class="modal-footer">
                            <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Hủy</button>
                            <button type="submit" class="btn btn-primary">Nhập kho</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>

        <div class="modal fade" id="updateModal" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog">
                <div class="modal-content">
                    <form method="POST">
                        <input type="hidden" name="action" value="update">
                        <input type="hidden" name="productId" id="updateProductId">

                        <div class="modal-header">
                            <h5 class="modal-title">Cập nhật số lượng tồn kho</h5>
                            <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                        </div>
                        <div class="modal-body">
                            <div class="mb-3">
                                <label class="form-label">Sản phẩm</label>
                                <input type="text" class="form-control" id="updateProductName" readonly>
                            </div>
                            <div class="mb-3">
                                <label for="updateQuantity" class="form-label">Số lượng hiện tại</label>
                                <input type="number" class="form-control" id="currentQuantity" readonly>
                            </div>
                            <div class="mb-3">
                                <label for="quantity" class="form-label">Số lượng mới <span class="text-danger">*</span></label>
                                <input type="number" class="form-control" id="quantity" name="quantity" min="0" required>
                            </div>
                            <div class="alert alert-warning">
                                <small><i class="fas fa-exclamation-triangle me-2"></i>Chỉ sử dụng tính năng này để điều chỉnh số lượng tồn kho. Để nhập hàng mới, vui lòng sử dụng chức năng "Nhập kho".</small>
                            </div>
                        </div>
                        <div class="modal-footer">
                            <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Hủy</button>
                            <button type="submit" class="btn btn-warning">Cập nhật</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>

        <div class="modal fade" id="deleteModal" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog">
                <div class="modal-content">
                    <form method="POST">
                        <input type="hidden" name="action" value="delete">
                        <input type="hidden" name="productId" id="deleteProductId">

                        <div class="modal-header">
                            <h5 class="modal-title text-danger">Xóa sản phẩm</h5>
                            <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                        </div>
                        <div class="modal-body">
                            <div class="mb-3">
                                <label class="form-label">Sản phẩm sẽ bị xóa</label>
                                <input type="text" class="form-control" id="deleteProductName" readonly>
                            </div>
                            <div class="alert alert-danger">
                                <i class="fas fa-exclamation-triangle me-2"></i>
                                <strong>Cảnh báo:</strong> Thao tác này không thể hoàn tác. Bạn có chắc chắn muốn xóa sản phẩm này?
                            </div>
                        </div>
                        <div class="modal-footer">
                            <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Hủy</button>
                            <button type="submit" class="btn btn-danger">Xóa sản phẩm</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
        <script>
            // Xử lý modal nhập kho
            const importModal = document.getElementById('importModal');
            if (importModal) {
                importModal.addEventListener('show.bs.modal', function (event) {
                    const button = event.relatedTarget;
                    const productId = button.getAttribute('data-product-id');
                    const productName = button.getAttribute('data-product-name');

                    document.getElementById('importProductId').value = productId;
                    document.getElementById('importProductName').value = productName;
                    document.getElementById('importProductNameHidden').value = productName;

                    document.getElementById('importQuantity').value = '';
                    document.getElementById('importPrice').value = '';
                    document.getElementById('note').value = '';
                });
            }

            const updateModal = document.getElementById('updateModal');
            if (updateModal) {
                updateModal.addEventListener('show.bs.modal', function (event) {
                    const button = event.relatedTarget;
                    const productId = button.getAttribute('data-product-id');
                    const productName = button.getAttribute('data-product-name');
                    const currentQuantity = button.getAttribute('data-current-quantity');

                    document.getElementById('updateProductId').value = productId;
                    document.getElementById('updateProductName').value = productName;
                    document.getElementById('currentQuantity').value = currentQuantity;
                    document.getElementById('quantity').value = currentQuantity;
                });
            }

            const deleteModal = document.getElementById('deleteModal');
            if (deleteModal) {
                deleteModal.addEventListener('show.bs.modal', function (event) {
                    const button = event.relatedTarget;
                    const productId = button.getAttribute('data-product-id');
                    const productName = button.getAttribute('data-product-name');

                    document.getElementById('deleteProductId').value = productId;
                    document.getElementById('deleteProductName').value = productName;
                });
            }

            <% if ("success".equals(messageType)) { %>
            setTimeout(function () {
                const productsTab = new bootstrap.Tab(document.getElementById('products-tab'));
                productsTab.show();
            }, 100);
            <% }%>
        </script>
    </body>
</html>