// API client — gọi thẳng các endpoint ĐÃ CÓ SẴN trên backend FastAPI
// (app/routers/camera.py, receipts.py, products.py) — không tạo endpoint
// mới, PWA này chỉ là giao diện thay thế cho static/mobile.html.

const API_BASE = import.meta.env.VITE_API_BASE_URL || "http://localhost:8000";

async function request(path, options = {}) {
  const res = await fetch(`${API_BASE}${path}`, options);
  if (!res.ok) {
    let detail = res.statusText;
    try {
      const body = await res.json();
      detail = body.detail || detail;
    } catch {
      // ignore — không phải JSON
    }
    throw new Error(typeof detail === "string" ? detail : JSON.stringify(detail));
  }
  return res.json();
}

export const api = {
  health: () => request("/health"),

  listProducts: () => request("/products"),
  listInventory: () => request("/inventory"),
  updateInventoryLocation: (inventoryId, location) =>
    request(`/inventory/${inventoryId}/location`, {
      method: "PUT",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({ location }),
    }),
  // Dashboard báo cáo/phân tích — đọc lại InventoryTransaction có sẵn,
  // dùng cho khối "Xu hướng nhập-xuất" + "Top sản phẩm quay vòng" ở
  // trang Tổng quan (xem pages/Overview.jsx).
  getAnalytics: (days = 14) => request(`/inventory/analytics?days=${days}`),
  listUnmappedLines: () => request("/products/unmapped-lines"),
  mapLineToProduct: (lineId, productId) =>
    request(`/products/lines/${lineId}/map`, {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({ product_id: productId }),
    }),
  createProductAndMap: (lineId) =>
    request(`/products/lines/${lineId}/create-and-map`, { method: "POST" }),
  createProduct: (name) =>
    request("/products", {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({ name }),
    }),

  // Push notification (thông báo đẩy) — xem src/pushNotifications.js để biết
  // cách các hàm này được gọi (đăng ký quyền, subscribe PushManager...).
  getVapidPublicKey: () => request("/push/vapid-public-key"),
  subscribePush: (subscriptionJson, label) =>
    request("/push/subscribe", {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({ ...subscriptionJson, label }),
    }),
  unsubscribePush: (endpoint) =>
    request("/push/unsubscribe", {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({ endpoint }),
    }),
  testPush: () => request("/push/test", { method: "POST" }),
  listAlerts: (status) => request(`/alerts?status=${status ?? "open"}`),
  // Chi tiết 1 cảnh báo kèm sản phẩm / lô / phiếu nhập / dòng phiếu / đối chiếu / phiên đếm liên quan.
  getAlertDetail: (alertId) => request(`/alerts/${alertId}/detail`),
  getReceipt: (receiptId) => request(`/receipts/${receiptId}`),
  acknowledgeAlert: async (alertId) => {
    const result = await request(`/alerts/${alertId}/acknowledge`, { method: "POST" });
    // Báo cho TopNav (và bất kỳ ai đang lắng nghe) biết số cảnh báo vừa đổi,
    // để cập nhật lại số đếm trên tab "Cảnh báo" ngay lập tức — 2 component
    // này không có state dùng chung nên dùng sự kiện toàn cục cho đơn giản,
    // không cần thêm thư viện quản lý state chỉ vì 1 con số nhỏ này.
    window.dispatchEvent(new CustomEvent("alerts-changed"));
    return result;
  },
  // Xác nhận NHIỀU cảnh báo cùng lúc (1 lần gọi API) rồi báo cho TopNav cập nhật số đếm đúng 1 lần.
  acknowledgeAlertsBulk: async (alertIds) => {
    const result = await request("/alerts/acknowledge-bulk", {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({ alert_ids: alertIds }),
    });
    window.dispatchEvent(new CustomEvent("alerts-changed"));
    return result;
  },

  // Nhập hàng — theo từng dòng trên phiếu
  listReceipts: (status) => request(`/receipts${status ? `?status=${status}` : ""}`),
  getLinesProgress: (receiptId) => request(`/receipts/${receiptId}/lines-progress`),

  // Tạo phiếu nhập BẰNG TAY (không quét ảnh) — dùng khi không có ảnh phiếu giấy
  createReceiptManual: (payload) =>
    request("/receipts/manual", {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify(payload),
    }),

  // Sửa thông tin chung của phiếu (không sửa dòng hàng ở đây)
  updateReceipt: (receiptId, payload) =>
    request(`/receipts/${receiptId}`, {
      method: "PUT",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify(payload),
    }),

  // Xoá hẳn 1 phiếu — backend tự chặn nếu đã có dòng nào được đếm rồi
  deleteReceipt: (receiptId) => request(`/receipts/${receiptId}`, { method: "DELETE" }),

  // Thêm 1 dòng hàng mới vào phiếu đã có
  addReceiptLine: (receiptId, payload) =>
    request(`/receipts/${receiptId}/lines`, {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify(payload),
    }),

  // Sửa 1 dòng hàng — backend tự chặn nếu dòng đó đã được đếm rồi
  updateReceiptLine: (receiptId, lineId, payload) =>
    request(`/receipts/${receiptId}/lines/${lineId}`, {
      method: "PUT",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify(payload),
    }),

  // Xoá 1 dòng hàng — backend tự chặn nếu dòng đó đã được đếm rồi
  deleteReceiptLine: (receiptId, lineId) =>
    request(`/receipts/${receiptId}/lines/${lineId}`, { method: "DELETE" }),

  // Quét phiếu nhập bằng ảnh chụp từ camera — backend chạy OCR (PaddleOCR +
  // VietOCR) ngay khi nhận ảnh, trả về phiếu đã tạo kèm các dòng hàng đã
  // trích xuất (tự động so khớp với danh mục sản phẩm nếu tên khớp đủ gần).
  uploadReceipt: async (imageFile, storeLocation) => {
    const form = new FormData();
    form.append("file", imageFile);
    const qs = storeLocation ? `?store_location=${encodeURIComponent(storeLocation)}` : "";
    const res = await fetch(`${API_BASE}/receipts/upload${qs}`, { method: "POST", body: form });
    if (!res.ok) {
      let detail = res.statusText;
      try {
        detail = (await res.json()).detail || detail;
      } catch {
        // ignore
      }
      throw new Error(typeof detail === "string" ? detail : JSON.stringify(detail));
    }
    return res.json();
  },

  startImport: (receiptLineItemId) =>
    request("/camera-sessions/start-import", {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({ receipt_line_item_id: receiptLineItemId }),
    }),

  // Xuất hàng — gõ tay số lượng dự kiến, chưa có phiếu xuất trước
  startExport: (productId, expectedQuantity) =>
    request("/camera-sessions/start-export", {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({ product_id: productId, expected_quantity: expectedQuantity }),
    }),

  // Quay video xong -> upload thẳng, backend tự đếm (YOLOv8+ByteTrack) rồi
  // tự đối chiếu luôn — chỉ 1 lần gọi, không cần round-trip riêng.
  // countOptions: { countConfig: "A"|"B"|"C"|"D"|"", lineAxis: "y"|"x", lineFrac: 0-1 } — cấu hình
  // đếm (Bảng 3.11b). countConfig rỗng = hành vi cũ (gửi "none"); không truyền countConfig =
  // backend dùng mặc định "D". conf = null -> không gửi, backend lấy conf theo cấu hình
  // (A 0.30, B/C/D 0.10) hoặc 0.5 với hành vi cũ.
  countVideo: async (sessionId, videoFile, thresholdPct = 0, conf = 0.5, countOptions = {}) => {
    const form = new FormData();
    form.append("file", videoFile);
    form.append("threshold_pct", String(thresholdPct));
    if (conf != null) form.append("conf", String(conf));
    if (countOptions.countConfig !== undefined) form.append("count_config", countOptions.countConfig || "none");
    if (countOptions.lineAxis) form.append("line_axis", countOptions.lineAxis);
    if (countOptions.lineFrac != null) form.append("line_frac", String(countOptions.lineFrac));
    const res = await fetch(`${API_BASE}/camera-sessions/${sessionId}/count-video`, {
      method: "POST",
      body: form,
    });
    if (!res.ok) {
      let detail = res.statusText;
      try {
        detail = (await res.json()).detail || detail;
      } catch {
        // ignore
      }
      throw new Error(typeof detail === "string" ? detail : JSON.stringify(detail));
    }
    const result = await res.json();
    // Đếm xong có thể sinh cảnh báo mới (lệch số / sắp hết hàng) -> báo TopNav cập nhật số đếm.
    window.dispatchEvent(new CustomEvent("alerts-changed"));
    return result;
  },

  // Nhập tay số lượng đã đếm — dùng khi số lượng ít, không cần quay video.
  // Gọi thẳng /stop với số đã đếm, cùng logic đối chiếu như count-video.
  // Đếm trực tiếp bằng camera (LiveCountingScreen) cũng kết thúc qua hàm này.
  stopManualCount: async (sessionId, countedQuantity, thresholdPct = 0) => {
    const result = await request(`/camera-sessions/${sessionId}/stop`, {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({ counted_quantity: countedQuantity, threshold_pct: thresholdPct }),
    });
    // Như countVideo: có thể sinh cảnh báo mới -> báo TopNav cập nhật số đếm.
    window.dispatchEvent(new CustomEvent("alerts-changed"));
    return result;
  },

  // Xử lý dòng đang lệch (needs_review) khi quay lại sau
  // confirmedQuantity: số đã kiểm thủ công khi ghi đè — tồn kho ghi theo số này.
  resolveSegment: async (sessionId, action, overrideNote, confirmedQuantity) => {
    const result = await request(`/camera-sessions/${sessionId}/resolve`, {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({ action, override_note: overrideNote, confirmed_quantity: confirmedQuantity }),
    });
    // Backend tự đóng cảnh báo lệch số của phiên này (xem acknowledgeAlert).
    window.dispatchEvent(new CustomEvent("alerts-changed"));
    return result;
  },

  // Lịch sử xuất kho — đọc lại InventoryTransaction đã có sẵn (xem
  // app/routers/inventory.py, endpoint export-history), không phải bảng mới.
  // limit: backend mặc định 1000, tối đa 5000 — trang Lịch sử xuất xin 5000 để không bị cắt cụt, nơi chỉ cần vài dòng gần nhất thì truyền số nhỏ.
  listExportHistory: (limit = 5000) => request(`/inventory/export-history?limit=${limit}`),

  // Chi tiết ĐÚNG 1 lượt xuất cụ thể (theo camera_session hoặc manual) —
  // dùng để in phiếu xuất kho ngay sau khi xuất xong, không cần API mới,
  // chỉ lọc lại đúng dữ liệu export-history đã có.
  getExportDetailsByReference: (referenceType, referenceId) =>
    request(`/inventory/export-history?reference_type=${referenceType}&reference_id=${referenceId}`),

  // Chatbot AI (mục 6.6) — gửi kèm history (lấy từ response trước) để
  // chatbot nhớ ngữ cảnh hội thoại; lần hỏi đầu tiên truyền history=null.
  chatbotAsk: (message, history) =>
    request("/chatbot/ask", {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({ message, history }),
    }),
};

export { API_BASE };