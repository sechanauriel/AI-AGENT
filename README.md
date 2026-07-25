# Sistem Agent AI - Prediksi Antrean Kasir Minimarket
Repositori ini berisi perancangan sistem Agent AI untuk menyelesaikan masalah antrean panjang di kasir minimarket sebagai bagian dari Ujian Akhir Semester (UAS) mata kuliah Pengantar Kecerdasan Buatan.

## 📁 Struktur File di Repositori
* **`README.md`** : Dokumentasi utama perancangan sistem Agent AI.
* **`01_agent_rules_logic.sql`** : Berisi draf skrip logika aturan (*rule-based*) dan simulasi tabel database pendukung agent.
* **`system_architecture.txt`** : Skema alur arsitektur sistem.

---

## 1. Perumusan Permasalahan, Input, & Output
* **Permasalahan:** Antrean panjang di kasir minimarket sering terjadi secara tidak terduga pada jam-jam sibuk, yang berpotensi menurunkan tingkat kepuasan pelanggan akibat waktu tunggu yang lama.
* **Input Feature Space:** Jumlah pengunjung aktif di dalam toko saat ini, waktu (jam, hari dalam seminggu), jumlah kasir yang sedang aktif bertugas, kondisi cuaca, dan rata-rata durasi transaksi per pelanggan.
* **Target Output:** Jumlah loket kasir optimal yang perlu dibuka dalam rentang 15 menit ke depan (klasifikasi jumlah loket: 1, 2, atau 3 loket aktif).

---

## 2. Spesifikasi Agent (Kerangka PEAS)
* **Performance Measure:** Minimisasi waktu tunggu rata-rata pelanggan dan optimalisasi tingkat utilisasi staf kasir.
* **Environment:** Area interior minimarket, sistem POS (*Point of Sale*), sensor penghitung orang di pintu masuk, dan sistem penjadwalan kasir internal.
* **Actuators:** Notifikasi otomatis pada layar manajer toko atau pengeras suara internal untuk membuka loket kasir tambahan.
* **Sensors:** Kamera *people counter*, timestamp transaksi POS, dan sensor kedekatan di area antrean kasir.

---

## 3. Operational Constraints
* **Batasan Hardware:** Sistem harus mampu berjalan pada perangkat *Edge Computing* lokal di minimarket atau server cloud dengan latensi rendah (< 50ms) agar rekomendasi bersifat *real-time*.
* **Dataset:** Log historis transaksi POS per menit selama minimal 3 bulan terakhir.

---

## 4. Evaluasi & Perbandingan Model (Trade-Off Table)
| Pendekatan Model | Akurasi | Kebutuhan Data Latih | Memori / Resource | Latensi Prediksi | Kompleksitas Deployment |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Pendekatan A: Rule-Based / Decision Tree Sederhana** | Rendah - Sedang | Tidak Ada | Sangat Rendah | Sangat Rendah (< 1 ms) | Sangat Mudah |
| **Pendekatan B: Machine Learning Klasik (Random Forest / XGBoost)** | Tinggi | Sedang | Rendah - Sedang | Rendah (~10 ms) | Mudah |
| **Pendekatan C: Deep Learning / LSTM** | Tinggi | Sangat Tinggi | Tinggi | Sedang (~50 ms) | Kompleks |

---

## 5. Justifikasi Pemilihan Model
Model yang dipilih adalah **Pendekatan B (Machine Learning Klasik - Random Forest / XGBoost)**. Alasannya karena model ini menawarkan keseimbangan yang paling optimal antara tingkat akurasi tinggi dalam mengenali pola fluktuasi antrean dan kebutuhan sumber daya komputasi yang ringan, sehingga sangat layak di-*deploy* pada lingkungan ritel skala mikro.