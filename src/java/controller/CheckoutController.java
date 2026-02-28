package controller;

import dao.DanhMucDAO;
import dao.DonHangDAO;
import model.Cart;
import model.DanhMuc;
import model.NguoiDung;
import model.Item;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet(name = "CheckoutController", urlPatterns = {"/checkout"})
public class CheckoutController extends HttpServlet {

    // HIỂN THỊ TRANG XÁC NHẬN THANH TOÁN
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        NguoiDung user = (NguoiDung) session.getAttribute("account");
        Cart cart = (Cart) session.getAttribute("cart");

        // Bắt buộc phải đăng nhập
        if (user == null) {
            response.sendRedirect("login");
            return;
        }
        
        // Bắt buộc phải có giỏ hàng
        if (cart == null || cart.getItems().isEmpty()) {
            response.sendRedirect("home");
            return;
        }

        try {
            // Tải danh mục cho Left Menu
            DanhMucDAO danhMucDAO = new DanhMucDAO();
            List<DanhMuc> listCategories = danhMucDAO.getAllCategories();
            request.setAttribute("listCategories", listCategories);

            // Gửi thông tin user và cart qua trang jsp
            request.setAttribute("user", user);
            request.setAttribute("cart", cart);

            request.getRequestDispatcher("checkout.jsp").forward(request, response);
            
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // XỬ LÝ KHI NGƯỜI DÙNG NHẤN "XÁC NHẬN ĐẶT HÀNG"
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");
        
        HttpSession session = request.getSession();
        NguoiDung user = (NguoiDung) session.getAttribute("account");
        Cart cart = (Cart) session.getAttribute("cart");

        if (user == null || cart == null || cart.getItems().isEmpty()) {
            response.sendRedirect("login");
            return;
        }

        try {
            // Lấy thông tin giao hàng từ form
            String tenNguoiNhan = request.getParameter("tenNguoiNhan");
            String diaChi = request.getParameter("diaChi");
            String sdt = request.getParameter("sdt");

            // Tạo đơn hàng
            DonHangDAO donHangDAO = new DonHangDAO();
            boolean isSuccess = donHangDAO.createOrder(user, cart, tenNguoiNhan, diaChi, sdt);

            if (isSuccess) {
                // ============================
                // 1. Lưu vào bảng lichsuthanhtoan
                // ============================
                String newOrderCode = "DH-" + System.currentTimeMillis();
                
                String dbUrl = "jdbc:mysql://localhost:3306/ban?useSSL=false&serverTimezone=UTC";
                String dbUser = "root";
                String dbPass = "";
                String insertSQL = "INSERT INTO lichsuthanhtoan(madonhang, tenkhachhang, email, tenanpham, soluong, dongia, tongtien) VALUES (?, ?, ?, ?, ?, ?, ?)";
                try (Connection conn = DriverManager.getConnection(dbUrl, dbUser, dbPass);
                     PreparedStatement ps = conn.prepareStatement(insertSQL)) {

                    for (Item item : cart.getItems()) {
                        ps.setString(1, newOrderCode);
                        ps.setString(2, user.getHoTen());
                        ps.setString(3, user.getEmail());
                        ps.setString(4, item.getProduct().getTenSanPham());
                        ps.setInt(5, item.getQuantity());
                        ps.setDouble(6, item.getProduct().getGia().doubleValue());
                        ps.setDouble(7, item.getQuantity() * item.getProduct().getGia().doubleValue());
                        ps.addBatch();
                    }
                    ps.executeBatch(); // Chèn tất cả sản phẩm vào lichsuthanhtoan
                } catch (Exception e) {
                    e.printStackTrace();
                }

                // ============================
                // 2. Xóa giỏ hàng và chuyển trang
                // ============================
                session.removeAttribute("cart");
                response.sendRedirect("order-success?id=" + newOrderCode);

            } else {
                request.setAttribute("message", "Lỗi: Không thể tạo đơn hàng, vui lòng thử lại.");
                doGet(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("message", "Lỗi nghiêm trọng: " + e.getMessage());
            doGet(request, response);
        }
    }
}
