package controller;

import dao.DanhMucDAO;
import model.DanhMuc;
import dao.SanPhamDAO;
import model.SanPham;

import java.io.IOException;
import java.math.BigDecimal;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(name = "HomeController", urlPatterns = {"/home"})
public class HomeController extends HttpServlet {

    private static final int PAGE_SIZE = 10;

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");

        try {
            DanhMucDAO danhMucDAO = new DanhMucDAO();
            List<DanhMuc> listCategories = danhMucDAO.getAllCategories();
            request.setAttribute("listCategories", listCategories);

            int page = 1;
            try {
                page = Integer.parseInt(request.getParameter("page"));
            } catch (NumberFormatException e) {
            }

            String searchQuery = request.getParameter("search");
            String categoryIDStr = request.getParameter("cid");
            String priceRange = request.getParameter("priceRange");

            Integer categoryID = null;
            if (categoryIDStr != null && !categoryIDStr.isEmpty()) {
                try {
                    categoryID = Integer.parseInt(categoryIDStr);
                    request.setAttribute("cid", categoryID);
                } catch (NumberFormatException e) {
                }
            }
            
            if (searchQuery != null && searchQuery.trim().isEmpty()) {
                searchQuery = null;
            } else {
                request.setAttribute("searchQuery", searchQuery); 
            }

            BigDecimal minPrice = new BigDecimal("0");
            BigDecimal maxPrice = null;

            if (priceRange != null && !priceRange.isEmpty()) {
                if (priceRange.equals("0-200000")) {
                    maxPrice = new BigDecimal("200000");
                } else if (priceRange.equals("200000-300000")) {
                    minPrice = new BigDecimal("200000");
                    maxPrice = new BigDecimal("300000");
                } else if (priceRange.equals("300000+")) {
                    minPrice = new BigDecimal("300000");
                }
                request.setAttribute("priceRange", priceRange);
            }
            
            SanPhamDAO sanPhamDAO = new SanPhamDAO();

            int totalProducts = sanPhamDAO.countTotalProducts(searchQuery, categoryID, minPrice, maxPrice);
            int totalPages = (int) Math.ceil((double) totalProducts / PAGE_SIZE);
            List<SanPham> listProducts = sanPhamDAO.getPaginatedProducts(searchQuery, categoryID, minPrice, maxPrice, page, PAGE_SIZE);

            request.setAttribute("listProducts", listProducts);
            request.setAttribute("totalPages", totalPages);   
            request.setAttribute("currentPage", page);       

            request.getRequestDispatcher("home.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("<h1>Gặp lỗi nghiêm trọng</h1>");
            response.getWriter().println("<h2>Chi tiết: " + e.getMessage() + "</h2>");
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