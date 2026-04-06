<%-- 
    Document   : HienThi
    Created on : Jan 18, 2026, 11:44:36 PM
    Author     : WINDOWS 11
--%>

<%@page import="java.util.List"%>
<%@page import="Models.NhanVien"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <h1>DANH SÁCH</h1>
        <p>
            <a href="Them.jsp">Thêm mới</a>
            <a href="Tim">Tìm kiếm</a>
        </p>
        <table>
            <thead>
                <tr>
                    <th>STT</th>
                    <th>Mã nhân viên</th>
                    <th>Họ tên</th>
                    <th>Ngày sinh</th>
                    <th>Giới tính</th>
                    <th>Điện thoại</th>
                    <th>Hành động</th>
                </tr>
            </thead>
            <tbody>
                <%
                    List<NhanVien> pList = (List<NhanVien>) request.getAttribute("pList");
                    
                    if(pList !=null){
                    int stt=1;
                    for(NhanVien p : pList){
                    %>
                    <tr>
                        <td><%=stt++%></td>
                        <td><%=p.getMaNV()%></td>
                        <td><%=p.getHoTen()%></td>
                        <td><%=p.getNgaySinh()%></td>
                        <td><%=p.isGioiTinh()?"Nam":"Nữ"%></td>
                        <td><%=p.getDienThoai()%></td>
                        <td>
                            <a href="Sua.jsp?MaNV=<%=p.getMaNV()%>">Sửa</a>
                            <a href="Xoa.jsp?MaNV=<%=p.getMaNV()%>">Xoá</a>
                        </td>
                    </tr>
                    <%
                    }
                    }
                    %>
                
            </tbody>
        </table>
    </body>
</html>
