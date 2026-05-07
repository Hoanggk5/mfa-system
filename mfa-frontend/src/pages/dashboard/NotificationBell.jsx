import React, { useState, useEffect, useRef } from "react";
import {
  Bell,
  AlertTriangle,
  Check,
  Monitor,
  MapPin,
  Globe,
} from "lucide-react";
import axiosClient from "../utils/axiosClient";

const NotificationBell = () => {
  const [alerts, setAlerts] = useState([]);
  const [isOpen, setIsOpen] = useState(false);
  const dropdownRef = useRef(null);

  const fetchAlerts = async () => {
    try {
      const response = await axiosClient.get("/api/dashboard/security-alerts");

      // Trích xuất dữ liệu: Hỗ trợ cả trường hợp bọc trong .data hoặc trả thẳng mảng
      const alertList = response.data.data || response.data;
      if (Array.isArray(alertList)) {
        setAlerts(alertList);
      }
    } catch (error) {
      console.error("Không thể lấy cảnh báo:", error);
    }
  };

  const handleMarkAsRead = async (alertId) => {
    try {
      const response = await axiosClient.put(
        `/api/dashboard/security-alerts/resolve/${alertId}`,
      );

      // Bỏ check 'success', chỉ cần API trả về dữ liệu thành công (status 200)
      if (response.status === 200 || response.data) {
        setAlerts((prev) => {
          const updated = prev.filter((a) => a.id !== alertId);
          if (updated.length === 0) {
            setIsOpen(false);
          }
          return updated;
        });
      }
    } catch (error) {
      console.error("Lỗi xử lý cảnh báo:", error);
    }
  };

  useEffect(() => {
    fetchAlerts();
    const timer = setInterval(fetchAlerts, 60000);
    return () => clearInterval(timer);
  }, []);

  useEffect(() => {
    const handleOutsideClick = (event) => {
      if (dropdownRef.current && !dropdownRef.current.contains(event.target)) {
        setIsOpen(false);
      }
    };

    document.addEventListener("mousedown", handleOutsideClick);
    return () => document.removeEventListener("mousedown", handleOutsideClick);
  }, []);

  const formatDateTime = (dateStr) => {
    if (!dateStr) return "---";
    return new Date(dateStr).toLocaleString("vi-VN");
  };

  return (
    <div className="relative w-full" ref={dropdownRef}>
      {/* Button */}
      <button
        onClick={() => setIsOpen((prev) => !prev)}
        className="w-full flex items-center justify-between px-3 py-2.5 rounded-xl font-medium text-slate-600 hover:bg-slate-50 transition-all"
      >
        <div className="flex items-center">
          <Bell
            className={`w-5 h-5 mr-3 ${
              alerts.length > 0
                ? "text-red-500 animate-pulse"
                : "text-slate-500"
            }`}
          />
          <span>Cảnh báo</span>
        </div>

        {alerts.length > 0 && (
          <span className="min-w-5 h-5 px-1.5 flex items-center justify-center rounded-full bg-red-500 text-white text-[10px] font-bold">
            {alerts.length}
          </span>
        )}
      </button>

      {/* Dropdown */}
      {isOpen && (
        <div className="absolute left-full top-0 ml-3 w-[390px] bg-white rounded-2xl border border-slate-200 shadow-2xl z-50 overflow-hidden animate-in fade-in zoom-in-95 duration-200">
          {/* Header */}
          <div className="px-5 py-4 border-b bg-gradient-to-r from-red-50 to-orange-50">
            <div className="flex items-center justify-between">
              <h3 className="font-bold text-slate-800">Cảnh báo bảo mật</h3>
              <span className="text-xs font-semibold text-red-600 bg-red-100 px-2 py-1 rounded-full">
                {alerts.length} mới
              </span>
            </div>
          </div>

          {/* Content */}
          <div className="max-h-[450px] overflow-y-auto">
            {alerts.length === 0 ? (
              <div className="p-10 text-center">
                <Bell className="w-12 h-12 mx-auto text-slate-300 mb-3" />
                <p className="text-slate-500 font-medium">
                  Không có cảnh báo mới
                </p>
              </div>
            ) : (
              alerts.map((alert) => (
                <div
                  key={alert.id}
                  className="p-5 border-b last:border-b-0 hover:bg-slate-50 transition-colors"
                >
                  <div className="flex gap-4">
                    <div className="shrink-0 w-11 h-11 rounded-2xl bg-red-100 flex items-center justify-center">
                      <AlertTriangle className="w-5 h-5 text-red-500" />
                    </div>

                    <div className="flex-1 min-w-0">
                      <h4 className="text-sm font-bold text-slate-800 mb-3">
                        Phát hiện đăng nhập bất thường
                      </h4>

                      <div className="space-y-2 text-xs">
                        <div className="flex items-center gap-2 text-slate-600">
                          <Monitor className="w-3.5 h-3.5" />
                          <span>
                            {alert.browser || "Unknown"} •{" "}
                            {alert.os || "Unknown"}
                          </span>
                        </div>

                        <div className="flex items-center gap-2 text-slate-600">
                          <Globe className="w-3.5 h-3.5" />
                          <span className="font-mono">
                            {alert.ipAddress || "Unknown"}
                          </span>
                        </div>

                        <div className="flex items-center gap-2 text-slate-600">
                          <MapPin className="w-3.5 h-3.5" />
                          <span>
                            {alert.city
                              ? `${alert.city}, ${alert.country}`
                              : "Không xác định"}
                          </span>
                        </div>
                      </div>

                      <div className="mt-4 flex items-center justify-between">
                        <span className="text-[11px] text-slate-400">
                          {formatDateTime(alert.loginTime)}
                        </span>

                        <button
                          onClick={() => handleMarkAsRead(alert.id)}
                          className="inline-flex items-center gap-1.5 px-3 py-1.5 rounded-lg bg-blue-600 hover:bg-blue-700 text-white text-xs font-semibold transition-colors"
                        >
                          <Check className="w-3.5 h-3.5" />
                          Đã hiểu
                        </button>
                      </div>
                    </div>
                  </div>
                </div>
              ))
            )}
          </div>
        </div>
      )}
    </div>
  );
};

export default NotificationBell;
