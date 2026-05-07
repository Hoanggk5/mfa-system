import { useState, useEffect } from "react";
import axios from "axios"; // Đảm bảo bạn đã cài axios (npm install axios)
import axiosClient from "../utils/axiosClient";
import LoginLogsPage from "./LoginLogsPage";
// ─── DATA ────────────────────────────────────────────────────────────────────
const ANOMALIES = [
  {
    time: "08:42:31",
    desc: "pham.thi.d · IP mới · 3h sáng · Quốc gia lạ",
    score: 0.91,
    level: "Cao",
  },
  {
    time: "07:15:04",
    desc: "hoang.van.e · Thiết bị mới · IP lạ",
    score: 0.58,
    level: "TB",
  },
  {
    time: "06:00:12",
    desc: "nguyen.van.a · IP khác tỉnh · 720h không đăng nhập",
    score: 0.72,
    level: "Cao",
  },
  {
    time: "05:30:00",
    desc: "le.van.c · Đăng nhập lúc 5h30 sáng",
    score: 0.45,
    level: "TB",
  },
];

const USERS = [
  {
    name: "Nguyễn Văn A",
    email: "nguyen.van.a@email.com",
    role: "USER",
    mfa: "TOTP",
    risk: 0.12,
    status: "Hoạt động",
    lastLogin: "15 phút trước",
  },
  {
    name: "Trần Thị B",
    email: "tran.thi.b@email.com",
    role: "MANAGER",
    mfa: "TOTP",
    risk: 0.07,
    status: "Hoạt động",
    lastLogin: "2 giờ trước",
  },
  {
    name: "Phạm Thị D",
    email: "pham.thi.d@email.com",
    role: "USER",
    mfa: "Email",
    risk: 0.79,
    status: "Đáng ngờ",
    lastLogin: "1 giờ trước",
  },
  {
    name: "Lê Đức G",
    email: "le.duc.g@email.com",
    role: "USER",
    mfa: "Chưa bật",
    risk: null,
    status: "Bị khóa",
    lastLogin: "3 ngày trước",
  },
  {
    name: "Vũ Thị F",
    email: "vu.thi.f@email.com",
    role: "USER",
    mfa: "TOTP",
    risk: 0.05,
    status: "Hoạt động",
    lastLogin: "30 phút trước",
  },
];

const LINE_POINTS = [
  [0, 55],
  [80, 45],
  [160, 30],
  [240, 25],
  [320, 35],
  [400, 28],
  [480, 32],
];
const LABELS = ["T9", "T10", "T11", "T12", "T13", "T14", "T15"];

// ─── HELPERS ─────────────────────────────────────────────────────────────────
const scoreColor = (s) =>
  s >= 0.65 ? "#ef4444" : s >= 0.4 ? "#f59e0b" : "#22c55e";
const riskClass = (s) =>
  s >= 0.65 ? "#ef4444" : s >= 0.4 ? "#f59e0b" : "#22c55e";

const polyline = LINE_POINTS.map((p) => p.join(",")).join(" ");
const areaPath =
  `M${LINE_POINTS[0][0]},${LINE_POINTS[0][1]} ` +
  LINE_POINTS.slice(1)
    .map((p) => `L${p[0]},${p[1]}`)
    .join(" ") +
  ` L${LINE_POINTS[LINE_POINTS.length - 1][0]},72 L${LINE_POINTS[0][0]},72 Z`;

// ─── STYLE TOKENS ────────────────────────────────────────────────────────────
const S = {
  app: {
    display: "flex",
    minHeight: "100vh",
    fontFamily: "'Be Vietnam Pro', sans-serif",
    background: "#f4f6fb",
    color: "#1a1d2e",
    fontSize: 13,
  },
  sidebar: {
    width: 220,
    background: "#fff",
    borderRight: "1px solid #eaecf3",
    display: "flex",
    flexDirection: "column",
    flexShrink: 0,
    position: "sticky",
    top: 0,
    height: "100vh",
  },
  logo: {
    display: "flex",
    alignItems: "center",
    gap: 8,
    padding: "18px 20px 14px",
    borderBottom: "1px solid #eaecf3",
  },
  logoIcon: {
    width: 32,
    height: 32,
    background: "#e53935",
    borderRadius: 8,
    display: "flex",
    alignItems: "center",
    justifyContent: "center",
    color: "#fff",
    fontSize: 15,
    fontWeight: 800,
  },
  logoText: { fontWeight: 800, fontSize: 15, letterSpacing: -0.3 },
  sectionLabel: {
    fontSize: 10,
    fontWeight: 700,
    color: "#7b8aa0",
    letterSpacing: 0.8,
    textTransform: "uppercase",
    padding: "16px 20px 6px",
  },
  navItem: (active) => ({
    display: "flex",
    alignItems: "center",
    gap: 10,
    padding: "9px 20px",
    cursor: "pointer",
    color: active ? "#e53935" : "#7b8aa0",
    fontWeight: active ? 600 : 500,
    background: active ? "#fff5f5" : "transparent",
    fontSize: 13,
  }),
  navBadge: {
    marginLeft: "auto",
    background: "#e53935",
    color: "#fff",
    borderRadius: 10,
    padding: "1px 7px",
    fontSize: 11,
    fontWeight: 700,
  },
  sidebarFooter: {
    marginTop: "auto",
    padding: "14px 16px",
    borderTop: "1px solid #eaecf3",
    display: "flex",
    alignItems: "center",
    gap: 10,
  },
  avatar: {
    width: 32,
    height: 32,
    borderRadius: "50%",
    background: "#e53935",
    color: "#fff",
    display: "flex",
    alignItems: "center",
    justifyContent: "center",
    fontWeight: 700,
    fontSize: 13,
    flexShrink: 0,
  },
  main: { flex: 1, padding: "28px 32px", overflowY: "auto" },
  pageTitle: { fontSize: 22, fontWeight: 800, letterSpacing: -0.5 },
  pageSub: {
    fontSize: 12,
    color: "#7b8aa0",
    marginTop: 4,
    display: "flex",
    alignItems: "center",
    gap: 6,
  },
  onlineDot: {
    width: 7,
    height: 7,
    borderRadius: "50%",
    background: "#22c55e",
    display: "inline-block",
  },
  card: {
    background: "#fff",
    borderRadius: 14,
    border: "1px solid #eaecf3",
    padding: "18px 20px",
  },
  statsRow: {
    display: "grid",
    gridTemplateColumns: "repeat(4,1fr)",
    gap: 16,
    marginBottom: 20,
  },
  chartsRow: {
    display: "grid",
    gridTemplateColumns: "1fr 380px",
    gap: 16,
    marginBottom: 20,
  },
  chartTitle: {
    fontWeight: 700,
    fontSize: 14,
    marginBottom: 16,
    display: "flex",
    alignItems: "center",
    gap: 6,
  },
};

// ─── BADGE COMPONENTS ────────────────────────────────────────────────────────
const RoleBadge = ({ role }) => {
  const map = {
    USER: { bg: "#eff6ff", color: "#2563eb" },
    MANAGER: { bg: "#f0fdf4", color: "#16a34a" },
    ADMIN: { bg: "#fef2f2", color: "#e53935" },
  };
  const s = map[role] || map.USER;
  return (
    <span
      style={{
        background: s.bg,
        color: s.color,
        borderRadius: 20,
        padding: "2px 9px",
        fontSize: 11,
        fontWeight: 700,
      }}
    >
      {role}
    </span>
  );
};

const MFABadge = ({ mfa }) => {
  const map = {
    TOTP: { bg: "#f0fdf4", color: "#16a34a", label: "TOTP ✓" },
    Email: { bg: "#eff6ff", color: "#2563eb", label: "Email" },
    "Chưa bật": { bg: "#fff7ed", color: "#c2410c", label: "Chưa bật" },
  };
  const s = map[mfa] || map["Chưa bật"];
  return (
    <span
      style={{
        background: s.bg,
        color: s.color,
        borderRadius: 20,
        padding: "2px 9px",
        fontSize: 11,
        fontWeight: 600,
      }}
    >
      {s.label}
    </span>
  );
};

const StatusBadge = ({ status }) => {
  const map = {
    "Hoạt động": "#22c55e",
    "Đáng ngờ": "#f59e0b",
    "Bị khóa": "#9ca3af",
  };
  const c = map[status] || "#9ca3af";
  return (
    <span style={{ display: "flex", alignItems: "center", gap: 5 }}>
      <span
        style={{
          width: 7,
          height: 7,
          borderRadius: "50%",
          background: c,
          display: "inline-block",
        }}
      />
      <span
        style={{
          color:
            status === "Đáng ngờ"
              ? "#f59e0b"
              : status === "Bị khóa"
                ? "#9ca3af"
                : "#1a1d2e",
        }}
      >
        {status}
      </span>
    </span>
  );
};

// ─── PAGE 1: DASHBOARD ────────────────────────────────────────────────────────
function DashboardPage() {
  const [statsData, setStatsData] = useState({
    totalUsers: 0,
    newUsersThisWeek: 0,
    mfaRate: 0,
    mfaDisabledCount: 0,
    warningsToday: 0,
    warningIncrease: 0,
    lockedAccounts: 0,
    lowRiskCount: 0,
    mediumRiskCount: 0,
    highRiskCount: 0,
    loginTrends: [0, 0, 0, 0, 0, 0, 0],
    loginLabels: ["", "", "", "", "", "", ""],
  });

  const [isLoading, setIsLoading] = useState(true);

  // 2. Gọi API khi Component được render lần đầu
  useEffect(() => {
    const fetchStats = async () => {
      try {
        // Nhớ thay đổi domain nếu Backend của bạn chạy port khác
        const response = await axiosClient.get("/api/admin/dashboard/stats");
        setStatsData((prev) => ({ ...prev, ...response.data }));
        setIsLoading(false);
      } catch (error) {
        console.error("Lỗi khi tải dữ liệu Dashboard:", error);
        setIsLoading(false);
      }
    };

    fetchStats();
  }, []);

  // 3. Khai báo mảng cấu hình Card, sử dụng dữ liệu từ State
  const statCards = [
    {
      icon: "👤",
      value: statsData.totalUsers.toString(),
      label: "Tổng người dùng",
      sub: `↑ +${statsData.newUsersThisWeek} tuần này`,
      subColor: "#22c55e",
    },
    {
      icon: "🔑",
      value: `${statsData.mfaRate}%`,
      label: "Tỷ lệ bật MFA",
      sub: `${statsData.mfaDisabledCount} user chưa bật`,
      subColor: statsData.mfaDisabledCount > 10 ? "#ef4444" : "#f59e0b", // Đổi màu tự động nếu nhiều người chưa bật
      badge: statsData.mfaRate >= 90 ? "Tốt" : "Thấp",
      badgeColor: statsData.mfaRate >= 90 ? "#22c55e" : "#ef4444",
      badgeBg: statsData.mfaRate >= 90 ? "#f0fdf4" : "#fef2f2",
    },
    {
      icon: "⚠️",
      value: statsData.warningsToday.toString(),
      label: "Cảnh báo hôm nay",
      sub: `↑ +${statsData.warningIncrease} so với hôm qua`,
      subColor: "#f59e0b",
      valueColor: statsData.warningsToday > 0 ? "#f59e0b" : "#1a1d2e",
      badge: statsData.warningsToday > 0 ? "Cần xử lý" : "An toàn",
      badgeColor: statsData.warningsToday > 0 ? "#f59e0b" : "#22c55e",
      badgeBg: statsData.warningsToday > 0 ? "#fffbeb" : "#f0fdf4",
    },
    {
      icon: "🚫",
      value: statsData.lockedAccounts.toString(),
      label: "Tài khoản bị khóa",
      sub: "Cần admin xem xét",
      subColor: "#ef4444",
      valueColor: statsData.lockedAccounts > 0 ? "#ef4444" : "#1a1d2e",
    },
  ];

  // 1. CHUẨN BỊ DỮ LIỆU ĐỘNG CHO BIỂU ĐỒ TỪ API
  const totalLogins =
    statsData.lowRiskCount +
    statsData.mediumRiskCount +
    statsData.highRiskCount;

  const getPct = (count) =>
    totalLogins === 0 ? 0 : (count / totalLogins) * 100;
  const lowPct = getPct(statsData.lowRiskCount);
  const medPct = getPct(statsData.mediumRiskCount);
  const highPct = getPct(statsData.highRiskCount);

  // Tính chu vi và độ dài các nét SVG
  const C = 2 * Math.PI * 40;
  const lowLen = (lowPct / 100) * C;
  const medLen = (medPct / 100) * C;
  const highLen = (highPct / 100) * C;

  // --- LOGIC TÍNH TOÁN BIỂU ĐỒ LINE CHART 7 NGÀY ---
  const { loginTrends, loginLabels } = statsData;

  // Tìm ngày có lượt đăng nhập cao nhất để chia tỷ lệ chiều cao (tối thiểu là 10 để đồ thị không bị bẹp)
  const maxTrend = Math.max(...loginTrends, 10);

  // Tính tọa độ [X, Y] cho 7 điểm
  const dynamicLinePoints = loginTrends.map((val, i) => {
    const x = (i / 6) * 460 + 20; // Chia đều chiều ngang (từ pixel 20 đến 480)
    const y = 60 - (val / maxTrend) * 50; // Tính chiều cao (dao động từ pixel 10 đến 60)
    return [x, y];
  });

  // Nối các điểm thành thuộc tính points cho thẻ <polyline>
  const dynamicPolyline = dynamicLinePoints.map((p) => p.join(",")).join(" ");

  // Tính toán vùng màu gradient đổ bóng bên dưới đường line
  const dynamicAreaPath = `M 20,80 ${dynamicLinePoints.map((p) => `L ${p[0]},${p[1]}`).join(" ")} L 480,80 Z`;

  const chartData = [
    {
      label: "Thấp < 40",
      pct: lowPct,
      count: statsData.lowRiskCount,
      color: "#22c55e",
      len: lowLen,
      offset: 0,
    },
    {
      label: "Trung bình 40–64",
      pct: medPct,
      count: statsData.mediumRiskCount,
      color: "#f59e0b",
      len: medLen,
      offset: -lowLen,
    },
    {
      label: "Cao >= 65",
      pct: highPct,
      count: statsData.highRiskCount,
      color: "#ef4444",
      len: highLen,
      offset: -(lowLen + medLen),
    },
  ];

  return (
    <div>
      <div style={{ marginBottom: 24 }}>
        <div style={S.pageTitle}>Admin Dashboard</div>
        <div style={S.pageSub}>
          Tổng quan hệ thống &nbsp;·&nbsp; localhost:8080 &nbsp;·&nbsp; Data:
          <span style={S.onlineDot} />
          <span
            style={{
              color: isLoading ? "#f59e0b" : "#22c55e",
              fontWeight: 600,
            }}
          >
            {isLoading ? "Đang đồng bộ..." : "Đã đồng bộ"}
          </span>
        </div>
      </div>

      {/* STAT CARDS */}
      <div style={S.statsRow}>
        {statCards.map((c, i) => (
          <div key={i} style={{ ...S.card, position: "relative" }}>
            {c.badge && (
              <span
                style={{
                  position: "absolute",
                  top: 12,
                  right: 12,
                  fontSize: 10,
                  fontWeight: 700,
                  borderRadius: 20,
                  padding: "2px 8px",
                  background: c.badgeBg,
                  color: c.badgeColor,
                }}
              >
                {c.badge}
              </span>
            )}
            <div style={{ fontSize: 20, marginBottom: 8 }}>{c.icon}</div>
            <div
              style={{
                fontSize: 28,
                fontWeight: 800,
                letterSpacing: -1,
                color: c.valueColor || "#1a1d2e",
              }}
            >
              {isLoading ? "..." : c.value}
            </div>
            <div style={{ color: "#7b8aa0", fontSize: 12, marginTop: 2 }}>
              {c.label}
            </div>
            <div
              style={{
                fontSize: 11,
                marginTop: 6,
                fontWeight: 600,
                color: c.subColor,
              }}
            >
              {isLoading ? "Đang tải..." : c.sub}
            </div>
          </div>
        ))}
      </div>

      {/* CHARTS ROW */}
      <div style={S.chartsRow}>
        {/* Line chart */}
        <div style={S.card}>
          <div
            style={{
              ...S.chartTitle,
              display: "flex",
              justifyContent: "space-between",
            }}
          >
            <span>📈 Đăng nhập 7 ngày qua</span>
            <span style={{ fontSize: 12, fontWeight: 500, color: "#7b8aa0" }}>
              Tổng:{" "}
              <strong style={{ color: "#1a1d2e" }}>
                {loginTrends.reduce((a, b) => a + b, 0)}
              </strong>{" "}
              lượt
            </span>
          </div>
          {/* Tăng height và viewBox để đồ thị thoáng hơn, chữ không bị cắt lẹm */}
          <svg
            viewBox="0 0 500 110"
            style={{ width: "100%", height: 110, overflow: "visible" }}
          >
            <defs>
              <linearGradient id="lg" x1="0" y1="0" x2="0" y2="1">
                <stop offset="0%" stopColor="#3b82f6" stopOpacity="0.25" />
                <stop offset="100%" stopColor="#3b82f6" stopOpacity="0" />
              </linearGradient>
            </defs>

            {/* Đường gióng ngang đáy (Baseline) */}
            <line
              x1="20"
              y1="80"
              x2="480"
              y2="80"
              stroke="#eaecf3"
              strokeWidth="1"
            />

            {/* Đổ bóng Gradient bên dưới */}
            <path
              d={dynamicAreaPath}
              fill="url(#lg)"
              style={{ transition: "all 1s ease" }}
            />

            {/* Đường dây nối Line Chart */}
            <polyline
              points={dynamicPolyline}
              fill="none"
              stroke="#3b82f6"
              strokeWidth="3"
              strokeLinecap="round"
              strokeLinejoin="round"
              style={{ transition: "all 1s ease" }}
            />

            {/* Các điểm chấm tròn, Nhãn ngày và CON SỐ */}
            {dynamicLinePoints.map(([x, y], i) => (
              <g key={i} style={{ transition: "all 1s ease" }}>
                {/* Đường gióng dọc nét đứt nhấn mạnh ngày hiện tại */}
                {i === loginTrends.length - 1 && (
                  <line
                    x1={x}
                    y1={y}
                    x2={x}
                    y2="80"
                    stroke="#3b82f6"
                    strokeWidth="1"
                    strokeDasharray="3 3"
                  />
                )}

                {/* Dấu chấm tròn (To hơn cho điểm cuối) */}
                <circle
                  cx={x}
                  cy={y}
                  r={i === loginTrends.length - 1 ? "5" : "4"}
                  fill="#fff"
                  stroke="#3b82f6"
                  strokeWidth="2.5"
                  style={{ transition: "all 1s ease" }}
                />

                {/* 1. THÊM MỚI: Hiển thị con số ngay trên đỉnh dấu chấm */}
                {/* Khung nền nhãn con số (Pill background) */}
                <rect
                  x={x - 14}
                  y={y - 25}
                  width="28"
                  height="16"
                  rx="4"
                  fill={i === loginTrends.length - 1 ? "#3b82f6" : "#f0f2f7"}
                />

                {/* Hiển thị con số */}
                <text
                  x={x}
                  y={y - 13} // Canh baseline vừa vặn vào giữa ô rect
                  textAnchor="middle"
                  fontSize="10"
                  fontWeight="700"
                  fill={i === loginTrends.length - 1 ? "#fff" : "#1a1d2e"}
                  fontFamily="Be Vietnam Pro"
                >
                  {loginTrends[i]}
                </text>

                {/* Nhãn ngày tháng ở đáy */}
                <text
                  x={x}
                  y={98}
                  textAnchor="middle"
                  fontSize="11"
                  fontWeight={i === loginTrends.length - 1 ? "800" : "600"}
                  fill={i === loginTrends.length - 1 ? "#3b82f6" : "#7b8aa0"}
                  fontFamily="Be Vietnam Pro"
                >
                  {loginLabels[i]}
                </text>
              </g>
            ))}
          </svg>
        </div>

        {/* Donut */}
        <div style={S.card}>
          <div style={S.chartTitle}>🎯 Phân bổ Risk Score</div>
          <div style={{ display: "flex", alignItems: "center", gap: 20 }}>
            {/* VÒNG TRÒN SVG */}
            <svg
              viewBox="0 0 110 110"
              style={{ width: 110, height: 110, flexShrink: 0 }}
            >
              <circle
                cx="55"
                cy="55"
                r="40"
                fill="none"
                stroke="#f0f2f7"
                strokeWidth="14"
              />
              {chartData.map(
                (item, i) =>
                  item.pct > 0 && (
                    <circle
                      key={i}
                      cx="55"
                      cy="55"
                      r="40"
                      fill="none"
                      stroke={item.color}
                      strokeWidth="14"
                      strokeDasharray={`${item.len} ${C - item.len}`}
                      strokeDashoffset={item.offset}
                      transform="rotate(-90 55 55)"
                      style={{ transition: "all 1s ease-in-out" }}
                    />
                  ),
              )}
              <text
                x="55"
                y="59"
                textAnchor="middle"
                fontSize="14"
                fontWeight="800"
                fill="#1a1d2e"
              >
                {totalLogins}
              </text>
            </svg>

            {/* CỘT THÔNG KÊ PHẦN TRĂM BÊN PHẢI */}
            <div style={{ flex: 1 }}>
              {chartData.map((r, i) => (
                <div
                  key={i}
                  style={{
                    display: "flex",
                    alignItems: "center",
                    marginBottom: 10,
                    gap: 8,
                  }}
                >
                  <span
                    style={{ fontSize: 12, color: "#7b8aa0", minWidth: 120 }}
                  >
                    {r.label}
                  </span>
                  <div
                    style={{
                      flex: 1,
                      background: "#f0f2f7",
                      borderRadius: 4,
                      height: 6,
                      overflow: "hidden",
                    }}
                  >
                    <div
                      style={{
                        width: `${r.pct}%`,
                        height: "100%",
                        background: r.color,
                        borderRadius: 4,
                        transition: "width 1s ease",
                      }}
                    />
                  </div>
                  <span
                    style={{
                      fontSize: 12,
                      fontWeight: 700,
                      color: r.color,
                      minWidth: 35,
                      textAlign: "right",
                    }}
                  >
                    {r.pct.toFixed(1)}%
                  </span>
                </div>
              ))}
            </div>
          </div>
        </div>
      </div>

      {/* ANOMALY TIMELINE */}
      <div style={S.card}>
        <div
          style={{
            display: "flex",
            alignItems: "center",
            justifyContent: "space-between",
            marginBottom: 16,
          }}
        >
          <div style={{ fontWeight: 700, fontSize: 14 }}>
            🤖 Anomaly Timeline — AI Engine phát hiện gần nhất
          </div>
          <span
            style={{
              fontSize: 11,
              background: "#f0fdf4",
              color: "#22c55e",
              border: "1px solid #bbf7d0",
              borderRadius: 20,
              padding: "3px 10px",
              fontWeight: 600,
              display: "flex",
              alignItems: "center",
              gap: 5,
            }}
          >
            <span
              style={{
                width: 6,
                height: 6,
                background: "#22c55e",
                borderRadius: "50%",
                display: "inline-block",
              }}
            />
            localhost:5000
          </span>
        </div>
        {ANOMALIES.map((a, i) => {
          const c = scoreColor(a.score);
          return (
            <div
              key={i}
              style={{
                display: "flex",
                alignItems: "center",
                gap: 12,
                padding: "11px 0",
                borderBottom:
                  i < ANOMALIES.length - 1 ? "1px solid #f4f6fb" : "none",
              }}
            >
              <span
                style={{
                  color: "#7b8aa0",
                  fontSize: 11.5,
                  width: 62,
                  flexShrink: 0,
                  fontVariantNumeric: "tabular-nums",
                }}
              >
                {a.time}
              </span>
              <span style={{ flex: 1, fontSize: 12.5 }}>{a.desc}</span>
              <div
                style={{
                  width: 100,
                  background: "#f0f2f7",
                  borderRadius: 4,
                  height: 5,
                  overflow: "hidden",
                  flexShrink: 0,
                }}
              >
                <div
                  style={{
                    width: `${a.score * 100}%`,
                    height: "100%",
                    background: c,
                    borderRadius: 4,
                  }}
                />
              </div>
              <span
                style={{
                  fontWeight: 700,
                  fontSize: 13,
                  width: 34,
                  textAlign: "right",
                  color: c,
                }}
              >
                {a.score}
              </span>
              <span
                style={{
                  borderRadius: 20,
                  padding: "2px 9px",
                  fontSize: 11,
                  fontWeight: 700,
                  flexShrink: 0,
                  background: a.level === "Cao" ? "#fef2f2" : "#fffbeb",
                  color: a.level === "Cao" ? "#ef4444" : "#f59e0b",
                }}
              >
                {a.level}
              </span>
            </div>
          );
        })}
      </div>
    </div>
  );
}

// ─── MAIN ADMIN CONTAINER ───────────────────────────────────────────────────
const AdminPages = () => {
  const [activePage, setActivePage] = useState("dashboard");

  return (
    <div style={S.app}>
      <div style={S.sidebar}>
        <div style={S.logo}>
          <span style={S.logoIcon}>M</span>
          <span style={S.logoText}>SecureMFA</span>
        </div>
        <div style={{ padding: "10px 0" }}>
          <div style={S.sectionLabel}>Admin Panel</div>
          <div
            style={S.navItem(activePage === "dashboard")}
            onClick={() => setActivePage("dashboard")}
          >
            <span role="img" aria-label="dashboard">
              📊
            </span>
            <span>Dashboard</span>
          </div>
          <div
            style={S.navItem(activePage === "users")}
            onClick={() => setActivePage("users")}
          >
            <span role="img" aria-label="users">
              👥
            </span>
            <span>Users</span>
          </div>
          <div
            style={S.navItem(activePage === "logs")}
            onClick={() => setActivePage("logs")}
          >
            <span role="img" aria-label="logs">
              📝
            </span>
            <span>Login Logs</span>
          </div>
        </div>
        <div style={S.sidebarFooter}>
          <div style={S.avatar}>AD</div>
          <div>
            <div style={{ fontWeight: 600 }}>Admin User</div>
            <div style={{ fontSize: 11, color: "#7b8aa0" }}>
              admin@securemfa.com
            </div>
          </div>
        </div>
      </div>

      <main style={S.main}>
        {activePage === "dashboard" && <DashboardPage />}
        {activePage === "users" && <UsersPage />}
        {activePage === "logs" && <LoginLogsPage />}
        {activePage === "settings" && (
          <div style={S.card}>
            <div style={S.pageTitle}>Settings</div>
            <p style={{ marginTop: 16 }}>Trang Settings đang được xây dựng.</p>
          </div>
        )}
      </main>
    </div>
  );
};

export default AdminPages;

// ─── PAGE 2: USER MANAGEMENT ──────────────────────────────────────────────────
// ─── PAGE 2: USER MANAGEMENT ──────────────────────────────────────────────────
function UsersPage() {
  // 1. Khai báo State cho dữ liệu động
  const [users, setUsers] = useState([]);
  const [isLoading, setIsLoading] = useState(true);

  const [search, setSearch] = useState("");
  const [roleFilter, setRoleFilter] = useState("Tất cả role");
  const [statusFilter, setStatusFilter] = useState("Tất cả trạng thái");

  // 2. Gọi API lấy dữ liệu khi trang load
  const fetchUsers = async () => {
    setIsLoading(true);
    try {
      const response = await axiosClient.get("/api/admin/users");
      console.log("Check dữ liệu Backend:", response.data);
      // SỬA: Backend Spring Boot trả về trực tiếp mảng JSON, nên chỉ cần response.data
      setUsers(response.data || []);
    } catch (error) {
      console.error("Lỗi tải danh sách user:", error);
    } finally {
      setIsLoading(false);
    }
  };

  useEffect(() => {
    fetchUsers();
  }, []);

  // 3. Xử lý logic Khóa / Mở khóa
  const handleToggleLock = async (userId) => {
    if (
      !window.confirm(
        "Bạn có chắc chắn muốn thay đổi trạng thái tài khoản này?",
      )
    )
      return;

    try {
      await axiosClient.post(`/api/admin/users/${userId}/toggle-lock`);
      fetchUsers(); // Gọi lại API để làm mới Table sau khi đổi trạng thái
    } catch (error) {
      alert("Có lỗi xảy ra khi cập nhật trạng thái!");
    }
  };

  // 4. Lọc dữ liệu trên Frontend
  const filtered = users.filter((u) => {
    const matchSearch =
      (u.name || "").toLowerCase().includes(search.toLowerCase()) || // SỬA: Dùng u.name theo đúng DTO
      (u.email || "").toLowerCase().includes(search.toLowerCase());
    const matchRole = roleFilter === "Tất cả role" || u.role === roleFilter;
    const matchStatus =
      statusFilter === "Tất cả trạng thái" || u.status === statusFilter;

    return matchSearch && matchRole && matchStatus;
  });

  // --- Styles ---
  const inputStyle = {
    border: "1px solid #eaecf3",
    borderRadius: 8,
    padding: "8px 12px",
    fontFamily: "inherit",
    fontSize: 13,
    color: "#1a1d2e",
    background: "#fff",
    cursor: "pointer",
    outline: "none",
  };
  const btnSm = {
    border: "1px solid #eaecf3",
    background: "#fff",
    borderRadius: 6,
    padding: "4px 10px",
    fontSize: 12,
    fontWeight: 500,
    cursor: "pointer",
    color: "#1a1d2e",
    fontFamily: "inherit",
  };
  const cols = "2fr 1fr 1fr 1fr 1.2fr 1.2fr 1.6fr";

  return (
    <div>
      <div style={{ marginBottom: 24 }}>
        <div style={S.pageTitle}>Quản lý người dùng</div>
        <div style={S.pageSub}>
          {isLoading
            ? "Đang tải dữ liệu..."
            : `${users.length} tài khoản toàn hệ thống`}
        </div>
      </div>

      {/* TOOLBAR */}
      <div
        style={{
          display: "flex",
          gap: 10,
          marginBottom: 18,
          alignItems: "center",
        }}
      >
        <div
          style={{
            flex: 1,
            display: "flex",
            alignItems: "center",
            gap: 8,
            background: "#fff",
            border: "1px solid #eaecf3",
            borderRadius: 8,
            padding: "8px 14px",
          }}
        >
          <span style={{ color: "#9ca3af" }}>🔍</span>
          <input
            value={search}
            onChange={(e) => setSearch(e.target.value)}
            placeholder="Tìm kiếm theo tên, email..."
            style={{
              border: "none",
              outline: "none",
              flex: 1,
              fontFamily: "inherit",
              fontSize: 13,
              background: "transparent",
            }}
          />
        </div>
        <select
          value={roleFilter}
          onChange={(e) => setRoleFilter(e.target.value)}
          style={inputStyle}
        >
          {["Tất cả role", "USER", "ADMIN"].map((o) => (
            <option key={o}>{o}</option>
          ))}
        </select>
        <select
          value={statusFilter}
          onChange={(e) => setStatusFilter(e.target.value)}
          style={inputStyle}
        >
          {["Tất cả trạng thái", "Hoạt động", "Đáng ngờ", "Bị khóa"].map(
            (o) => (
              <option key={o}>{o}</option>
            ),
          )}
        </select>
      </div>

      {/* TABLE */}
      <div
        style={{
          background: "#fff",
          borderRadius: 14,
          border: "1px solid #eaecf3",
          overflow: "hidden",
        }}
      >
        {/* Head */}
        <div
          style={{
            display: "grid",
            gridTemplateColumns: cols,
            background: "#f8f9fb",
            padding: "10px 20px",
            borderBottom: "1px solid #eaecf3",
          }}
        >
          {[
            "Người dùng",
            "Role",
            "MFA",
            "Risk TB",
            "Trạng thái",
            "Đăng nhập cuối",
            "Hành động",
          ].map((h) => (
            <div
              key={h}
              style={{
                fontSize: 11,
                fontWeight: 700,
                color: "#7b8aa0",
                textTransform: "uppercase",
                letterSpacing: 0.5,
              }}
            >
              {h}
            </div>
          ))}
        </div>

        {/* Rows */}
        {isLoading ? (
          <div
            style={{ padding: "32px", textAlign: "center", color: "#9ca3af" }}
          >
            Đang tải dữ liệu...
          </div>
        ) : filtered.length === 0 ? (
          <div
            style={{ padding: "32px", textAlign: "center", color: "#9ca3af" }}
          >
            Không tìm thấy người dùng
          </div>
        ) : (
          filtered.map((u, i) => (
            <div
              key={u.id}
              style={{
                display: "grid",
                gridTemplateColumns: cols,
                padding: "13px 20px",
                alignItems: "center",
                borderBottom:
                  i < filtered.length - 1 ? "1px solid #eaecf3" : "none",
              }}
            >
              <div>
                {/* SỬA: Dùng u.name theo đúng DTO */}
                <div style={{ fontWeight: 600, fontSize: 13 }}>{u.name}</div>
                <div style={{ fontSize: 11, color: "#7b8aa0", marginTop: 1 }}>
                  {u.email}
                </div>
              </div>

              <div>
                <RoleBadge role={u.role} />
              </div>

              <div>
                {/* SỬA: Đổi u.mfa thành u.mfaEnabled (kiểu boolean) */}
                <MFABadge mfa={u.mfaEnabled ? "TOTP" : "Chưa bật"} />
              </div>

              <div>
                {/* SỬA: Đổi u.averageRiskScore thành u.riskScore theo DTO */}
                {u.riskScore !== null && u.riskScore !== undefined ? (
                  <span
                    style={{
                      fontWeight: 700,
                      fontSize: 13,
                      // Có thêm fallback an toàn nếu hàm riskClass chưa được truyền xuống
                      color:
                        typeof riskClass === "function"
                          ? riskClass(u.riskScore)
                          : "#1a1d2e",
                    }}
                  >
                    {u.riskScore.toFixed(2)}
                  </span>
                ) : (
                  <span style={{ color: "#9ca3af" }}>—</span>
                )}
              </div>

              <div>
                <StatusBadge status={u.status} />
              </div>

              <div style={{ color: "#7b8aa0", fontSize: 12 }}>
                {u.lastLogin}
              </div>

              <div
                style={{
                  display: "flex",
                  gap: 6,
                  flexWrap: "wrap",
                  alignItems: "center",
                }}
              >
                {u.status === "Bị khóa" ? (
                  <button
                    onClick={() => handleToggleLock(u.id)}
                    style={{
                      ...btnSm,
                      background: "#22c55e",
                      color: "#fff",
                      border: "1px solid #22c55e",
                    }}
                  >
                    Mở khóa
                  </button>
                ) : (
                  <button
                    onClick={() => handleToggleLock(u.id)}
                    style={{
                      ...btnSm,
                      background: "#ef4444",
                      color: "#fff",
                      border: "1px solid #ef4444",
                    }}
                  >
                    {u.status === "Đáng ngờ" ? "Khóa ngay" : "Khóa"}
                  </button>
                )}
              </div>
            </div>
          ))
        )}
      </div>
    </div>
  );
}
