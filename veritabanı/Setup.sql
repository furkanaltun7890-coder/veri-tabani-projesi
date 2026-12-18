CREATE DATABASE MarketDB;
GO

USE MarketDB;
GO

CREATE TABLE Adres (
    id INT IDENTITY(1,1) PRIMARY KEY,
    Sokak NVARCHAR(100),
    Mahalle NVARCHAR(100),
    Semt NVARCHAR(100),
    Sehir NVARCHAR(100)
);

CREATE TABLE Magaza (
    id INT IDENTITY(1,1) PRIMARY KEY,
    Adi NVARCHAR(100),
    AdresID INT UNIQUE,

    FOREIGN KEY (AdresID) REFERENCES Adres(id)
);

CREATE TABLE Calisan (
    id INT IDENTITY(1,1) PRIMARY KEY,
    Isim NVARCHAR(50),
    Soyisim NVARCHAR(50),
    Yas INT,
    MagazaID INT,

    FOREIGN KEY (MagazaID) REFERENCES Magaza(id)
);

CREATE TABLE Kategori (
    id INT IDENTITY(1,1) PRIMARY KEY,
    KategoriAdi NVARCHAR(100)
);

CREATE TABLE Urunler (
    id INT IDENTITY(1,1) PRIMARY KEY,
    Fiyat DECIMAL(10,2),
    Adet INT,
    KategoriID INT,

    FOREIGN KEY (KategoriID) REFERENCES Kategori(id)
);

CREATE TABLE SatilanUrunler (
    id INT IDENTITY(1,1) PRIMARY KEY,
    Fiyat DECIMAL(10,2),
    Adet INT
);


CREATE TABLE MagazaUrun (
    MagazaID INT,
    UrunID INT,

    PRIMARY KEY (MagazaID, UrunID),

    FOREIGN KEY (MagazaID) REFERENCES Magaza(id),
    FOREIGN KEY (UrunID) REFERENCES Urunler(id)
);

CREATE TABLE UrunSatis (
    UrunID INT,
    SatilanUrunID INT,

    PRIMARY KEY (UrunID, SatilanUrunID),

    FOREIGN KEY (UrunID) REFERENCES Urunler(id),
    FOREIGN KEY (SatilanUrunID) REFERENCES SatilanUrunler(id)
);

INSERT INTO Kategori (KategoriAdi)
VALUES
('Elektronik'),
('Besin'),
('Küçük Eşyalar'),
('Giysiler');

SELECT * FROM Adres;
SELECT * FROM Magaza;
SELECT * FROM Calisan;
SELECT * FROM Kategori;
SELECT * FROM Urunler;
SELECT * FROM SatilanUrunler;
SELECT * FROM MagazaUrun;
SELECT * FROM UrunSatis;

Select SUM(Adet) AS ToplamUrun
from Urunler;

Select k.KategoriAdi, Sum(u.Adet) AS ToplamAdet
from Kategori K
JOIN Urunler u ON k.id = u.KategoriID
GROUP BY k.kategoriAdi;

Select k.KategoriAdi, Sum(u.Fiyat) AS ToplamFiyat
from Kategori K
JOIN Urunler u ON k.id = u.KategoriID
GROUP BY k.kategoriAdi;


SELECT m.Adi, SUM(u.Adet) AS ToplamAdet
FROM Magaza m
JOIN MagazaUrun mu ON m.id = mu.MagazaID
JOIN Urunler u ON mu.UrunID = u.id
GROUP BY m.Adi;

SELECT SUM(Adet) AS SatilanToplamUrun
FROM SatilanUrunler;

    SELECT SUM(Fiyat * Adet) AS ToplamCiro
    FROM SatilanUrunler;

    SELECT k.KategoriAdi, SUM(su.Adet) AS SatilanAdet
FROM Kategori k
JOIN Urunler u ON k.id = u.KategoriID
JOIN UrunSatis us ON u.id = us.UrunID
JOIN SatilanUrunler su ON us.SatilanUrunID = su.id
GROUP BY k.KategoriAdi;

SELECT m.Adi, COUNT(c.id) AS CalisanSayisi
FROM Magaza m
JOIN Calisan c ON m.id = c.MagazaID
GROUP BY m.Adi;
