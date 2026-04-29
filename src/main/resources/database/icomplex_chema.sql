DROP DATABASE IF EXISTS tComplex;
CREATE DATABASE tComplex CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE tComplex;

CREATE TABLE mat_bang (
                          id INT AUTO_INCREMENT PRIMARY KEY,
                          ma_mat_bang VARCHAR(20) NOT NULL UNIQUE,
                          dien_tich DECIMAL(10, 2) NOT NULL,
                          trang_thai VARCHAR(50) NOT NULL DEFAULT 'Trống',
                          tang INT NOT NULL,
                          loai_van_phong VARCHAR(50) NOT NULL,
                          mo_ta_chi_tiet TEXT,
                          gia_cho_thue DECIMAL(12, 2) NOT NULL,
                          ngay_bat_dau DATE NOT NULL,
                          ngay_ket_thuc DATE NOT NULL,
                          created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                          updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO mat_bang (ma_mat_bang, dien_tich, trang_thai, tang, loai_van_phong, mo_ta_chi_tiet, gia_cho_thue, ngay_bat_dau, ngay_ket_thuc)
VALUES
    ('MB001', 100, 'Trống', 2, 'Cho thuê', 'Mặt bằng tầng 2', 2000000, '2024-01-01', '2025-01-01'),
    ('MB002', 240, 'Trống', 5, 'Trưởng', 'Mặt bằng tầng 5', 5000000, '2024-03-01', '2025-03-01');