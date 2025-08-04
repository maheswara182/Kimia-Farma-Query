CREATE TABLE `rakamin-kf-analytics-467610.kimia_farma.analisa_kimia_farma` AS
SELECT
    t.transaction_id,
    t.date,
    t.branch_id, 
    kc.branch_name,
    kc.kota,
    kc.provinsi
FROM
    `rakamin-kf-analytics-467610.kimia_farma.kf_final_transaction` AS t
JOIN
    `rakamin-kf-analytics-467610.kimia_farma.kf_kantor_cabang` AS kc
ON
    t.branch_id = kc.branch_id;