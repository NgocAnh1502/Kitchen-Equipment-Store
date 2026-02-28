package controller;

import dao.DanhMucDAO;
import dao.NguoiDungDAO;
import model.DanhMuc;
import model.NguoiDung;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(name = "RegisterController", urlPatterns = {"/register"})
public class RegisterController extends HttpServlet {

    // HIỂN THỊ TRANG ĐĂNG KÝ
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            // Tải danh mục hiển thị bên trái (nếu bạn dùng layout)
            DanhMucDAO danhMucDAO = new DanhMucDAO();
            List<DanhMuc> listCategories = danhMucDAO.getAllCategories();
            request.setAttribute("listCategories", listCategories);

            // Chuyển hướng đến trang register.jsp
            request.getRequestDispatcher("register.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("<h1>Gặp lỗi nghiêm trọng khi tải trang đăng ký!</h1>");
        }
    }

    // XỬ LÝ KHI NGƯỜI DÙNG NHẤN NÚT ĐĂNG KÝ
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        String message = "";

        try {
            // 1️⃣ Lấy dữ liệu từ form
            String hoTen = request.getParameter("hoTen");
            String email = request.getParameter("email");
            String soDienThoai = request.getParameter("soDienThoai");
            String diaChi = request.getParameter("diaChi");
            String matKhau = request.getParameter("matKhau");
            String nhapLaiMatKhau = request.getParameter("nhapLaiMatKhau");

            // 2️⃣ Kiểm tra dữ liệu đầu vào
            if (hoTen == null || hoTen.trim().isEmpty()
                    || email == null || email.trim().isEmpty()
                    || matKhau == null || matKhau.trim().isEmpty()) {
                message = "⚠️ Vui lòng không để trống Họ tên, Email hoặc Mật khẩu.";
            } else if (!matKhau.equals(nhapLaiMatKhau)) {
                message = "⚠️ Mật khẩu và nhập lại mật khẩu không khớp.";
            } else {
                // 3️⃣ Kiểm tra email đã tồn tại chưa
                NguoiDungDAO nguoiDungDAO = new NguoiDungDAO();
                if (nguoiDungDAO.checkUserExists(email)) {
                    message = "⚠️ Email này đã được đăng ký. Vui lòng dùng email khác.";
                } else {
                    // 4️⃣ Tạo tài khoản mới, mặc định role = 0 (user)
                    NguoiDung user = new NguoiDung(
                            hoTen,
                            email,
                            soDienThoai,
                            diaChi,
                            matKhau,
                            0 // ✅ 0 = user thường
                    );

                    boolean isSuccess = nguoiDungDAO.registerUser(user);
                    if (isSuccess) {
                        message = "✅ Đăng ký thành công! Hãy đăng nhập để tiếp tục.";
                    } else {
                        message = "❌ Đăng ký thất bại! Vui lòng thử lại.";
                    }
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
            message = "❌ Lỗi CSDL: " + e.getMessage();
        } catch (Exception e) {
            e.printStackTrace();
            message = "❌ Lỗi nghiêm trọng: " + e.getMessage();
        }

        request.setAttribute("message", message);
        doGet(request, response);
    }
}
