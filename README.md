# <p align="center">🗄️ SQL SUMMER CAMP PROJECTS</p>
## <p align="center">Exercises and Capstone Project: Online Shopping Platform Database</p>

<p align="center">
  <img src="https://img.shields.io/badge/SQL%20Server-CC2927?style=for-the-badge&logo=microsoftsqlserver&logoColor=white" />
  <img src="https://img.shields.io/badge/T--SQL-0078D4?style=for-the-badge" />
</p>

<p align="center">
  <a href="#-english"><b>🇬🇧 English</b></a> · <a href="#-türkçe"><b>🇹🇷 Türkçe</b></a>
</p>

---

## 🇬🇧 English

### 📝 About
My work from a SQL course I attended in the summer of 2025, written in T-SQL for Microsoft SQL Server.

### 📁 Contents

| File / Folder | Description |
| :--- | :--- |
| `SQLQuery2.sql` | Practice set: a `books` table with constraints, sample data and 10 query exercises (sorting, filtering, `BETWEEN`, `LIKE` …). |
| `HÜSEYİ_BARAN_IŞIK_SQL_BİTİRME_PROJESİ/` | **Capstone project** — an e-commerce database modelled on platforms like Trendyol and Hepsiburada. |
| ↳ `tablolar.sql` | Tables: `Musteri` (customer), `Urun` (product), `Kategori` (category), `Satici` (seller), `Siparis` (order), `Siparis_Detay` (order detail). |
| ↳ `sorgular.sql` | Data entry, stock updates and report queries. |
| ↳ `ER.pdf` | Entity–relationship diagram. |
| ↳ `RAPOR.txt` | Project report (Turkish). |

### 🧩 Capstone Highlights
* **Relations:** a customer can place many orders; an order can contain many products; every product has a category and a seller.
* **Data operations:** `INSERT`, `UPDATE`, `DELETE`, `TRUNCATE`, and stock updates when an order is placed.
* **Reports:** top 5 customers by orders, best-selling products, sellers with the highest revenue, and more.

### 🚀 Usage
Open the `.sql` files in SQL Server Management Studio (or Azure Data Studio) and run `tablolar.sql` first, then `sorgular.sql`.

---

## 🇹🇷 Türkçe

### 📝 Hakkında
2025 yazında katıldığım SQL kursu için hazırladığım çalışmalar ve bitirme projem. Microsoft SQL Server için T-SQL ile yazılmıştır.

### 📁 İçerik

| Dosya / Klasör | Açıklama |
| :--- | :--- |
| `SQLQuery2.sql` | Alıştırma seti: kısıtlamalı `books` tablosu, örnek veriler ve 10 sorgu sorusu (sıralama, filtreleme, `BETWEEN`, `LIKE` …). |
| `HÜSEYİ_BARAN_IŞIK_SQL_BİTİRME_PROJESİ/` | **Bitirme projesi** — Trendyol, Hepsiburada gibi platformları temel alan bir e-ticaret veritabanı. |
| ↳ `tablolar.sql` | Tablolar: `Musteri`, `Urun`, `Kategori`, `Satici`, `Siparis`, `Siparis_Detay`. |
| ↳ `sorgular.sql` | Veri ekleme, stok güncelleme ve raporlama sorguları. |
| ↳ `ER.pdf` | Varlık–ilişki (ER) diyagramı. |
| ↳ `RAPOR.txt` | Proje raporu. |

### 🧩 Bitirme Projesinden Öne Çıkanlar
* **İlişkiler:** bir müşteri birden fazla sipariş verebilir; bir sipariş birden fazla ürün içerebilir; her ürünün bir kategorisi ve satıcısı vardır.
* **Veri işlemleri:** `INSERT`, `UPDATE`, `DELETE`, `TRUNCATE` ve sipariş verildiğinde stok güncelleme.
* **Raporlar:** en çok sipariş veren 5 müşteri, en çok satılan ürünler, en yüksek cirolu satıcılar ve daha fazlası.

### 🚀 Kullanım
`.sql` dosyalarını SQL Server Management Studio (veya Azure Data Studio) ile açın; önce `tablolar.sql`, ardından `sorgular.sql` dosyasını çalıştırın.
