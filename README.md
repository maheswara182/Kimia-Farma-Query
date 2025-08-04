# Proyek Analisis Kinerja Kimia Farma 2020-2023 dengan Google Looker Studio
Berdasarkan deskripsi yang Anda berikan, berikut adalah tabel analisis yang harus Anda buat, lengkap dengan kolom-kolom wajib beserta penjelasannya:

---
## Challenge 1

### **Tabel Analisis Kimia Farma**

Tabel ini akan dibuat melalui agregasi dari empat tabel yang sudah diimpor. Berikut adalah daftar kolom wajib yang harus ada:

* **`transaction_id`**: Kode unik untuk setiap transaksi.
* **`date`**: Tanggal terjadinya transaksi.
* **`branch_id`**: Kode identifikasi untuk setiap cabang Kimia Farma.
* **`branch_name`**: Nama cabang Kimia Farma.
* **`kota`**: Nama kota tempat cabang Kimia Farma berada.
* **`provinsi`**: Nama provinsi tempat cabang Kimia Farma berada.
* **`rating_cabang`**: Penilaian yang diberikan konsumen untuk setiap cabang.
* **`customer_name`**: Nama lengkap pelanggan yang melakukan transaksi.
* **`product_id`**: Kode unik untuk setiap produk (obat).
* **`product_name`**: Nama produk (obat).
* **`actual_price`**: Harga asli produk sebelum diskon.
* **`discount_percentage`**: Besaran diskon yang diterapkan dalam bentuk persentase.
* **`persentase_gross_laba`**: Persentase laba kotor yang diperoleh, dihitung berdasarkan harga asli (`actual_price`) dengan ketentuan berikut:
    * **10%** jika `actual_price` <= Rp50.000
    * **15%** jika `actual_price` > Rp50.000 dan <= Rp100.000
    * **20%** jika `actual_price` > Rp100.000 dan <= Rp300.000
    * **25%** jika `actual_price` > Rp300.000 dan <= Rp500.000
    * **30%** jika `actual_price` > Rp500.000
* **`nett_sales`**: Pendapatan bersih, yaitu harga setelah dikurangi diskon.
* **`nett_profit`**: Keuntungan bersih yang diperoleh Kimia Farma.
* **`rating_transaksi`**: Penilaian yang diberikan konsumen untuk pengalaman transaksi secara keseluruhan.

Semua kolom ini harus dihitung atau diekstrak dari tabel-tabel sumber yang sudah Anda siapkan. Kolom-kolom ini akan menjadi dasar untuk analisis dan visualisasi pada dashboard Looker Studio Anda.


## Challenge 2

Pada proyek ini, Anda akan membuat sebuah dashboard analisis kinerja **Kimia Farma** untuk periode **tahun 2020-2023** menggunakan **Google Looker Studio**.

Dashboard ini akan dibangun berdasarkan tabel analisis yang telah Anda siapkan sebelumnya di **BigQuery**. Oleh karena itu, langkah pertama yang harus Anda lakukan adalah menghubungkan tabel tersebut ke Google Looker Studio.

Anda memiliki kebebasan untuk mendesain dashboard sesuai dengan kreativitas Anda, namun ada beberapa komponen wajib yang harus dicakup, yaitu:

* **Judul Dashboard**
* **Summary Dashboard**
* **Filter Control**
* **Snapshot Data**
* **Perbandingan Pendapatan** Kimia Farma dari tahun ke tahun
* **Top 10 Total Transaksi** berdasarkan cabang provinsi
* **Top 10 Nett Sales** berdasarkan cabang provinsi
* **Top 5 Cabang** dengan Rating Tertinggi, tetapi memiliki Rating Transaksi Terendah
* **Indonesia's Geo Map** untuk menampilkan Total Profit masing-masing provinsi
* Serta analisis lainnya yang dapat Anda eksplorasi.
