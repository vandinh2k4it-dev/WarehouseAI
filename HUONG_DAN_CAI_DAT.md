# Hướng dẫn cài đặt và chạy hệ thống WarehouseAI trên máy mới

Tài liệu này hướng dẫn từng bước để chạy toàn bộ hệ thống (backend FastAPI + CSDL PostgreSQL + frontend React PWA) trên một máy tính mới, chạy **cục bộ (local)**. Hướng dẫn viết cho **Windows 10/11**; lệnh dùng **PowerShell**.

Hệ thống gồm 3 phần:

| Thành phần | Công nghệ | Thư mục | Cổng mặc định |
|---|---|---|---|
| CSDL | PostgreSQL | — | 5432 |
| Backend (API, OCR, đếm camera YOLOv8, chatbot) | Python + FastAPI | `backend/` | 8000 |
| Frontend (giao diện web/PWA) | React + Vite | `frontend/` | 5173 |

---

## 1. Cài phần mềm cần thiết

| Phần mềm | Phiên bản | Ghi chú |
|---|---|---|
| **Python** | **3.12** (hoặc 3.11) | ⚠️ **Không dùng 3.13 trở lên**: `paddlepaddle 2.6` chưa có bản cho 3.13. Khi cài, tick **"Add python.exe to PATH"**. |
| **Node.js** | **22 LTS** trở lên (tối thiểu 20.19) | Vite 8 yêu cầu Node mới. Đi kèm `npm`. |
| **PostgreSQL** | 15 trở lên (máy gốc dùng 18) | Ghi nhớ **mật khẩu user `postgres`** đặt lúc cài. Nên cài kèm pgAdmin. |
| **Git** | bất kỳ | Để lấy mã nguồn. |

Kiểm tra sau khi cài (mở PowerShell mới):

```powershell
python --version     # Python 3.12.x
node --version       # v22.x hoặc mới hơn
npm --version
psql --version       # nếu báo không tìm thấy: thêm C:\Program Files\PostgreSQL\<phiên bản>\bin vào PATH
git --version
```

Máy cần **kết nối Internet** trong lần cài và lần chạy đầu tiên (tải thư viện Python/npm và tải model OCR khoảng 550 MB).

---

## 2. Lấy mã nguồn

**Cách A — clone từ GitHub:**

```powershell
git clone https://github.com/vandinh2k4it-dev/WarehouseAI.git
cd WarehouseAI
```

**Cách B — chép thư mục dự án sang (USB, ổ mạng…):** chỉ cần chép mã nguồn, **KHÔNG chép** các thư mục sau (sẽ tạo lại ở máy mới, chép sang dễ lỗi vì gắn với đường dẫn của máy cũ):

- `backend/venv/`
- `frontend/node_modules/`
- `frontend/dist/`
- các thư mục `__pycache__/`

> File model đếm thùng `backend/models/carton_counter_best_yolov8s.pt` (~22 MB) **đã có sẵn trong git**. Kiểm tra file này tồn tại sau khi lấy mã nguồn.

---

## 3. Tạo cơ sở dữ liệu PostgreSQL

Tạo một database rỗng tên `warehouse_db`:

```powershell
psql -U postgres -c "CREATE DATABASE warehouse_db;"
```

(Nhập mật khẩu user `postgres` khi được hỏi. Hoặc dùng pgAdmin: chuột phải **Databases → Create → Database…**, đặt tên `warehouse_db`.)

**Không cần tạo bảng thủ công**: backend tự tạo toàn bộ bảng khi khởi động lần đầu. File `backend/db/schema.sql` chỉ để tham khảo. Các script `db/migrate_*.py` và `db/migrations/*.sql` chỉ dùng để nâng cấp DB cũ, **không cần chạy** với DB mới.

---

## 4. Cài đặt backend

### 4.1. Tạo môi trường ảo và cài thư viện

```powershell
cd backend
python -m venv venv
.\venv\Scripts\Activate.ps1
```

> Nếu PowerShell báo lỗi *"running scripts is disabled on this system"*, chạy một lần lệnh sau rồi kích hoạt lại:
> ```powershell
> Set-ExecutionPolicy -Scope CurrentUser RemoteSigned
> ```

Khi đã kích hoạt, đầu dòng lệnh có chữ `(venv)`. Cài thư viện:

```powershell
python -m pip install --upgrade pip
pip install -r requirements.txt
pip install albumentations==1.4.10 --no-deps
```

- Bước này **lâu** (10–30 phút) vì `paddlepaddle`, `torch`, `ultralytics` rất nặng.
- pip có thể **cảnh báo xung đột** `albumentations` giữa `vietocr` và `paddleocr`. Đó là điều bình thường; lệnh thứ ba ở trên xử lý việc này.
- Máy không có GPU NVIDIA vẫn chạy được, hệ thống sẽ dùng CPU.

### 4.2. Tạo file cấu hình `.env`

```powershell
copy .env.example .env
notepad .env
```

Sửa các dòng sau trong `backend/.env`:

| Biến | Cách điền | Bắt buộc? |
|---|---|---|
| `DATABASE_URL` | `postgresql+psycopg2://postgres:<MẬT_KHẨU>@localhost:5432/warehouse_db`. Thay `<MẬT_KHẨU>` bằng mật khẩu user `postgres` ở bước 1. | **Có** |
| `CARTON_MODEL_PATH` | Giữ nguyên `models\carton_counter_best_yolov8s.pt` | **Có** (để đếm đúng thùng carton) |
| `GEMINI_API_KEY` | Key miễn phí lấy tại https://aistudio.google.com/apikey | Không. Để trống thì chatbot chạy chế độ MOCK (trả lời theo mẫu, vẫn tra DB thật). |
| `CHATBOT_MOCK` | Để trống. Đặt `1` để ép chatbot dùng MOCK (demo không có mạng). | Không |
| `CORS_ORIGINS` | Giữ `*` khi chạy local | Không |
| `VAPID_PRIVATE_KEY`, `VAPID_PUBLIC_KEY`, `VAPID_CLAIM_EMAIL` | Khoá cho thông báo đẩy lên điện thoại. Để trống thì tính năng này tự tắt. Nếu muốn **giữ đăng ký thông báo cũ** thì chép đúng 2 khoá từ `.env` của máy cũ. | Không |

> ⚠️ Nếu mật khẩu PostgreSQL có ký tự đặc biệt (`@`, `:`, `/`, `#`…), phải mã hoá URL, ví dụ `@` → `%40`.
>
> File `.env` chứa mật khẩu và API key, **không commit lên git** (đã có trong `.gitignore`). Khi chuyển máy, chép riêng file này hoặc tạo lại từ `.env.example`.

### 4.3. Chạy backend

Luôn chạy trong thư mục `backend/` và đã kích hoạt `venv`:

```powershell
uvicorn app.main:app --reload --host 0.0.0.0 --port 8000
```

Kiểm tra:

- http://localhost:8000/health trả về `{"status":"ok"}`
- http://localhost:8000/docs mở được Swagger UI (danh sách toàn bộ API)

Lần chạy đầu, log sẽ in *"Đang tải sẵn model OCR…"*. Server tải model PaddleOCR + VietOCR (~550 MB, 1–5 phút tuỳ mạng) **ở chế độ nền**: trong lúc tải vẫn dùng được các chức năng khác; chỉ chức năng quét phiếu phải chờ tải xong. Các lần sau dùng bản đã lưu, không tải lại.

### 4.4. (Tuỳ chọn) Nạp dữ liệu mẫu

Mở **thêm một cửa sổ PowerShell** (vẫn để backend chạy), vào `backend/`, kích hoạt `venv`, rồi chọn **một** trong các lệnh:

```powershell
python -m db.seed_realistic --yes   # Bộ dữ liệu thực tế, mô phỏng theo thời gian, có vẽ ảnh phiếu (khuyến nghị)
python -m db.seed_main              # Bộ demo dàn dựng: 30 sản phẩm, 7 phiếu nhập đủ trạng thái
python -m db.seed                   # Bộ nhỏ: 6 sản phẩm
```

⚠️ `seed_realistic` và `seed_main` **xoá sạch dữ liệu kho hiện có** trước khi tạo mới. Không chạy nếu đã khôi phục dữ liệu thật ở mục 6.

Nếu cần ảnh phiếu nhập mẫu để thử chức năng quét OCR:

```powershell
python -m db.make_test_receipts     # tạo ảnh vào backend/phieu_test/
```

---

## 5. Cài đặt và chạy frontend

Mở **một cửa sổ PowerShell khác** (backend vẫn đang chạy):

```powershell
cd frontend
npm install
copy .env.example .env
npm run dev -- --host
```

File `frontend/.env` mặc định là `VITE_API_BASE_URL=http://localhost:8000`, đúng khi mở web trên chính máy chạy backend.

Mở trình duyệt: **http://localhost:5173**

> Ngoài ra backend có sẵn một trang demo đơn giản (không cần frontend) tại http://localhost:8000/app/.

### Mở trên điện thoại (cùng mạng Wi-Fi)

1. Xem IP LAN của máy tính: chạy `ipconfig`, lấy dòng *IPv4 Address* (ví dụ `192.168.1.10`).
2. Sửa `frontend/.env` thành `VITE_API_BASE_URL=http://192.168.1.10:8000`, rồi **tắt và chạy lại** `npm run dev -- --host` (Vite chỉ đọc `.env` khi khởi động).
3. Trên điện thoại mở `http://192.168.1.10:5173`.
4. Nếu điện thoại không vào được, mở cổng **8000** và **5173** trong Windows Defender Firewall (hoặc chọn *Allow* khi Windows hỏi lúc chạy lần đầu).

> Lưu ý: trình duyệt chỉ cho dùng **camera trực tiếp** (đếm trực tiếp) trên trang **HTTPS** hoặc `localhost`. Qua địa chỉ `http://<IP>` trên điện thoại, chức năng quay/tải video lên vẫn dùng được, nhưng màn hình đếm trực tiếp có thể bị chặn quyền camera. Muốn dùng đầy đủ trên điện thoại thì cần một đường hầm HTTPS (ví dụ ngrok, Cloudflare Tunnel) hoặc bản deploy (xem `backend/HUONG_DAN_DEPLOY_CLOUD_RUN.md`, `frontend/README.md`).

---

## 6. (Tuỳ chọn) Chuyển dữ liệu thật từ máy cũ sang

Làm mục này nếu muốn máy mới có **đúng dữ liệu** đang có trên máy cũ, thay cho dữ liệu mẫu ở mục 4.4.

**Trên máy cũ** — xuất CSDL:

```powershell
pg_dump -U postgres -d warehouse_db -F c -f warehouse_db.dump
```

Đồng thời chép thư mục **`backend/uploads/`** (ảnh phiếu nhập, video đếm). Thư mục này không có trong git, nhưng DB lưu đường dẫn tới các file trong đó.

**Trên máy mới** — sau khi tạo DB rỗng ở mục 3, **trước khi** chạy backend lần đầu:

```powershell
pg_restore -U postgres -d warehouse_db --no-owner warehouse_db.dump
```

rồi chép thư mục `uploads/` vào `backend/uploads/`.

> Nếu chỉ có file `.sql` dạng văn bản (như các file `backup*.sql` trong dự án), khôi phục bằng:
> `psql -U postgres -d warehouse_db -f ten_file.sql`

---

## 7. Tóm tắt: các lần chạy sau

Mỗi lần mở máy, cần **2 cửa sổ PowerShell** (PostgreSQL thường tự chạy cùng Windows):

```powershell
# Cửa sổ 1 — backend
cd <đường_dẫn>\WarehouseAI\backend
.\venv\Scripts\Activate.ps1
uvicorn app.main:app --reload --host 0.0.0.0 --port 8000
```

```powershell
# Cửa sổ 2 — frontend
cd <đường_dẫn>\WarehouseAI\frontend
npm run dev -- --host
```

Truy cập: http://localhost:5173 (giao diện) · http://localhost:8000/docs (API).

---

## 8. Xử lý lỗi thường gặp

| Hiện tượng | Nguyên nhân / cách xử lý |
|---|---|
| `pip install` báo không tìm thấy bản `paddlepaddle==2.6.*` | Đang dùng Python 3.13 trở lên. Cài Python 3.12, xoá thư mục `venv` rồi làm lại mục 4.1. |
| `ModuleNotFoundError: No module named 'pkg_resources'` | Chạy `pip install "setuptools<82"`. |
| `ModuleNotFoundError: No module named 'app'` | Đang chạy `uvicorn` sai thư mục. Phải `cd backend` trước. |
| `ModuleNotFoundError` (fastapi, cv2, …) | Chưa kích hoạt venv (`.\venv\Scripts\Activate.ps1`). |
| `password authentication failed for user "postgres"` | Sai mật khẩu trong `DATABASE_URL` ở `backend/.env`. |
| `database "warehouse_db" does not exist` | Chưa làm mục 3. |
| `Connection refused` cổng 5432 | Dịch vụ PostgreSQL chưa chạy: mở *Services* (`services.msc`) và Start dịch vụ `postgresql-x64-<phiên bản>`. |
| Số đếm thùng sai hoàn toàn / log báo dùng `yolov8s.pt` | `CARTON_MODEL_PATH` sai hoặc thiếu file `backend/models/carton_counter_best_yolov8s.pt`. |
| Quét phiếu lần đầu rất lâu hoặc lỗi tải model | Model OCR đang tải lần đầu; cần Internet. Chờ log báo *"Đã tải xong model OCR"* rồi thử lại. |
| Giao diện báo lỗi mạng / không tải được dữ liệu | Backend chưa chạy, hoặc `VITE_API_BASE_URL` trong `frontend/.env` sai (sửa xong phải chạy lại `npm run dev`). |
| Chatbot chỉ trả lời theo mẫu | Thiếu `GEMINI_API_KEY`, key hết hạn mức (lỗi 429) hoặc đang đặt `CHATBOT_MOCK=1`. |
| Cổng 8000 hoặc 5173 đã bị chiếm | Đổi cổng: `uvicorn ... --port 8001` (nhớ sửa `VITE_API_BASE_URL` theo), hoặc tắt chương trình đang dùng cổng đó. |
