package controller;

import dao.DanhMucDAO;
import dao.NguoiDungDAO;
import model.DanhMuc;
import model.NguoiDung;

import java.io.IOException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet(name = "LoginController", urlPatterns = {"/login"})
public class LoginController extends HttpServlet {

    // ======== HIỂN THỊ TRANG ĐĂNG NHẬP ========
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // XỬ LÝ ĐĂNG XUẤT
        String action = request.getParameter("action");
        if ("logout".equals(action)) {
            HttpSession session = request.getSession(false);
            if (session != null) {
                session.invalidate();
            }
            response.sendRedirect("home.jsp");
            return;
        }

        // HIỂN THỊ TRANG LOGIN
        try {
            DanhMucDAO danhMucDAO = new DanhMucDAO();
            List<DanhMuc> listCategories = danhMucDAO.getAllCategories();
            request.setAttribute("listCategories", listCategories);

            request.getRequestDispatcher("login.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("<h1>Lỗi khi tải trang đăng nhập!</h1>");
        }
    }

    // ======== XỬ LÝ KHI NGƯỜI DÙNG ĐĂNG NHẬP ========
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        String email = request.getParameter("email");
        String matKhau = request.getParameter("matKhau");
        String message = "";

        try {
            if (email == null || email.trim().isEmpty() || matKhau == null || matKhau.trim().isEmpty()) {
                message = "⚠️ Vui lòng nhập Email và Mật khẩu!";
                request.setAttribute("message", message);
                doGet(request, response);
                return;
            }

            NguoiDungDAO nguoiDungDAO = new NguoiDungDAO();
            NguoiDung user = nguoiDungDAO.login(email, matKhau);

            if (user == null) {
                message = "❌ Email hoặc mật khẩu không đúng!";
                request.setAttribute("message", message);
                doGet(request, response);
            } else {
                // Đăng nhập thành công
                HttpSession session = request.getSession();
                session.setAttribute("account", user);

                // PHÂN QUYỀN THEO ROLE
                if (user.isAdmin()) {
                    // Nếu là admin → sang trang quản trị
                    response.sendRedirect("admin-dashboard.jsp");
                } else {
                    // Nếu là user → về trang chủ
                    response.sendRedirect("home");
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
            message = "❌ Lỗi hệ thống: " + e.getMessage();
            request.setAttribute("message", message);
            doGet(request, response);
        }
    }
}
