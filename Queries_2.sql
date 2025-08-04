CREATE OR REPLACE TABLE `rakamin-kf-analytics-467610.kimia_farma.analisa_kimia_farma` AS 
SELECT
    t.transaction_id,
    t.date,
    t.branch_id,
    kc.branch_name,
    kc.kota,
    kc.provinsi,
    kc.rating AS rating_cabang,
    t.customer_name, 
    t.product_id, 
    p.product_name,
    p.price AS actual_price,
    t.discount_percentage, 
    
    -- Persentase gross laba berdasarkan harga produk
    CASE
        WHEN p.price <= 50000 THEN 0.10 -- 10%
        WHEN p.price > 50000 AND p.price <= 100000 THEN 0.15 -- 15%
        WHEN p.price > 100000 AND p.price <= 300000 THEN 0.20 -- 20%
        WHEN p.price > 300000 AND p.price <= 500000 THEN 0.25 -- 25%
        WHEN p.price > 500000 THEN 0.30 -- 30%
        ELSE 0 -- Jika ada data NULL atau kasus lain 
    END AS persentase_gross_laba,

    -- Perhitungan nett_sales (harga setelah diskon)
    ROUND(p.price * (1 - COALESCE(t.discount_percentage, 0)), 2) AS nett_sales,
    
    -- Perhitungan nett_profit (laba bersih)
    ROUND(
        (p.price * (1 - COALESCE(t.discount_percentage, 0))) * 
        (CASE
            WHEN p.price <= 50000 THEN 0.10
            WHEN p.price > 50000 AND p.price <= 100000 THEN 0.15
            WHEN p.price > 100000 AND p.price <= 300000 THEN 0.20
            WHEN p.price > 300000 AND p.price <= 500000 THEN 0.25
            WHEN p.price > 500000 THEN 0.30
            ELSE 0
        END), 2
    ) AS nett_profit,

    t.rating AS rating_transaksi

FROM
    `rakamin-kf-analytics-467610.kimia_farma.kf_final_transaction` AS t
LEFT JOIN
    `rakamin-kf-analytics-467610.kimia_farma.kf_kantor_cabang` AS kc
    ON t.branch_id = kc.branch_id
LEFT JOIN
    `rakamin-kf-analytics-467610.kimia_farma.kf_product` AS p
    ON t.product_id = p.product_id

WHERE 
    t.transaction_id IS NOT NULL
    AND p.product_id IS NOT NULL
    AND p.price IS NOT NULL
    AND p.price > 0

ORDER BY 
    t.date DESC, 
    t.transaction_id;