import React, { useState, useEffect } from "react";
import { Bot, AlertTriangle, ShieldCheck, Activity } from "lucide-react";
import { Link } from "react-router-dom";
import axiosClient from "../utils/axiosClient";

const DashboardView = () => {
  // ==========================================
  // 1. STATE & LOGIC
  // ==========================================
  const [logs, setLogs] = useState([]);
  const [isLoading, setIsLoading] = useState(true);
  const [error, setError] = useState("");
  const [fullName, setFullName] = useState("Đang tải...");

  // ✅ BỔ SUNG STATE BỊ THIẾU: Dữ liệu cho 4 thẻ tổng quan
  const [summary, setSummary] = useState({
    securityHealth: 0,
    isMfaEnabled: false,
    loginCount30Days: 0,
    loginTrendPercent: 0,
    averageRiskScore: 0,
    unreadAlerts: 0,
  });

  useEffect(() => {
    // 1. Lấy thông tin user từ localStorage
    const storedUser = localStorage.getItem("userInfo");
    if (storedUser && storedUser !== "undefined") {
      try {
        const parsed = JSON.parse(storedUser);
        const user = parsed.data?.user || parsed.data || parsed.user || parsed;
        setFullName(user.fullName || user.username || "Người dùng");
      } catch (e) {
        console.error("Lỗi khi đọc dữ liệu user:", e);
        setFullName("Người dùng");
      }
    } else {
      setFullName("Người dùng");
    }

    // 2. Gọi API lấy dữ liệu Dashboard
    fetchDashboardData();
  }, []);

  // ✅ SỬA LẠI HÀM GỌI API: Lấy cả Summary và Logs cùng lúc
  const fetchDashboardData = async () => {
    try {
      setIsLoading(true);
      // Gọi song song 2 API để tiết kiệm thời gian chờ
      const [summaryRes, logsRes] = await Promise.all([
        axiosClient.get("/api/dashboard/summary"),
        axiosClient.get("/api/dashboard/recent-logs"),
      ]);

      setSummary(summaryRes.data.data);
      setLogs(logsRes.data.data);
    } catch (err) {
      console.error("Lỗi khi tải dữ liệu dashboard:", err);
      setError("Không thể tải dữ liệu hoạt động.");
    } finally {
      setIsLoading(false);
    }
  };

  // Hàm format thời gian (VD: 2026-04-05 08:42)
  const formatDateTime = (dateString) => {
    if (!dateString) return "N/A";
    const date = new Date(dateString);
    return date.toLocaleString("vi-VN", {
      year: "numeric",
      month: "2-digit",
      day: "2-digit",
      hour: "2-digit",
      minute: "2-digit",
    });
  };

  return (
    <div className="p-8 max-w-[1400px] mx-auto animate-in fade-in duration-300">
      {/* ================= HEADER ================= */}
      <div className="mb-8">
        <h1 className="text-3xl font-bold text-gray-900 mb-1">
          Xin chào, {fullName} 👋
        </h1>
        <p className="text-gray-500">
          Tài khoản đang được bảo vệ bởi MFA + AI · localhost:3000
        </p>
      </div>

      {/* ================= 4 CARDS TỔNG QUAN ================= */}
      <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6 mb-8">
        {/* Card 1: Security Health */}
        <div className="bg-white rounded-2xl border border-gray-100 p-6 shadow-sm relative overflow-hidden">
          <div className="flex justify-between items-start mb-4">
            <div className="p-2.5 bg-green-50 text-green-600 rounded-xl">
              <ShieldCheck size={22} />
            </div>
            <span className="text-2xl font-bold text-gray-900">
              {summary.securityHealth}
              <span className="text-sm text-gray-400 font-normal">/100</span>
            </span>
          </div>
          <h3 className="text-sm font-semibold text-gray-700">
            Sức khỏe bảo mật
          </h3>
          <p className="text-gray-400 text-xs mt-1 mb-3">
            {summary.isMfaEnabled
              ? "MFA (TOTP) đang hoạt động"
              : "Chưa cấu hình MFA"}
          </p>
          <div className="w-full bg-gray-100 rounded-full h-1.5">
            <div
              className={`h-1.5 rounded-full ${summary.securityHealth > 50 ? "bg-green-500" : "bg-red-500"}`}
              style={{ width: `${summary.securityHealth}%` }}
            ></div>
          </div>
        </div>

        {/* Card 2: Login Traffic */}
        <div className="bg-white rounded-2xl border border-gray-100 p-6 shadow-sm">
          <div className="flex justify-between items-start mb-4">
            <div className="p-2.5 bg-blue-50 text-blue-600 rounded-xl">
              <Activity size={22} />
            </div>
            <span
              className={`px-2.5 py-1 text-xs font-semibold rounded-md ${summary.loginTrendPercent >= 0 ? "bg-blue-50 text-blue-700" : "bg-red-50 text-red-700"}`}
            >
              {summary.loginTrendPercent >= 0 ? "↑" : "↓"}{" "}
              {Math.abs(summary.loginTrendPercent)}%
            </span>
          </div>
          <h3 className="text-sm font-semibold text-gray-700">
            Lưu lượng truy cập (30 ngày)
          </h3>
          <div className="flex items-end mt-1">
            <span className="text-3xl font-bold text-gray-900 mr-3">
              {summary.loginCount30Days}
            </span>
            <svg
              className="w-20 h-8 text-blue-400 stroke-current"
              viewBox="0 0 100 30"
              fill="none"
              strokeWidth="3"
            >
              <path
                d="M0 25 Q 20 15, 40 20 T 70 10 T 100 5"
                strokeLinecap="round"
                strokeLinejoin="round"
              />
            </svg>
          </div>
        </div>

        {/* Card 3: AI Risk Score */}
        <div className="bg-white rounded-2xl border border-gray-100 p-6 shadow-sm flex items-center justify-between">
          <div>
            <div className="p-2.5 bg-purple-50 text-purple-600 rounded-xl w-fit mb-4">
              <Bot size={22} />
            </div>
            <h3 className="text-sm font-semibold text-gray-700">
              Risk Score trung bình
            </h3>
            <p
              className={`text-xs mt-1 font-medium ${summary.averageRiskScore > 30 ? "text-red-600" : "text-green-600"}`}
            >
              {summary.averageRiskScore > 30 ? "↑ Rủi ro cao" : "↓ Bình thường"}
            </p>
          </div>
          <div className="relative w-16 h-16">
            <svg viewBox="0 0 36 36" className="w-16 h-16 transform -rotate-90">
              <path
                className="text-gray-100 stroke-current"
                strokeWidth="4"
                fill="none"
                d="M18 2.0845 a 15.9155 15.9155 0 0 1 0 31.831 a 15.9155 15.9155 0 0 1 0 -31.831"
              />
              <path
                className="text-purple-500 stroke-current"
                strokeWidth="4"
                strokeDasharray={`${summary.averageRiskScore}, 100`}
                fill="none"
                d="M18 2.0845 a 15.9155 15.9155 0 0 1 0 31.831 a 15.9155 15.9155 0 0 1 0 -31.831"
              />
            </svg>
            <div className="absolute inset-0 flex items-center justify-center text-sm font-bold text-gray-800">
              {(summary.averageRiskScore / 100).toFixed(2)}
            </div>
          </div>
        </div>

        {/* Card 4: Alerts */}
        <div className="bg-gradient-to-br from-red-50 to-white rounded-2xl border border-red-100 p-6 shadow-sm">
          <div className="flex justify-between items-start mb-4">
            <div className="p-2.5 bg-red-100 text-red-600 rounded-xl">
              <AlertTriangle size={22} />
            </div>
            {summary.unreadAlerts > 0 && (
              <span className="flex h-3 w-3 relative">
                <span className="animate-ping absolute inline-flex h-full w-full rounded-full bg-red-400 opacity-75"></span>
                <span className="relative inline-flex rounded-full h-3 w-3 bg-red-500"></span>
              </span>
            )}
          </div>
          <h3 className="text-sm font-semibold text-gray-700">
            Cảnh báo bảo mật
          </h3>
          <div className="mt-1 flex items-baseline">
            <span className="text-3xl font-bold text-red-600 mr-2">
              {summary.unreadAlerts}
            </span>
            <span className="text-xs text-red-500 font-medium">
              chưa giải quyết
            </span>
          </div>
        </div>
      </div>

      {/* Alert Banners */}

      {/* ========================================== */}
      {/* PHẦN ĐỘNG (ĐÃ GẮN API LỊCH SỬ ĐĂNG NHẬP)   */}
      {/* ========================================== */}
      <div className="bg-white rounded-2xl shadow-sm border border-gray-100 overflow-hidden">
        <div className="px-6 py-5 border-b border-gray-100 flex justify-between items-center bg-slate-50/50">
          <h3 className="font-bold text-lg">Hoạt động gần đây</h3>
          <Link
            to="/dashboard/history"
            className="text-sm font-bold text-blue-600 border border-blue-200 bg-blue-50 px-4 py-1.5 rounded-lg hover:bg-blue-100 transition-colors"
          >
            Xem tất cả →
          </Link>
        </div>

        <div className="overflow-x-auto">
          <table className="w-full text-left text-sm text-gray-600">
            <thead className="bg-gray-50 text-gray-400 uppercase text-xs font-semibold">
              <tr>
                <th className="px-6 py-4">Thời gian</th>
                <th className="px-6 py-4">Thiết bị</th>
                <th className="px-6 py-4">IP / Vị trí</th>
                <th className="px-6 py-4">Risk</th>
                <th className="px-6 py-4">Trạng thái</th>
              </tr>
            </thead>
            <tbody className="divide-y divide-gray-100">
              {isLoading ? (
                <tr>
                  <td
                    colSpan="5"
                    className="px-6 py-8 text-center text-gray-500"
                  >
                    Đang tải dữ liệu...
                  </td>
                </tr>
              ) : error ? (
                <tr>
                  <td
                    colSpan="5"
                    className="px-6 py-8 text-center text-red-500"
                  >
                    {error}
                  </td>
                </tr>
              ) : logs.length === 0 ? (
                <tr>
                  <td
                    colSpan="5"
                    className="px-6 py-8 text-center text-gray-500"
                  >
                    Chưa có lịch sử hoạt động.
                  </td>
                </tr>
              ) : (
                logs.map((log, index) => (
                  <tr key={index} className="hover:bg-gray-50">
                    <td className="px-6 py-4 whitespace-nowrap">
                      {formatDateTime(log.time)}
                    </td>
                    <td className="px-6 py-4 font-medium text-gray-800">
                      {log.device}
                    </td>
                    <td className="px-6 py-4">
                      {log.ipAddress} · {log.location}
                    </td>

                    {/* Logic màu cho Risk Score */}
                    <td
                      className={`px-6 py-4 font-bold ${
                        log.riskScore >= 0.8
                          ? "text-red-500"
                          : log.riskScore >= 0.4
                            ? "text-orange-500"
                            : "text-green-500"
                      }`}
                    >
                      {log.riskScore}
                    </td>

                    <td className="px-6 py-4">
                      {log.status === "SUCCESS" ? (
                        <span className="bg-green-100 text-green-700 px-2.5 py-1 rounded-full text-xs font-medium">
                          ● Thành công
                        </span>
                      ) : (
                        <span className="bg-red-100 text-red-700 px-2.5 py-1 rounded-full text-xs font-medium">
                          ● Bị chặn
                        </span>
                      )}
                    </td>
                  </tr>
                ))
              )}
            </tbody>
          </table>
        </div>
      </div>
    </div>
  );
};

export default DashboardView;
