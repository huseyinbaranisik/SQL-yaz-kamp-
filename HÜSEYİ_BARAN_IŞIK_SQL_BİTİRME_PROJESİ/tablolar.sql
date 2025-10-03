IF OBJECT_ID('Siparis_Detay', 'U') IS NOT NULL DROP TABLE Siparis_Detay;
IF OBJECT_ID('Siparis', 'U') IS NOT NULL DROP TABLE Siparis;
IF OBJECT_ID('Urun', 'U') IS NOT NULL DROP TABLE Urun;
IF OBJECT_ID('Musteri', 'U') IS NOT NULL DROP TABLE Musteri;
IF OBJECT_ID('Kategori', 'U') IS NOT NULL DROP TABLE Kategori;
IF OBJECT_ID('Satici', 'U') IS NOT NULL DROP TABLE Satici;
GO

CREATE TABLE Musteri 
(
    id INT IDENTITY(1,1) PRIMARY KEY,
    ad NVARCHAR(50),
    soyad NVARCHAR(50),
    email NVARCHAR(100),
    sehir NVARCHAR(50),
    kayit_tarihi DATE
);

CREATE TABLE Kategori 
(
    id INT IDENTITY(1,1) PRIMARY KEY,
    ad NVARCHAR(50)
);

CREATE TABLE Satici 
(
    id INT IDENTITY(1,1) PRIMARY KEY,
    ad NVARCHAR(100),
    adres NVARCHAR(100)
);

CREATE TABLE Urun 
(
    id INT IDENTITY(1,1) PRIMARY KEY,
    ad NVARCHAR(100),
    fiyat DECIMAL(10,2),
    stok INT,
    kategori_id INT FOREIGN KEY REFERENCES Kategori(id),
    satici_id INT FOREIGN KEY REFERENCES Satici(id)
);

CREATE TABLE Siparis 
(
    id INT IDENTITY(1,1) PRIMARY KEY,
    musteri_id INT FOREIGN KEY REFERENCES Musteri(id),
    tarih DATE,
    toplam_tutar DECIMAL(10,2),
    odeme_turu NVARCHAR(50)
);

CREATE TABLE Siparis_Detay 
(
    id INT IDENTITY(1,1) PRIMARY KEY,
    siparis_id INT FOREIGN KEY REFERENCES Siparis(id),
    urun_id INT FOREIGN KEY REFERENCES Urun(id),
    adet INT,
    fiyat DECIMAL(10,2)
);

------------------------------------------- VERÝLAR KISMI (VERÝLER YAPAY ZEKA ÝLE ÜRETÝLMÝÞTÝR) ---------------------------------------------------

INSERT INTO Musteri (ad, soyad, email, sehir, kayit_tarihi) VALUES
('Ahmet', 'Yýlmaz', 'ahmet@gmail.com', 'Ýstanbul', '2023-01-10'),
('Ayþe', 'Demir', 'ayse@gmail.com', 'Ankara', '2023-02-05'),
('Mehmet', 'Kara', 'mehmet@gmail.com', 'Ýzmir', '2023-03-12'),
('Elif', 'Çetin', 'elif@gmail.com', 'Bursa', '2023-04-01'),
('Can', 'Öztürk', 'can@gmail.com', 'Antalya', '2023-05-20'),
('Zeynep', 'Aslan', 'zeynep@gmail.com', 'Konya', '2023-06-15'),
('Burak', 'Polat', 'burak@gmail.com', 'Adana', '2023-07-22'),
('Selin', 'Yýldýz', 'selin@gmail.com', 'Ýstanbul', '2023-08-03'),
('Emre', 'Taþ', 'emre@gmail.com', 'Ankara', '2023-08-10'),
('Merve', 'Öz', 'merve@gmail.com', 'Ýzmir', '2023-08-15'),
('Okan', 'Kurt', 'okan@gmail.com', 'Bursa', '2023-08-20'),
('Buse', 'Güler', 'buse@gmail.com', 'Antalya', '2023-08-25'),
('Furkan', 'Ak', 'furkan@gmail.com', 'Konya', '2023-09-01'),
('Derya', 'Eren', 'derya@gmail.com', 'Adana', '2023-09-05'),
('Selçuk', 'Kaya', 'selcuk@gmail.com', 'Ýstanbul', '2023-09-08'),
('Ahsen', 'Demirtaþ', 'ahsen@gmail.com', 'Ýstanbul', '2023-09-10'); 

INSERT INTO Kategori (ad) VALUES
('Elektronik'),
('Giyim'),
('Kitap'),
('Ev Eþyasý'),
('Kozmetik'),
('Spor'),
('Oyuncak');

INSERT INTO Satici (ad, adres) VALUES
('TeknoMarket', 'Ýstanbul'),
('ModaButik', 'Ankara'),
('KitapDünyasý', 'Ýzmir'),
('EvimGüzel', 'Bursa'),
('SporShop', 'Ýstanbul'),
('BeautyCenter', 'Ankara');

INSERT INTO Urun (ad, fiyat, stok, kategori_id, satici_id) VALUES
('Telefon', 15000, 50, 1, 1),      
('Laptop', 25000, 30, 1, 1),       
('Tiþört', 200, 100, 2, 2),        
('Pantolon', 400, 80, 2, 2),
('Roman Kitap', 150, 200, 3, 3),   
('Ansiklopedi', 500, 40, 3, 3),    
('Koltuk', 8000, 10, 4, 4),        
('Masa', 3000, 20, 4, 4),
('Koþu Ayakkabýsý', 1200, 60, 6, 5),
('Basketbol Topu', 500, 80, 6, 5),
('Ruj', 250, 100, 5, 6),
('Fondoten', 400, 50, 5, 6),
('Oyuncak Araba', 150, 200, 7, 6), 
('Oyuncak Bebek', 200, 180, 7, 6), 
('Sandalye', 1200, 15, 4, 4),      
('Mouse', 500, 50, 1, 1);          

INSERT INTO Siparis (musteri_id, tarih, toplam_tutar, odeme_turu) VALUES
(1, '2023-07-10', 30400, 'Kredi Kartý'),
(1, '2023-07-11', 1200, 'Kredi Kartý'),
(2, '2023-07-12', 25000, 'Havale'),
(3, '2023-07-15', 800, 'Kapýda Ödeme'),
(4, '2023-07-18', 8150, 'Kredi Kartý'),
(5, '2023-07-22', 450, 'Banka Kartý'),
(6, '2023-07-25', 2400, 'Kapýda Ödeme'),
(7, '2023-07-28', 3400, 'Havale'),
(8, '2023-08-01', 15000, 'Kredi Kartý'),
(9, '2023-08-05', 2600, 'Banka Kartý'),
(10, '2023-08-10', 500, 'Kapýda Ödeme'),
(11, '2023-08-12', 1200, 'Kredi Kartý'),
(12, '2023-08-15', 650, 'Havale'),
(13, '2023-08-20', 600, 'Kapýda Ödeme'),
(14, '2023-08-25', 400, 'Banka Kartý'),
(15, '2023-08-28', 1600, 'Kredi Kartý');

INSERT INTO Siparis_Detay (siparis_id, urun_id, adet, fiyat) VALUES
(1, 1, 1, 15000), 
(1, 2, 1, 25000),
(2, 3, 2, 200),  
(3, 3, 1, 200),  
(4, 7, 1, 8000),   
(4, 5, 1, 150),
(5, 5, 3, 150),  
(6, 9, 2, 1200),  
(6, 10, 1, 500),  
(7, 3, 4, 200),
(7, 12, 1, 400),  
(8, 2, 1, 25000),
(9, 1, 1, 15000), 
(9, 4, 2, 400), 
(10, 5, 1, 150), 
(11, 6, 1, 500),  
(12, 11, 2, 250),  
(13, 13, 2, 150), 
(14, 14, 1, 200), 
(15, 9, 1, 1200),  
(15, 3, 2, 200); 



