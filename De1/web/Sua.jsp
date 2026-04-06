<%-- 
    Document   : Sua
    Created on : Jan 19, 2026, 8:37:53 PM
    Author     : WINDOWS 11
--%>

<%@page import="Models.NhanVienDAO"%>
<%@page import="Models.NhanVien"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <h1>SỬA THÔNG TIN NHÂN VIÊN</h1>
        <%
            int MaNV = Integer.parseInt(request.getParameter("MaNV"));
            NhanVien p = new NhanVienDAO().getByID(MaNV);
        %>
        <form method="post" action="Sua">
            <table>
                <tr>
                    <th>Mã nhân viên</th>
                    <td>
                        <input type="number" name="MaNV" value="<%=p.getMaNV()%>"/>
                    </td>
                </tr>
                <tr>
                    <th>Họ tên nhân viên</th>
                    <td>
                        <input type="text" name="HoTen" value="<%=p.getHoTen()%>"/>
                    </td>
                </tr>
                <tr>
                    <th>Ngày sinh</th>
                    <td>
                        <input type="date" name="NgaySinh" value="<%=p.getNgaySinh()%>"/>
                    </td>
                </tr>
                <tr>
                    <th>Giới tính</th>
                    <td>
                        <select name="GioiTinh" >
                        <option value="">---Chọn----</option>
                        <option value="Nam" <%=p.isGioiTinh()?"selected":""%>>Nam</option>
                        <option value="Nữ" <%=!p.isGioiTinh()?"selected":""%>>Nữ</option>
                        </select>
                    </td>
                </tr>
                <tr>
                    <th>Điện thoại</th>
                    <td>
                        <input type="text" name="DienThoai" value="<%=p.getDienThoai()%>"/>
                    </td>
                </tr>
                <tr>
                    <td>
                        <input type="submit" value="Lưu"/>
                        <<a href="HienThi">Quay về</a>
                    </td>
                </tr>
            </table>
        </form>
    </body>
</html>
