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
            String maDonHang = request.getParameter("id");

            DonHangDAO dao = new DonHangDAO();
            List<LichSuThanhToan> orderItems = dao.getOrderByMaDonHang(maDonHang);

            request.setAttribute("orderItems", orderItems);
            request.setAttribute("maDonHang", maDonHang);

            request.getRequestDispatcher("order-success.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("home");
        }
    }
}
