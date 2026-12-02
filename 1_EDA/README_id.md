# 📊 Analisis Pasar Kerja Data Engineer dengan SQL

> 🇬🇧 English version: [README.md](./README.md)

![Banner proyek](../image/1_1_Project1_EDA.png)

![SQL](https://img.shields.io/badge/SQL-Analytics-blue)
![DuckDB](https://img.shields.io/badge/DuckDB-OLAP-yellow)
![Schema](https://img.shields.io/badge/Data%20Model-Star%20Schema-green)

Proyek *exploratory data analysis* (EDA) dengan SQL untuk menjawab satu pertanyaan: **skill apa yang sebaiknya dipelajari lebih dulu oleh calon data engineer?** Dengan data lowongan kerja sintetis, saya menulis query analitik yang mengubah data mentah menjadi jawaban yang jelas dan berbasis data.

## 📑 Daftar Isi

- [Ringkasan Eksekutif](#-ringkasan-eksekutif)
- [Pertanyaan Bisnis](#-pertanyaan-bisnis)
- [Model Data](#-model-data)
- [Tech Stack](#-tech-stack)
- [Tiga Query Utama](#-tiga-query-utama)
- [Temuan Utama](#-temuan-utama)
- [Kemampuan SQL yang Ditunjukkan](#-kemampuan-sql-yang-ditunjukkan)

## 🧾 Ringkasan Eksekutif

| | |
|---|---|
| **Cakupan** | 3 query analitik tentang pasar kerja data engineer |
| **Pemodelan data** | *Join* banyak tabel pada tabel fakta, dimensi, dan penghubung (*bridge*) |
| **Teknik** | Agregasi, filter, pengurutan, dan metrik skor buatan sendiri |
| **Hasil** | Insight yang bisa ditindaklanjuti soal permintaan skill, gaji, dan skill dengan nilai terbaik untuk dipelajari |

⏱️ **Waktu terbatas? Mulai dari sini:**

1. [`01_top_demanded_skills.sql`](./01_top_demanded_skills_id.sql) – analisis permintaan dengan *join* banyak tabel
2. [`02_top_paying_skills.sql`](./02_top_paying_skills_id.sql) – analisis gaji dengan agregasi
3. [`03_optimal_skills.sql`](./03_optimal_skills_id.sql) – permintaan dan gaji digabung menjadi satu skor

## 🎯 Pertanyaan Bisnis

| # | Pertanyaan | Fokus |
|---|------------|-------|
| 1 | Skill apa yang paling banyak dicari untuk data engineer? | 🎯 Permintaan |
| 2 | Skill apa yang memberi gaji tertinggi? | 💰 Gaji |
| 3 | Skill apa yang menawarkan keseimbangan terbaik antara permintaan dan gaji? | ⚖️ Keseimbangan |

## 🗂️ Model Data

Analisis dijalankan pada *data warehouse* dengan **star schema**:

![Skema data warehouse](../image/1_2_Data_Warehouse.png)

| Tabel | Jenis | Peran |
|-------|-------|-------|
| `job_postings_fact` | Fakta | Tabel pusat: judul pekerjaan, lokasi, gaji, tanggal, dll. |
| `company_dim` | Dimensi | Informasi perusahaan yang terkait dengan setiap lowongan |
| `skills_dim` | Dimensi | Katalog skill (nama dan tipe skill) |
| `skills_job_dim` | Penghubung (*bridge*) | Menyelesaikan relasi banyak-ke-banyak antara lowongan dan skill |

## 🛠️ Tech Stack

| Tools | Kegunaan |
|-------|----------|
| 🐤 **DuckDB** | Query analitik bergaya OLAP yang cepat |
| 🧮 **SQL** | SQL gaya ANSI dengan fungsi analitik |
| 📊 **Star schema** | Tabel fakta + dimensi + penghubung |
| 🛠️ **VS Code + Terminal** | Menulis SQL dan menjalankan DuckDB CLI |
| 📦 **Git/GitHub** | Version control untuk skrip SQL |

## 🔍 Tiga Query Utama

### 1️⃣ Skill Paling Banyak Dicari
[`01_top_demanded_skills.sql`](./01_top_demanded_skills_id.sql)
Mencari **10 skill paling diminati** untuk posisi data engineer *remote*.

### 2️⃣ Skill dengan Gaji Tertinggi
[`02_top_paying_skills.sql`](./02_top_paying_skills_id.sql)
Menganalisis **25 skill dengan gaji tertinggi**, lengkap dengan metrik gaji dan permintaan.

### 3️⃣ Skill Paling Optimal
[`03_optimal_skills.sql`](./03_optimal_skills_id.sql)
Menghitung **skor optimal** yang menggabungkan **logaritma natural dari permintaan** dengan **median gaji**, untuk melihat skill mana yang paling layak dipelajari. Logaritma membuat skill berpermintaan sangat tinggi tidak menenggelamkan skill lainnya.

## 💡 Temuan Utama

- 🧠 **Bahasa inti:** SQL dan Python masing-masing muncul di sekitar 29.000 lowongan, sehingga menjadi skill paling dicari.
- ☁️ **Platform cloud:** AWS dan Azure sangat penting untuk peran data engineering modern.
- 🧱 **Infrastruktur dan tooling:** Kubernetes, Docker, dan Terraform berkaitan dengan gaji premium.
- 🔥 **Big data:** Apache Spark menunjukkan permintaan yang kuat dengan kompensasi yang kompetitif.

## 🧰 Kemampuan SQL yang Ditunjukkan

### Desain dan Optimasi Query

| Kemampuan | Contoh dalam proyek ini |
|-----------|-------------------------|
| **Join kompleks** | `INNER JOIN` banyak tabel pada `job_postings_fact`, `skills_job_dim`, dan `skills_dim` |
| **Agregasi** | `COUNT()`, `MEDIAN()`, `ROUND()` untuk analisis statistik |
| **Filter** | `WHERE` dengan banyak kondisi (`job_title_short`, `job_work_from_home`, `salary_year_avg IS NOT NULL`) |
| **Pengurutan dan limit** | `ORDER BY ... DESC` dan `LIMIT` untuk analisis top-N |

### Teknik Analisis Data

| Teknik | Contoh dalam proyek ini |
|--------|-------------------------|
| **Pengelompokan** | `GROUP BY` untuk analisis per skill |
| **Fungsi matematika** | `LN()` untuk menormalkan permintaan |
| **Metrik turunan** | Skor optimal = permintaan (transformasi log) digabung dengan median gaji |
| **Klausa HAVING** | Hanya menyertakan skill dengan minimal 100 lowongan |
| **Penanganan NULL** | Mengecualikan data tidak lengkap (`salary_year_avg IS NOT NULL`) |

---

⭐ Kalau proyek ini bermanfaat, jangan ragu memberi bintang pada repo ini!
