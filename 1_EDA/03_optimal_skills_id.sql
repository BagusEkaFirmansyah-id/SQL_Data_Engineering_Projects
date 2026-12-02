/*
Pertanyaan: Apa saja skill paling optimal untuk data engineer, dengan menyeimbangkan permintaan dan gaji?
- Buat kolom peringkat yang menggabungkan jumlah permintaan dan median gaji untuk mengidentifikasi skill yang paling bernilai.
- Fokus hanya pada posisi Data Engineer remote yang mencantumkan gaji tahunan.
- Mengapa?
    - Pendekatan ini menyoroti skill yang menyeimbangkan permintaan pasar dan imbalan finansial. Skill inti diberi bobot yang sesuai, sehingga skill langka yang menjadi outlier tidak mengacaukan hasil.
    - Transformasi logaritma natural memastikan skill bergaji tinggi maupun yang banyak dicari sama-sama muncul sebagai skill yang paling praktis dan bernilai untuk dipelajari dalam karier data engineering.
*/

SELECT
    sd.skills,
    ROUND(MEDIAN(jpf.salary_year_avg), 0) AS median_salary,
    COUNT(jpf.*) AS demand_count,
    ROUND(LN( COUNT(jpf.*)),1) AS ln_demand_count,
    ROUND((MEDIAN (jpf.salary_year_avg) * LN(COUNT(jpf.*)))/1_000_000,2) AS optimal_score
FROM job_postings_fact AS jpf
INNER JOIN skills_job_dim AS sjd
    ON jpf.job_id = sjd.job_id
INNER JOIN skills_dim AS sd
    ON sjd.skill_id = sd.skill_id
WHERE 
    jpf.job_title_short = 'Data Engineer'
    AND jpf.job_work_from_home = True
    AND jpf.salary_year_avg IS NOT NULL
GROUP BY
    sd.skills
HAVING
    COUNT(jpf.*) > 100
ORDER BY 
    optimal_score DESC
LIMIT 25;

/*
Berikut rincian skill paling optimal untuk Data Engineer, berdasarkan permintaan tinggi dan gaji tinggi:

Skill Teratas Berdasarkan Skor Optimal:
- Terraform memimpin daftar dengan median gaji $184K dan 193 lowongan, sehingga menghasilkan "skor optimal" tertinggi secara keseluruhan.
- Python dan SQL mendominasi permintaan (masing-masing lebih dari 1.100 lowongan), dengan median gaji yang kuat, yaitu $135K dan $130K.
- AWS (783 lowongan, median $137K), Spark (503 lowongan, median $140K), dan Airflow (386 lowongan, median $150K) adalah teknologi cloud dan big data yang sangat dicari.
- Kafka menawarkan kompensasi tinggi (median $145K) dan permintaan yang solid (292 lowongan).
- Tools seperti Snowflake, Azure, dan Databricks masing-masing memiliki 250-475 lowongan dengan median gaji antara $128-$137K.

Tools DevOps & Engineering:
- Airflow ($150K), Kubernetes ($150,5K), dan Docker ($135K) menonjol berkat perpaduan antara permintaan dan median gaji yang tinggi.
- Git ($140K/208 lowongan) dan Github ($135K/127 lowongan) memiliki kegunaan luas dan kompensasi yang kompetitif.

Bahasa Pemrograman yang Patut Diperhatikan:
- Java (303 lowongan, median $135K) dan Scala (247 lowongan, median $137K) tetap menjadi pilihan kuat untuk peran data engineering dengan gaji baik.
- Go ($140K/113 lowongan) adalah bahasa pemrograman lain dengan kompensasi yang sangat baik.

Database & Cloud:
- Redshift ($130K/274 lowongan), GCP ($136K/196 lowongan), Hadoop ($135K/198 lowongan), NoSQL ($134,4K/193 lowongan), dan MongoDB ($135,8K/136 lowongan) melengkapi kumpulan skill data engineering yang menyeluruh.
- R, Pyspark, dan BigQuery masing-masing menawarkan gaji yang kompetitif dan memenuhi batas minimum permintaan.

Ringkasan:
Skill yang konsisten berada di posisi atas memadukan permintaan pasar yang kuat (keamanan kerja) dengan manfaat finansial. Python, SQL, AWS, Spark, Airflow, dan Terraform sangat strategis, baik untuk peluang kerja saat ini maupun pengembangan karier jangka panjang di bidang data engineering.

┌────────────┬───────────────┬──────────────┬─────────────────┬───────────────┐
│   skills   │ median_salary │ demand_count │ ln_demand_count │ optimal_score │
│  varchar   │    double     │    int64     │     double      │    double     │
├────────────┼───────────────┼──────────────┼─────────────────┼───────────────┤
│ terraform  │      184000.0 │          193 │             5.3 │          0.97 │
│ python     │      135000.0 │         1133 │             7.0 │          0.95 │
│ sql        │      130000.0 │         1128 │             7.0 │          0.91 │
│ aws        │      137320.0 │          783 │             6.7 │          0.91 │
│ airflow    │      150000.0 │          386 │             6.0 │          0.89 │
│ spark      │      140000.0 │          503 │             6.2 │          0.87 │
│ kafka      │      145000.0 │          292 │             5.7 │          0.82 │
│ snowflake  │      135500.0 │          438 │             6.1 │          0.82 │
│ azure      │      128000.0 │          475 │             6.2 │          0.79 │
│ java       │      135000.0 │          303 │             5.7 │          0.77 │
│ scala      │      137290.0 │          247 │             5.5 │          0.76 │
│ kubernetes │      150500.0 │          147 │             5.0 │          0.75 │
│ git        │      140000.0 │          208 │             5.3 │          0.75 │
│ databricks │      132750.0 │          266 │             5.6 │          0.74 │
│ redshift   │      130000.0 │          274 │             5.6 │          0.73 │
│ gcp        │      136000.0 │          196 │             5.3 │          0.72 │
│ nosql      │      134415.0 │          193 │             5.3 │          0.71 │
│ hadoop     │      135000.0 │          198 │             5.3 │          0.71 │
│ pyspark    │      140000.0 │          152 │             5.0 │           0.7 │
│ docker     │      135000.0 │          144 │             5.0 │          0.67 │
│ mongodb    │      135750.0 │          136 │             4.9 │          0.67 │
│ go         │      140000.0 │          113 │             4.7 │          0.66 │
│ r          │      134775.0 │          133 │             4.9 │          0.66 │
│ github     │      135000.0 │          127 │             4.8 │          0.65 │
│ bigquery   │      135000.0 │          123 │             4.8 │          0.65 │
└────────────┴───────────────┴──────────────┴─────────────────┴───────────────┘
*/