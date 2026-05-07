import React, { useState, useEffect } from "react";
import { Search } from "lucide-react";
import axiosClient from "../utils/axiosClient";

const HistoryView = () => {
  const [logs, setLogs] = useState([]);
  const [isLoading, setIsLoading] = useState(true);

  // LẤY DỮ LIỆU TỪ BACKEND
  useEffect(() => {
    const fetchHistory = async () => {
      try {
        const response = await axiosClient.get("/api/security/login-history");
        setLogs(response.data.data);
      } catch (error) {
        console.error("Lỗi khi tải lịch sử đăng nhập:", error);
      } finally {
        setIsLoading(false);
      }
    };
    fetchHistory();
  }, []);

  // Hàm phụ: Format thời gian
  const formatDateTime = (dateStr) => {
    if (!dateStr) return "---";

    // Cách 1: Trả về nguyên bản (Vì API đã trả về 13:40:36 rất đẹp rồi)
    // return dateStr;

    // Cách 2: Nếu muốn đổi 2026-04-26 thành 26/04/2026
    const [date, time] = dateStr.split(" ");
    const [y, m, d] = date.split("-");
    return `${d}/${m}/${y} ${time}`;
  };

  // Hàm phụ: Render màu sắc cho Risk Score
  const renderRiskScore = (score) => {
    const num = parseFloat(score);
    if (num >= 0.7)
      return <span className="font-bold text-red-600">{num.toFixed(2)}</span>;
    if (num >= 0.3)
      return (
        <span className="font-bold text-orange-500">{num.toFixed(2)}</span>
      );
    return <span className="font-bold text-green-600">{num.toFixed(2)}</span>;
  };

  // Hàm phụ: Render Badge cho Trạng thái
  const renderStatus = (status) => {
    if (status === "SUCCESS") {
      return (
        <span className="bg-green-100 text-green-700 px-3 py-1 rounded-full text-xs font-bold">
          Thành công
        </span>
      );
    }
    return (
      <span className="bg-red-100 text-red-700 px-3 py-1 rounded-full text-xs font-bold">
        Bị chặn
      </span>
    );
  };

  // Hàm phụ: Render Badge cho MFA Method
  const renderMfaMethod = (method) => {
    if (method === "TOTP" || method === "APP") {
      return (
        <span className="bg-blue-50 text-blue-700 font-bold px-2.5 py-1 rounded-full text-[11px]">
          TOTP
        </span>
      );
    }
    if (method === "EMAIL") {
      return (
        <span className="bg-green-50 text-green-700 font-bold px-2.5 py-1 rounded-full text-[11px]">
          Email OTP
        </span>
      );
    }
    return (
      <span className="bg-slate-100 text-slate-500 font-bold px-2.5 py-1 rounded-full text-[11px]">
        NONE
      </span>
    );
  };

  return (
    <div className="p-8 max-w-7xl mx-auto animate-in fade-in duration-300">
      <div className="mb-8">
        <h1 className="text-3xl font-bold text-slate-900 mb-2">
          Lịch sử đăng nhập
        </h1>
        <p className="text-slate-500">
          Toàn bộ phiên đăng nhập của tài khoản bạn
        </p>
      </div>

      <div className="bg-white rounded-2xl shadow-sm border border-slate-200 overflow-hidden">
        {/* Filters */}
        <div className="p-4 border-b border-slate-100 flex flex-col sm:flex-row gap-4 bg-slate-50/50">
          <div className="relative flex-1">
            <Search className="absolute left-3 top-2.5 w-5 h-5 text-slate-400" />
            <input
              type="text"
              placeholder="Lọc theo thiết bị, IP, trạng thái..."
              className="w-full pl-10 pr-4 py-2 border border-slate-200 rounded-xl focus:ring-2 focus:ring-blue-500 outline-none text-sm bg-white"
            />
          </div>
          <select className="border border-slate-200 rounded-xl px-4 py-2 text-sm text-slate-600 outline-none focus:ring-2 focus:ring-blue-500 bg-white">
            <option>30 ngày</option>
            <option>7 ngày</option>
            <option>Hôm nay</option>
          </select>
          <select className="border border-slate-200 rounded-xl px-4 py-2 text-sm text-slate-600 outline-none focus:ring-2 focus:ring-blue-500 bg-white">
            <option>Tất cả trạng thái</option>
            <option>Thành công</option>
            <option>Bị chặn</option>
          </select>
        </div>

        {/* Table */}
        <div className="overflow-x-auto">
          <table className="w-full text-left text-sm">
            <thead className="bg-slate-50 text-slate-500 font-bold uppercase text-[11px] tracking-wider border-b border-slate-200">
              <tr>
                <th className="px-6 py-4">Thời gian</th>
                <th className="px-4 py-4">Thiết bị / Trình duyệt</th>
                <th className="px-4 py-4">IP</th>
                <th className="px-4 py-4">Vị trí</th>
                <th className="px-4 py-4 text-center">Phương thức MFA</th>
                <th className="px-4 py-4 text-center">Risk</th>
                <th className="px-6 py-4 text-center">Trạng thái</th>
              </tr>
            </thead>
            <tbody className="divide-y divide-slate-100 text-slate-700">
              {isLoading ? (
                <tr>
                  <td
                    colSpan="7"
                    className="px-6 py-8 text-center text-slate-400 animate-pulse"
                  >
                    Đang tải dữ liệu...
                  </td>
                </tr>
              ) : logs.length === 0 ? (
                <tr>
                  <td
                    colSpan="7"
                    className="px-6 py-8 text-center text-slate-400"
                  >
                    Chưa có lịch sử đăng nhập nào.
                  </td>
                </tr>
              ) : (
                logs.map((log, index) => (
                  <tr
                    key={index}
                    className={`hover:bg-slate-50/50 transition-colors ${
                      log.status !== "SUCCESS"
                        ? "bg-red-50/10 hover:bg-red-50/30"
                        : ""
                    }`}
                  >
                    <td className="px-6 py-4 font-mono text-xs text-slate-500 whitespace-nowrap">
                      {formatDateTime(log.loginTime)}
                    </td>
                    <td className="px-4 py-4 font-medium">{log.deviceOs}</td>
                    <td className="px-4 py-4 font-mono text-xs">
                      {log.ipAddress}
                    </td>
                    <td className="px-4 py-4">{log.location}</td>
                    <td className="px-4 py-4 text-center">
                      {renderMfaMethod(log.mfaMethod)}
                    </td>
                    <td className="px-4 py-4 text-center">
                      {renderRiskScore(log.riskScore)}
                    </td>
                    <td className="px-6 py-4 text-center">
                      {renderStatus(log.status)}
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

export default HistoryView;
