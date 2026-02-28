<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<%-- Import các model cần thiết --%>
<%@ page import="java.util.List" %>
<%@ page import="model.DanhMuc" %>
<%@ page import="model.SanPham" %>
<%@ page import="java.math.BigDecimal" %>
<%@ page import="java.text.NumberFormat" %>
<%@ page import="java.util.Locale" %>
<%@ page import="model.NguoiDung" %>
<%@ page import="model.Cart" %>
<%@ page import="model.Item" %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Giỏ Hàng - Bếp Xinh</title>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">

        <style>
            /* --- CSS TỔNG THỂ (GIỮ NGUYÊN) --- */
            body { font-family: Arial, sans-serif; margin: 0; background-color: #f0f0f0; }
            a { text-decoration: none; color: inherit; }

            /* Top Bar */
            .top-bar { background-color: #d70018; color: white; padding: 5px 10%; font-size: 0.8em; text-align: right; }
            .top-bar i { margin-right: 5px; }

            /* Header */
            .header-main { background-color: white; display: flex; align-items: center; justify-content: space-between; padding: 15px 10%; border-bottom: 1px solid #eee; }
            .header-main .logo a { display: flex; align-items: center; gap: 10px; font-size: 2em; font-weight: bold; color: #d70018; }
            .header-main .logo img { height: 50px; width: auto; }
            .header-main .search-bar { display: flex; width: 40%; }
            .header-main .search-bar input { width: 100%; padding: 10px; border: 2px solid #d70018; border-right: none; border-radius: 5px 0 0 5px; outline: none; }
            .header-main .search-bar button { padding: 10px 15px; background-color: #d70018; color: white; border: none; border-radius: 0 5px 5px 0; cursor: pointer; font-size: 1em; }
            .header-main .header-links { display: flex; gap: 20px; }
            .header-main .header-links a { display: flex; align-items: center; gap: 5px; font-weight: bold; }

            /* Nav Bar */
            .nav-bar { background-color: #d70018; padding: 0 10%; }
            .nav-bar ul { list-style: none; margin: 0; padding: 0; display: flex; }
            .nav-bar ul li a { display: block; color: white; padding: 14px 20px; font-weight: bold; transition: background-color 0.3s; }
            .nav-bar ul li a:hover { background-color: #a00; }

            /* Layout */
            .main-container { display: flex; width: 80%; margin: 20px auto; gap: 20px; }
            .left-menu-container { width: 20%; background-color: white; border-radius: 8px; box-shadow: 0 2px 4px rgba(0,0,0,0.1); align-self: flex-start; }
            .left-menu-container h3 { background-color: #f7f7f7; padding: 15px; margin: 0; border-radius: 8px 8px 0 0; border-bottom: 1px solid #eee; }
            .left-menu-container ul { list-style: none; padding: 10px; margin: 0; }
            .left-menu-container ul li a { display: block; padding: 10px 12px; border-radius: 5px; font-weight: bold; }
            .left-menu-container ul li a:hover { background-color: #f0f0f0; }
            .right-content-container { width: 80%; }

            /* Footer */
            .footer { background-color: #f7f7f7; color: #333; padding: 20px; text-align: center; margin-top: 30px; border-top: 1px solid #eee; }

            /* Cart & Form Specifics */
            .form-container { background-color: white; padding: 30px; border-radius: 8px; box-shadow: 0 2px 4px rgba(0,0,0,0.1); }
            .form-button { padding: 12px 25px; background-color: #d70018; color: white; border: none; border-radius: 5px; cursor: pointer; font-size: 1.1em; font-weight: bold; }
            .form-button:hover { background-color: #a00; }

            /* --- CSS BẢNG GIỎ HÀNG (ĐÃ CẬP NHẬT) --- */
            .cart-table { width: 100%; border-collapse: collapse; margin-top: 20px; background-color: white; border-radius: 8px; box-shadow: 0 2px 4px rgba(0,0,0,0.1); overflow: hidden; }
            .cart-table th, .cart-table td { border-bottom: 1px solid #ddd; padding: 12px; text-align: center; vertical-align: middle; }
            .cart-table th { background-color: #f7f7f7; font-weight: bold; text-align: center; }
            .cart-table td { text-align: center; } /* Căn giữa nội dung bảng */
            .cart-table img { width: 70px; height: 70px; object-fit: cover; border-radius: 5px; border: 1px solid #eee; }
            .remove-link { color: #dc3545; text-decoration: none; font-weight: bold; padding: 5px 10px; border: 1px solid #dc3545; border-radius: 4px; transition: 0.3s; }
            .remove-link:hover { background-color: #dc3545; color: white; }

            /* CSS cho ô nhập số lượng */
            .qty-group { display: flex; align-items: center; justify-content: center; gap: 5px; }
            .qty-input { width: 50px; padding: 5px; text-align: center; border: 1px solid #ccc; border-radius: 4px; }
            .btn-update { background: none; border: none; color: #007bff; cursor: pointer; font-size: 1.2em; transition: 0.3s; }
            .btn-update:hover { color: #0056b3; transform: rotate(180deg); }

            /* CSS cho phần Tổng tiền và Thuế */
            .cart-summary { background-color: white; padding: 20px; margin-top: 20px; border-radius: 8px; text-align: right; box-shadow: 0 2px 4px rgba(0,0,0,0.1); }
            .cart-summary p { margin: 8px 0; font-size: 1.1em; color: #555; }
            .cart-summary .final-total { font-size: 1.8em; font-weight: bold; color: #d70018; margin-top: 10px; border-top: 1px solid #eee; padding-top: 10px; }
            .checkout-btn-container { text-align: right; margin-top: 20px; }
        </style>
    </head>

    <body>

        <div class="top-bar">
            <i class="fa-solid fa-phone"></i> Hotline: 0123.456.789 | <i class="fa-solid fa-store"></i> Showroom: Số 218 Lĩnh Nam, Phường Hoàng Mai, TP. Hà Nội
        </div>

        <header class="header-main">
            <div class="logo">
                <a href="home"><img src="images/logo.png" alt="Bếp Xinh Logo"> Bếp Xinh</a>
            </div>
            <form class="search-bar" action="home" method="GET">
                <input type="text" name="search" placeholder="Bạn cần tìm gì?">
                <button type="submit">Tìm</button>
            </form>
            <div class="header-links">
                <a href="cart"><i class="fa-solid fa-cart-shopping"></i> Giỏ Hàng</a>
                <%
                    NguoiDung user = (NguoiDung) session.getAttribute("account");
                    if (user == null) {
                %>
                <a href="login"><i class="fa-solid fa-right-to-bracket"></i> Đăng Nhập</a>
                <% } else {%>
                <a href="#"><i class="fa-solid fa-user"></i> Xin chào, <%= user.getHoTen()%></a>
                <% } %>
            </div>
        </header>

        <nav class="nav-bar">
            <ul>
                <li><a href="home"><i class="fa-solid fa-house"></i> Trang Chủ</a></li>
                <li><a href="contact"><i class="fa-solid fa-envelope"></i> Liên Hệ</a></li>
                <% if (user == null) { %>
                <li><a href="register"><i class="fa-solid fa-user-plus"></i> Đăng Ký</a></li>
                <% } else { %>
                <li><a href="login?action=logout"><i class="fa-solid fa-right-from-bracket"></i> Đăng Xuất</a></li>
                <% } %>
            </ul>
        </nav>

        <div class="main-container">
            <aside class="left-menu-container">
                <h3>Danh Mục Sản Phẩm</h3>
                <ul>
                    <li><a href="home"><b>Tất Cả Sản Phẩm</b></a></li>
                    <%-- Code logic danh mục giữ nguyên như cũ --%>
                    <%
                        List<DanhMuc> listCategories = (List<DanhMuc>) request.getAttribute("listCategories");
                        if (listCategories != null) {
                            for (DanhMuc category : listCategories) {
                                if (category.getParentCategoryID() == null) {
                    %>
                    <li><a href="home?cid=<%= category.getCategoryID()%>"><%= category.getTenDanhMuc()%></a></li>
                    <%
                                }
                            }
                        }
                    %>
                </ul>
            </aside>

            <main class="right-content-container">
                <h2>Giỏ Hàng Của Bạn</h2>

                <%
                    // 0. Chuẩn bị định dạng tiền tệ
                    Locale vn = new Locale("vi", "VN");
                    NumberFormat vnFormat = NumberFormat.getCurrencyInstance(vn);

                    // 1. Lấy giỏ hàng
                    Cart cart = (Cart) request.getAttribute("cart");

                    if (cart == null || cart.getItems().isEmpty()) {
                %>
                <div class="form-container">
                    <p style="text-align: center; font-size: 1.2em;">Giỏ hàng của bạn đang trống. <a href="home" style="color: #d70018;">Mua sắm ngay!</a></p>
                </div>
                <%
                    } else {
                %>
                <table class="cart-table">
                    <thead>
                        <tr>
                            <th>Mã SP</th> <th>Hình Ảnh</th>
                            <th style="text-align: left;">Tên Sản Phẩm</th>
                            <th>Số Lượng</th>
                            <th>Đơn Giá</th>
                            <th>Thành Tiền</th>
                            <th>Xóa</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% for (Item item : cart.getItems()) {%>
                        <tr>
                            <%-- Cột Mã Sản Phẩm --%>
                            <td><b><%= item.getProduct().getDetailID() %></b></td>

                            <%-- Cột Hình Ảnh --%>
                            <td>
                                <img src="<%= item.getProduct().getHinhAnh()%>" alt="<%= item.getProduct().getTenSanPham()%>">
                            </td>

                            <%-- Cột Tên Sản Phẩm --%>
                            <td style="text-align: left;">
                                <a href="detail?id=<%= item.getProduct().getDetailID()%>" style="font-weight: bold;">
                                    <%= item.getProduct().getTenSanPham()%>
                                </a>
                            </td>

                            <%-- Cột Số Lượng (Có thể sửa) --%>
                            <td>
                                <form action="cart" method="GET" class="qty-group">
                                    <input type="hidden" name="action" value="update">
                                    <input type="hidden" name="id" value="<%= item.getProduct().getDetailID() %>">
                                    
                                    <input type="number" name="quantity" class="qty-input" value="<%= item.getQuantity()%>" min="1">
                                    
                                    <button type="submit" class="btn-update" title="Cập nhật số lượng">
                                        <i class="fa-solid fa-rotate"></i>
                                    </button>
                                </form>
                            </td>

                            <%-- Cột Đơn Giá --%>
                            <td style="color: #555;"><%= vnFormat.format(item.getProduct().getGia())%></td>

                            <%-- Cột Thành Tiền (Giá * SL) --%>
                            <td style="color: #d70018; font-weight: bold;">
                                <%= vnFormat.format(item.getQuantity() * item.getProduct().getGia().doubleValue())%>
                            </td>

                            <%-- Cột Xóa --%>
                            <td>
                                <a href="cart?action=remove&id=<%= item.getProduct().getDetailID()%>" class="remove-link" onclick="return confirm('Bạn có chắc muốn xóa sản phẩm này?');">
                                    <i class="fa-solid fa-trash"></i>
                                </a>
                            </td>
                        </tr>
                        <% }%>
                    </tbody>
                </table>

                <%-- PHẦN TÍNH TOÁN TỔNG TIỀN VÀ THUẾ --%>
                <%
                    double tongTienHang = cart.getTotalMoney(); // Lấy tổng tiền hàng từ Cart
                    double thueVAT = tongTienHang * 0.10; // Tính 10% thuế
                    double tongThanhToan = tongTienHang + thueVAT; // Tổng phải trả
                %>

                <div class="cart-summary">
                    <p>Tổng tiền hàng: <b><%= vnFormat.format(tongTienHang)%></b></p>
                    <p>Thuế GTGT (VAT 10%): <b><%= vnFormat.format(thueVAT)%></b></p>
                    <p class="final-total">Tổng thanh toán: <%= vnFormat.format(tongThanhToan)%></p>
                </div>

                <div class="checkout-btn-container">
                    <a href="home" style="margin-right: 15px; color: #555; text-decoration: underline;">Tiếp tục mua hàng</a>
                    <a href="checkout" class="form-button">Tiến Hành Thanh Toán</a>
                </div>
                <%
                    } // Đóng else
                %>

            </main>
        </div>

        <footer class="footer">
            <p>Nguyễn Như Đạt - 05/09/2004 | Trương Ngọc Anh - 15/02/2004 | Hoàng Thị Ngọc Ánh - 18/03/2004</p>
        </footer>

    </body>
</html>