<%-- 
    Document   : Xoa
    Created on : Jan 19, 2026, 12:34:05 AM
    Author     : WINDOWS 11
--%>

<%@page import="Models.NhanVienDAO"%>
<%@page import="Models.NhanVien"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<style>
    table{
        width: 40%;
    }
    h1{
        text-align: center;
    }
    th,td{
        text-align: left;
    }
    th,p{
        padding-left: 50px;
    }
    input{
        border-radius: 3px;
        background: #ff0033;
        text-decoration: none;
    }
    a{
        border-radius: 4px;
        background: #999999;
        text-decoration: none;
        
    }
</style>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <h1>XÁC NHẬN XOÁ DỮ LIỆU</h1>
                <form method="post" action="Xoa">
        <table>
            <%
                int MaNV = Integer.parseInt(request.getParameter("MaNV"));
                NhanVien p = new NhanVienDAO().getByID(MaNV);
                %>
            <tr>
                <th>Mã nhân viên</th>
                <td><%=p.getMaNV()%></td>
            </tr>
            <tr>
                <th>Họ tên</th>
                <td><%=p.getHoTen()%></td>
            </tr>
            <tr>
                <th>Ngày Sinh</th>
                <td><%=p.getNgaySinh()%></td>
            </tr>
            <tr>
                <th>Giới tính</th>
                <td><%=p.isGioiTinh()?"Nam":"Nữ"%></td>
            </tr>
            <tr>
                <th>Điện thoại</th>
                <td><%=p.getDienThoai()%></td>
            </tr>
            <tr><td><p>Bạn có chắc chắn muốn xoá dữ liệu này không?</p></td></tr>
            <tr>
                <td>
                    <input type="hidden" name="MaNV" value="<%=p.getMaNV()%>"/>
                    <input type="submit" value="Xác nhận xoá"/>
                    
                    <a href="HienThi">Quay lại</a>
                </td>
            </tr>
        </table>
        </form>
    </body>
</html>
