<%-- 
    Document   : Xoa
    Created on : Jan 19, 2026, 5:21:52 PM
    Author     : WINDOWS 11
--%>

<%@page import="Model.SanPhamDAO"%>
<%@page import="Model.SanPham"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <h1>XÁC NHẬN XOÁ DỮ LIỆU</h1>
        <form method="post" action="Xoa">
            <%
                int Ma = Integer.parseInt(request.getParameter("Ma"));
                SanPham p= new SanPhamDAO().getByID(Ma);
                %>
        <table>
            <tr>
                <th>Mã</th>
                <td><%=p.getMa()%></td>
                </tr>
                <tr>
                    <th>Tên</th>
                    <td><%=p.getTen()%></td>
                </tr>
                <tr>
                    <th>Thông số KT</th>
                     <td><%=p.getThongSoKT()%></td>
                </tr>
                <tr>
                    <th>Giá</th>
                    <td><%=p.getGia()%></td>
                </tr>
                <tr>
                    <th>Loại</th>
                    <td><%=p.getLoai()%></td>
                </tr>  
                <tr>
                    <td>
                        <input type="hidden" name="Ma" value="<%=p.getMa()%>"/>
                        <input type="submit" value="Xác nhận xoá"/>
                        <a href="HienThi">Trở về</a>
                    </td>
                </tr>
            
        </table>
        </form>
    </body>
</html>
