CREATE DATABASE assignmentRDBMS

Use assignmentRDBMS

CREATE TABLE DocGia (
    MaDG INT PRIMARY KEY,
    HoTen NVARCHAR(255) NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE,
    Tuoi INT CHECK (Tuoi BETWEEN 10 AND 80)
);

CREATE TABLE Sach (
    MaSach INT PRIMARY KEY,
    TenSach NVARCHAR(255) NOT NULL,
    TheLoai NVARCHAR(100),
    SoLuongTon INT DEFAULT 0 CHECK (SoLuongTon >= 0)
);

CREATE TABLE PhieuMuon (
    MaPhieu INT IDENTITY PRIMARY KEY,
    MaDG INT,
    MaSach INT,
    NgayMuon DATE DEFAULT (CURRENT_DATE),
   
    FOREIGN KEY (MaDG) REFERENCES DocGia(MaDG),
    FOREIGN KEY (MaSach) REFERENCES Sach(MaSach)
);

INSERT INTO DocGia (MaDG, HoTen, Email, Tuoi) VALUES 
(1, N'Lê Tuấn Anh', 'tanklee@gmail.com', 35),
(2, N'Trịnh Tuấn Anh', 'tuananh.trinh@ygmail.com', 20),
(3, N'Hoàng Nguyễn Gia Khang', 'giakhang.hoang@gmail.com', 16);

INSERT INTO Sach (MaSach, TenSach, TheLoai, SoLuongTon) VALUES 
(10, N'SQL cho người mới bắt đầu', N'Tin học', 15),
(11, N'Vũ trụ quanh tôi', N'Khoa học', 5),
(12, N'Vợ nhặt', N'Văn học', 10),
(13, N'Lịch sử các kỳ World Cup', N'Thể thao', 8),
(14, N'Sách cho người học Office', N'Tin học', 12);

INSERT INTO PhieuMuon (MaDG, MaSach) VALUES 
(1, 14),
(2, 13),
(3, 12);

CREATE TRIGGER trg_GiamTonKho_KhiMuon
ON PhieuMuon
AFTER INSERT
AS
BEGIN
	UPDATE Sach 
	SET SoLuongTon = SoLuongTon - 1
	FROM Sach s 
	JOIN inserted i ON s.MaSach = i.MaSach
END

CREATE PROCEDURE sp_DemSoLanMuonSach
    @MaDG INT,               
    @TongSoLan INT OUTPUT
AS
BEGIN
    SELECT @TongSoLan = COUNT(*)
    FROM PhieuMuon
    WHERE MaDG = @MaDG;
END;

DECLARE @Tong INT
EXEC sp_DemSoLanMuonSach
 @MaDG = 1,
 @TongSoLan = @Tong OUTPUT
SELECT N'Tổng số lần mượn sách: ' AS ThongBao,
       @Tong AS TongSoLan
