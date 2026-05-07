// ===============================
// DeviceManager.jsx (Chuẩn JWT Session)
// ===============================

import React, { useState, useEffect } from "react";
import {
  Monitor,
  Smartphone,
  MapPin,
  Clock,
  LogOut,
  AlertTriangle,
  ShieldCheck,
  Activity,
} from "lucide-react";
import axiosClient from "../utils/axiosClient";

const DeviceManager = () => {
  const [devices, setDevices] = useState([]);
  const [isLoading, setIsLoading] = useState(true);

  /**
   * Lấy danh sách phiên đăng nhập
   */
  const fetchDevices = async () => {
    try {
      setIsLoading(true);
      const response = await axiosClient.get("/api/security/devices");
      setDevices(response.data.data || []);
    } catch (error) {
      console.error("Lỗi tải danh sách thiết bị:", error);
    } finally {
      setIsLoading(false);
    }
  };

  useEffect(() => {
    fetchDevices();
  }, []);

  /**
   * Đăng xuất 1 thiết bị
   */
  const handleRevoke = async (sessionId) => {
    const confirmed = window.confirm(
      "Bạn có chắc chắn muốn đăng xuất thiết bị này?",
    );

    if (!confirmed) return;

    try {
      await axiosClient.delete(`/api/security/devices/${sessionId}`);
      await fetchDevices();
    } catch (error) {
      alert(
        error.response?.data?.message || "Không thể đăng xuất thiết bị này.",
      );
    }
  };

  /**
   * Đăng xuất tất cả thiết bị khác
   */
  const handleRevokeAll = async () => {
    const confirmed = window.confirm(
      "Hành động này sẽ đăng xuất khỏi tất cả thiết bị khác. Tiếp tục?",
    );

    if (!confirmed) return;

    try {
      await axiosClient.post("/api/security/devices/revoke-all");
      await fetchDevices();
    } catch (error) {
      alert(
        error.response?.data?.message || "Không thể đăng xuất tất cả thiết bị.",
      );
    }
  };

  /**
   * Icon thiết bị
   */
  const renderIcon = (deviceName = "") => {
    const name = deviceName.toLowerCase();

    if (
      name.includes("windows") ||
      name.includes("mac") ||
      name.includes("linux")
    ) {
      return <Monitor className="text-slate-500" size={24} />;
    }

    return <Smartphone className="text-slate-500" size={24} />;
  };

  /**
   * Format thời gian
   */
  const formatDate = (value) => {
    if (!value) return "Không xác định";

    return new Intl.DateTimeFormat("vi-VN", {
      hour: "2-digit",
      minute: "2-digit",
      second: "2-digit",
      day: "2-digit",
      month: "2-digit",
      year: "numeric",
    }).format(new Date(value));
  };

  const otherDevices = devices.filter((d) => !d.current);

  return (
    <div className="bg-white rounded-2xl border border-slate-200 shadow-sm overflow-hidden">
      {/* Header */}
      <div className="p-6 border-b bg-slate-50 flex justify-between items-center">
        <div>
          <h2 className="text-xl font-bold text-slate-800 flex items-center gap-2">
            <ShieldCheck className="text-blue-600" size={24} />
            Phiên đăng nhập
          </h2>
          <p className="text-sm text-slate-500 mt-1">
            Quản lý các thiết bị đang đăng nhập tài khoản của bạn.
          </p>
        </div>

        <span className="px-4 py-2 rounded-full bg-blue-100 text-blue-700 text-sm font-bold">
          {devices.length} thiết bị
        </span>
      </div>

      {/* Content */}
      <div className="p-6">
        {isLoading ? (
          <div className="text-center py-10 text-slate-400 animate-pulse">
            Đang tải danh sách thiết bị...
          </div>
        ) : devices.length === 0 ? (
          <div className="text-center py-10 text-slate-400">
            Không có phiên đăng nhập nào.
          </div>
        ) : (
          <div className="space-y-4">
            {devices.map((device) => (
              <div
                key={device.sessionId}
                className={`border rounded-2xl p-5 transition hover:shadow-md ${
                  device.current
                    ? "border-green-200 bg-green-50"
                    : "border-slate-200 hover:border-blue-200"
                }`}
              >
                <div className="flex flex-col lg:flex-row lg:items-center lg:justify-between gap-5">
                  <div className="flex items-start gap-4">
                    <div className="p-3 bg-slate-100 rounded-full">
                      {renderIcon(device.deviceName)}
                    </div>

                    <div>
                      <h3 className="font-bold text-slate-800 flex items-center gap-2 flex-wrap">
                        {device.deviceName}

                        {device.current && (
                          <span className="text-xs bg-green-100 text-green-700 px-2 py-1 rounded-full uppercase">
                            Thiết bị hiện tại
                          </span>
                        )}
                      </h3>

                      <div className="mt-3 space-y-1 text-sm text-slate-500">
                        <div className="flex items-center gap-2">
                          <MapPin size={14} />
                          {device.location}
                        </div>

                        <div className="flex items-center gap-2">
                          <Activity size={14} />
                          Hoạt động gần nhất:{" "}
                          {formatDate(device.lastAccessTime)}
                        </div>

                        <div className="flex items-center gap-2">
                          <Clock size={14} />
                          Đăng nhập: {formatDate(device.loginTime)}
                        </div>

                        <div className="font-mono text-xs bg-slate-100 inline-block px-2 py-1 rounded mt-2">
                          {device.ipAddress}
                        </div>
                      </div>
                    </div>
                  </div>

                  {!device.current && (
                    <button
                      onClick={() => handleRevoke(device.sessionId)}
                      className="px-5 py-2 rounded-xl text-red-600 hover:bg-red-50 font-semibold transition"
                    >
                      <span className="flex items-center gap-2">
                        <LogOut size={18} />
                        Đăng xuất
                      </span>
                    </button>
                  )}
                </div>
              </div>
            ))}
          </div>
        )}
      </div>

      {/* Danger Zone */}
      <div className="border-t border-red-100 bg-red-50 p-6 flex flex-col md:flex-row md:items-center md:justify-between gap-4">
        <div>
          <h3 className="font-bold text-red-700 flex items-center gap-2">
            <AlertTriangle size={18} />
            Đăng xuất tất cả thiết bị khác
          </h3>

          <p className="text-sm text-red-500 mt-1">
            Sử dụng khi bạn nghi ngờ tài khoản bị truy cập trái phép.
          </p>
        </div>

        <button
          onClick={handleRevokeAll}
          disabled={otherDevices.length === 0}
          className={`px-5 py-3 rounded-xl font-bold transition flex items-center gap-2 ${
            otherDevices.length === 0
              ? "bg-slate-200 text-slate-400 cursor-not-allowed"
              : "bg-red-600 text-white hover:bg-red-700 shadow"
          }`}
        >
          <LogOut size={18} />
          Đăng xuất tất cả
        </button>
      </div>
    </div>
  );
};

export default DeviceManager;
