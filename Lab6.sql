USE PolyOE;
GO

-- 1. Xóa stored procedure cũ (nếu có)
IF EXISTS (SELECT * FROM sys.objects WHERE type = 'P' AND name = 'spFavoriteByYear')
    DROP PROCEDURE spFavoriteByYear;
GO

-- 2. Xóa các bảng theo đúng thứ tự (do ràng buộc khóa ngoại)
IF EXISTS (SELECT * FROM sys.tables WHERE name = 'Favorites')
    DROP TABLE Favorites;
GO

IF EXISTS (SELECT * FROM sys.tables WHERE name = 'Videos')
    DROP TABLE Videos;
GO

IF EXISTS (SELECT * FROM sys.tables WHERE name = 'Users')
    DROP TABLE Users;
GO

-- 3. Tạo lại bảng Users
CREATE TABLE Users (
    id NVARCHAR(50) PRIMARY KEY,
    password NVARCHAR(255) NOT NULL,
    fullname NVARCHAR(100) NOT NULL,
    email NVARCHAR(100) NOT NULL,
    admin BIT DEFAULT 0
);
GO

-- 4. Tạo lại bảng Videos
CREATE TABLE Videos (
    id NVARCHAR(50) PRIMARY KEY,
    title NVARCHAR(200) NOT NULL,
    poster NVARCHAR(500),
    description NVARCHAR(MAX),
    views INT DEFAULT 0,
    active BIT DEFAULT 1,
    likeDate DATE
);
GO

-- 5. Tạo lại bảng Favorites (với khóa ngoại)
CREATE TABLE Favorites (
    id BIGINT IDENTITY(1,1) PRIMARY KEY,
    UserId NVARCHAR(50) NOT NULL,
    VideoId NVARCHAR(50) NOT NULL,
    likeDate DATE DEFAULT GETDATE(),
    CONSTRAINT UK_Favorite_UserVideo UNIQUE (UserId, VideoId),
    CONSTRAINT FK_Favorite_User FOREIGN KEY (UserId) REFERENCES Users(id) ON DELETE NO ACTION,
    CONSTRAINT FK_Favorite_Video FOREIGN KEY (VideoId) REFERENCES Videos(id) ON DELETE NO ACTION
);
GO

-- 6. Chèn dữ liệu mẫu
INSERT INTO Users (id, password, fullname, email, admin) VALUES
('user1', '123', N'Nguyễn Văn A', 'a@example.com', 0),
('user2', '123', N'Trần Thị B', 'b@example.com', 0),
('admin1', 'admin', N'Quản Trị Viên', 'admin@example.com', 1);
GO

INSERT INTO Videos (id, title, poster, description, views, active, likeDate) VALUES
('vid01', N'Hài kịch Tết 2024', 'poster1.jpg', N'Chương trình hài kịch đặc sắc', 1500, 1, '2024-01-15'),
('vid02', N'Nhạc trẻ sôi động', 'poster2.jpg', N'Tổng hợp nhạc trẻ hot', 2300, 1, '2024-02-20'),
('vid03', N'Phim hành động Mỹ', 'poster3.jpg', N'Bom tấn hành động', 3200, 1, '2024-03-10');
GO

INSERT INTO Favorites (UserId, VideoId, likeDate) VALUES
('user1', 'vid01', '2024-01-16'),
('user1', 'vid02', '2024-02-21'),
('user2', 'vid01', '2024-01-17'),
('user2', 'vid03', '2024-03-11'),
('admin1', 'vid02', '2024-02-22');
GO

-- 7. Tạo lại Stored Procedure
CREATE PROCEDURE spFavoriteByYear
    @Year INT
AS
BEGIN
    SELECT 
        v.title AS groupName,
        COUNT(f.id) AS likes,
        MAX(f.likeDate) AS newest,
        MIN(f.likeDate) AS oldest
    FROM Favorites f 
    JOIN Videos v ON v.id = f.VideoId
    WHERE YEAR(f.likeDate) = @Year
    GROUP BY v.title
    ORDER BY likes DESC;
END;
GO