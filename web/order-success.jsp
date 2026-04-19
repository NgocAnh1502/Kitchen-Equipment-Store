<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="model.DanhMuc" %>
<%@ page import="model.NguoiDung" %>
<%@ page import="model.LichSuThanhToan" %>
<%@ page import="java.util.List" %>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Đặt Hàng Thành Công - Bếp Xinh</title>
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
            .top-bar i {
                margin-right: 5px;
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
                font-size: 1em;
            }
            .header-main .header-links {
                display: flex;
                gap: 20px;
            }
            .header-main .header-links a {
                display: flex;
                align-items: center;
                gap: 5px;
                font-weight: bold;
            }
            .header-main .header-links a i {
                margin-right: 5px;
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
                transition: background-color 0.3s;
            }
            .nav-bar ul li a i {
                margin-right: 8px;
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
            .left-menu-container ul li {
                margin-bottom: 2px;
                position: relative;
            }
            .left-menu-container ul li a {
                display: block;
                padding: 10px 12px;
                border-radius: 5px;
                font-weight: bold;
                transition: background-color 0.3s, color 0.3s;
            }
            .left-menu-container ul li a:hover {
                background-color: #f0f0f0;
            }
            .left-menu-container ul li.has-children > a {
                background-color: #f7f7f7;
                font-weight: bold;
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
                margin: 0;
            }
            .left-menu-container ul li ul.submenu li a {
                background-color: white;
                font-weight: normal;
                color: #555;
                padding: 8px 10px;
                padding-left: 25px;
            }
            .left-menu-container ul li ul.submenu li a:hover {
                background-color: #f0f0f0;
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
                font-size: 0.9em;
                border-top: 1px solid #eee;
            }

            .form-container {
                background-color: white;
                padding: 30px;
                border-radius: 8px;
                box-shadow: 0 2px 4px rgba(0,0,0,0.1);
                text-align: center; 
            }
            .form-button {
                display: inline-block; 
                padding: 12px 25px;
                background-color: #d70018;
                color: white;
                border: none;
                border-radius: 5px;
                cursor: pointer;
                font-size: 1.1em;
                font-weight: bold;
                transition: background-color 0.3s;
                margin-top: 15px;
            }
            .form-button:hover {
                background-color: #a00;
            }
            
            .form-button.print-button {
                background-color: #007bff;
                margin-left: 10px; 
            }
            .form-button.print-button:hover {
                background-color: #0056b3;
            }
            .success-icon {
                font-size: 50px; 
                color: #28a745; 
                margin-bottom: 15px;
            }

        </style>
    </head>

    <body>

        <div class="top-bar">
            <i class="fa-solid fa-phone"></i> Hotline: 0123.456.789 | <i class="fa-solid fa-store"></i> Showroom: 123 ABC, Hà Nội
        </div>

        <header class="header-main">
            <div class="logo">
                <a href="home">
                    <img src="images/logo.png" alt="Bếp Xinh Logo"> 
                    Bếp Xinh
                </a>
            </div>

            <form class="search-bar" action="home" method="GET">
                <input type="text" name="search" placeholder="Bạn cần tìm gì?">
                <button type="submit">Tìm</button>
            </form>

            <div class="header-links">
                <a href="cart">
                    <i class="fa-solid fa-cart-shopping"></i> Giỏ Hàng
                </a>
                <%
                    NguoiDung user = (NguoiDung) session.getAttribute("account");
                    if (user == null) {
                %>
                <a href="login">
                    <i class="fa-solid fa-right-to-bracket"></i> Đăng Nhập
                </a>
                <% } else {%>
                <a href="#">
                    <i class="fa-solid fa-user"></i> Xin chào, <%= user.getHoTen()%>
                </a>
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
                        <%
                            List<DanhMuc> listCategories = (List<DanhMuc>) request.getAttribute("listCategories");

                            if (listCategories != null) {
                                for (DanhMuc category : listCategories) {
                                    if (category.getParentCategoryID() == null) {
                        %>
                    <li class="has-children">
                        <a href="home?cid=<%= category.getCategoryID()%>">
                            <%= category.getTenDanhMuc()%>
                        </a>
                        <ul class="submenu">
                            <%
                                for (DanhMuc subCategory : listCategories) {
                                    if (subCategory.getParentCategoryID() != null && subCategory.getParentCategoryID().equals(category.getCategoryID())) {
                            %>
                            <li>
                                <a href="home?cid=<%= subCategory.getCategoryID()%>">
                                    <%= subCategory.getTenDanhMuc()%>
                                </a>
                            </li>
                            <%
                                    }
                                }
                            %>
                        </ul>
                    </li>
                    <%
                                } 
                            }
                        }
                    %>
                </ul>
            </aside>

            <main class="right-content-container">

                <%
                    String maDonHang = (String) request.getAttribute("maDonHang");
                %>


                <div class="form-container">
                    
                    <div class="success-icon">
                        <i class="fa-solid fa-circle-check"></i>
                    </div>
                    
                    <h2>Đặt Hàng Thành Công!</h2>
                    
                    <p>Cảm ơn bạn đã mua hàng. Mã đơn hàng của bạn là: <strong><%= maDonHang != null ? maDonHang : "N/A" %></strong></p>
                    
                    <p>
                        <a href="home" class="form-button">Tiếp tục mua sắm</a>
                        
                        <button type="button" class="form-button print-button" onclick="openInvoice()">
                            <i class="fa-solid fa-print"></i> In Hóa Đơn
                        </button>
                    </p>
                </div>

            </main>
        </div>

        <footer class="footer">
            <p>Nguyễn Như Đạt - 05/09/2004 | Trương Ngọc Ánh - 15/02/2004 | Hoàng Thị Ngọc Ánh - 18/03/2004</p>
        </footer>
        
        <script>
            function openInvoice() {
                window.open('invoice?id=<%= maDonHang %>', 
                            'InvoiceWindow', 
                            'width=800,height=700,scrollbars=yes');
            }
        </script>

    </body>
</html>