<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<%-- Thêm 2 dòng import này để JSP hiểu 'List' và 'DanhMuc' là gì --%>
<%@ page import="java.util.List" %>
<%@ page import="model.DanhMuc" %>
<%@ page import="model.SanPham" %>
<%@ page import="java.math.BigDecimal" %>
<%@ page import="java.text.NumberFormat" %>
<%@ page import="java.util.Locale" %>
<%@ page import="model.NguoiDung" %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Trang Chủ - Bếp Xinh</title>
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
                height: 80px;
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
                position: relative;
                margin-bottom: 2px;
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
                font-weight: bold;
                color: #333;
            }

            .left-menu-container ul li ul.submenu {
                display: none;
                list-style: none;
                padding: 0 0 0 15px;
                margin: 0;
            }
            .left-menu-container ul li ul.submenu li a {
                font-weight: normal;
                color: #555;
                padding: 8px 10px;
            }
            .left-menu-container ul li.has-children:hover > ul.submenu {
                display: block;
            }

            .right-content-container {
                width: 80%;
            }

            .right-content-container h2 {
                font-size: 1.5em;
                margin-bottom: 15px;
            }
            .product-grid {
                display: flex;
                flex-wrap: wrap;
                gap: 15px;
            }
            .product-card {
                width: calc(25% - 12px);
                background-color: white;
                border: 1px solid #eee;
                border-radius: 8px;
                text-align: center;
                box-shadow: 0 2px 4px rgba(0,0,0,0.1);
                transition: transform 0.2s;
                padding: 10px;
                box-sizing: border-box;
            }
            .product-card:hover {
                transform: translateY(-5px);
            }
            .product-card img {
                max-width: 100%;
                height: 180px;
                object-fit: cover;
                border-radius: 5px;
            }
            .product-card h4 {
                font-size: 1em;
                margin: 10px 0;
                display: -webkit-box;
                -webkit-line-clamp: 2;
                -webkit-box-orient: vertical;
                overflow: hidden;
                height: 40px;
            }
            .product-card .price {
                font-size: 1.2em;
                color: #c00;
                font-weight: bold;
                margin-bottom: 10px;
            }
            .product-card a.detail-button {
                display: inline-block;
                width: 90%;
                padding: 8px 15px;
                background-color: #333;
                color: white;
                text-decoration: none;
                border-radius: 5px;
                font-size: 0.9em;
                transition: background-color 0.3s;
            }
            .product-card a.detail-button:hover {
                background-color: #d70018;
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
            .product-detail-container {
                display: flex;
                gap: 30px;
                background-color: white;
                padding: 20px;
                border-radius: 8px;
                box-shadow: 0 2px 4px rgba(0,0,0,0.1);
            }
            .product-detail-image {
                width: 40%;
            }
            .product-detail-image img {
                width: 100%;
                border-radius: 10px;
                border: 1px solid #ddd;
            }
            .product-detail-info {
                width: 60%;
            }
            .product-detail-info h2 {
                font-size: 2em;
                margin-top: 0;
            }
            .product-detail-info .price {
                font-size: 2.2em;
                color: #c00;
                font-weight: bold;
                margin: 20px 0;
            }
            .product-detail-info .description {
                font-size: 1.1em;
                line-height: 1.6;
                white-space: pre-wrap;
            }

            .form-container {
                background-color: white;
                padding: 30px;
                border-radius: 8px;
                box-shadow: 0 2px 4px rgba(0,0,0,0.1);
            }
            .contact-form {
                max-width: 600px;
                margin: 0 auto;
            }
            .form-group {
                margin-bottom: 15px;
            }
            .form-group label {
                display: block;
                margin-bottom: 5px;
                font-weight: bold;
            }
            .form-group input[type="text"],
            .form-group input[type="email"],
            .form-group input[type="password"],
            .form-group textarea {
                width: 100%;
                padding: 10px;
                border: 1px solid #ccc;
                border-radius: 4px;
                box-sizing: border-box;
            }
            .form-group textarea {
                height: 150px;
                resize: vertical;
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
                transition: background-color 0.3s;
            }
            .form-button:hover {
                background-color: #a00;
            }
            .message {
                padding: 10px;
                border-radius: 5px;
                margin-bottom: 15px;
            }
            .message.success {
                background-color: #d4edda;
                color: #155724;
            }
            .message.error {
                background-color: #f8d7da;
                color: #721c24;
            }

            .cart-table {
                width: 100%;
                border-collapse: collapse;
                margin-top: 20px;
                background-color: white;
                border-radius: 8px;
                box-shadow: 0 2px 4px rgba(0,0,0,0.1);
                overflow: hidden;
            }
            .cart-table th, .cart-table td {
                border-bottom: 1px solid #ddd;
                padding: 12px;
                text-align: left;
            }
            .cart-table th {
                background-color: #f7f7f7;
            }
            .cart-table img {
                width: 80px;
                height: 80px;
                object-fit: cover;
                border-radius: 5px;
            }
            .cart-table .remove-link {
                color: red;
                text-decoration: none;
                font-weight: bold;
            }
            .cart-total {
                margin-top: 20px;
                text-align: right;
                font-size: 1.5em;
                font-weight: bold;
            }
            .top-bar i {
                height: 30px;
                margin-right: 5px;
                font-size: 20px;
            }
            .header-main .header-links a i {
                margin-right: 5px;
            }
            .nav-bar ul li a i {
                margin-right: 8px;
            }
            
            .pagination-container {
                display: flex;
                justify-content: center;
                align-items: center;
                margin-top: 30px;
            }
            .pagination-container a {
                color: #333;
                padding: 8px 16px;
                margin: 0 4px;
                border: 1px solid #ddd;
                border-radius: 5px;
                transition: background-color 0.3s;
            }
            .pagination-container a:hover:not(.page-active) {
                background-color: #f0f0f0;
            }
            .pagination-container a.page-active {
                background-color: #d70018;
                color: white;
                border-color: #d70018;
                font-weight: bold;
            }
            .pagination-container a.page-arrow {
                font-weight: bold;
                border: none;
                background-color: transparent;
            }
            .pagination-container a.page-arrow:hover {
                 background-color: #f0f0f0;
                 border: 1px solid #ddd;
            }

        </style>
    </head>
    <body>
    <body>

        <div class="top-bar">
            <i class="fa-solid fa-phone"></i> Hotline: 0123.456.789 | <i class="fa-solid fa-store"></i> Showroom: Số 218 Lĩnh Nam, Phường Hoàng Mai, TP. Hà Nội
        </div>

        <header class="header-main">
            <div class="logo">
                <a href="home">
                    <img src="images/logo.png" alt="Bếp Xinh Logo"> 
                    Bếp Xinh
                </a>
            </div>

            <form class="search-bar" action="home" method="GET">
                <input type="text" name="search" placeholder="Bạn cần tìm gì?" value="${param.search}"> <%-- Thêm value để giữ lại từ khóa tìm kiếm --%>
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
                <h3 style="background-color: #f7f7f7; padding: 15px; margin: 0; border-top: 1px solid #eee;">
                    Tìm Kiếm Nâng Cao
                </h3>

                <form action="home" method="GET" class="advanced-search" style="padding:10px;">
                    <div style="margin-bottom:10px;">
                        <button type="button" id="btnPrice" 
                                style="padding:8px 12px; background-color:#d70018; color:white; border:none; border-radius:4px; cursor:pointer;">
                            Tìm theo giá
                        </button>
                        <button type="button" id="btnCategory" 
                                style="padding:8px 12px; background-color:#d70018; color:white; border:none; border-radius:4px; cursor:pointer;">
                            Tìm theo danh mục
                        </button>
                    </div>

                    <div id="priceOptions" style="display:none; margin-bottom:10px;">
                        <label><input type="radio" name="priceRange" value="0-200000"> 0 - 200.000đ</label><br>
                        <label><input type="radio" name="priceRange" value="200000-300000"> 200.000 - 300.000đ</label><br>
                        <label><input type="radio" name="priceRange" value="300000+"> Trên 300.000đ</label>
                    </div>

                    <div id="categoryOptions" style="display:none; margin-bottom:10px;">
                        <select name="cid" style="width:100%; padding:8px; border-radius:4px; border:1px solid #ccc;">
                            <option value="">-- Chọn danh mục --</option>
                            <%
                                if (listCategories != null) {
                                    for (DanhMuc category : listCategories) {
                                        if (category.getParentCategoryID() == null) {
                            %>
                            <option value="<%= category.getCategoryID() %>"><%= category.getTenDanhMuc() %></option>
                            <%
                                        for (DanhMuc sub : listCategories) {
                                            if (sub.getParentCategoryID() != null && sub.getParentCategoryID().equals(category.getCategoryID())) {
                            %>
                            <option value="<%= sub.getCategoryID() %>">&nbsp;&nbsp;↳ <%= sub.getTenDanhMuc() %></option>
                            <%
                                            }
                                        }
                                    }
                                }
                            }
                            %>
                        </select>
                    </div>

                    <button type="submit" 
                            style="width:100%; padding:10px; background-color:#333; color:white; border:none; border-radius:4px; cursor:pointer;">
                        Tìm kiếm
                    </button>
                </form>

                <script>
                    document.getElementById("btnPrice").addEventListener("click", function() {
                        const p = document.getElementById("priceOptions");
                        const c = document.getElementById("categoryOptions");
                        p.style.display = p.style.display === "none" ? "block" : "none";
                        c.style.display = "none";
                    });

                    document.getElementById("btnCategory").addEventListener("click", function() {
                        const p = document.getElementById("priceOptions");
                        const c = document.getElementById("categoryOptions");
                        c.style.display = c.style.display === "none" ? "block" : "none";
                        p.style.display = "none";
                    });
                </script>
               
            </aside>


            <main class="right-content-container">
                <%
                    String searchQuery = (String) request.getAttribute("searchQuery");
                    if (searchQuery != null && !searchQuery.isEmpty()) {
                %>
                <h2>Kết quả tìm kiếm cho: "<%= searchQuery%>"</h2>
                <%
                } else {
                %>
                <h2>Sản Phẩm Nổi Bật</h2>
                <%
                    }
                %>
                <div class="product-grid">
                    <%
                        Locale vn = new Locale("vi", "VN");
                        NumberFormat vnFormat = NumberFormat.getCurrencyInstance(vn);
                        List<SanPham> listProducts = (List<SanPham>) request.getAttribute("listProducts");

                        if (listProducts != null && !listProducts.isEmpty()) {
                            for (SanPham sp : listProducts) {
                    %>
                    <div class="product-card">
                        <img src="<%= sp.getHinhAnh()%>" alt="<%= sp.getTenSanPham()%>">
                        <h4><%= sp.getTenSanPham()%></h4>
                        <div class="price"><%= vnFormat.format(sp.getGia())%></div>
                        <a href="detail?id=<%= sp.getDetailID()%>" class="detail-button">Xem Chi Tiết</a>
                    </div>
                    <%
                            }
                        } else {
                    %>
                    <p>Không tìm thấy sản phẩm nào.</p>
                    <%
                            }
                    %>
                </div> 

                <%
                    Integer totalPages = (Integer) request.getAttribute("totalPages");
                    Integer currentPage = (Integer) request.getAttribute("currentPage");

                    String cidParam = (request.getParameter("cid") != null) ? "&cid=" + request.getParameter("cid") : "";
                    String searchParam = (request.getParameter("search") != null) ? "&search=" + java.net.URLEncoder.encode(request.getParameter("search"), "UTF-8") : "";
                    String priceRangeParam = (request.getParameter("priceRange") != null) ? "&priceRange=" + request.getParameter("priceRange") : "";

                    String queryString = cidParam + searchParam + priceRangeParam;

                    if (totalPages != null && totalPages > 1) {
                %>
                <div class="pagination-container">
                    <% if (currentPage > 1) {%>
                    <a href="home?page=<%= currentPage - 1%><%= queryString%>" class="page-arrow">&laquo;</a>
                    <% } %>
                    <% for (int i = 1; i <= totalPages; i++) {%>
                    <a href="home?page=<%= i%><%= queryString%>" 
                       class="<%= (i == currentPage) ? "page-active" : "page-number"%>">
                        <%= i%>
                    </a>
                    <% } %>
                    <% if (currentPage < totalPages) {%>
                    <a href="home?page=<%= currentPage + 1%><%= queryString%>" class="page-arrow">&raquo;</a>
                    <% } %>
                </div>
                <%
                    }
                %>
                
            </main>
        </div>

        <footer class="footer">
            <p>Nguyễn Như Đạt - 05/09/2004     ||     Trương Ngọc Anh - 15/02/2004     ||     Hoàng Thị Ngọc Ánh - 18/03/2004</p>
        </footer>

    </body>
</html>