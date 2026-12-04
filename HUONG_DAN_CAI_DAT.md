# Hướng dẫn cài đặt và chạy hệ thống WarehouseAI trên máy mới

Tài liệu này hướng dẫn từng bước để chạy toàn bộ hệ thống (backend FastAPI + CSDL PostgreSQL + frontend React PWA) trên một máy tính mới, **giống hệt máy phát triển**, chạy **cục bộ (local)**. Hướng dẫn viết cho **Windows 10/11**; lệnh dùng **PowerShell**.

Hệ thống gồm 3 phần:

| Thành phần | Công nghệ | Thư mục | Cổng mặc định |
|---|---|---|---|
| CSDL | PostgreSQL | — | 5432 |
| Backend (API, OCR, đếm camera YOLOv8, chatbot) | Python + FastAPI | `backend/` | 8000 |
| Frontend (giao diện web/PWA) | React + Vite | `frontend/` | 5173 |

---

## 0. Những gì có và không có trên GitHub

Repo GitHub **công khai**, nên một số thứ **cố ý không đưa lên**. Máy mới phải **tự mang sang** các mục ❌ cần dùng.

| Nội dung | Trên GitHub? | Cách có ở máy mới |
|---|---|---|
| Mã nguồn backend + frontend | ✅ Có | `git clone` (mục 2) |
| Model đếm thùng `backend/models/carton_counter_best_yolov8s.pt` (~22 MB) | ✅ Có | Đi kèm khi clone |
| Danh sách thư viện Python **đúng phiên bản** `backend/requirements-lock.txt` | ✅ Có | Cài ở mục 4.1 |
| Danh sách thư viện frontend **đúng phiên bản** `frontend/package-lock.json` | ✅ Có | Cài ở mục 5 |
| File mẫu cấu hình `backend/.env.example`, `frontend/.env.example` | ✅ Có | Sao ra `.env` (mục 4.2, 5) |
| **File cấu hình thật `backend/.env`** (mật khẩu DB, Gemini API key) | ❌ Không (chứa bí mật) | Tự tạo lại theo mục 4.2, hoặc chép riêng từ máy cũ (USB/Drive, **không** gửi qua chỗ công khai) |
| **Dữ liệu CSDL** (sản phẩm, phiếu nhập, phiên đếm, tồn kho, cảnh báo…) | ❌ Không | Xuất/nhập theo mục 6. Nếu không cần dữ liệu cũ thì dùng dữ liệu mẫu ở mục 4.4. |
| **Dữ liệu mẫu để test** `backend/db/du_lieu_mau.sql` (dữ liệu mô phỏng) | ✅ Có | Nạp bằng 1 lệnh `psql` (mục 4.4) |
| **Ảnh phiếu nhập đã quét** `backend/uploads/receipts/` (~14 MB) | ❌ Không | Chép theo mục 6 (đi cùng dữ liệu CSDL) |
| **Video đếm camera** `backend/uploads/camera_videos/`, `annotated_videos/` (~1,9 GB) | ❌ Không (quá lớn cho GitHub) | Chép theo mục 6 nếu cần xem lại video cũ. Không bắt buộc để chạy. |
| Model OCR PaddleOCR + VietOCR (~550 MB) | ❌ Không | **Tự tải** lần chạy đầu (cần Internet), không phải làm gì |
| `backend/venv/`, `frontend/node_modules/`, `frontend/dist/` | ❌ Không | Tự sinh lại khi cài (mục 4.1, 5). **Không chép** từ máy cũ. |
| `backup*.sql`, `backup/` (bản sao lưu cũ của máy phát triển) | ❌ Không | Không cần để chạy |

---

## 1. Cài phần mềm cần thiết

Máy phát triển đang chạy các phiên bản dưới đây. Cài **cùng phiên bản chính** để chạy giống hệt.

| Phần mềm | Phiên bản trên máy phát triển | Nên cài | Ghi chú |
|---|---|---|---|
| **Python** | 3.12.3 | **3.12.x** (64-bit) | ⚠️ **Không dùng 3.13 trở lên**: `paddlepaddle 2.6` chưa hỗ trợ. Khi cài, tick **"Add python.exe to PATH"**. |
| **Node.js** | 24.15.0 (npm 11.12) | **24 LTS** (tối thiểu 20.19) | Vite 8 yêu cầu Node mới. |
| **PostgreSQL** | 18.4 | **18.x** | Bắt buộc **18 trở lên** nếu muốn nhập dữ liệu từ máy cũ (mục 6): file xuất từ bản 18 không nhập được vào bản cũ hơn. Ghi nhớ **mật khẩu user `postgres`** đặt lúc cài. Nên cài kèm pgAdmin. |
| **Git** | — | bất kỳ | Để lấy mã nguồn. |

Kiểm tra sau khi cài (mở PowerShell **mới**):

```powershell
python --version     # Python 3.12.x
node --version       # v24.x
npm --version
psql --version       # psql (PostgreSQL) 18.x
git --version
```

> Nếu `psql` báo không tìm thấy: thêm `C:\Program Files\PostgreSQL\18\bin` vào biến môi trường PATH rồi mở lại PowerShell.
>
> Nếu máy có nhiều bản Python, dùng `py -3.12` thay cho `python` ở bước tạo venv (mục 4.1).

Máy cần **kết nối Internet** trong lần cài và lần chạy đầu tiên (tải thư viện và model OCR).

---

## 2. Lấy mã nguồn

```powershell
git clone https://github.com/vandinh2k4it-dev/WarehouseAI.git
cd WarehouseAI
```

Kiểm tra có file model: `backend\models\carton_counter_best_yolov8s.pt`.

---

## 3. Tạo cơ sở dữ liệu PostgreSQL

Tạo một database rỗng tên `warehouse_db`:

```powershell
psql -U postgres -c "CREATE DATABASE warehouse_db;"
```

(Nhập mật khẩu user `postgres` khi được hỏi. Hoặc dùng pgAdmin: chuột phải **Databases → Create → Database…**, đặt tên `warehouse_db`.)

- **Muốn có đúng dữ liệu như máy cũ:** làm tiếp **mục 6** ngay bây giờ (trước mục 4.4), rồi quay lại mục 4.
- **Chỉ cần dữ liệu mẫu để test:** nạp file `backend/db/du_lieu_mau.sql` theo mục 4.4 (làm trước hay sau khi chạy backend đều được).
- **Muốn bắt đầu với kho trống:** không phải làm gì thêm, backend tự tạo toàn bộ bảng khi khởi động lần đầu.

Các script `db/migrate_*.py` và `db/migrations/*.sql` chỉ dùng để nâng cấp DB cũ, **không cần chạy**.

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

Khi đã kích hoạt, đầu dòng lệnh có chữ `(venv)`. Cài thư viện **đúng phiên bản như máy phát triển**:

```powershell
python -m pip install --upgrade pip
pip install -r requirements-lock.txt
```

- Bước này **lâu** (10–30 phút, tải khoảng 1–2 GB) vì `paddlepaddle`, `torch`, `ultralytics` rất nặng.
- Máy không có GPU NVIDIA vẫn chạy được, hệ thống dùng CPU (giống máy phát triển).
- `requirements-lock.txt` ghim đúng 120 gói đang chạy trên máy phát triển. File `requirements.txt` chỉ ghi các gói chính kèm lý do chọn. **Chỉ dùng** `requirements.txt` khi file lock không cài được (ví dụ dùng Python khác 3.12). Khi đó chạy:
  ```powershell
  pip install -r requirements.txt
  pip install albumentations==1.4.10 --no-deps
  ```

### 4.2. Tạo file cấu hình `.env`

Nếu đã chép được file `backend/.env` từ máy cũ thì đặt vào thư mục `backend/`, kiểm tra lại mật khẩu PostgreSQL trong `DATABASE_URL` cho đúng máy mới, rồi bỏ qua mục này.

Nếu không, tạo mới từ file mẫu:

```powershell
copy .env.example .env
notepad .env
```

Sửa các dòng sau trong `backend/.env`. Cột cuối là cấu hình đang dùng trên máy phát triển:

| Biến | Cách điền | Bắt buộc? | Máy phát triển |
|---|---|---|---|
| `DATABASE_URL` | `postgresql+psycopg2://postgres:<MẬT_KHẨU>@localhost:5432/warehouse_db`. Thay `<MẬT_KHẨU>` bằng mật khẩu user `postgres` của **máy mới**. | **Có** | như mẫu |
| `CARTON_MODEL_PATH` | `models/carton_counter_best_yolov8s.pt` | **Có** (thiếu thì đếm sai hoàn toàn) | như mẫu |
| `GEMINI_API_KEY` | Key miễn phí tại https://aistudio.google.com/apikey. Có thể dùng lại key cũ (lấy từ `.env` máy cũ) hoặc tạo key mới. | Không. Để trống thì chatbot chạy chế độ MOCK (trả lời theo mẫu, vẫn tra DB thật). | **có đặt key** |
| `CORS_ORIGINS` | `*` (cho phép mọi nguồn, dễ nhất khi chạy local và mở trên điện thoại). | Không | `http://localhost:5173,https://warehouse-ai-nu.vercel.app` |
| `CHATBOT_MOCK` | Để trống. Đặt `1` để ép chatbot dùng MOCK (demo không có mạng). | Không | không đặt |
| `VAPID_PRIVATE_KEY`, `VAPID_PUBLIC_KEY`, `VAPID_CLAIM_EMAIL` | Khoá cho thông báo đẩy lên điện thoại. Để trống thì tính năng này tự tắt. | Không | không đặt |

> ⚠️ Nếu mật khẩu PostgreSQL có ký tự đặc biệt (`@`, `:`, `/`, `#`…), phải mã hoá URL, ví dụ `@` → `%40`.
>
> **Không bao giờ commit file `.env`** lên GitHub. File đã có trong `.gitignore`.

### 4.3. Chạy backend

Luôn chạy **trong thư mục `backend/`** (đường dẫn ảnh/video lưu trong DB là tương đối theo thư mục này) và đã kích hoạt `venv`:

```powershell
uvicorn app.main:app --reload --host 0.0.0.0 --port 8000
```

Kiểm tra:

- http://localhost:8000/health trả về `{"status":"ok"}`
- http://localhost:8000/docs mở được Swagger UI (danh sách toàn bộ API)

Lần chạy đầu, log sẽ in *"Đang tải sẵn model OCR…"*. Server tải model PaddleOCR + VietOCR (~550 MB, 1–5 phút tuỳ mạng) **ở chế độ nền**: trong lúc tải vẫn dùng được các chức năng khác; chỉ chức năng quét phiếu phải chờ tải xong. Các lần sau dùng bản đã lưu, không tải lại.

### 4.4. Nạp dữ liệu mẫu để test. **Bỏ qua nếu đã nhập dữ liệu ở mục 6.**

#### Cách 1 — Nạp file SQL có sẵn (khuyến nghị)

Repo có sẵn file **`backend/db/du_lieu_mau.sql`**, gồm cấu trúc bảng và dữ liệu mô phỏng 84 ngày hoạt động kho (11/09/2026 → 04/12/2026):

| Nội dung | Số lượng |
|---|---|
| Sản phẩm | 61 |
| Lô tồn kho | 471 (89 lô còn hàng) |
| Phiếu nhập | 127 (124 đã đối chiếu, 1 có dòng lệch, 2 chưa đếm; 107 quét OCR, 20 tạo tay) |
| Phiên đếm camera | 853 |
| Giao dịch kho | 3454 |
| Cảnh báo | 597 (đang mở: 19 sắp hết hàng, 2 lệch số đếm) |

Trong thư mục `backend/`, chạy:

```powershell
psql -U postgres -d warehouse_db -f db/du_lieu_mau.sql
```

Nhập mật khẩu `postgres` khi được hỏi. Lệnh chạy khoảng vài giây, in ra nhiều dòng `SET`, `CREATE TABLE`, `COPY …`: đó là bình thường. Sau đó mở (hoặc tải lại, F5) giao diện là thấy dữ liệu.

- ⚠️ File này **xoá sạch toàn bộ bảng và dữ liệu đang có** trong `warehouse_db` rồi tạo lại. Chạy được cả khi backend đã tạo bảng trước đó. Muốn làm lại từ đầu thì chạy lại lệnh trên.
- Cần **PostgreSQL 18** trở lên.
- Dữ liệu mẫu **không có ảnh phiếu và video** đi kèm (các phiếu không có ảnh gốc để xem lại). Mọi chức năng khác như tồn kho, phiếu nhập, đối chiếu, cảnh báo, chatbot đều dùng được.
- Ngày tháng trong dữ liệu cố định theo lúc tạo file (tới 04/12/2026). Chạy ở thời điểm muộn hơn thì một số lô sẽ chuyển thành "đã hết hạn" và cảnh báo "sắp hết hạn" sẽ khác. Cần dữ liệu tính theo ngày hôm nay thì dùng cách 2.

#### Cách 2 — Sinh dữ liệu bằng script Python

Mở **thêm một cửa sổ PowerShell**, vào `backend/`, kích hoạt `venv`, rồi chọn **một** trong các lệnh:

```powershell
python -m db.seed_realistic --yes   # Giống dữ liệu của file SQL ở cách 1, nhưng tính tới ngày hôm nay, có vẽ ảnh phiếu
python -m db.seed_main              # Bộ demo dàn dựng: 30 sản phẩm, 7 phiếu nhập đủ trạng thái
python -m db.seed                   # Bộ nhỏ: 6 sản phẩm
```

⚠️ `seed_realistic` và `seed_main` **xoá sạch dữ liệu kho hiện có** trước khi tạo mới.

Nếu cần ảnh phiếu nhập mẫu để thử chức năng quét OCR:

```powershell
python -m db.make_test_receipts     # tạo ảnh vào backend/phieu_test/
```

---

## 5. Cài đặt và chạy frontend

Mở **một cửa sổ PowerShell khác** (backend vẫn đang chạy):

```powershell
cd frontend
npm ci
npm run dev -- --host
```

- `npm ci` cài **đúng phiên bản** ghi trong `package-lock.json`, giống máy phát triển.
- Không cần tạo `frontend/.env` khi mở web trên chính máy chạy backend: mặc định frontend gọi `http://localhost:8000` (máy phát triển cũng đang dùng mặc định này).

Mở trình duyệt: **http://localhost:5173**

> Ngoài ra backend có sẵn một trang demo đơn giản (không cần frontend) tại http://localhost:8000/app/.

### Mở trên điện thoại (cùng mạng Wi-Fi)

1. Xem IP LAN của máy tính: chạy `ipconfig`, lấy dòng *IPv4 Address* (ví dụ `192.168.1.10`).
2. Trong `frontend/`, tạo file cấu hình: `copy .env.example .env`. Sửa dòng trong đó thành `VITE_API_BASE_URL=http://192.168.1.10:8000`. Sau đó **tắt và chạy lại** `npm run dev -- --host` (Vite chỉ đọc `.env` khi khởi động).
3. Trong `backend/.env`, đặt `CORS_ORIGINS=*` rồi chạy lại backend.
4. Trên điện thoại mở `http://192.168.1.10:5173`.
5. Nếu điện thoại không vào được, mở cổng **8000** và **5173** trong Windows Defender Firewall (hoặc chọn *Allow* khi Windows hỏi lúc chạy lần đầu).

> Lưu ý: trình duyệt chỉ cho dùng **camera trực tiếp** (đếm trực tiếp) trên trang **HTTPS** hoặc `localhost`. Qua địa chỉ `http://<IP>` trên điện thoại, chức năng quay/tải video lên vẫn dùng được, nhưng màn hình đếm trực tiếp có thể bị chặn quyền camera. Muốn dùng đầy đủ trên điện thoại thì cần một đường hầm HTTPS (ví dụ ngrok, Cloudflare Tunnel) hoặc bản deploy (xem `backend/HUONG_DAN_DEPLOY_CLOUD_RUN.md`, `frontend/README.md`).

---

## 6. Chuyển dữ liệu từ máy cũ sang (để có đúng dữ liệu như máy cũ)

Dữ liệu **không có trên GitHub**, phải chép tay bằng USB, Google Drive hoặc ổ mạng. Gồm 3 phần:

| Phần | Vị trí trên máy cũ | Dung lượng | Bắt buộc? |
|---|---|---|---|
| Dữ liệu CSDL | xuất ra file `warehouse_db.dump` | < 1 MB | **Có** |
| Ảnh phiếu nhập | `backend\uploads\receipts\` | ~14 MB | **Có** (thiếu thì không xem được ảnh phiếu gốc) |
| Video đếm camera | `backend\uploads\camera_videos\`, `backend\uploads\annotated_videos\` | ~1,9 GB | Không (chỉ để xem lại video các phiên đếm cũ) |

### 6.1. Trên máy cũ: xuất dữ liệu

Chạy trong thư mục gốc dự án (`WarehouseAI`). Lệnh tạo thư mục `chuyen_may\`; thư mục này đã nằm trong `.gitignore` nên sẽ không bị đẩy nhầm lên GitHub:

```powershell
New-Item -ItemType Directory -Force chuyen_may
pg_dump -U postgres -d warehouse_db -F c -f chuyen_may\warehouse_db.dump
Copy-Item -Recurse backend\uploads chuyen_may\uploads
Copy-Item backend\.env chuyen_may\backend.env
```

Chép cả thư mục `chuyen_may` sang máy mới. Nếu không cần video cũ, xoá `chuyen_may\uploads\camera_videos` và `chuyen_may\uploads\annotated_videos` trước khi chép cho nhẹ.

> ⚠️ `chuyen_may\backend.env` chứa mật khẩu và API key. **Không** đưa lên GitHub, nhóm chat công khai hay link chia sẻ công khai.

### 6.2. Trên máy mới: nhập dữ liệu

Sau khi tạo DB ở mục 3, đặt thư mục `chuyen_may` vào thư mục gốc dự án rồi chạy:

```powershell
pg_restore -U postgres -d warehouse_db --no-owner --clean --if-exists chuyen_may\warehouse_db.dump
Copy-Item -Recurse -Force chuyen_may\uploads\* backend\uploads\
Copy-Item chuyen_may\backend.env backend\.env
```

- Sau đó mở `backend\.env`, sửa mật khẩu trong `DATABASE_URL` nếu máy mới đặt mật khẩu `postgres` khác máy cũ.
- Nếu thư mục `backend\uploads` chưa có, tạo trước: `New-Item -ItemType Directory -Force backend\uploads`.
- `pg_restore` có thể in vài cảnh báo kiểu *"does not exist, skipping"* do tuỳ chọn `--clean`. Đó là bình thường.
- **Không** nạp dữ liệu mẫu ở mục 4.4 (file SQL hay lệnh seed) sau khi đã nhập dữ liệu, vì sẽ xoá dữ liệu vừa nhập.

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

Khi có code mới trên GitHub: `git pull`, rồi chạy lại `pip install -r requirements-lock.txt` (trong venv) và `npm ci` nếu danh sách thư viện thay đổi.

---

## 8. Xử lý lỗi thường gặp

| Hiện tượng | Nguyên nhân / cách xử lý |
|---|---|
| `pip install` báo không tìm thấy bản `paddlepaddle==2.6.2` | Đang dùng Python 3.13 trở lên. Cài Python 3.12, xoá thư mục `venv` rồi làm lại mục 4.1. |
| `UnicodeDecodeError` / `decoding with 'cp1252' codec failed` khi cài requirements | File requirements bị lưu lại mất BOM UTF-8. Lấy lại file gốc bằng `git checkout -- requirements-lock.txt`, hoặc nâng pip: `python -m pip install --upgrade pip`. |
| `ModuleNotFoundError: No module named 'pkg_resources'` | Chạy `pip install "setuptools<82"`. |
| `ModuleNotFoundError: No module named 'app'` | Đang chạy `uvicorn` sai thư mục. Phải `cd backend` trước. |
| `ModuleNotFoundError` (fastapi, cv2, …) | Chưa kích hoạt venv (`.\venv\Scripts\Activate.ps1`). |
| `password authentication failed for user "postgres"` | Sai mật khẩu trong `DATABASE_URL` ở `backend/.env`. |
| `database "warehouse_db" does not exist` | Chưa làm mục 3. |
| `Connection refused` cổng 5432 | Dịch vụ PostgreSQL chưa chạy: mở *Services* (`services.msc`) và Start dịch vụ `postgresql-x64-18`. |
| `pg_restore: error: unsupported version (...) in file header` | PostgreSQL máy mới cũ hơn bản 18. Cài PostgreSQL 18. |
| Giao diện có dữ liệu nhưng ảnh phiếu / video không hiện | Chưa chép thư mục `backend\uploads\` (mục 6), hoặc backend không chạy từ thư mục `backend/`. |
| Số đếm thùng sai hoàn toàn / log báo dùng `yolov8s.pt` | `CARTON_MODEL_PATH` sai hoặc thiếu file `backend/models/carton_counter_best_yolov8s.pt`. |
| Quét phiếu lần đầu rất lâu hoặc lỗi tải model | Model OCR đang tải lần đầu; cần Internet. Chờ log báo *"Đã tải xong model OCR"* rồi thử lại. |
| Giao diện báo lỗi mạng / không tải được dữ liệu | Backend chưa chạy; `VITE_API_BASE_URL` trong `frontend/.env` sai (sửa xong phải chạy lại `npm run dev`); hoặc `CORS_ORIGINS` không cho phép địa chỉ đang mở (đặt `*`). |
| Chatbot chỉ trả lời theo mẫu | Thiếu `GEMINI_API_KEY`, key hết hạn mức (lỗi 429) hoặc đang đặt `CHATBOT_MOCK=1`. |
| Cổng 8000 hoặc 5173 đã bị chiếm | Đổi cổng: `uvicorn ... --port 8001` (nhớ sửa `VITE_API_BASE_URL` theo), hoặc tắt chương trình đang dùng cổng đó. |
