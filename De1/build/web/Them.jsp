<%-- 
    Document   : Them
    Created on : Jan 19, 2026, 12:08:49 AM
    Author     : WINDOWS 11
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <h1>THÊM NHÂN VIÊN</h1>
        <form method="post" action="Them">
        <table>
            <tr>
                <th>Mã nhân viên</th>
                <td>
                    <input type="number" name="MaNV" required/>
                </td>
            </tr>
            <tr>
                <th>Họ tên</th>
                <td>
                    <input type="text" name="HoTen" required/>
                </td>
            </tr>
            <tr>
                <th>Ngày Sinh</th>
                <td>
                    <input type="date" name="NgaySinh" required/>
                </td>
            </tr>
            <tr>
                <th>Giới tính</th>
                <td>
                    <select name="GioiTinh"
                        <option value="">Chọn giới tính</option>
                        <option value="1">Nam</option>
                        <option value="0">Nữ</option>
                    </select>
                </td>
            </tr>
            <tr>
                <th>Điện thoại</th>
                <td>
                    <input type="text" name="DienThoai" required/>
                </td>
            </tr>
            <tr>
                <td>
                    <input type="submit" value="Lưu"/>
                    <a href="HienThi">Quay lại</a>
                </td>
            </tr>
        </table>
        </form>
    </body>
</html>
