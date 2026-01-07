# Kişisel Finans Takip Sistemi (SQL)

Bu proje, Veritabanı Yönetim Sistemleri dersi kapsamında geliştirilmiş
bir **Kişisel Finans Takip Sistemi** veritabanıdır.

## 🎯 Proje Amacı

Kullanıcıların gelir–gider takibi yapabilmesi, bütçe oluşturabilmesi,
finansal hedeflerini izleyebilmesi ve finansal işlemlerini güvenli
şekilde yönetebilmesi amaçlanmıştır.

## 🧱 Veritabanı Yapısı

Projede aşağıdaki temel tablolar yer almaktadır:

- Kullanıcılar
- Hesaplar
- Kategoriler
- İşlemler
- Bütçeler
- Hedefler
- Hatırlatıcılar
- İşlem Logları

Tablolar arasında **Foreign Key**, **CHECK constraint**, **CASCADE**
kuralları uygulanmıştır.

## 🔐 İş Kuralları

- Negatif bakiye engellenmiştir (Trigger)
- Yetersiz bakiye ile işlem yapılması önlenmiştir
- Yapılan her işlem log tablosuna kaydedilmektedir

## ⚙️ Kullanılan SQL Özellikleri

- JOIN (INNER, LEFT, RIGHT)
- SUBQUERY & Correlated Subquery
- GROUP BY, HAVING, ROLLUP
- VIEW
- STORED PROCEDURE
- TRIGGER
- Aggregate ve String fonksiyonları
- Kullanıcı tanımlı değişkenler (@variables)

## 🛠 Teknoloji

- MySQL

## ▶️ Kurulum

1. MySQL ortamında dosyaları sırasıyla çalıştırınız:

   - 01_database.sql
   - 02_tables.sql
   - 04_insert_data.sql

2. Sorgular ve gelişmiş yapılar ilgili dosyalardan çalıştırılabilir.

## 📌 Not

Bu proje eğitim amaçlı hazırlanmıştır.
