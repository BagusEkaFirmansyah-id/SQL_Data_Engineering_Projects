/*
Pertanyaan: Apa saja skill dengan gaji tertinggi untuk data engineer?
- Hitung median gaji untuk setiap skill yang dibutuhkan pada posisi data engineer
- Fokus pada posisi remote yang mencantumkan gaji
- Sertakan frekuensi skill untuk melihat gaji sekaligus permintaannya
- Mengapa? Membantu mengidentifikasi skill mana yang memberi kompensasi tertinggi sekaligus 
    menunjukkan seberapa umum skill tersebut, sehingga memberi gambaran yang lebih lengkap untuk menentukan prioritas pengembangan skill
*/

SELECT
    sd.skills,
    ROUND(MEDIAN(jpf.salary_year_avg), 0) AS median_salary,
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
HAVING
    COUNT(jpf.*) > 100
ORDER BY 
    median_salary DESC
LIMIT 25;

/*
Berikut rincian skill dengan gaji tertinggi untuk Data Engineer:

Insight Utama:
- Rust tetap menjadi skill dengan gaji tertinggi, yaitu median $210K, meskipun permintaannya masih relatif terbatas (232 lowongan).
- Terraform dan Golang sama-sama memiliki median gaji tinggi, yaitu $184K, dengan permintaan yang kuat (Terraform: 3.248 lowongan; Golang: 912 lowongan).
- Skill lain yang menonjol dengan gaji tinggi dan frekuensi menengah hingga tinggi antara lain:
  - Spring: median gaji $175,5K (364 lowongan)
  - Neo4j: median gaji $170K (277 lowongan)
  - GDPR: median gaji $169,6K (582 lowongan)
  - GraphQL: median gaji $167,5K (445 lowongan)
  - Kubernetes: median gaji $150,5K (4.202 lowongan)
  - Airflow: median gaji $150K (9.996 lowongan)
- Bitbucket, Ruby, Redis, Ansible, dan Jupyter juga masuk 25 besar skill dengan gaji tertinggi, masing-masing dengan ratusan lowongan.
- Sebagian besar skill dalam daftar ini bukan lagi outlier statistik ekstrem dengan hanya segelintir lowongan; sebaliknya, banyak yang menunjukkan permintaan yang konsisten kuat.

Kesimpulan: Meskipun skill dengan gaji tertinggi (Rust) permintaannya masih lebih rendah dibanding tools cloud dan data utama, sebagian besar skill bergaji tinggi memiliki gaji yang solid sekaligus permintaan yang signifikan. Ini menunjukkan bahwa mempelajari tools seperti Terraform, Golang, Spring, Neo4j, dan terutama tools inti data engineering (Airflow, Kubernetes) memberi keseimbangan yang baik antara kompensasi dan daya jual di pasar kerja.

┌────────────┬───────────────┬──────────────┐
│   skills   │ median_salary │ demand_count │
│  varchar   │    double     │    int64     │
├────────────┼───────────────┼──────────────┤
│ rust       │      210000.0 │          232 │
│ terraform  │      184000.0 │         3248 │
│ golang     │      184000.0 │          912 │
│ spring     │      175500.0 │          364 │
│ neo4j      │      170000.0 │          277 │
│ gdpr       │      169616.0 │          582 │
│ zoom       │      168438.0 │          127 │
│ graphql    │      167500.0 │          445 │
│ mongo      │      162250.0 │          265 │
│ fastapi    │      157500.0 │          204 │
│ bitbucket  │      155000.0 │          478 │
│ django     │      155000.0 │          265 │
│ crystal    │      154224.0 │          129 │
│ c          │      151500.0 │          444 │
│ atlassian  │      151500.0 │          249 │
│ typescript │      151000.0 │          388 │
│ kubernetes │      150500.0 │         4202 │
│ ruby       │      150000.0 │          736 │
│ node       │      150000.0 │          179 │
│ css        │      150000.0 │          262 │
│ airflow    │      150000.0 │         9996 │
│ redis      │      149000.0 │          605 │
│ vmware     │      148798.0 │          136 │
│ ansible    │      148798.0 │          475 │
│ jupyter    │      147500.0 │          400 │
└────────────┴───────────────┴──────────────┘
  25 rows                         3 columns
*/
