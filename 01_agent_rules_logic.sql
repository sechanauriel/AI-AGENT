-- =====================================================================
-- Simulasi Logika Aturan (Rule-Based & Model Threshold) untuk Agent AI
-- Kasus: Prediksi dan Rekomendasi Pembukaan Loket Kasir Minimarket
-- =====================================================================

-- 1. Contoh Tabel Log Transaksi dan Sensor Pintu Masuk (Footfall)
CREATE TABLE IF NOT EXISTS `minimarket.store_traffic_log` (
    timestamp DATETIME,
    active_visitors INT64,
    active_cashiers INT64,
    avg_transaction_time_sec INT64,
    queue_length INT64
);

-- 2. Kueri Penilaian Otomatis Status Antrean (Rule-Based Decision Logic)
SELECT 
    timestamp,
    active_visitors,
    queue_length,
    active_cashiers,
    CASE 
        WHEN queue_length > 5 AND active_cashiers < 2 THEN 'BUKA_KASIR_TAMBAHAN_1'
        WHEN queue_length > 10 AND active_cashiers < 3 THEN 'BUKA_SEMUA_KASIR'
        ELSE 'STATUS_NORMAL'
    END AS ai_recommendation_action
FROM `minimarket.store_traffic_log`
WHERE timestamp >= TIMESTAMP_SUB(CURRENT_TIMESTAMP(), INTERVAL 1 HOUR);