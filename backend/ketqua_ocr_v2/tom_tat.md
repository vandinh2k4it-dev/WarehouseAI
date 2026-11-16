## Thực nghiệm OCR – 15 phiếu ảnh số, 81 dòng

Đơn vị: % (KTC 95% bootstrap theo phiếu, 1.000 lần, seed 42). CER: % ký tự (S+D+I)/N.

| Biến thể | Tên thô | Tên sau RF (CSDL) | Tên sau RF (DM đóng) | Số lượng | Mã lô | HSD | Cả dòng (tên thô) | Cả dòng (tên RF) | CER tên thô | CER tên RF (DM đóng) | CER mã lô | giây/ảnh |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| V1 | 64/81 = 79.0 [70.7–87.5] | 52/81 = 64.2 [52.1–74.4] | 81/81 = 100.0 [100.0–100.0] | 81/81 = 100.0 [100.0–100.0] | 78/81 = 96.3 [90.9–100.0] | 81/81 = 100.0 [100.0–100.0] | 62/81 = 76.5 [66.7–86.0] | 50/81 = 61.7 [49.4–72.1] | 3.23 [1.57–5.51] | 0.00 [0.00–0.00] | 1.14 [0.00–3.01] | 7.54 ± 2.15 |
| V2 | 64/81 = 79.0 [70.7–87.5] | 52/81 = 64.2 [52.1–74.4] | 81/81 = 100.0 [100.0–100.0] | 81/81 = 100.0 [100.0–100.0] | 62/81 = 76.5 [62.3–87.9] | 81/81 = 100.0 [100.0–100.0] | 49/81 = 60.5 [45.7–73.9] | 41/81 = 50.6 [35.6–63.3] | 3.23 [1.57–5.51] | 0.00 [0.00–0.00] | 5.47 [2.78–9.26] | 7.54 ± 2.15 |
| V3 | 9/81 = 11.1 [4.5–17.8] | 50/81 = 61.7 [46.2–73.2] | 76/81 = 93.8 [87.0–98.8] | 79/81 = 97.5 [93.4–100.0] | 79/81 = 97.5 [93.4–100.0] | 79/81 = 97.5 [93.4–100.0] | 9/81 = 11.1 [4.5–17.8] | 50/81 = 61.7 [46.2–73.2] | 15.53 [12.68–20.14] | 2.61 [0.37–6.29] | 2.28 [0.00–6.20] | 0.60 ± 0.25 |

**Sai 1 ký tự / sai ≥ 2 ký tự** (trong số trường sai):

- V1: tên thô 4/13; mã lô 1/2
- V2: tên thô 4/13; mã lô 14/5
- V3: tên thô 20/52; mã lô 0/2

**NFC** (số lỗi biến mất khi chuẩn hóa NFC so với không chuẩn hóa):

- V1: tên 0, mã lô 0 (chuỗi OCR không ở dạng NFC: 0; đáp án không ở dạng NFC: 0)
- V2: tên 0, mã lô 0 (chuỗi OCR không ở dạng NFC: 0; đáp án không ở dạng NFC: 0)
- V3: tên 0, mã lô 0 (chuỗi OCR không ở dạng NFC: 0; đáp án không ở dạng NFC: 0)

**Loại lỗi V1** (trường: loại = số lần):

- ten_rf_db: không khớp (dưới ngưỡng 0,75) = 25 (vd: phieu_02 d2 'Đường Biên Hòa' → '(None, điểm 0.6667)'; phieu_02 d3 'Sữa TH 1L' → '(None, điểm 0.5185)')
- ten_tho: khác = 7 (vd: phieu_01 d3 'Trà Ô long Tea+ 455ml' → 'Trà Ô long Tea% 455ml'; phieu_04 d1 'Kẹo Mentos' → 'Keo Mentos)')
- ten_tho: thừa ký tự cuối = 6 (vd: phieu_02 d2 'Đường Biên Hòa' → 'Đường Biên Hòa Kỳ'; phieu_08 d3 'Coca Cola 390ml' → 'Coca Cola 390mless')
- ten_rf_db: khớp nhầm sản phẩm / khớp khi không có trong danh mục = 4 (vd: phieu_01 d1 'Sữa tươi Vinamilk 1L' → 'Sữa Vinamilk 180ml'; phieu_13 d1 'Sữa tươi Vinamilk 1L' → 'Sữa Vinamilk 180ml')
- ten_tho: thừa ký tự đầu = 2 (vd: phieu_05 d2 'Dầu gội Sunsilk' → '- Dầu gội Sunsilk'; phieu_11 d3 'Nước mắm Nam Ngư' → 'Và Nước mắm Nam Ngư')
- ma_lo: khác = 2 (vd: phieu_08 d4 'L078R' → 'LO7ER'; phieu_12 d1 'L097J' → 'LO97')
- ma_lo: thiếu ký tự cuối = 1 (vd: phieu_04 d3 'L639J' → 'L639')
- ten_tho: sai chữ hoa/thường = 1 (vd: phieu_06 d5 'Mì Hảo Hảo' → 'MÌ HẢO HẢO')
- ten_tho: sai/mất dấu tiếng Việt = 1 (vd: phieu_14 d7 'Nước mắm Nam Ngư 500ml' → 'Nước măm Nam Ngư 500ml')

**Spearman** (n = 15, chỉ tham khảo):

- V1: co_chu_uoc_luong_px ~ tỷ lệ dòng đúng: ρ = +0.307, p = 0.265
- V1: cao_chu_trung_vi_px ~ tỷ lệ dòng đúng: ρ = +0.176, p = 0.531
- V1: so_diem_anh ~ tỷ lệ dòng đúng: ρ = -0.013, p = 0.964
- V2: co_chu_uoc_luong_px ~ tỷ lệ dòng đúng: ρ = +0.651, p = 0.009
- V2: cao_chu_trung_vi_px ~ tỷ lệ dòng đúng: ρ = +0.513, p = 0.051
- V2: so_diem_anh ~ tỷ lệ dòng đúng: ρ = +0.248, p = 0.373
- V3: co_chu_uoc_luong_px ~ tỷ lệ dòng đúng: ρ = +0.164, p = 0.558
- V3: cao_chu_trung_vi_px ~ tỷ lệ dòng đúng: ρ = +0.298, p = 0.281
- V3: so_diem_anh ~ tỷ lệ dòng đúng: ρ = +0.372, p = 0.172
