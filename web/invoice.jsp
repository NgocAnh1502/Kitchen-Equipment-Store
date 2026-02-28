<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="model.LichSuThanhToan" %>
<%@ page import="java.util.List" %>
<%@ page import="java.text.NumberFormat" %>
<%@ page import="java.util.Locale" %>
<%@ page import="java.math.BigDecimal" %>

<%
    // Lấy dữ liệu list sản phẩm mà Servlet gửi qua
    List<LichSuThanhToan> orderItems = (List<LichSuThanhToan>) request.getAttribute("orderItems");

    // Lấy thông tin chung từ sản phẩm ĐẦU TIÊN (vì nó giống nhau)
    LichSuThanhToan firstItem = orderItems.get(0);
    String maDonHang = firstItem.getMaDonHang();
    String tenKhachHang = firstItem.getTenKhachHang();
    String email = firstItem.getEmail();
    String ngayMua = firstItem.getNgayThanhToan().toString(); // (Cần format đẹp hơn)

    // Định dạng tiền tệ
    Locale vn = new Locale("vi", "VN");
    NumberFormat vnFormat = NumberFormat.getCurrencyInstance(vn);

    // Tính tổng tiền
    BigDecimal grandTotal = BigDecimal.ZERO;
    for (LichSuThanhToan item : orderItems) {
        grandTotal = grandTotal.add(item.getTongTien());
    }
%>

<!DOCTYPE html>
<html>
    <head>
        <title>Hóa Đơn #<%= maDonHang%></title>
        <style>
            body {
                font-family: Arial, sans-serif;
                margin: 25px;
                color: #333;
            }
            .invoice-box {
                width: 100%;
                max-width: 800px;
                margin: auto;
            }
            .header {
                text-align: center;
                margin-bottom: 20px;
            }
            .header h1 {
                margin: 0;
                color: #d70018;
            }
            .details, .customer {
                border: 1px solid #eee;
                border-radius: 5px;
                padding: 15px;
                margin-bottom: 20px;
            }
            .details table, .customer table {
                width: 100%;
            }
            .items-table {
                width: 100%;
                border-collapse: collapse;
                margin-top: 20px;
            }
            .items-table th, .items-table td {
                border: 1px solid #ddd;
                padding: 10px;
                text-align: left;
            }
            .items-table th {
                background-color: #f7f7f7;
            }
            .items-table .number {
                text-align: right;
            }
            .total {
                text-align: right;
                font-size: 1.3em;
                font-weight: bold;
                margin-top: 20px;
                color: #d70018;
            }
            .footer {
                text-align: center;
                margin-top: 30px;
                font-style: italic;
            }
        </style>
    </head>
    <body>

        <div class="invoice-box">
            <div class="header">
                <h1>Bếp Xinh</h1>
                <p>HÓA ĐƠN BÁN HÀNG (CHI TIẾT)</p>
            </div>

            <div class="customer">
                <table>
                    <tr>
                        <td style="width: 150px;"><strong>Khách hàng:</strong></td>
                        <td><%= tenKhachHang%></td>
                    </tr>
                    <tr>
                        <td><strong>Email:</strong></td>
                        <td><%= email%></td>
                    </tr>
                </table>
            </div>

            <div class="details">
                <table>
                    <tr>
                        <td style="width: 150px;"><strong>Mã Hóa Đơn:</strong></td>
                        <td><strong><%= maDonHang%></strong></td>
                    </tr>
                    <tr>
                        <td><strong>Ngày Mua:</strong></td>
                        <td><%= ngayMua%></td>
                    </tr>
                </table>
            </div>

            <table class="items-table">
                <thead>
                    <tr>
                        <th>Sản Phẩm</th>
                        <th class="number">Số Lượng</th>
                        <th class="number">Đơn Giá</th>
                        <th class="number">Thành Tiền</th>
                    </tr>
                </thead>
                <tbody>
                    <% for (LichSuThanhToan item : orderItems) {%>
                    <tr>
                        <td><%= item.getTenSanPham()%></td>
                        <td class="number"><%= item.getSoLuong()%></td>
                        <td class="number"><%= vnFormat.format(item.getDonGia())%></td>
                        <td class="number"><%= vnFormat.format(item.getTongTien())%></td>
                    </tr>
                    <% }%>
                </tbody>
            </table>

            <div class="total">
                Tổng Cộng Phải Thanh Toán: <%= vnFormat.format(grandTotal)%>
            </div>

            <div class="footer">
                <p>Cảm ơn quý khách đã mua hàng!</p>
            </div>
        </div>

        <script>
            window.onload = function () {
                window.print();
            }
        </script>

    </body>
</html>