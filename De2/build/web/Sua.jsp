<%-- 
    Document   : Sua
    Created on : Jan 19, 2026, 10:54:56 PM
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
        <h1>SỬA SẢN PHẨM</h1>
        <%
            int Ma = Integer.parseInt(request.getParameter("Ma"));
            SanPham p= new SanPhamDAO().getByID(Ma);
            %>
            
        <form method="post" action="Sua">
            <table>
                <tr>
                    <th>Mã sản phẩm</th>
                    <td>
                        <input type="number" name="Ma" value="<%=p.getMa()%>" required=""/>
                    </td>
                </tr>
                <tr>
                    <th>Tên</th>
                    <td>
                        <input type="text" name="Ten" value="<%=p.getTen()%>" required/>  
                    </td>
                </tr>
                <tr>
                    <th>Thông số KT</th>
                    <td>
                        <input type="text" name="ThongSoKT" value="<%=p.getThongSoKT()%>"required/>  
                    </td>
                </tr>
                <tr>
                    <th>Giá</th>
                    <td>
                        <input type="number" name="Gia" value="<%=p.getGia()%>" required/>  
                    </td>
                </tr>
                <tr>
                    <th>Loại</th>
                    <td>
                        <input type="text" name="Loai" value="<%=p.getLoai()%>" required/>  
                    </td>
                </tr>
                <tr>
                    <td>
                        
                        <input type="submit" value="Lưu"/>
                        <a href="HienThi">Quay lại</a>
                    </td>
                </tr>
                <tr>
            </table>
        </form>
    </body>
</html>
