<%-- 
    Document   : Them
    Created on : Jan 19, 2026, 4:19:16 PM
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
        <h1>THÊM SẢN PHẨM</h1>
        <form method="post" action="Them">
            <table>
                <tr>
                    <th>Mã</th>
                    <td>
                        <input type="number" name="Ma" required/>  
                    </td>
                </tr>
                <tr>
                    <th>Tên</th>
                    <td>
                        <input type="text" name="Ten" required/>  
                    </td>
                </tr>
                <tr>
                    <th>Thông số KT</th>
                    <td>
                        <input type="text" name="ThongSoKT" required/>  
                    </td>
                </tr>
                <tr>
                    <th>Giá</th>
                    <td>
                        <input type="number" name="Gia" required/>  
                    </td>
                </tr>
                <tr>
                    <th>Loại</th>
                    <td>
                        <input type="text" name="Loai" required/>  
                    </td>
                </tr>
                
                <tr>
                    <td>
                        <input type="submit" value="Lưu"/>
                        <a href="HienThi">Quay về</a>
                    </td>
                </tr>
                <%
                    String tb = (String) request.getAttribute("tb");
                    if(tb!=null){
                        %>
                        <p style="color: red;"><%=tb%></p>
                        <%
                    }
                    %>
            </table>
        </form>
    </body>
</html>
