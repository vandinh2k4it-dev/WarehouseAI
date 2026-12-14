import { NavLink, useLocation } from "react-router-dom";
import { useEffect, useState } from "react";
import { api } from "../api";
import ThemeToggle from "./ThemeToggle";

const TABS = [
  { to: "/", label: "Tổng quan", icon: "📊", match: (p) => p === "/" },
  { to: "/products", label: "Sản phẩm", icon: "📦", match: (p) => p.startsWith("/products") },
  { to: "/import", label: "Nhập kho", icon: "⬇️", match: (p) => p.startsWith("/import") },
  { to: "/export", label: "Xuất kho", icon: "⬆️", match: (p) => p.startsWith("/export") },
  { to: "/chatbot", label: "Trợ lý AI", icon: "🤖", match: (p) => p.startsWith("/chatbot") },
  { to: "/alerts", label: "Cảnh báo", icon: "⚠️", match: (p) => p.startsWith("/alerts") },
];

export default function TopNav() {
  const location = useLocation();
  const [connStatus, setConnStatus] = useState("checking");
  const [openAlertCount, setOpenAlertCount] = useState(null);

  useEffect(() => {
    api
      .health()
      .then(() => setConnStatus("ok"))
      .catch(() => setConnStatus("bad"));
    // Cập nhật lại số đếm ngay khi có nơi khác vừa xác nhận / tạo cảnh báo
    // (xem ghi chú trong api.js — acknowledgeAlert, countVideo, stopManualCount… phát sự kiện này).
    window.addEventListener("alerts-changed", loadAlertCount);

    // Cảnh báo còn có thể do THIẾT BỊ KHÁC tạo ra (vd điện thoại đếm hàng trong lúc
    // máy tính đang mở app) — không có sự kiện nào báo về máy này, nên tự tải lại
    // khi quay lại tab/app và định kỳ mỗi 60 giây.
    const onVisible = () => {
      if (document.visibilityState === "visible") loadAlertCount();
    };
    document.addEventListener("visibilitychange", onVisible);
    const timer = setInterval(() => {
      if (document.visibilityState === "visible") loadAlertCount();
    }, 60000);

    return () => {
      window.removeEventListener("alerts-changed", loadAlertCount);
      document.removeEventListener("visibilitychange", onVisible);
      clearInterval(timer);
    };
  }, []);

  // Mỗi lần chuyển trang cũng tải lại số — để số trên tab luôn khớp với trang
  // Cảnh báo (trang đó tự tải danh sách mới mỗi lần mở).
  useEffect(() => {
    loadAlertCount();
  }, [location.pathname]);

  function loadAlertCount() {
    api
      .listAlerts("open")
      .then((data) => setOpenAlertCount(data.length))
      .catch(() => {});
  }

  return (
    <header className="topnav">
      <div className="topnav-top">
        <div className="topnav-title">
          <img src="/icon-192.png" alt="Warehouse" className="topnav-logo" />
          <div>
            <div className="topnav-h1">Warehouse</div>
            <div className="conn">
              <span className={`dot ${connStatus === "ok" ? "ok" : connStatus === "bad" ? "bad" : ""}`} />
              <span>
                {connStatus === "checking" && "Đang kết nối…"}
                {connStatus === "ok" && "Đã kết nối tới backend"}
                {connStatus === "bad" && "Không kết nối được API"}
              </span>
            </div>
          </div>
          <ThemeToggle />
        </div>
      </div>

      <nav className="topnav-tabs">
        {TABS.map((tab) => (
          <NavLink key={tab.to} to={tab.to} className={`topnav-tab${tab.match(location.pathname) ? " active" : ""}`}>
            <span className="topnav-tab-icon">{tab.icon}</span>
            <span className="topnav-tab-label">{tab.label}</span>
            {tab.to === "/alerts" && openAlertCount != null && openAlertCount > 0 && (
              <span className="topnav-badge">{openAlertCount}</span>
            )}
          </NavLink>
        ))}
      </nav>
    </header>
  );
}
