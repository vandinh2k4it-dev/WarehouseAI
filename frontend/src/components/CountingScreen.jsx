import { useState, useRef, useEffect } from "react";
import { api, API_BASE } from "../api";
import { useToast } from "./Toast";
import LiveCountingScreen from "./LiveCountingScreen";
import PrintExportReceipt from "./PrintExportReceipt";
import DateCheckBanner from "./DateCheckBanner";

// Màn hình đếm dùng chung cho cả nhập và xuất — nhận session đã tạo sẵn
// (từ start-import hoặc start-export). Có 3 cách đối chiếu:
// (1) Trực tiếp — mở thẳng camera, vẽ khung hộp nhận diện đè lên video theo
//     thời gian thực, số đếm tăng dần ngay khi thấy (LiveCountingScreen.jsx).
// (2) Quay video — quay xong mới gửi lên 1 lần, backend xử lý xong mới ra
//     số (không có phản hồi trực quan lúc quay, nhưng đáng tin cậy hơn nếu
//     mạng yếu vì chỉ cần gửi đúng 1 lần).
// (3) Nhập tay — gõ thẳng số đã đếm được, dùng khi số lượng ít.

// Cấu hình đếm ở chế độ Quay video — khớp COUNT_PRESETS trong backend/camera/count_pipeline.py
// (Bảng 3.11b). Mỗi cấu hình A–D mang trọn bộ conf + tham số ByteTrack + cách tính số đếm;
// key "" = mặc định (hành vi cũ: conf theo thanh trượt, tracker carton_bytetrack.yaml, đếm số ID).
const COUNT_CONFIGS = [
  { key: "", label: "Hành vi cũ", conf: null, hint: "Như trước đây: độ nhạy theo thanh trượt, đếm mỗi mã theo dõi (track ID) là 1 thùng." },
  { key: "A", label: "Ban đầu", conf: 0.3, hint: "Cấu hình ban đầu (conf 0,30; high 0,25; low 0,10; new 0,25; match 0,7) — để đối chiếu." },
  { key: "B", label: "ByteTrack đã sửa", conf: 0.1, hint: "conf 0,10; high 0,50; low 0,10; new 0,60; match 0,8 — sửa ba điểm bất hợp lý của ByteTrack." },
  { key: "C", label: "B + L_min", conf: 0.1, hint: "Như B, và loại ID tồn tại ngắn hơn ⌈0,5 · fps⌉ khung — giảm đếm thừa do ID ngắn." },
  { key: "D", label: "C + vạch ảo", conf: 0.1, hint: "Như C, và chỉ đếm khi tâm thùng đi qua vạch ảo." },
];
const LINE_AXES = [
  { key: "y", label: "Vạch ngang (thùng đi lên/xuống)" },
  { key: "x", label: "Vạch dọc (thùng đi trái/phải)" },
];

export default function CountingScreen({ session, expectedQuantity, label, onDone, onCancel }) {
  const [mode, setMode] = useState("live"); // live | video | manual
  const [status, setStatus] = useState("idle"); // idle | uploading | done | error
  const [manualQty, setManualQty] = useState("");
  const [result, setResult] = useState(null);
  const [errorMsg, setErrorMsg] = useState("");
  const inputRef = useRef(null);
  const [videoConf, setVideoConf] = useState(0.5); // độ nhạy phát hiện cho chế độ Quay video — khớp mặc định 0.5 bên backend
  // Cấu hình đếm cho chế độ Quay video — "" = mặc định (hành vi cũ); vạch ảo mặc định: DỌC ở 50% chiều ngang (Bảng 3.11b).
  const [countConfig, setCountConfig] = useState("D");
  const [lineAxis, setLineAxis] = useState("x");
  const [lineFrac, setLineFrac] = useState(0.5);
  const presetConf = COUNT_CONFIGS.find((c) => c.key === countConfig)?.conf ?? null; // conf cố định của cấu hình A–D
  const [showPrintReceipt, setShowPrintReceipt] = useState(false);
  const [elapsedSec, setElapsedSec] = useState(0); // đồng hồ chạy lúc đang chờ tải lên & đếm
  const [totalSec, setTotalSec] = useState(null); // tổng thời gian chờ (tải lên + xử lý), đo phía trình duyệt
  const startedAtRef = useRef(0);
  const showToast = useToast();

  useEffect(() => {
    if (status !== "uploading") return;
    const timer = setInterval(() => {
      setElapsedSec((performance.now() - startedAtRef.current) / 1000);
    }, 100);
    return () => clearInterval(timer);
  }, [status]);

  function startTiming() {
    startedAtRef.current = performance.now();
    setElapsedSec(0);
    setTotalSec(null);
  }

  function stopTiming() {
    setTotalSec((performance.now() - startedAtRef.current) / 1000);
  }

  async function handleFileSelected(e) {
    const file = e.target.files?.[0];
    if (!file || !session) return;

    startTiming();
    setStatus("uploading");
    setErrorMsg("");
    try {
      // Chọn cấu hình A–D: không gửi conf để backend dùng đúng conf của cấu hình đó.
      const res = await api.countVideo(session.id, file, 0, countConfig ? null : videoConf, { countConfig, lineAxis, lineFrac });
      stopTiming();
      setResult(res);
      setStatus("done");
    } catch (err) {
      const msg = err.message || String(err);
      setErrorMsg(msg);
      showToast(msg, "error");
      setStatus("error");
    }
  }

  async function submitManual() {
    const qty = parseInt(manualQty, 10);
    if (Number.isNaN(qty) || qty < 0) {
      setErrorMsg("Nhập đúng số lượng đã đếm được (số nguyên, từ 0 trở lên)");
      setStatus("error");
      return;
    }
    setStatus("uploading");
    setErrorMsg("");
    try {
      const res = await api.stopManualCount(session.id, qty);
      setResult(res);
      setStatus("done");
    } catch (err) {
      const msg = err.message || String(err);
      setErrorMsg(msg);
      showToast(msg, "error");
      setStatus("error");
    }
  }

  function retry() {
    setStatus("idle");
    setErrorMsg("");
    if (inputRef.current) inputRef.current.value = "";
  }

  function handleLiveDone(liveResult) {
    setResult(liveResult);
    setStatus("done");
  }

  const matched = result?.session?.status === "completed";

  // Chế độ Trực tiếp có màn hình riêng hoàn toàn (video + overlay full màn
  // hình) — chỉ hiện khi đang ở bước chọn/đang đếm, chuyển sang khối kết
  // quả chung phía dưới khi xong (dùng chung UI kết quả với 2 chế độ kia).
  if (mode === "live" && status === "idle") {
    return (
      <div className="countStage">
        <div className="chips" style={{ justifyContent: "center" }}>
          <button className="chip active">🔴 Trực tiếp</button>
          <button className="chip" onClick={() => setMode("video")}>
            🎥 Quay video
          </button>
          <button className="chip" onClick={() => setMode("manual")}>
            ✍️ Nhập tay
          </button>
        </div>
        <LiveCountingScreen
          session={session}
          expectedQuantity={expectedQuantity}
          label={label}
          onCancel={onCancel}
          onDone={handleLiveDone}
        />
      </div>
    );
  }

  return (
    <div className="countStage">
      <div className="countStage-target">
        Cần khớp <span className="mono">{expectedQuantity}</span>
      </div>
      <div className="countStage-name">{label}</div>

      {status === "idle" && (
        <>
          <div className="chips" style={{ justifyContent: "center" }}>
            <button className={`chip${mode === "live" ? " active" : ""}`} onClick={() => setMode("live")}>
              🔴 Trực tiếp
            </button>
            <button className={`chip${mode === "video" ? " active" : ""}`} onClick={() => setMode("video")}>
              🎥 Quay video
            </button>
            <button className={`chip${mode === "manual" ? " active" : ""}`} onClick={() => setMode("manual")}>
              ✍️ Nhập tay
            </button>
          </div>

          {mode === "video" ? (
            <>
              <div className="confSlider">
                <div className="confSlider-row">
                  <span>Độ nhạy phát hiện</span>
                  <span className="mono">{(presetConf ?? videoConf).toFixed(2)}</span>
                </div>
                <input
                  type="range"
                  min="0.1"
                  max="0.8"
                  step="0.05"
                  value={presetConf ?? videoConf}
                  disabled={presetConf != null}
                  aria-label="Độ nhạy phát hiện"
                  onChange={(e) => setVideoConf(parseFloat(e.target.value))}
                />
                <div className="confSlider-hint">
                  {presetConf != null
                    ? `Đang khoá theo cấu hình ${countConfig} (conf ${presetConf.toFixed(2)}). Chọn "Hành vi cũ" để tự chỉnh.`
                    : "Kéo trái nếu model đang BỎ SÓT nhiều thùng — kéo phải nếu đang NHẬN NHẦM tường/tủ máy/vật khác thành thùng (thường nhận nhầm có độ tin cậy thấp hơn thùng thật, tăng ngưỡng giúp lọc bớt nhưng không loại được hết mọi trường hợp)."}
                </div>
              </div>
              <div className="confSlider">
                <div className="confSlider-row">
                  <span>Cấu hình đếm</span>
                  <span className="mono">{countConfig || "Hành vi cũ"}</span>
                </div>
                <div className="chips" role="radiogroup" aria-label="Cấu hình đếm">
                  {COUNT_CONFIGS.map((c) => (
                    <button
                      key={c.key}
                      type="button"
                      role="radio"
                      aria-checked={countConfig === c.key}
                      className={`chip${countConfig === c.key ? " active" : ""}`}
                      onClick={() => setCountConfig(c.key)}
                    >
                      {c.key || c.label}
                    </button>
                  ))}
                </div>
                <div className="confSlider-hint">
                  {(() => {
                    const c = COUNT_CONFIGS.find((x) => x.key === countConfig);
                    return c.key ? `${c.key} · ${c.label}: ${c.hint}` : c.hint;
                  })()}
                </div>
                {countConfig === "D" && (
                  <>
                    <div className="chips" role="radiogroup" aria-label="Hướng vạch ảo">
                      {LINE_AXES.map((a) => (
                        <button
                          key={a.key}
                          type="button"
                          role="radio"
                          aria-checked={lineAxis === a.key}
                          className={`chip${lineAxis === a.key ? " active" : ""}`}
                          onClick={() => setLineAxis(a.key)}
                        >
                          {a.label}
                        </button>
                      ))}
                    </div>
                    <div className="confSlider-row">
                      <span>Vị trí vạch {lineAxis === "y" ? "(tính từ trên xuống)" : "(tính từ trái sang)"}</span>
                      <span className="mono">{Math.round(lineFrac * 100)}%</span>
                    </div>
                    <input
                      type="range"
                      min="0.1"
                      max="0.9"
                      step="0.05"
                      value={lineFrac}
                      aria-label="Vị trí vạch ảo"
                      onChange={(e) => setLineFrac(parseFloat(e.target.value))}
                    />
                  </>
                )}
              </div>
              <div className="scanBtnRow">
                <label className="camBtn">
                  🎥 Quay video mới
                  <input
                    type="file"
                    accept="video/*"
                    capture="environment"
                    onChange={handleFileSelected}
                    style={{ display: "none" }}
                  />
                </label>
                <label className="camBtn secondary">
                  📁 Chọn video có sẵn
                  <input
                    ref={inputRef}
                    type="file"
                    accept="video/*"
                    onChange={handleFileSelected}
                    style={{ display: "none" }}
                  />
                </label>
              </div>
            </>
          ) : (
            <>
              <input
                type="number"
                inputMode="numeric"
                placeholder="Số lượng đã đếm được"
                value={manualQty}
                onChange={(e) => setManualQty(e.target.value)}
                autoFocus
              />
              <button className="primary" onClick={submitManual}>
                Xác nhận số đã đếm
              </button>
            </>
          )}

          <button className="ghost" onClick={onCancel}>
            Huỷ, quay lại danh sách
          </button>
        </>
      )}

      {status === "uploading" && (
        <>
          <div className="spinner" />
          <div className="empty">
            {mode === "video"
              ? "Đang tải video lên & đếm — có thể mất chút thời gian…"
              : "Đang gửi & đối chiếu…"}
          </div>
          {mode === "video" && <div className="countTimer mono">⏱ {formatSeconds(elapsedSec)}</div>}
        </>
      )}

      {status === "error" && (
        <>
          <div className="empty" style={{ color: "var(--danger)" }}>
            Lỗi: {errorMsg}
          </div>
          <button className="ghost" onClick={retry}>
            Thử lại
          </button>
        </>
      )}

      {status === "done" && result && (
        <>
          <div className={`resultBox ${matched ? "ok" : "warn"}`}>
            <div className="resultBox-title">{matched ? "✅ Khớp" : "⚠️ Lệch — cần kiểm tra sau"}</div>
            <div className="resultBox-num mono">
              Đã đếm: {result.session.counted_quantity} / cần {expectedQuantity}
            </div>
            <div className="resultBox-msg">{result.message}</div>
            {result.inference_seconds != null && (
              <div className="resultBox-timing">
                ⏱ Mô hình đếm: <span className="mono">{formatSeconds(result.inference_seconds)}</span>
                {result.total_frames ? (
                  <>
                    {" "}
                    ({result.total_frames} khung hình ·{" "}
                    {(result.total_frames / Math.max(result.inference_seconds, 0.001)).toFixed(1)} FPS)
                  </>
                ) : null}
                <br />
                Xử lý trên server: <span className="mono">{formatSeconds(result.processing_seconds)}</span>
                {totalSec != null && (
                  <>
                    {" · "}Tổng (gồm tải lên): <span className="mono">{formatSeconds(totalSec)}</span>
                  </>
                )}
              </div>
            )}
          </div>

          <DateCheckBanner check={result.date_check} />

          {result.annotated_video_url && (
            <div className="annotatedVideo">
              <div className="annotatedVideo-label">🎬 Video đã nhận diện — xem lại khung hộp AI vẽ ra</div>
              <video
                src={`${API_BASE}${result.annotated_video_url}`}
                controls
                playsInline
                className="annotatedVideo-player"
              />
            </div>
          )}

          {result.session.direction === "export" && matched && (
            <button className="ghost" onClick={() => setShowPrintReceipt(true)}>
              🖨️ In phiếu xuất kho
            </button>
          )}

          <button className="primary" onClick={() => onDone(result)}>
            Xong — chọn loại tiếp theo
          </button>
        </>
      )}

      {showPrintReceipt && (
        <PrintExportReceipt
          session={result.session}
          productLabel={label}
          expectedQuantity={expectedQuantity}
          onClose={() => setShowPrintReceipt(false)}
        />
      )}
    </div>
  );
}
// 75.3 -> "1 phút 15.3 giây", 8.24 -> "8.2 giây"
function formatSeconds(sec) {
  if (sec == null) return "—";
  if (sec < 60) return `${sec.toFixed(1)} giây`;
  const m = Math.floor(sec / 60);
  return `${m} phút ${(sec - m * 60).toFixed(1)} giây`;
}
