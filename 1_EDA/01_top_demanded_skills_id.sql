/*
Pertanyaan: Apa saja skill yang paling banyak dicari untuk data engineer?
- Gabungkan (join) data lowongan kerja dengan tabel penghubung (inner join), mirip dengan query 2
- Identifikasi 10 skill teratas yang paling banyak dicari untuk data engineer
- Fokus pada lowongan kerja remote
- Mengapa? Mengambil 10 skill dengan permintaan tertinggi di pasar kerja remote,
    sehingga memberi insight tentang skill paling bernilai bagi data engineer yang mencari kerja remote
*/

SELECT
    sd.skills,
    COUNT(jpf.*) AS demand_count
FROM job_postings_fact AS jpf
INNER JOIN skills_job_dim AS sjd
    ON jpf.job_id = sjd.job_id
INNER JOIN skills_dim AS sd
    ON sjd.skill_id = sd.skill_id
WHERE 
    jpf.job_title_short = 'Data Engineer'
    AND jpf.job_work_from_home = True
GROUP BY
    sd.skills
ORDER BY 
    demand_count DESC
LIMIT 10;

/*
Berikut rincian skill yang paling banyak dicari untuk data engineer:
SQL dan Python adalah skill yang paling banyak dicari dengan selisih jauh, masing-masing sekitar 29.000 lowongan, hampir dua kali lipat skill terdekat berikutnya.
Platform cloud melengkapi daftar skill teratas, dengan AWS di posisi pertama sekitar 18.000 lowongan, diikuti Azure sekitar 14.000.
Apache Spark melengkapi 5 besar dengan hampir 13.000 lowongan, yang menunjukkan pentingnya skill pemrosesan big data.

Poin penting:
- SQL dan Python tetap menjadi skill fundamental bagi data engineer
- Platform cloud (AWS, Azure) sangat penting untuk data engineering modern
- Tools big data seperti Spark terus sangat dihargai
- Tools data pipeline (Airflow, Snowflake, Databricks) menunjukkan permintaan yang terus tumbuh
- Java dan GCP melengkapi 10 besar skill yang paling banyak diminta

┌────────────┬──────────────┐
│   skills   │ demand_count │
│  varchar   │    int64     │
├────────────┼──────────────┤
│ sql        │        29221 │
│ python     │        28776 │
│ aws        │        17823 │
│ azure      │        14143 │
│ spark      │        12799 │
│ airflow    │         9996 │
│ snowflake  │         8639 │
│ databricks │         8183 │
│ java       │         7267 │
│ gcp        │         6446 │
└────────────┴──────────────┘
  10 rows         2 columns
*/