import React from "react";
import {
  ShieldCheck,
  Activity,
  Bot,
  AlertTriangle,
  Monitor,
  Smartphone,
  MapPin,
  Globe,
  ArrowRight,
} from "lucide-react";

const DashboardViewTest = () => {
  return (
    <div className="p-8 max-w-[1400px] mx-auto bg-[#F8FAFC] min-h-screen font-sans">
      {/* ================= HEADER ================= */}
      <div className="mb-8 flex justify-between items-end">
        <div>
          <h1 className="text-3xl font-extrabold text-gray-900 tracking-tight mb-2">
            Xin chào, Hoang Nguyen 👋
          </h1>
          <p className="text-gray-500 text-sm flex items-center">
            Tài khoản đang được bảo vệ bởi
            <span className="font-semibold text-indigo-600 mx-1 flex items-center">
              MFA + AI Core
            </span>
            · localhost:3000
          </p>
        </div>
        <button className="px-4 py-2 bg-indigo-600 hover:bg-indigo-700 text-white text-sm font-medium rounded-lg shadow-sm transition-colors">
          Xuất báo cáo
        </button>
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
              100<span className="text-sm text-gray-400 font-normal">/100</span>
            </span>
          </div>
          <h3 className="text-sm font-semibold text-gray-700">
            Sức khỏe bảo mật
          </h3>
          <p className="text-gray-400 text-xs mt-1 mb-3">
            MFA (TOTP) đang hoạt động
          </p>
          {/* Progress Bar */}
          <div className="w-full bg-gray-100 rounded-full h-1.5">
            <div
              className="bg-green-500 h-1.5 rounded-full"
              style={{ width: "100%" }}
            ></div>
          </div>
        </div>

        {/* Card 2: Login Traffic */}
        <div className="bg-white rounded-2xl border border-gray-100 p-6 shadow-sm">
          <div className="flex justify-between items-start mb-4">
            <div className="p-2.5 bg-blue-50 text-blue-600 rounded-xl">
              <Activity size={22} />
            </div>
            <span className="px-2.5 py-1 text-xs font-semibold bg-blue-50 text-blue-700 rounded-md">
              ↑ 12%
            </span>
          </div>
          <h3 className="text-sm font-semibold text-gray-700">
            Lưu lượng truy cập (30 ngày)
          </h3>
          <div className="flex items-end mt-1">
            <span className="text-3xl font-bold text-gray-900 mr-3">24</span>
            {/* Fake Sparkline SVG */}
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
            <p className="text-green-600 text-xs mt-1 font-medium">
              ↓ Hành vi bình thường
            </p>
          </div>
          {/* Radial Donut Chart */}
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
                strokeDasharray="12, 100"
                fill="none"
                d="M18 2.0845 a 15.9155 15.9155 0 0 1 0 31.831 a 15.9155 15.9155 0 0 1 0 -31.831"
              />
            </svg>
            <div className="absolute inset-0 flex items-center justify-center text-sm font-bold text-gray-800">
              0.12
            </div>
          </div>
        </div>

        {/* Card 4: Alerts */}
        <div className="bg-gradient-to-br from-red-50 to-white rounded-2xl border border-red-100 p-6 shadow-sm">
          <div className="flex justify-between items-start mb-4">
            <div className="p-2.5 bg-red-100 text-red-600 rounded-xl">
              <AlertTriangle size={22} />
            </div>
            <span className="flex h-3 w-3 relative">
              <span className="animate-ping absolute inline-flex h-full w-full rounded-full bg-red-400 opacity-75"></span>
              <span className="relative inline-flex rounded-full h-3 w-3 bg-red-500"></span>
            </span>
          </div>
          <h3 className="text-sm font-semibold text-gray-700">
            Cảnh báo bảo mật
          </h3>
          <div className="mt-1 flex items-baseline">
            <span className="text-3xl font-bold text-red-600 mr-2">2</span>
            <span className="text-xs text-red-500 font-medium">
              chưa giải quyết
            </span>
          </div>
        </div>
      </div>

      {/* ================= GRID DƯỚI: TABLE & MAP ================= */}
      <div className="grid grid-cols-1 lg:grid-cols-3 gap-6">
        {/* Lịch sử hoạt động (Table) - Chiếm 2 cột */}
        <div className="lg:col-span-2 bg-white rounded-2xl border border-gray-100 shadow-sm overflow-hidden flex flex-col">
          <div className="p-5 border-b border-gray-100 flex justify-between items-center bg-white">
            <div>
              <h2 className="text-lg font-bold text-gray-900">
                Nhật ký truy cập AI
              </h2>
              <p className="text-xs text-gray-500 mt-1">
                Các phiên đăng nhập được phân tích theo thời gian thực
              </p>
            </div>
            <button className="text-sm font-medium text-indigo-600 hover:text-indigo-700 flex items-center">
              Xem tất cả <ArrowRight size={16} className="ml-1" />
            </button>
          </div>

          <div className="overflow-x-auto">
            <table className="w-full text-left text-sm">
              <thead className="bg-gray-50 text-gray-500 text-xs uppercase font-semibold">
                <tr>
                  <th className="px-5 py-4">Thiết bị & Thời gian</th>
                  <th className="px-5 py-4">IP / Vị trí</th>
                  <th className="px-5 py-4">AI Insights</th>
                  <th className="px-5 py-4 text-center">Risk</th>
                </tr>
              </thead>
              <tbody className="divide-y divide-gray-100 text-gray-700">
                {/* Row 1 - Current Session */}
                <tr className="bg-indigo-50/30 hover:bg-indigo-50/60 transition-colors">
                  <td className="px-5 py-4">
                    <div className="flex items-center">
                      <div className="p-2 bg-white rounded-lg border border-gray-200 mr-3 text-gray-600">
                        <Monitor size={18} />
                      </div>
                      <div>
                        <div className="font-bold text-gray-900 flex items-center">
                          Chrome / Windows
                          <span className="ml-2 px-2 py-0.5 text-[10px] uppercase font-bold bg-indigo-100 text-indigo-700 rounded-md">
                            Thiết bị này
                          </span>
                        </div>
                        <div className="text-xs text-gray-500 mt-0.5">
                          Vừa xong
                        </div>
                      </div>
                    </div>
                  </td>
                  <td className="px-5 py-4 text-gray-600">
                    <div className="font-medium">192.168.1.55</div>
                    <div className="text-xs text-gray-500 flex items-center mt-0.5">
                      <MapPin size={12} className="mr-1" /> Da Nang, VN
                    </div>
                  </td>
                  <td className="px-5 py-4">
                    <span className="px-2 py-1 text-xs bg-gray-100 text-gray-600 rounded-md">
                      Hành vi bình thường
                    </span>
                  </td>
                  <td className="px-5 py-4 text-center">
                    <div className="inline-flex items-center justify-center px-2.5 py-1 rounded-full bg-green-100 text-green-700 font-bold text-xs">
                      <span className="w-1.5 h-1.5 rounded-full bg-green-500 mr-1.5 animate-pulse"></span>
                      10
                    </div>
                  </td>
                </tr>

                {/* Row 2 - Critical Blocked */}
                <tr className="hover:bg-gray-50 transition-colors">
                  <td className="px-5 py-4">
                    <div className="flex items-center">
                      <div className="p-2 bg-red-50 rounded-lg border border-red-100 mr-3 text-red-500">
                        <Globe size={18} />
                      </div>
                      <div>
                        <div className="font-bold text-gray-900">
                          Safari / MacOS
                        </div>
                        <div className="text-xs text-gray-500 mt-0.5">
                          20:12 Hôm nay
                        </div>
                      </div>
                    </div>
                  </td>
                  <td className="px-5 py-4 text-gray-600">
                    <div className="font-medium">192.168.1.217</div>
                    <div className="text-xs text-red-500 font-medium flex items-center mt-0.5">
                      <MapPin size={12} className="mr-1" /> Tokyo, JP
                    </div>
                  </td>
                  <td className="px-5 py-4">
                    <div className="flex flex-wrap gap-1">
                      <span className="px-2 py-1 text-[11px] font-medium bg-red-100 text-red-700 rounded-md border border-red-200">
                        Địa chỉ IP lạ
                      </span>
                      <span className="px-2 py-1 text-[11px] font-medium bg-orange-100 text-orange-700 rounded-md border border-orange-200">
                        Sai pass liên tục
                      </span>
                    </div>
                  </td>
                  <td className="px-5 py-4 text-center">
                    <div className="inline-flex items-center justify-center px-2.5 py-1 rounded-full bg-red-100 text-red-700 font-bold text-xs">
                      <span className="w-1.5 h-1.5 rounded-full bg-red-600 mr-1.5"></span>
                      85
                    </div>
                  </td>
                </tr>

                {/* Row 3 - Medium Risk */}
                <tr className="hover:bg-gray-50 transition-colors">
                  <td className="px-5 py-4">
                    <div className="flex items-center">
                      <div className="p-2 bg-gray-50 rounded-lg border border-gray-200 mr-3 text-gray-600">
                        <Smartphone size={18} />
                      </div>
                      <div>
                        <div className="font-bold text-gray-900">
                          Firefox / Android
                        </div>
                        <div className="text-xs text-gray-500 mt-0.5">
                          15:05 Hôm qua
                        </div>
                      </div>
                    </div>
                  </td>
                  <td className="px-5 py-4 text-gray-600">
                    <div className="font-medium">192.168.1.88</div>
                    <div className="text-xs text-gray-500 flex items-center mt-0.5">
                      <MapPin size={12} className="mr-1" /> Ho Chi Minh, VN
                    </div>
                  </td>
                  <td className="px-5 py-4">
                    <span className="px-2 py-1 text-[11px] font-medium bg-yellow-100 text-yellow-700 rounded-md border border-yellow-200">
                      Khác giờ sinh hoạt
                    </span>
                  </td>
                  <td className="px-5 py-4 text-center">
                    <div className="inline-flex items-center justify-center px-2.5 py-1 rounded-full bg-yellow-100 text-yellow-700 font-bold text-xs">
                      <span className="w-1.5 h-1.5 rounded-full bg-yellow-500 mr-1.5"></span>
                      45
                    </div>
                  </td>
                </tr>
              </tbody>
            </table>
          </div>
        </div>

        {/* Map Widget / Activity Summary - Chiếm 1 cột */}
        <div className="col-span-1 bg-gray-900 rounded-2xl border border-gray-800 shadow-lg p-6 relative overflow-hidden text-white flex flex-col justify-between">
          {/* Background Map Placeholder (CSS pattern) */}
          <div
            className="absolute inset-0 opacity-10"
            style={{
              backgroundImage: "radial-gradient(#4f46e5 1px, transparent 1px)",
              backgroundSize: "16px 16px",
            }}
          ></div>

          <div className="relative z-10">
            <h2 className="text-lg font-bold mb-1 flex items-center">
              <Globe size={18} className="mr-2 text-indigo-400" /> Bản đồ rủi ro
            </h2>
            <p className="text-gray-400 text-xs mb-6">
              Truy cập toàn cầu trong 7 ngày
            </p>

            <div className="space-y-4">
              <div className="flex justify-between items-center pb-3 border-b border-gray-800">
                <div className="flex items-center">
                  <span className="w-2 h-2 rounded-full bg-green-500 mr-3"></span>
                  <span className="text-sm">Việt Nam</span>
                </div>
                <span className="text-sm font-bold">22</span>
              </div>
              <div className="flex justify-between items-center pb-3 border-b border-gray-800">
                <div className="flex items-center">
                  <span className="w-2 h-2 rounded-full bg-red-500 mr-3"></span>
                  <span className="text-sm">Nhật Bản</span>
                </div>
                <span className="text-sm font-bold text-red-400">1</span>
              </div>
              <div className="flex justify-between items-center pb-3">
                <div className="flex items-center">
                  <span className="w-2 h-2 rounded-full bg-red-500 mr-3"></span>
                  <span className="text-sm">Hoa Kỳ</span>
                </div>
                <span className="text-sm font-bold text-red-400">1</span>
              </div>
            </div>
          </div>

          <div className="relative z-10 mt-8 pt-4 border-t border-gray-800">
            <div className="text-xs text-gray-400">
              Trạng thái hệ thống giám sát
            </div>
            <div className="text-sm font-bold text-indigo-400 mt-1 flex items-center">
              <Activity size={14} className="mr-1 animate-pulse" /> Đang bảo vệ
              chủ động
            </div>
          </div>
        </div>
      </div>
    </div>
  );
};

export default DashboardViewTest;
