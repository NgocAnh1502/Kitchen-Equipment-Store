package controller;

import dao.DonHangDAO;
import model.LichSuThanhToan;
import java.io.IOException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(name = "OrderSuccessController", urlPatterns = {"/order-success"})
public class OrderSuccessController extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            // 1. Lấy mã đơn hàng từ URL (mà CheckoutServlet đã gửi)
            String maDonHang = request.getParameter("id");

            // 2. Lấy thông tin đơn hàng từ CSDL
            DonHangDAO dao = new DonHangDAO();
            List<LichSuThanhToan> orderItems = dao.getOrderByMaDonHang(maDonHang);

            // 3. Gửi thông tin đơn hàng sang JSP
            request.setAttribute("orderItems", orderItems); // Gửi cả list
            request.setAttribute("maDonHang", maDonHang); // Gửi mã đơn hàng

            // 4. Forward đến trang JSP
            request.getRequestDispatcher("order-success.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("home"); // Nếu lỗi, về trang chủ
        }
    }
}
