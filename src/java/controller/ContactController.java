package controller;

import dao.DanhMucDAO;
import dao.LienHeDAO;
import model.DanhMuc;
import model.LienHe;

import java.io.IOException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(name = "ContactController", urlPatterns = {"/contact"})
public class ContactController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            DanhMucDAO danhMucDAO = new DanhMucDAO();
            List<DanhMuc> listCategories = danhMucDAO.getAllCategories();
            request.setAttribute("listCategories", listCategories);

            request.getRequestDispatcher("contact.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("<h1>Gặp lỗi nghiêm trọng</h1>");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        String message = "";

        try {
            String hoTen = request.getParameter("hoTen");
            String email = request.getParameter("email");
            String tieuDe = request.getParameter("tieuDe");
            String noiDung = request.getParameter("noiDung");

            if (hoTen == null || hoTen.trim().isEmpty()
                    || email == null || email.trim().isEmpty()
                    || noiDung == null || noiDung.trim().isEmpty()) {

                message = "Lỗi: Vui lòng không để trống Họ Tên, Email và Nội dung.";
                request.setAttribute("message", message);

            } else {
                LienHeDAO lienHeDAO = new LienHeDAO();
                LienHe contact = new LienHe(hoTen, email, tieuDe, noiDung);
                boolean isSuccess = lienHeDAO.insertContact(contact);

                if (isSuccess) {
                    message = "Thành công: Ý kiến của bạn đã được gửi!";
                } else {
                    message = "Thất bại: Có lỗi xảy ra khi gửi, vui lòng thử lại.";
                }
                request.setAttribute("message", message);
            }

        } catch (Exception e) {
            e.printStackTrace();
            message = "Lỗi nghiêm trọng: " + e.getMessage();
            request.setAttribute("message", message);
        }

        doGet(request, response);
    }
}
