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

@WebServlet(name = "InvoiceController", urlPatterns = {"/invoice"})
public class InvoiceController extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        try {
            // 1. Lấy mã đơn hàng từ URL
            String maDonHang = request.getParameter("id");
            
            // 2. Lấy thông tin đơn hàng từ CSDL
            DonHangDAO dao = new DonHangDAO();
            List<LichSuThanhToan> orderItems = dao.getOrderByMaDonHang(maDonHang);
            
            // 3. Gửi sang JSP
            request.setAttribute("orderItems", orderItems);
            
            // 4. Forward đến 'invoice.jsp'
            request.getRequestDispatcher("invoice.jsp").forward(request, response);
            
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}