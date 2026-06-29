---------- TABLOLARI OLUŞTURMA ----------

CREATE TABLE Dim_Routes (
    Rota_ID VARCHAR(20) PRIMARY KEY,
    Cikis_Yeri VARCHAR(50),
    Varis_Sehri VARCHAR(50),
    Tasima_Modu VARCHAR(30),
    Hedef_Süre_Gun INT
);

CREATE TABLE Fact_Shipments (
    Sevkiyat_ID VARCHAR(20) PRIMARY KEY,
    Siparis_Tarihi DATE,
    Yukleme_Tarihi DATE,
    Teslim_Tarihi DATE,
    Rota_ID VARCHAR(20),
    Musteri_Tipi VARCHAR(30),
    Navlun_Maliyeti_USD INT,
    Paket_Agirlik_KG INT,
    Desi INT,
    Durum VARCHAR(30),
    FOREIGN KEY (Rota_ID) REFERENCES Dim_Routes(Rota_ID)
);


---------- VERİ GİRİŞ ----------

INSERT INTO Dim_Routes (Rota_ID, Cikis_Yeri, Varis_Sehri, Tasima_Modu, Hedef_Süre_Gun) VALUES 
('ROT001', 'İstanbul', 'Münih', 'Karayolu', 6),
('ROT002', 'İstanbul', 'Paris', 'Havayolu', 2),
('ROT003', 'İstanbul', 'Amsterdam', 'Denizyolu', 12),
('ROT004', 'İstanbul', 'Barcelona', 'Karayolu', 7),
('ROT005', 'İstanbul', 'Rotterdam', 'Denizyolu', 11);

INSERT INTO Fact_Shipments (Sevkiyat_ID, Siparis_Tarihi, Yukleme_Tarihi, Teslim_Tarihi, Rota_ID, Musteri_Tipi, Navlun_Maliyeti_USD, Paket_Agirlik_KG, Desi, Durum) VALUES 
('SHP2001', '2026-06-01', '2026-06-02', '2026-06-08', 'ROT001', 'Kurumsal', 3200, 12000, 2400, 'Teslim Edildi'),
('SHP2002', '2026-06-01', '2026-06-02', '2026-06-04', 'ROT002', 'Bireysel', 5500, 2500, 800, 'Teslim Edildi'),
('SHP2003', '2026-06-01', '2026-06-03', '2026-06-14', 'ROT004', 'Kurumsal', 4200, 22000, 4500, 'Teslim Edildi'),
('SHP2004', '2026-06-02', '2026-06-03', '2026-06-07', 'ROT003', 'Kurumsal', 2800, 8500, 1800, 'Teslim Edildi'),
('SHP2005', '2026-06-02', '2026-06-04', '2026-06-11', 'ROT001', 'Bireysel', 3400, 14000, 2900, 'Teslim Edildi'),
('SHP2006', '2026-06-03', '2026-06-04', '2026-06-16', 'ROT005', 'Kurumsal', 4900, 19500, 3800, 'İade'),
('SHP2007', '2026-06-03', '2026-06-05', '2026-06-07', 'ROT002', 'Kurumsal', 5800, 3100, 9500, 'Teslim Edildi'),
('SHP2008', '2026-06-04', '2026-06-06', '2026-06-20', 'ROT004', 'Bireysel', 4500, 24000, 4900, 'Teslim Edildi'),
('SHP2009', '2026-06-04', '2026-06-07', '2026-06-14', 'ROT003', 'Kurumsal', 3100, 9000, 2000, 'Teslim Edildi'),
('SHP2010', '2026-06-05', '2026-06-08', '2026-06-17', 'ROT005', 'Bireysel', 4700, 18000, 3600, 'Teslim Edildi'),
('SHP2011', '2026-06-05', '2026-06-08', '2026-06-13', 'ROT001', 'Kurumsal', 3100, 11500, 2300, 'Teslim Edildi'),
('SHP2012', '2026-06-06', '2026-06-09', '2026-06-12', 'ROT002', 'Bireysel', 6100, 2800, 900, 'Teslim Edildi'),
('SHP2013', '2026-06-06', '2026-06-09', '2026-06-13', 'ROT003', 'Kurumsal', 2700, 8200, 1700, 'Teslim Edildi'),
('SHP2014', '2026-06-07', '2026-06-10', '2026-06-21', 'ROT004', 'Kurumsal', 4100, 21000, 4200, 'Hasarlı Kayıp'),
('SHP2015', '2026-06-07', '2026-06-11', '2026-06-22', 'ROT005', 'Bireysel', 5000, 20000, 4100, 'Teslim Edildi'),
('SHP2016', '2026-06-08', '2026-06-12', '2026-06-19', 'ROT001', 'Kurumsal', 3300, 13000, 2700, 'Teslim Edildi'),
('SHP2017', '2026-06-08', '2026-06-12', '2026-06-14', 'ROT002', 'Kurumsal', 5400, 2300, 750, 'Teslim Edildi'),
('SHP2018', '2026-06-09', '2026-06-13', '2026-06-18', 'ROT003', 'Bireysel', 2900, 8800, 1900, 'Teslim Edildi'),
('SHP2019', '2026-06-09', '2026-06-14', '2026-06-27', 'ROT004', 'Kurumsal', 4400, 23500, 4800, 'Teslim Edildi'),
('SHP2020', '2026-06-10', '2026-06-14', '2026-06-23', 'ROT005', 'Bireysel', 4600, 17500, 3500, 'Teslim Edildi'),
('SHP2021', '2026-06-10', '2026-06-15', '2026-06-20', 'ROT001', 'Kurumsal', 3150, 12200, 2500, 'Teslim Edildi'),
('SHP2022', '2026-06-11', '2026-06-15', '2026-06-18', 'ROT002', 'Kurumsal', 5700, 2600, 850, 'Teslim Edildi'),
('SHP2023', '2026-06-11', '2026-06-16', '2026-06-22', 'ROT003', 'Bireysel', 3250, 9500, 2100, 'İade'),
('SHP2024', '2026-06-12', '2026-06-17', '2026-06-28', 'ROT004', 'Kurumsal', 4300, 22500, 4600, 'Teslim Edildi'),
('SHP2025', '2026-06-12', '2026-06-17', '2026-06-27', 'ROT005', 'Kurumsal', 4850, 19000, 3900, 'Teslim Edildi'),
('SHP2026', '2026-06-13', '2026-06-18', '2026-06-25', 'ROT001', 'Bireysel', 3400, 14200, 3000, 'Teslim Edildi'),
('SHP2027', '2026-06-13', '2026-06-19', '2026-06-21', 'ROT002', 'Kurumsal', 5300, 2100, 650, 'Teslim Edildi'),
('SHP2028', '2026-06-14', '2026-06-19', '2026-06-23', 'ROT003', 'Kurumsal', 2800, 8600, 1800, 'Teslim Edildi'),
('SHP2029', '2026-06-14', '2026-06-20', '2026-07-02', 'ROT004', 'Bireysel', 4600, 24500, 5000, 'Teslim Edildi'),
('SHP2030', '2026-06-15', '2026-06-20', '2026-06-30', 'ROT005', 'Kurumsal', 4700, 18200, 3700, 'Teslim Edildi'),
('SHP2031', '2026-06-15', '2026-06-21', '2026-06-26', 'ROT001', 'Kurumsal', 3050, 11000, 2200, 'Hasarlı Kayıp'),
('SHP2032', '2026-06-16', '2026-06-22', '2026-06-24', 'ROT002', 'Bireysel', 5900, 2900, 9500, 'Teslim Edildi'),
('SHP2033', '2026-06-16', '2026-06-22', '2026-06-28', 'ROT003', 'Kurumsal', 3300, 9800, 2100, 'Teslim Edildi'),
('SHP2034', '2026-06-17', '2026-06-23', '2026-07-06', 'ROT004', 'Kurumsal', 4250, 21800, 4400, 'Teslim Edildi'),
('SHP2035', '2026-06-17', '2026-06-24', '2026-07-05', 'ROT005', 'Bireysel', 5100, 20500, 4200, 'Teslim Edildi'),
('SHP2036', '2026-06-18', '2026-06-25', '2026-07-01', 'ROT001', 'Kurumsal', 3250, 12800, 2600, 'Teslim Edildi'),
('SHP2037', '2026-06-18', '2026-06-25', '2026-06-27', 'ROT002', 'Kurumsal', 5600, 2400, 700, 'Teslim Edildi'),
('SHP2038', '2026-06-19', '2026-06-26', '2026-07-01', 'ROT003', 'Bireysel', 2950, 8900, 1900, 'İade'),
('SHP2039', '2026-06-19', '2026-06-27', '2026-07-10', 'ROT004', 'Kurumsal', 4500, 24100, 4900, 'Teslim Edildi'),
('SHP2040', '2026-06-20', '2026-06-27', '2026-07-07', 'ROT005', 'Kurumsal', 4650, 17800, 3600, 'Teslim Edildi'),
('SHP2041', '2026-06-20', '2026-06-28', '2026-07-05', 'ROT001', 'Bireysel', 3350, 13500, 2800, 'Teslim Edildi'),
('SHP2042', '2026-06-21', '2026-06-28', '2026-06-30', 'ROT002', 'Kurumsal', 5800, 2750, 900, 'Teslim Edildi'),
('SHP2043', '2026-06-21', '2026-06-29', '2026-07-03', 'ROT003', 'Kurumsal', 2750, 8400, 1800, 'Teslim Edildi'),
('SHP2044', '2026-06-22', '2026-06-30', '2026-07-13', 'ROT004', 'Bireysel', 4350, 22100, 4500, 'Teslim Edildi'),
('SHP2045', '2026-06-22', '2026-06-30', '2026-07-11', 'ROT005', 'Kurumsal', 4950, 19800, 4000, 'Teslim Edildi'),
('SHP2046', '2026-06-23', '2026-06-30', '2026-07-06', 'ROT001', 'Kurumsal', 3200, 12400, 2500, 'Teslim Edildi'),
('SHP2047', '2026-06-23', '2026-06-30', '2026-07-02', 'ROT002', 'Bireysel', 5500, 2550, 800, 'Teslim Edildi'),
('SHP2048', '2026-06-24', '2026-06-30', '2026-07-05', 'ROT003', 'Kurumsal', 2850, 8700, 1800, 'Hasarlı Kayıp'),
('SHP2049', '2026-06-24', '2026-06-30', '2026-07-12', 'ROT004', 'Kurumsal', 4400, 23000, 4700, 'Teslim Edildi'),
('SHP2050', '2026-06-25', '2026-06-30', '2026-07-10', 'ROT005', 'Bireysel', 4800, 18900, 3800, 'Teslim Edildi'),
('SHP2051', '2026-06-25', '2026-07-01', '2026-07-07', 'ROT001', 'Kurumsal', 3300, 12900, 2600, 'Teslim Edildi'),
('SHP2052', '2026-06-26', '2026-07-01', '2026-07-03', 'ROT002', 'Kurumsal', 5650, 2450, 750, 'Teslim Edildi'),
('SHP2053', '2026-06-26', '2026-07-02', '2026-07-06', 'ROT003', 'Bireysel', 3000, 9100, 2000, 'Teslim Edildi'),
('SHP2054', '2026-06-27', '2026-07-02', '2026-07-15', 'ROT004', 'Kurumsal', 4550, 24200, 5000, 'Teslim Edildi'),
('SHP2055', '2026-06-27', '2026-07-03', '2026-07-14', 'ROT005', 'Kurumsal', 4750, 18100, 3600, 'İade'),
('SHP2056', '2026-06-28', '2026-07-03', '2026-07-10', 'ROT001', 'Bireysel', 3150, 11800, 2400, 'Teslim Edildi'),
('SHP2057', '2026-06-28', '2026-07-04', '2026-07-06', 'ROT002', 'Kurumsal', 5450, 2250, 700, 'Teslim Edildi'),
('SHP2058', '2026-06-29', '2026-07-04', '2026-07-09', 'ROT003', 'Kurumsal', 2900, 8650, 1850, 'Teslim Edildi'),
('SHP2059', '2026-06-29', '2026-07-05', '2026-07-18', 'ROT004', 'Bireysel', 4650, 24700, 5100, 'Teslim Edildi'),
('SHP2060', '2026-06-30', '2026-07-05', '2026-07-16', 'ROT005', 'Kurumsal', 4850, 18600, 3700, 'Teslim Edildi'),
('SHP2061', '2026-06-30', '2026-07-06', '2026-07-12', 'ROT001', 'Kurumsal', 3250, 12500, 2500, 'Teslim Edildi'),
('SHP2062', '2026-06-30', '2026-07-06', '2026-07-08', 'ROT002', 'Bireysel', 5750, 2650, 850, 'Teslim Edildi'),
('SHP2063', '2026-06-30', '2026-07-07', '2026-07-11', 'ROT003', 'Kurumsal', 2800, 8300, 1700, 'Teslim Edildi'),
('SHP2064', '2026-06-30', '2026-07-07', '2026-07-20', 'ROT004', 'Kurumsal', 4200, 21500, 4300, 'Hasarlı Kayıp'),
('SHP2065', '2026-06-30', '2026-07-08', '2026-07-19', 'ROT005', 'Bireysel', 5050, 20200, 4100, 'Teslim Edildi'),
('SHP2066', '2026-06-30', '2026-07-08', '2026-07-14', 'ROT001', 'Kurumsal', 3400, 14100, 2900, 'Teslim Edildi'),
('SHP2067', '2026-06-30', '2026-07-09', '2026-07-11', 'ROT002', 'Kurumsal', 5350, 21500, 4400, 'Teslim Edildi'),
('SHP2068', '2026-06-30', '2026-07-09', '2026-07-13', 'ROT003', 'Bireysel', 2850, 8550, 1800, 'Teslim Edildi'),
('SHP2069', '2026-06-30', '2026-07-10', '2026-07-23', 'ROT004', 'Kurumsal', 4450, 23800, 4900, 'Teslim Edildi'),
('SHP2070', '2026-06-30', '2026-07-10', '2026-07-21', 'ROT005', 'Kurumsal', 4700, 18300, 3600, 'Teslim Edildi');



---------- KURUMSAL MÜŞTERİLERE YAPILAN VE TESLİM EDİLDİ DURUMDAKİ SEVKİYATLAR ----------

SELECT Sevkiyat_ID, Musteri_Tipi, Navlun_Maliyeti_USD, Durum FROM Fact_Shipments WHERE Musteri_Tipi = 'Kurumsal' AND Durum = 'Teslim Edildi' ORDER BY Navlun_Maliyeti_USD DESC;




---------- DENİZYOLU SEVKİYATLARININ BİLGİLERİ ----------

SELECT Sevkiyat_ID, Varis_Sehri, Tasima_Modu, Navlun_Maliyeti_USD FROM Fact_Shipments  INNER JOIN Dim_Routes ON Fact_Shipments.Rota_ID = Dim_Routes.Rota_ID WHERE Tasima_Modu = 'Denizyolu';




---------- TAŞIMA MODLARINA GÖRE TOPLAM SEVKİYAT, TOPLAM NAVLUN MALİYET, ORTALAMA DESİ ----------

SELECT Tasima_Modu, COUNT(Sevkiyat_ID) AS total_sevkiyat, SUM(Navlun_Maliyeti_USD) AS total_navlun_cost, AVG(Desi) AS avg_desi FROM Fact_Shipments INNER JOIN Dim_Routes ON Fact_Shipments.Rota_ID = Dim_Routes.Rota_ID GROUP BY Tasima_Modu;


























