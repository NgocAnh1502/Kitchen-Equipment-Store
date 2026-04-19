<%@ page contentType="text/html" pageEncoding="UTF-8"%>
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
        <title>Thanh Toán - Bếp Xinh</title>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">

        <style>
            body {
                font-family: Arial, sans-serif;
                margin: 0;
                background-color: #f0f0f0;
            }
            a {
                text-decoration: none;
                color: inherit;
            }
            .top-bar {
                background-color: #d70018;
                color: white;
                padding: 5px 10%;
                font-size: 0.8em;
                text-align: right;
            }
            .header-main {
                background-color: white;
                display: flex;
                align-items: center;
                justify-content: space-between;
                padding: 15px 10%;
                border-bottom: 1px solid #eee;
            }
            .header-main .logo a {
                display: flex;
                align-items: center;
                gap: 10px;
                font-size: 2em;
                font-weight: bold;
                color: #d70018;
            }
            .header-main .logo img {
                height: 50px;
                width: auto;
            }
            .header-main .search-bar {
                display: flex;
                width: 40%;
            }
            .header-main .search-bar input {
                width: 100%;
                padding: 10px;
                border: 2px solid #d70018;
                border-right: none;
                border-radius: 5px 0 0 5px;
                outline: none;
            }
            .header-main .search-bar button {
                padding: 10px 15px;
                background-color: #d70018;
                color: white;
                border: none;
                border-radius: 0 5px 5px 0;
                cursor: pointer;
            }
            .header-main .header-links {
                display: flex;
                gap: 20px;
                font-weight: bold;
            }

            .nav-bar {
                background-color: #d70018;
                padding: 0 10%;
            }
            .nav-bar ul {
                list-style: none;
                margin: 0;
                padding: 0;
                display: flex;
            }
            .nav-bar ul li a {
                display: block;
                color: white;
                padding: 14px 20px;
                font-weight: bold;
                transition: 0.3s;
            }
            .nav-bar ul li a:hover {
                background-color: #a00;
            }

            .main-container {
                display: flex;
                width: 80%;
                margin: 20px auto;
                gap: 20px;
            }
            .left-menu-container {
                width: 20%;
                background-color: white;
                border-radius: 8px;
                box-shadow: 0 2px 4px rgba(0,0,0,0.1);
                align-self: flex-start;
            }
            .left-menu-container h3 {
                background-color: #f7f7f7;
                padding: 15px;
                margin: 0;
                border-radius: 8px 8px 0 0;
                border-bottom: 1px solid #eee;
            }
            .left-menu-container ul {
                list-style: none;
                padding: 10px;
                margin: 0;
            }
            .left-menu-container ul li a {
                display: block;
                padding: 10px 12px;
                border-radius: 5px;
                font-weight: bold;
            }
            .left-menu-container ul li a:hover {
                background-color: #f0f0f0;
            }
            /* Submenu CSS */
            .left-menu-container ul li.has-children > a {
                background-color: #f7f7f7;
                color: #333;
            }
            .left-menu-container ul li.has-children > a:hover {
                background-color: #333;
                color: white;
            }
            .left-menu-container ul li ul.submenu {
                display: none;
                list-style: none;
                padding: 5px 0 0 0;
            }
            .left-menu-container ul li ul.submenu li a {
                background-color: white;
                font-weight: normal;
                color: #555;
                padding-left: 25px;
            }
            .left-menu-container ul li.has-children:hover > ul.submenu {
                display: block;
            }

            .right-content-container {
                width: 80%;
            }
            .footer {
                background-color: #f7f7f7;
                color: #333;
                padding: 20px;
                text-align: center;
                margin-top: 30px;
                border-top: 1px solid #eee;
            }

            .checkout-container {
                background-color: white;
                padding: 30px;
                border-radius: 8px;
                box-shadow: 0 2px 4px rgba(0,0,0,0.1);
            }
            .checkout-columns {
                display: flex;
                gap: 30px;
            }
            .checkout-info {
                width: 50%;
            }
            .checkout-summary {
                width: 50%;
            }

            .form-group {
                margin-bottom: 15px;
            }
            .form-group label {
                display: block;
                margin-bottom: 5px;
                font-weight: bold;
            }
            .form-group input {
                width: 100%;
                padding: 10px;
                border: 1px solid #ccc;
                border-radius: 4px;
                box-sizing: border-box;
            }
            .form-button {
                padding: 12px 25px;
                background-color: #d70018;
                color: white;
                border: none;
                border-radius: 5px;
                cursor: pointer;
                font-size: 1.1em;
                font-weight: bold;
                width: 100%;
            }
            .form-button:hover {
                background-color: #a00;
            }

            .message.error {
                background-color: #f8d7da;
                color: #721c24;
                padding: 10px;
                border-radius: 5px;
                margin-bottom: 15px;
            }

            .cart-table {
                width: 100%;
                border-collapse: collapse;
                margin-top: 10px;
                background-color: #fff;
                border: 1px solid #eee;
                border-radius: 8px;
                overflow: hidden;
            }
            .cart-table th, .cart-table td {
                border-bottom: 1px solid #ddd;
                padding: 10px;
                text-align: left;
            }
            .cart-table th {
                background-color: #f7f7f7;
            }

            .summary-box {
                margin-top: 20px;
                padding-top: 15px;
                border-top: 2px solid #eee;
            }
            .summary-row {
                display: flex;
                justify-content: space-between;
                margin-bottom: 10px;
                font-size: 1.1em;
                color: #555;
            }
            .summary-row.total {
                font-size: 1.6em;
                font-weight: bold;
                color: #d70018;
                margin-top: 10px;
                border-top: 1px dashed #ccc;
                padding-top: 15px;
            }

            /* Modal */
            .modal {
                display: none;
                position: fixed;
                z-index: 1000;
                left: 0;
                top: 0;
                width: 100%;
                height: 100%;
                overflow: auto;
                background-color: rgba(0,0,0,0.6);
            }
            .modal-content {
                background-color: #fefefe;
                margin: 5% auto;
                padding: 20px;
                border: 1px solid #888;
                width: 400px;
                border-radius: 8px;
                text-align: center;
                box-shadow: 0 4px 8px 0 rgba(0,0,0,0.2);
            }
            .modal-content img {
                width: 250px;
                height: 250px;
                margin-bottom: 15px;
                object-fit: contain;
            }
            .close-btn {
                color: #aaa;
                float: right;
                font-size: 28px;
                font-weight: bold;
                cursor: pointer;
            }
            .close-btn:hover {
                color: black;
            }
        </style>
    </head>

    <body>
        <div class="top-bar"><i class="fa-solid fa-phone"></i> Hotline: 0123.456.789 | Showroom: 123 ABC, Hà Nội</div>
        <header class="header-main">
            <div class="logo"><a href="home"><img src="images/logo.png" alt="Bếp Xinh"> Bếp Xinh</a></div>
            <form class="search-bar" action="home" method="GET">
                <input type="text" name="search" placeholder="Bạn cần tìm gì?">
                <button type="submit">Tìm</button>
            </form>
            <div class="header-links">
                <a href="cart"><i class="fa-solid fa-cart-shopping"></i> Giỏ Hàng</a>
                <% NguoiDung user = (NguoiDung) session.getAttribute("account");
                    if (user == null) { %>
                <a href="login"><i class="fa-solid fa-right-to-bracket"></i> Đăng Nhập</a>
                <% } else {%>
                <a href="#"><i class="fa-solid fa-user"></i> <%= user.getHoTen()%></a>
                <% } %>
            </div>
        </header>

        <nav class="nav-bar">
            <ul>
                <li><a href="home">Trang Chủ</a></li>
                <li><a href="contact">Liên Hệ</a></li>
                <% if (user == null) { %> <li><a href="register">Đăng Ký</a></li> <% } else { %> <li><a href="login?action=logout">Đăng Xuất</a></li> <% } %>
            </ul>
        </nav>

        <div class="main-container">
            <aside class="left-menu-container">
                <h3>Danh Mục</h3>
                <ul>
                    <li><a href="home"><b>Tất Cả Sản Phẩm</b></a></li>
                        <% List<DanhMuc> listCategories = (List<DanhMuc>) request.getAttribute("listCategories");
                            if (listCategories != null) {
                                for (DanhMuc category : listCategories) {
                                if (category.getParentCategoryID() == null) {%>
                    <li class="has-children">
                        <a href="home?cid=<%= category.getCategoryID()%>"><%= category.getTenDanhMuc()%></a>
                        <ul class="submenu">
                            <% for (DanhMuc sub : listCategories) {
                                    if (sub.getParentCategoryID() != null && sub.getParentCategoryID().equals(category.getCategoryID())) {%>
                            <li><a href="home?cid=<%= sub.getCategoryID()%>"><%= sub.getTenDanhMuc()%></a></li>
                                <% }
                                } %>
                        </ul>
                    </li>
                    <% }
                            }
                        } %>
                </ul>
            </aside>

            <main class="right-content-container">
                <div class="checkout-container">
                    <h2>Xác Nhận Đơn Hàng</h2>
                    <div class="checkout-columns">

                        <div class="checkout-info">
                            <h3>Thông Tin Giao Hàng</h3>
                            <form class="contact-form" action="checkout" method="POST" id="checkoutForm">
                                <% String message = (String) request.getAttribute("message");
                                    if (message != null) {%><div class="message error"><%= message%></div><% }%>

                                <div class="form-group">
                                    <label>Họ Tên:</label>
                                    <input type="text" id="tenNguoiNhan" name="tenNguoiNhan" value="<%= user.getHoTen()%>">
                                </div>
                                <div class="form-group">
                                    <label>Địa Chỉ:</label>
                                    <input type="text" id="diaChi" name="diaChi" value="<%= user.getDiaChiChinh() != null ? user.getDiaChiChinh() : ""%>">
                                </div>
                                <div class="form-group">
                                    <label>Số Điện Thoại:</label>
                                    <input type="text" id="sdt" name="sdt" value="<%= user.getSoDienThoai() != null ? user.getSoDienThoai() : ""%>">
                                </div>
                                <div class="form-group">
                                    <label>Ghi chú:</label>
                                    <input type="text" name="ghiChu" placeholder="Ghi chú về đơn hàng...">
                                </div>
                                <button type="button" class="form-button" id="openQrModalBtn">Xác Nhận Đặt Hàng</button>
                            </form>
                        </div>

                        <div class="checkout-summary">
                            <h3>Tóm Tắt Đơn Hàng</h3>
                            <%
                                Locale vn = new Locale("vi", "VN");
                                NumberFormat vnFormat = NumberFormat.getCurrencyInstance(vn);
                                Cart cart = (Cart) request.getAttribute("cart");
                                double tongTienHang = cart.getTotalMoney();
                                double thueVAT = tongTienHang * 0.10;
                                double tongThanhToan = tongTienHang + thueVAT;
                            %>
                            <table class="cart-table">
                                <thead><tr><th>Sản Phẩm</th><th>SL</th><th>Thành Tiền</th></tr></thead>
                                <tbody>
                                    <% for (Item item : cart.getItems()) {%>
                                    <tr>
                                        <td><%= item.getProduct().getTenSanPham()%></td>
                                        <td><%= item.getQuantity()%></td>
                                        <td><%= vnFormat.format(item.getQuantity() * item.getProduct().getGia().doubleValue())%></td>
                                    </tr>
                                    <% }%>
                                </tbody>
                            </table>

                            <div class="summary-box">
                                <div class="summary-row">
                                    <span>Tổng tiền hàng:</span>
                                    <span><%= vnFormat.format(tongTienHang)%></span>
                                </div>
                                <div class="summary-row">
                                    <span>Thuế VAT (10%):</span>
                                    <span><%= vnFormat.format(thueVAT)%></span>
                                </div>
                                <div class="summary-row total">
                                    <span>Tổng Thanh Toán:</span>
                                    <span><%= vnFormat.format(tongThanhToan)%></span>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </main>
        </div>

        <div id="qrModal" class="modal">
            <div class="modal-content">
                <span class="close-btn" id="closeQrModal">&times;</span>
                <h3 style="color: #d70018;">Quét mã thanh toán</h3>
                <p>Sử dụng App Ngân hàng hoặc Ví điện tử</p>

                <img src="images/qr_momo.png" alt="Mã QR">

                <div style="background: #f9f9f9; padding: 15px; border-radius: 5px; margin-bottom: 15px;">
                    <p style="margin: 5px 0;">Số tiền: <strong style="color: #d70018; font-size: 1.2em;"><%= vnFormat.format(tongThanhToan)%></strong></p>
                    <p style="margin: 5px 0;">Nội dung: <strong><%= user.getSoDienThoai()%> Thanh toan</strong></p>
                </div>

                <button type="button" class="form-button" id="submitFormBtn" style="background-color: #28a745;">Đã Thanh Toán</button>
            </div>
        </div>

        <footer class="footer"><p>Footer Content Here</p></footer>

        <script>
            var modal = document.getElementById("qrModal");
            var btnOpen = document.getElementById("openQrModalBtn");
            var btnClose = document.getElementById("closeQrModal");
            var btnSubmit = document.getElementById("submitFormBtn");
            var form = document.getElementById("checkoutForm");

            btnOpen.onclick = function () {
                var ten = document.getElementById("tenNguoiNhan").value;
                var dc = document.getElementById("diaChi").value;
                var sdt = document.getElementById("sdt").value;

                if (ten.trim() === "" || dc.trim() === "" || sdt.trim() === "") {
                    alert("Vui lòng nhập đầy đủ thông tin giao hàng!");
                    return;
                }
                modal.style.display = "block";
            }
            btnClose.onclick = function () {
                modal.style.display = "none";
            }
            window.onclick = function (event) {
                if (event.target == modal)
                    modal.style.display = "none";
            }
            btnSubmit.onclick = function () {
                form.submit();
            }
        </script>
    </body>
</html>