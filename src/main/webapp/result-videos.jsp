<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Danh sách Video</title>
    <style>
        table { border-collapse: collapse; width: 100%; }
        th, td { border: 1px solid #ddd; padding: 8px; text-align: left; }
        th { background-color: #f2f2f2; }
    </style>
</head>
<body>
    <h2>Kết quả tìm kiếm</h2>
    <a href="index.jsp">← Quay lại</a>
    <table>
        <tr>
            <th>ID</th>
            <th>Tiêu đề</th>
            <th>Lượt xem</th>
            <th>Kích hoạt</th>
        </tr>
        <c:forEach var="video" items="${videos}">
            <tr>
                <td>${video.id}</td>
                <td>${video.title}</td>
                <td>${video.views}</td>
                <td>${video.active ? "Có" : "Không"}</td>
            </tr>
        </c:forEach>
        <c:if test="${empty videos}">
            <tr><td colspan="4">Không có video nào</td></tr>
        </c:if>
    </table>
</body>
</html>