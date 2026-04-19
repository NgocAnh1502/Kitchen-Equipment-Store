<%@ page import="model.NguoiDung" %>
<%@ page import="java.sql.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
    NguoiDung admin = (NguoiDung) session.getAttribute("account");
    if (admin == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    if (!admin.isAdmin()) {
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

    String action = request.getParameter("action");

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(dbUrl, dbUser, dbPass);

        if ("delete".equals(action)) {
            int id = Integer.parseInt(request.getParameter("UserID"));
            ps = conn.prepareStatement("DELETE FROM nguoidung WHERE UserID=?");
            ps.setInt(1, id);
            ps.executeUpdate();
            message = "✅ Xóa người dùng thành công!";
        }

        if ("add".equals(action)) {
            String hoten = request.getParameter("HoTen");
            String email = request.getParameter("Email");
            String sdt = request.getParameter("SoDienThoai");
            String diachi = request.getParameter("DiaChiChinh");
            String matkhau = request.getParameter("PasswordHash");
            int role = Integer.parseInt(request.getParameter("Role"));

            ps = conn.prepareStatement(
                    "INSERT INTO nguoidung (HoTen, Email, SoDienThoai, DiaChiChinh, PasswordHash, Role) VALUES (?, ?, ?, ?, ?, ?)");
            ps.setString(1, hoten);
            ps.setString(2, email);
            ps.setString(3, sdt);
            ps.setString(4, diachi);
            ps.setString(5, matkhau);
            ps.setInt(6, role);
            ps.executeUpdate();
            message = "✅ Thêm người dùng mới thành công!";
        }

        if ("edit".equals(action)) {
            int id = Integer.parseInt(request.getParameter("UserID"));
            String hoten = request.getParameter("HoTen");
            String email = request.getParameter("Email");
            String sdt = request.getParameter("SoDienThoai");
            String diachi = request.getParameter("DiaChiChinh");
            String matkhau = request.getParameter("PasswordHash");
            int role = Integer.parseInt(request.getParameter("Role"));

            ps = conn.prepareStatement(
                    "UPDATE nguoidung SET HoTen=?, Email=?, SoDienThoai=?, DiaChiChinh=?, PasswordHash=?, Role=? WHERE UserID=?");
            ps.setString(1, hoten);
            ps.setString(2, email);
            ps.setString(3, sdt);
            ps.setString(4, diachi);
            ps.setString(5, matkhau);
            ps.setInt(6, role);
            ps.setInt(7, id);
            ps.executeUpdate();
            message = "✅ Cập nhật thông tin người dùng thành công!";
        }

        ps = conn.prepareStatement("SELECT * FROM nguoidung ORDER BY UserID ASC");
        rs = ps.executeQuery();

    } catch (Exception e) {
        message = "❌ Lỗi: " + e.getMessage();
    }
%>

<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <title>👥 Quản lý người dùng</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    </head>

    <body class="bg-light">
        <div class="container py-4">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h3>👥 Quản lý người dùng</h3>
                <a href="admin-dashboard.jsp" class="btn btn-secondary">⬅ Quay lại Dashboard</a>
            </div>
            <% if (message != null && !message.isEmpty()) {%>
            <div class="alert alert-info"><%= message%></div>
            <% } %>
            <div class="card mb-4 shadow-sm">
                <div class="card-header bg-primary text-white">
                    ➕ Thêm người dùng mới
                </div>
                <div class="card-body">
                    <form method="post" action="user-manage.jsp">
                        <input type="hidden" name="action" value="add">
                        <div class="row g-2">
                            <div class="col-md-3">
                                <input type="text" name="HoTen" class="form-control" placeholder="Họ tên" required>
                            </div>
                            <div class="col-md-3">
                                <input type="email" name="Email" class="form-control" placeholder="Email" required>
                            </div>
                            <div class="col-md-2">
                                <input type="text" name="SoDienThoai" class="form-control" placeholder="SĐT">
                            </div>
                            <div class="col-md-2">
                                <input type="password" name="PasswordHash" class="form-control" placeholder="Mật khẩu" required>
                            </div>
                            <div class="col-md-2">
                                <select class="form-select" name="Role">
                                    <option value="0">User</option>
                                    <option value="1">Admin</option>
                                </select>
                            </div>
                        </div>
                        <div class="mt-3">
                            <input type="text" name="DiaChiChinh" class="form-control" placeholder="Địa chỉ">
                        </div>
                        <button type="submit" class="btn btn-success mt-3">Thêm người dùng</button>
                    </form>
                </div>
            </div>
            <div class="card shadow">
                <div class="card-header bg-dark text-white">
                    📋 Danh sách người dùng
                </div>
                <div class="card-body">
                    <table class="table table-bordered table-striped align-middle">
                        <thead class="table-dark">
                            <tr>
                                <th>ID</th>
                                <th>Họ tên</th>
                                <th>Email</th>
                                <th>SĐT</th>
                                <th>Địa chỉ</th>
                                <th>Quyền</th>
                                <th>Hành động</th>
                            </tr>
                        </thead>
                        <tbody>
                            <%
                                while (rs != null && rs.next()) {
                            %>
                            <tr>
                                <td><%= rs.getInt("UserID")%></td>
                                <td><%= rs.getString("HoTen")%></td>
                                <td><%= rs.getString("Email")%></td>
                                <td><%= rs.getString("SoDienThoai")%></td>
                                <td><%= rs.getString("DiaChiChinh")%></td>
                                <td>
                                    <% if (rs.getInt("Role") == 1) { %>
                                    <span class="badge bg-danger">Admin</span>
                                    <% } else { %>
                                    <span class="badge bg-success">User</span>
                                    <% }%>
                                </td>
                                <td>
                                    <button class="btn btn-sm btn-warning" data-bs-toggle="modal" data-bs-target="#editModal<%= rs.getInt("UserID")%>">✏ Sửa</button>
                                    <form method="post" action="user-manage.jsp" style="display:inline;">
                                        <input type="hidden" name="action" value="delete">
                                        <input type="hidden" name="UserID" value="<%= rs.getInt("UserID")%>">
                                        <button class="btn btn-sm btn-danger" onclick="return confirm('Xóa người dùng này?')">🗑 Xóa</button>
                                    </form>
                                </td>
                            </tr>
                        <div class="modal fade" id="editModal<%= rs.getInt("UserID")%>" tabindex="-1">
                            <div class="modal-dialog">
                                <div class="modal-content">
                                    <form method="post" action="user-manage.jsp">
                                        <input type="hidden" name="action" value="edit">
                                        <input type="hidden" name="UserID" value="<%= rs.getInt("UserID")%>">
                                        <div class="modal-header bg-warning">
                                            <h5 class="modal-title">✏ Sửa người dùng</h5>
                                            <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                                        </div>
                                        <div class="modal-body">
                                            <label>Họ tên</label>
                                            <input type="text" name="HoTen" class="form-control mb-2" value="<%= rs.getString("HoTen")%>" required>

                                            <label>Email</label>
                                            <input type="email" name="Email" class="form-control mb-2" value="<%= rs.getString("Email")%>" required>

                                            <label>SĐT</label>
                                            <input type="text" name="SoDienThoai" class="form-control mb-2" value="<%= rs.getString("SoDienThoai")%>">

                                            <label>Địa chỉ</label>
                                            <input type="text" name="DiaChiChinh" class="form-control mb-2" value="<%= rs.getString("DiaChiChinh")%>">

                                            <label>Mật khẩu</label>
                                            <input type="text" name="PasswordHash" class="form-control mb-2" value="<%= rs.getString("PasswordHash")%>">

                                            <label>Phân quyền</label>
                                            <select class="form-select" name="Role">
                                                <option value="0" <%= rs.getInt("Role") == 0 ? "selected" : ""%>>User</option>
                                                <option value="1" <%= rs.getInt("Role") == 1 ? "selected" : ""%>>Admin</option>
                                            </select>
                                        </div>
                                        <div class="modal-footer">
                                            <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Hủy</button>
                                            <button type="submit" class="btn btn-warning">Lưu thay đổi</button>
                                        </div>
                                    </form>
                                </div>
                            </div>
                        </div>
                        <% }%>
                        </tbody>
                    </table>
                </div>
            </div>

        </div>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html>
