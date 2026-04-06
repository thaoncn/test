<%-- 
    Document   : HienThi
    Created on : Jan 19, 2026, 3:52:39 PM
    Author     : WINDOWS 11
--%>

<%@page import="java.util.List"%>
<%@page import="Model.SanPham"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <h1>DANH SÁCH SẢN PHẨM</h1>
        <p>
            <a href="Them.jsp">Thêm mới</a>
            <a href="Tim">Tìm kiếm</a>
        </p>
        <table>
            <thead>
                <tr>
                    <th>STT</th>
                    <th>Mã</th>
                    <th>Tên</th>
                    <th>Thông số KT</th>
                    <th>Giá</th>
                    <th>Loại</th>
                    <th>Hành động</th>
                </tr>
            </thead>
            <tbody>
                <%
                    List<SanPham> pList = (List<SanPham>) request.getAttribute("pList");
                    int stt=1;
                    if(pList!=null){
                    for(SanPham p : pList){
                    %>
                    <tr>
                        <td><%=stt++%></td>
                        <td><%=p.getMa()%></td>
                        <td><%=p.getTen()%></td>
                        <td><%=p.getThongSoKT()%></td>
                        <td><%=p.getGia()%></td>
                        <td><%=p.getLoai()%></td>
                        <td>
                            <a href="Sua.jsp?Ma=<%=p.getMa()%>">Sửa</a>
                            <a href="Xoa.jsp?Ma=<%=p.getMa()%>">Xoá</a>
                        </td>
                    </tr>
            
                    <%
                    }
                    }
                    %>
            </tbody>
        </table>
            <form method="post" action="Them">
                <%
                    String ttc = (String) request.getParameter("ttc");
                    if(ttc!=null){
                    %>
                    <p style="color: green;"><%=ttc%></p>
                    <%
                    }
                    %>
            </form>
    </body>
</html>
