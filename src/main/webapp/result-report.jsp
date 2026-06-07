<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Báo cáo thống kê</title>
    <style>
        table { border-collapse: collapse; width: 100%; }
        th, td { border: 1px solid #ddd; padding: 8px; text-align: left; }
    </style>
</head>
<body>
    <h2>Báo cáo lượt thích theo video</h2>
    <a href="index.jsp">← Quay lại</a>
    <table>
        <tr>
            <th>Tiêu đề video</th>
            <th>Số lượt thích</th>
            <th>Ngày thích mới nhất</th>
            <th>Ngày thích cũ nhất</th>
        </tr>
        <c:forEach var="report" items="${reports}">
            <tr>
                <td>${report.groupName}</td>
                <td>${report.likes}</td>
                <td>${report.newest}</td>
                <td>${report.oldest}</td>
            </tr>
        </c:forEach>
        <c:if test="${empty reports}">
            <tr><td colspan="4">Không có dữ liệu</td></tr>
        </c:if>
    </table>
</body>
</html>