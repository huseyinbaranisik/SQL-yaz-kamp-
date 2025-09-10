IF OBJECT_ID('dbo.books', 'U') IS NOT NULL
    DROP TABLE dbo.books;
GO

CREATE TABLE books (
    book_id INT IDENTITY(1,1) PRIMARY KEY,
    title NVARCHAR(255) NOT NULL,
    author NVARCHAR(255) NOT NULL,
    genre NVARCHAR(50),
    price DECIMAL(10,2) CHECK (price > 0),
    stock INT CHECK (stock >= 0),
    published_year INT CHECK (published_year BETWEEN 1800 AND 2025),
    added_at DATE
);
GO

INSERT INTO books (title, author, genre, price, stock, published_year, added_at)
VALUES
(N'Kayýp Zamanýn Ýzinde', N'M. Proust', N'roman', 129.90, 25, 1913, '2025-08-20'),
(N'Simyacý', N'P. Coelho', N'roman', 89.50, 40, 1988, '2025-08-21'),
(N'Sapiens', N'Y. N. Harari', N'tarih', 159.00, 18, 2011, '2025-08-25'),
(N'Ýnce Memed', N'Y. Kemal', N'roman', 99.90, 12, 1955, '2025-08-22'),
(N'Körlük', N'J. Saramago', N'roman', 119.00, 7, 1995, '2025-08-28'),
(N'Dune', N'F. Herbert', N'bilim', 149.00, 30, 1965, '2025-08-30'),
(N'Hayvan Çiftliði', N'G. Orwell', N'roman', 79.90, 55, 1945, '2025-08-23'),
(N'1984', N'G. Orwell', N'roman', 99.00, 35, 1949, '2025-08-24'),
(N'Nutuk', N'M. K. Atatürk', N'tarih', 139.00, 20, 1927, '2025-08-27'),
(N'Küçük Prens', N'A. de Saint-Exupéry', N'çocuk', 69.90, 80, 1943, '2025-08-26'),
(N'Baþlangýç', N'D. Brown', N'roman', 109.00, 22, 2017, '2025-09-01'),
(N'Atomik Alýþkanlýklar', N'J. Clear', N'kiþisel geliþim', 129.00, 28, 2018, '2025-09-03'),
(N'Zamanýn Kýsa Tarihi', N'S. Hawking', N'bilim', 119.50, 16, 1988, '2025-08-29'),
(N'Þeker Portakalý', N'J. M. de Vasconcelos', N'roman', 84.90, 45, 1968, '2025-08-30'),
(N'Bir Ýdam Mahkumunun Son Günü', N'V. Hugo', N'roman', 74.90, 26, 1829, '2025-08-31');
GO

-- Soru 1:
SELECT title, author, price
FROM books
ORDER BY price ASC;

-- Soru 2:
SELECT *
FROM books
WHERE genre = N'roman'
ORDER BY title ASC;

-- Soru 3:
SELECT *
FROM books
WHERE price BETWEEN 80 AND 120;

-- Soru 4:
SELECT *
FROM books
WHERE stock < 20;

-- Soru 5:
SELECT *
FROM books
WHERE LOWER(title) LIKE N'%zaman%';

-- Soru 6:
SELECT *
FROM books
WHERE genre IN (N'roman', N'bilim');

-- Soru 7:
SELECT *
FROM books
WHERE published_year >= 2000
ORDER BY published_year DESC;

-- Soru 8: 
SELECT *
FROM books
WHERE added_at >= DATEADD(DAY, -10, CAST(GETDATE() AS DATE));

-- Soru 9:
SELECT TOP 5 *
FROM books
ORDER BY price DESC;

-- Soru 10:
SELECT *
FROM books
WHERE stock BETWEEN 30 AND 60
ORDER BY price ASC;
