import React, { useState, useEffect } from "react";
// Nhớ thay đổi đường dẫn import axiosClient cho đúng với cấu trúc thư mục của bạn nhé
import axiosClient from "../utils/axiosClient";

// ─── CÁC COMPONENT PHỤ TRỢ (BADGES, ICONS) ──────────────────────────────────────

// Icon thiết bị (OS)
const OsIcon = ({ os }) => {
  const osName = os || "";
  if (osName.includes("Windows"))
    return <span style={{ marginRight: 6 }}></span>;
  if (osName.includes("Android"))
    return <span style={{ marginRight: 6 }}></span>;
  if (osName.includes("Linux")) return <span style={{ marginRight: 6 }}></span>;
  if (osName.includes("iOS") || osName.includes("Mac"))
    return <span style={{ marginRight: 6 }}></span>;
  return <span style={{ marginRight: 6 }}></span>;
};

// Badge hiển thị mức độ rủi ro (Risk Level)
const RiskBadge = ({ level, score }) => {
  const styles = {
    HIGH: { bg: "#fef2f2", color: "#ef4444", border: "#fecaca", text: "Cao" },
    MEDIUM: { bg: "#fffbeb", color: "#f59e0b", border: "#fef3c7", text: "TB" },
    LOW: { bg: "#f0fdf4", color: "#22c55e", border: "#bbf7d0", text: "Thấp" },
  };
  const s = styles[level] || styles.LOW;
  const displayScore =
    score !== null && score !== undefined ? score.toFixed(0) : 0;

  return (
    <div style={{ display: "flex", alignItems: "center", gap: 6 }}>
      <span
        style={{
          fontSize: 10,
          fontWeight: 700,
          padding: "2px 6px",
          borderRadius: 4,
          background: s.bg,
          color: s.color,
          border: `1px solid ${s.border}`,
          textTransform: "uppercase",
        }}
      >
        {s.text}
      </span>
      <span style={{ fontWeight: 700, fontSize: 13, color: s.color }}>
        {displayScore}
      </span>
    </div>
  );
};

// Badge hiển thị hành động của hệ thống (Action)
const ActionBadge = ({ action }) => {
  const styles = {
    ALLOW_BYPASS_MFA: { color: "#22c55e", text: "✅ Cho phép (Bypass MFA)" },
    CHALLENGE_MFA_TOTP: { color: "#f59e0b", text: "🔑 Thách thức MFA (TOTP)" },
    CHALLENGE_MFA_EMAIL: {
      color: "#f59e0b",
      text: "📧 Thách thức MFA (Email)",
    },
    DENY_LOCK_ACCOUNT: { color: "#ef4444", text: "🚫 Bị chặn / Khóa" },
  };
  const s = styles[action] || { color: "#7b8aa0", text: action };
  return (
    <span style={{ fontSize: 12, fontWeight: 600, color: s.color }}>
      {s.text}
    </span>
  );
};

// ─── MAIN COMPONENT: LOGIN LOGS PAGE ───────────────────────────────────────────

export default function LoginLogsPage() {
  // 1. State quản lý dữ liệu động
  const [logs, setLogs] = useState([]);
  const [isLoading, setIsLoading] = useState(false);

  // 2. State quản lý Phân trang (Pagination)
  const [pagination, setPagination] = useState({
    currentPage: 1,
    totalPages: 1,
    totalItems: 0,
  });

  // 3. State quản lý Bộ lọc
  const [filters, setFilters] = useState({
    startDate: new Date(Date.now() - 7 * 24 * 60 * 60 * 1000)
      .toISOString()
      .split("T")[0], // Mặc định 7 ngày
    endDate: new Date().toISOString().split("T")[0],
    search: "",
    riskLevel: "Tất cả rủi ro",
    action: "Tất cả kết quả",
  });

  const [selectedLog, setSelectedLog] = useState(null);

  // 4. HÀM GỌI API (Có truyền tham số lọc và trang)
  const fetchLogs = async (page = 1) => {
    setIsLoading(true);
    try {
      // Map giá trị tiếng Việt sang Enum/Keyword của Backend
      const riskMap = {
        "Tất cả rủi ro": "",
        "Rủi ro Thấp": "LOW",
        "Rủi ro TB": "MEDIUM",
        "Rủi ro Cao": "HIGH",
      };
      const actionMap = {
        "Tất cả kết quả": "",
        "Cho phép": "ALLOW",
        "Thách thức MFA": "CHALLENGE",
        "Bị chặn/Khóa": "DENY",
      };

      // Xây dựng params gửi lên Spring Boot
      const params = {
        startDate: filters.startDate,
        endDate: filters.endDate,
        search: filters.search,
        riskLevel: riskMap[filters.riskLevel],
        action: actionMap[filters.action],
        page: page - 1, // Spring Data JPA dùng page index từ 0
        size: 10, // Lấy 10 dòng mỗi trang
      };

      const response = await axiosClient.get("/api/admin/logs", { params });

      // Cập nhật State từ dữ liệu Page<LoginLogDto> của Spring Boot
      setLogs(response.data.content || []);
      setPagination({
        currentPage: page,
        totalPages: response.data.totalPages || 1,
        totalItems: response.data.totalElements || 0,
      });
    } catch (error) {
      console.error("Lỗi khi tải lịch sử log:", error);
    } finally {
      setIsLoading(false);
    }
  };

  // Gọi API lần đầu khi vừa vào trang
  useEffect(() => {
    fetchLogs(1);
  }, []);

  // Xử lý khi bấm nút "Lọc"
  const handleFilter = () => {
    fetchLogs(1); // Luôn quay về trang 1 khi thay đổi điều kiện lọc
  };

  // Định dạng layout cột
  const cols = "1.5fr 2fr 1.5fr 2fr 1.2fr 2fr 0.8fr";
  const inputStyle = {
    border: "1px solid #eaecf3",
    borderRadius: 8,
    padding: "8px 12px",
    fontSize: 13,
    outline: "none",
    fontFamily: "inherit",
  };

  return (
    <div>
      <style>{`
        @import url('https://fonts.googleapis.com/css2?family=Be+Vietnam+Pro:wght@400;500;600;700;800&display=swap');
      `}</style>

      <div style={{ marginBottom: 24 }}>
        <div
          style={{
            fontSize: 24,
            fontWeight: 800,
            letterSpacing: "-0.5px",
            color: "#1a1d2e",
          }}
        >
          🛡️ Lịch sử đăng nhập Adaptive MFA
        </div>
        <div style={{ color: "#7b8aa0", fontSize: 14, marginTop: 4 }}>
          Nhật ký chi tiết và phân tích rủi ro hệ thống từ AI
        </div>
      </div>

      {/* ─── TOOLBAR & FILTERS ──────────────────────────────────────────────── */}
      <div
        style={{
          background: "#fff",
          padding: 16,
          borderRadius: 12,
          border: "1px solid #eaecf3",
          marginBottom: 20,
          display: "flex",
          flexWrap: "wrap",
          gap: 12,
          alignItems: "flex-end",
        }}
      >
        <div>
          <label
            style={{
              fontSize: 11,
              color: "#7b8aa0",
              fontWeight: 600,
              display: "block",
              marginBottom: 4,
            }}
          >
            Từ ngày
          </label>
          <input
            type="date"
            value={filters.startDate}
            onChange={(e) =>
              setFilters({ ...filters, startDate: e.target.value })
            }
            style={inputStyle}
          />
        </div>

        <div>
          <label
            style={{
              fontSize: 11,
              color: "#7b8aa0",
              fontWeight: 600,
              display: "block",
              marginBottom: 4,
            }}
          >
            Đến ngày
          </label>
          <input
            type="date"
            value={filters.endDate}
            onChange={(e) =>
              setFilters({ ...filters, endDate: e.target.value })
            }
            style={inputStyle}
          />
        </div>

        <div style={{ flex: 1, minWidth: 200 }}>
          <label
            style={{
              fontSize: 11,
              color: "#7b8aa0",
              fontWeight: 600,
              display: "block",
              marginBottom: 4,
            }}
          >
            Tìm kiếm
          </label>
          <div style={{ position: "relative" }}>
            <span
              style={{
                position: "absolute",
                left: 12,
                top: "50%",
                transform: "translateY(-50%)",
                color: "#9ca3af",
              }}
            >
              🔍
            </span>
            <input
              type="text"
              value={filters.search}
              onChange={(e) =>
                setFilters({ ...filters, search: e.target.value })
              }
              placeholder="Gõ email, tên hoặc địa chỉ IP..."
              style={{
                ...inputStyle,
                width: "100%",
                paddingLeft: 36,
                boxSizing: "border-box",
              }}
            />
          </div>
        </div>

        <div>
          <label
            style={{
              fontSize: 11,
              color: "#7b8aa0",
              fontWeight: 600,
              display: "block",
              marginBottom: 4,
            }}
          >
            Mức rủi ro AI
          </label>
          <select
            value={filters.riskLevel}
            onChange={(e) =>
              setFilters({ ...filters, riskLevel: e.target.value })
            }
            style={inputStyle}
          >
            {["Tất cả rủi ro", "Rủi ro Thấp", "Rủi ro TB", "Rủi ro Cao"].map(
              (o) => (
                <option key={o}>{o}</option>
              ),
            )}
          </select>
        </div>

        <div>
          <label
            style={{
              fontSize: 11,
              color: "#7b8aa0",
              fontWeight: 600,
              display: "block",
              marginBottom: 4,
            }}
          >
            Kết quả hệ thống
          </label>
          <select
            value={filters.action}
            onChange={(e) => setFilters({ ...filters, action: e.target.value })}
            style={inputStyle}
          >
            {[
              "Tất cả kết quả",
              "Cho phép",
              "Thách thức MFA",
              "Bị chặn/Khóa",
            ].map((o) => (
              <option key={o}>{o}</option>
            ))}
          </select>
        </div>

        <button
          onClick={handleFilter}
          style={{
            background: "#3b82f6",
            color: "#fff",
            border: "none",
            borderRadius: 8,
            padding: "9px 24px",
            fontWeight: 600,
            fontSize: 13,
            cursor: "pointer",
          }}
        >
          Lọc dữ liệu
        </button>
      </div>

      {/* ─── TABLE DỮ LIỆU ──────────────────────────────────────────────────── */}
      <div
        style={{
          background: "#fff",
          borderRadius: 14,
          border: "1px solid #eaecf3",
          overflow: "hidden",
          boxShadow: "0 2px 4px rgba(0,0,0,0.02)",
        }}
      >
        {/* Head */}
        <div
          style={{
            display: "grid",
            gridTemplateColumns: cols,
            background: "#f8f9fb",
            padding: "12px 20px",
            borderBottom: "1px solid #eaecf3",
          }}
        >
          {[
            "Thời gian",
            "Người dùng",
            "Địa chỉ IP",
            "Thiết bị",
            "AI Score",
            "Hành động",
            "Chi tiết",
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
            style={{
              padding: 60,
              textAlign: "center",
              color: "#7b8aa0",
              fontWeight: 500,
            }}
          >
            Đang tải dữ liệu log từ máy chủ...
          </div>
        ) : logs.length === 0 ? (
          <div
            style={{
              padding: 60,
              textAlign: "center",
              color: "#7b8aa0",
              fontWeight: 500,
            }}
          >
            Không tìm thấy lịch sử đăng nhập nào khớp với bộ lọc.
          </div>
        ) : (
          logs.map((log, i) => (
            <div
              key={log.id || i}
              style={{
                display: "grid",
                gridTemplateColumns: cols,
                padding: "14px 20px",
                alignItems: "center",
                borderBottom:
                  i < logs.length - 1 ? "1px solid #f0f2f7" : "none",
                transition: "background 0.2s",
              }}
              onMouseEnter={(e) =>
                (e.currentTarget.style.background = "#fcfdfe")
              }
              onMouseLeave={(e) => (e.currentTarget.style.background = "#fff")}
            >
              {/* Thời gian */}
              <div style={{ fontSize: 12, color: "#1a1d2e" }}>
                <div style={{ fontWeight: 600 }}>{log.time?.split(" ")[0]}</div>
                <div style={{ color: "#7b8aa0", marginTop: 2 }}>
                  {log.time?.split(" ")[1]}
                </div>
              </div>

              {/* Người dùng */}
              <div>
                <div
                  style={{ fontWeight: 600, fontSize: 13, color: "#1a1d2e" }}
                >
                  {"UserID : " + log.user?.id || log.user?.email}
                </div>
                <div
                  style={{
                    fontSize: 11,
                    color: "#3b82f6",
                    marginTop: 1,
                    textDecoration: "underline",
                  }}
                >
                  {log.user?.email}
                </div>
              </div>

              {/* IP & Vị trí */}
              <div
                style={{
                  fontSize: 13,
                  fontFamily: "monospace",
                  color: "#1a1d2e",
                }}
              >
                <div>{log.ipAddress}</div>
                <div
                  style={{
                    fontSize: 11,
                    color: "#7b8aa0",
                    fontFamily: "'Be Vietnam Pro'",
                    marginTop: 2,
                  }}
                >
                  📍 {log.location || "Unknown"}
                </div>
              </div>

              {/* Thiết bị */}
              <div
                style={{
                  fontSize: 12,
                  color: "#1a1d2e",
                  display: "flex",
                  alignItems: "center",
                }}
              >
                <OsIcon os={log.device?.os} />
                <div>
                  <div style={{ fontWeight: 500 }}>
                    {log.device?.os || "Unknown OS"}
                  </div>
                  <div style={{ color: "#7b8aa0", marginTop: 2 }}>
                    {log.device?.browser}
                  </div>
                </div>
              </div>

              {/* Điểm AI & Hành động */}
              <div>
                <RiskBadge level={log.riskLevel} score={log.riskScore} />
              </div>
              <div>
                <ActionBadge action={log.action} />
              </div>

              {/* Nút Xem chi tiết */}
              <div>
                <button
                  onClick={() => setSelectedLog(log)}
                  style={{
                    background: "#f0f2f7",
                    color: "#1a1d2e",
                    border: "none",
                    borderRadius: 6,
                    padding: "6px 14px",
                    fontSize: 12,
                    fontWeight: 600,
                    cursor: "pointer",
                    transition: "all 0.2s",
                  }}
                  onMouseEnter={(e) =>
                    (e.currentTarget.style.background = "#e2e8f0")
                  }
                  onMouseLeave={(e) =>
                    (e.currentTarget.style.background = "#f0f2f7")
                  }
                >
                  Xem ✨
                </button>
              </div>
            </div>
          ))
        )}
      </div>

      {/* ─── PHÂN TRANG (PAGINATION) ────────────────────────────────────────── */}
      {!isLoading && logs.length > 0 && (
        <div
          style={{
            display: "flex",
            justifyContent: "space-between",
            alignItems: "center",
            marginTop: 20,
            padding: "0 10px",
            color: "#7b8aa0",
            fontSize: 13,
          }}
        >
          <div>
            Hiển thị trang <b>{pagination.currentPage}</b> /{" "}
            {pagination.totalPages} (Tổng <b>{pagination.totalItems}</b> logs)
          </div>
          <div style={{ display: "flex", gap: 8 }}>
            <button
              disabled={pagination.currentPage === 1}
              onClick={() => fetchLogs(pagination.currentPage - 1)}
              style={{
                padding: "6px 14px",
                borderRadius: 6,
                border: "1px solid #eaecf3",
                background: "#fff",
                cursor:
                  pagination.currentPage === 1 ? "not-allowed" : "pointer",
                fontWeight: 600,
                color: pagination.currentPage === 1 ? "#cbd5e1" : "#1a1d2e",
              }}
            >
              Trước
            </button>

            <span
              style={{
                padding: "6px 14px",
                fontWeight: 700,
                color: "#fff",
                background: "#3b82f6",
                borderRadius: 6,
              }}
            >
              {pagination.currentPage}
            </span>

            <button
              disabled={
                pagination.currentPage === pagination.totalPages ||
                pagination.totalPages === 0
              }
              onClick={() => fetchLogs(pagination.currentPage + 1)}
              style={{
                padding: "6px 14px",
                borderRadius: 6,
                border: "1px solid #eaecf3",
                background: "#fff",
                cursor:
                  pagination.currentPage === pagination.totalPages ||
                  pagination.totalPages === 0
                    ? "not-allowed"
                    : "pointer",
                fontWeight: 600,
                color:
                  pagination.currentPage === pagination.totalPages ||
                  pagination.totalPages === 0
                    ? "#cbd5e1"
                    : "#1a1d2e",
              }}
            >
              Sau
            </button>
          </div>
        </div>
      )}

      {/* ─── MODAL PHÂN TÍCH AI CHI TIẾT ────────────────────────────────────── */}
      {selectedLog && (
        <div
          style={{
            position: "fixed",
            top: 0,
            left: 0,
            width: "100%",
            height: "100%",
            background: "rgba(15, 23, 42, 0.6)",
            display: "flex",
            alignItems: "center",
            justifyContent: "center",
            zIndex: 1000,
            backdropFilter: "blur(4px)",
          }}
          onClick={() => setSelectedLog(null)}
        >
          <div
            style={{
              background: "#fff",
              width: "90%",
              maxWidth: 520,
              borderRadius: 16,
              padding: 28,
              boxShadow: "0 25px 50px -12px rgba(0,0,0,0.25)",
              position: "relative",
            }}
            onClick={(e) => e.stopPropagation()}
          >
            <button
              style={{
                position: "absolute",
                top: 20,
                right: 20,
                background: "none",
                border: "none",
                fontSize: 20,
                cursor: "pointer",
                color: "#9ca3af",
                transition: "color 0.2s",
              }}
              onClick={() => setSelectedLog(null)}
              onMouseEnter={(e) => (e.target.style.color = "#ef4444")}
              onMouseLeave={(e) => (e.target.style.color = "#9ca3af")}
            >
              ✕
            </button>

            <div
              style={{
                display: "flex",
                alignItems: "center",
                gap: 14,
                marginBottom: 24,
                borderBottom: "1px solid #f0f2f7",
                paddingBottom: 20,
              }}
            >
              <div style={{ fontSize: 36 }}>🤖</div>
              <div>
                <div
                  style={{ fontSize: 18, fontWeight: 800, color: "#1a1d2e" }}
                >
                  Chi tiết phân tích rủi ro AI
                </div>
                <div style={{ fontSize: 13, color: "#7b8aa0", marginTop: 4 }}>
                  Log ID: #{selectedLog.id} — {selectedLog.time}
                </div>
              </div>
            </div>

            <div
              style={{
                marginBottom: 24,
                background: "#f8f9fb",
                padding: 18,
                borderRadius: 12,
                border: "1px solid #eaecf3",
              }}
            >
              <div
                style={{
                  display: "flex",
                  justifyContent: "space-between",
                  alignItems: "center",
                  marginBottom: 14,
                }}
              >
                <span
                  style={{ fontWeight: 600, fontSize: 14, color: "#475569" }}
                >
                  Điểm số rủi ro (Risk Score):
                </span>
                <RiskBadge
                  level={selectedLog.riskLevel}
                  score={selectedLog.riskScore}
                />
              </div>
              <div
                style={{
                  display: "flex",
                  justifyContent: "space-between",
                  alignItems: "center",
                }}
              >
                <span
                  style={{ fontWeight: 600, fontSize: 14, color: "#475569" }}
                >
                  Hành động hệ thống:
                </span>
                <ActionBadge action={selectedLog.action} />
              </div>
            </div>

            <div style={{ marginBottom: 16 }}>
              <div
                style={{
                  fontWeight: 700,
                  fontSize: 14,
                  color: "#1a1d2e",
                  marginBottom: 12,
                }}
              >
                💡 Các yếu tố ảnh hưởng đến điểm số:
              </div>
              <div
                style={{ display: "flex", flexDirection: "column", gap: 10 }}
              >
                {selectedLog.aiReasons && selectedLog.aiReasons.length > 0 ? (
                  selectedLog.aiReasons.map((reason, index) => (
                    <div
                      key={index}
                      style={{
                        display: "flex",
                        alignItems: "flex-start",
                        gap: 10,
                        background:
                          selectedLog.riskLevel === "HIGH"
                            ? "#fef2f2"
                            : "#fffdf5",
                        border: `1px solid ${selectedLog.riskLevel === "HIGH" ? "#fecaca" : "#fff3cd"}`,
                        padding: "12px 14px",
                        borderRadius: 8,
                        color:
                          selectedLog.riskLevel === "HIGH"
                            ? "#ef4444"
                            : "#d97706",
                        fontSize: 13,
                        fontWeight: 500,
                        lineHeight: "1.5",
                      }}
                    >
                      <span style={{ marginTop: 2 }}>
                        {selectedLog.riskLevel === "HIGH" ? "🚨" : "⚠️"}
                      </span>
                      <span>{reason}</span>
                    </div>
                  ))
                ) : (
                  <div
                    style={{
                      display: "flex",
                      alignItems: "center",
                      gap: 8,
                      background: "#f0fdf4",
                      border: "1px solid #bbf7d0",
                      padding: "12px 14px",
                      borderRadius: 8,
                      color: "#16a34a",
                      fontSize: 13,
                      fontWeight: 500,
                    }}
                  >
                    <span>✅</span> Không có dấu hiệu bất thường nào được ghi
                    nhận.
                  </div>
                )}
              </div>
            </div>

            <div
              style={{
                fontSize: 12,
                color: "#94a3b8",
                fontStyle: "italic",
                textAlign: "center",
                marginTop: 28,
                borderTop: "1px solid #f0f2f7",
                paddingTop: 16,
              }}
            >
              Dữ liệu được phân tích theo mô hình Adaptive Risk-based
              Authentication.
            </div>
          </div>
        </div>
      )}
    </div>
  );
}
