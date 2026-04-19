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

        Cart cart = (Cart) session.getAttribute("cart");
        if (cart == null) {
            cart = new Cart();
            session.setAttribute("cart", cart);
        }

        String action = request.getParameter("action");

        try {
            if (action != null && action.equals("add")) {
                int detailID = Integer.parseInt(request.getParameter("id"));

                int quantity = 1;
                String quantityStr = request.getParameter("quantity");
                if (quantityStr != null) {
                    quantity = Integer.parseInt(quantityStr);
                }

                SanPhamDAO sanPhamDAO = new SanPhamDAO();
                SanPham product = sanPhamDAO.getProductByDetailID(detailID);

                Item newItem = new Item(product, quantity);

                cart.addItem(newItem);

                session.setAttribute("cart", cart);
                response.sendRedirect("detail?id=" + detailID);
                return;
            }

            if (action != null && action.equals("remove")) {
                int detailID = Integer.parseInt(request.getParameter("id"));
                cart.removeItem(detailID);
                session.setAttribute("cart", cart);
                response.sendRedirect("cart");
                return; 
            }

            DanhMucDAO danhMucDAO = new DanhMucDAO();
            List<DanhMuc> listCategories = danhMucDAO.getAllCategories();
            request.setAttribute("listCategories", listCategories);

            request.setAttribute("cart", cart);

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
