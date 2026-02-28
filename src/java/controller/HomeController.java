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

    // ĐỊNH NGHĨA SỐ SẢN PHẨM TRÊN MỘT TRANG
    private static final int PAGE_SIZE = 10;

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");

        try {
            // === 1. TẢI DANH MỤC (Giữ nguyên) ===
            DanhMucDAO danhMucDAO = new DanhMucDAO();
            List<DanhMuc> listCategories = danhMucDAO.getAllCategories();
            request.setAttribute("listCategories", listCategories);

            // === 2. LẤY CÁC THAM SỐ LỌC VÀ PHÂN TRANG ===

            // Lấy tham số trang (page), nếu không có thì mặc định là 1
            int page = 1;
            try {
                page = Integer.parseInt(request.getParameter("page"));
            } catch (NumberFormatException e) {
                // Nếu 'page' là null hoặc không phải số, page vẫn là 1
            }

            // Lấy tham số lọc
            String searchQuery = request.getParameter("search");
            String categoryIDStr = request.getParameter("cid");
            String priceRange = request.getParameter("priceRange");

            // Chuyển đổi tham số (để chuẩn bị cho DAO)
            Integer categoryID = null;
            if (categoryIDStr != null && !categoryIDStr.isEmpty()) {
                try {
                    categoryID = Integer.parseInt(categoryIDStr);
                    request.setAttribute("cid", categoryID); // Gửi lại JSP
                } catch (NumberFormatException e) {
                    // Bỏ qua nếu cid không hợp lệ
                }
            }
            
            // Xử lý searchQuery (nếu rỗng thì coi như null)
            if (searchQuery != null && searchQuery.trim().isEmpty()) {
                searchQuery = null;
            } else {
                request.setAttribute("searchQuery", searchQuery); // Gửi lại JSP
            }

            // Xử lý khoảng giá
            BigDecimal minPrice = new BigDecimal("0");
            BigDecimal maxPrice = null; // null nghĩa là không giới hạn (vô cực)

            if (priceRange != null && !priceRange.isEmpty()) {
                if (priceRange.equals("0-200000")) {
                    maxPrice = new BigDecimal("200000");
                } else if (priceRange.equals("200000-300000")) {
                    minPrice = new BigDecimal("200000");
                    maxPrice = new BigDecimal("300000");
                } else if (priceRange.equals("300000+")) {
                    minPrice = new BigDecimal("300000");
                }
                request.setAttribute("priceRange", priceRange); // Gửi lại JSP
            }
            
            // === 3. GỌI DAO ĐỂ LẤY DỮ LIỆU ĐÃ PHÂN TRANG ===
            SanPhamDAO sanPhamDAO = new SanPhamDAO();

            // 3a. Lấy TỔNG số sản phẩm khớp với TẤT CẢ bộ lọc
            // (Chúng ta cần 2 hàm DAO mới thay vì dùng các hàm cũ)
            int totalProducts = sanPhamDAO.countTotalProducts(searchQuery, categoryID, minPrice, maxPrice);

            // 3b. Tính toán tổng số trang
            int totalPages = (int) Math.ceil((double) totalProducts / PAGE_SIZE);

            // 3c. Lấy danh sách sản phẩm CHỈ CHO TRANG HIỆN TẠI
            List<SanPham> listProducts = sanPhamDAO.getPaginatedProducts(searchQuery, categoryID, minPrice, maxPrice, page, PAGE_SIZE);

            // === 4. GỬI DỮ LIỆU SANG JSP ===
            request.setAttribute("listProducts", listProducts);
            request.setAttribute("totalPages", totalPages);     // Gửi tổng số trang
            request.setAttribute("currentPage", page);       // Gửi trang hiện tại

            // === 5. Chuyển hướng (Giữ nguyên) ===
            request.getRequestDispatcher("home.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            // Xử lý lỗi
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