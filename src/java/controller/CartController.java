package controller;

import dao.DanhMucDAO;
import dao.SanPhamDAO;
import model.Cart;
import model.DanhMuc;
import model.Item;
import model.SanPham;

import java.io.IOException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet(name = "CartController", urlPatterns = {"/cart"})
public class CartController extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");

        HttpSession session = request.getSession();

        // 1. Lấy giỏ hàng từ session
        Cart cart = (Cart) session.getAttribute("cart");
        if (cart == null) {
            // Nếu chưa có giỏ hàng, tạo mới
            cart = new Cart();
            session.setAttribute("cart", cart);
        }

        // Lấy hành động (action) từ URL
        String action = request.getParameter("action");

        try {
            // ---------------------------------
            // ----- CASE 1: THÊM VÀO GIỎ -----
            // ---------------------------------
            if (action != null && action.equals("add")) {
                int detailID = Integer.parseInt(request.getParameter("id"));

                // Lấy số lượng (mặc định là 1 nếu không có)
                int quantity = 1;
                String quantityStr = request.getParameter("quantity");
                if (quantityStr != null) {
                    quantity = Integer.parseInt(quantityStr);
                }

                // Lấy sản phẩm từ CSDL
                SanPhamDAO sanPhamDAO = new SanPhamDAO();
                SanPham product = sanPhamDAO.getProductByDetailID(detailID);

                // Tạo một item mới
                Item newItem = new Item(product, quantity);

                // Thêm item vào giỏ hàng
                cart.addItem(newItem);

                session.setAttribute("cart", cart);
                // Quay lại trang chi tiết sản phẩm
                response.sendRedirect("detail?id=" + detailID);
                return; // Dừng lại
            }

            // ---------------------------------
            // ----- CASE 2: XÓA KHỎI GIỎ -----
            // ---------------------------------
            if (action != null && action.equals("remove")) {
                int detailID = Integer.parseInt(request.getParameter("id"));
                cart.removeItem(detailID);
                session.setAttribute("cart", cart);
                // Tải lại trang giỏ hàng
                response.sendRedirect("cart");
                return; // Dừng lại
            }

            // ---------------------------------
            // ----- CASE 3: XEM GIỎ HÀNG (Mặc định) -----
            // ---------------------------------
            // Tải danh mục cho Left Menu (luôn cần)
            DanhMucDAO danhMucDAO = new DanhMucDAO();
            List<DanhMuc> listCategories = danhMucDAO.getAllCategories();
            request.setAttribute("listCategories", listCategories);

            // Đặt giỏ hàng (dù rỗng hay đầy) lên request
            request.setAttribute("cart", cart);

            // Chuyển đến trang cart.jsp
            request.getRequestDispatcher("cart.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("<h1>Gặp lỗi nghiêm trọng</h1>");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }
}
