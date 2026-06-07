<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>PolyOE - Giải trí trực tuyến</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 20px; }
        .menu { margin-bottom: 20px; }
        .card { border: 1px solid #ccc; padding: 15px; margin: 10px; border-radius: 5px; }
        input, button { padding: 8px; margin: 5px; }
    </style>
</head>
<body>
    <h1>PolyOE - Quản lý giải trí trực tuyến</h1>
    
    <div class="card">
        <h3>1. Tìm video yêu thích theo người dùng</h3>
        <form action="videos-by-user" method="post">
            User ID: <input type="text" name="userId" required>
            <button type="submit">Search</button>
        </form>
    </div>
    
    <div class="card">
        <h3>2. Tìm video yêu thích theo từ khóa tiêu đề</h3>
        <form action="videos-by-keyword" method="post">
            Keyword: <input type="text" name="keyword" required>
            <button type="submit">Search</button>
        </form>
    </div>
    
    <div class="card">
        <h3>3. Tìm người dùng thích video</h3>
        <form action="users-by-video" method="post">
            Video ID: <input type="text" name="videoId" required>
            <button type="submit">Search</button>
        </form>
    </div>
    
    <div class="card">
        <h3>4. Video có/không có yêu thích</h3>
        <a href="videos-by-favorite-status?favorite=false">Video chưa có yêu thích</a><br>
        <a href="videos-by-favorite-status?favorite=true">Video đã có yêu thích</a>
    </div>
    
    <div class="card">
        <h3>5. Tổng hợp lượt thích theo video</h3>
        <a href="report">Xem báo cáo</a>
    </div>
    
    <div class="card">
        <h3>6. 10 video ngẫu nhiên</h3>
        <a href="random10">Lấy 10 video ngẫu nhiên</a>
    </div>
    
    <div class="card">
        <h3>7. Tổng hợp lượt thích theo năm (Stored Procedure)</h3>
        <form action="favorite-by-year" method="post">
            Năm: <input type="number" name="year" required>
            <button type="submit">Thống kê</button>
        </form>
    </div>
</body>
</html>