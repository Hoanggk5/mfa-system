import React, { useState } from "react";
import {
  LayoutDashboard,
  History,
  ShieldCheck,
  Bell,
  Settings,
  Key,
  CalendarDays,
  Bot,
  AlertTriangle,
  User,
  Search,
  Smartphone,
  Lock,
  LogOut,
  X,
  QrCode,
  BarChart3,
} from "lucide-react";

const UserLayout = () => {
  // Quản lý tab đang hiển thị: 'dashboard', 'history', 'security'
  const [activeTab, setActiveTab] = useState("dashboard");

  return (
    <div className="flex h-screen bg-slate-50 font-sans text-slate-800">
      {/* ================= SIDEBAR ================= */}
      <aside className="w-64 bg-white border-r border-slate-200 flex flex-col justify-between shrink-0">
        <div>
          <div className="h-16 flex items-center px-6 border-b border-slate-100 mb-4">
            <ShieldCheck className="w-8 h-8 text-blue-600 mr-2" />
            <span className="text-xl font-bold text-slate-900">SecureMFA</span>
          </div>

          <div className="px-4">
            <p className="text-xs font-bold text-slate-400 uppercase tracking-wider mb-3 px-2">
              Cá nhân
            </p>
            <nav className="space-y-1.5">
              <button
                onClick={() => setActiveTab("dashboard")}
                className={`w-full flex items-center px-3 py-2.5 rounded-xl font-medium transition-colors ${
                  activeTab === "dashboard"
                    ? "bg-blue-50 text-blue-600"
                    : "text-slate-600 hover:bg-slate-50"
                }`}
              >
                <LayoutDashboard className="w-5 h-5 mr-3" /> Dashboard
              </button>
              <button
                onClick={() => setActiveTab("history")}
                className={`w-full flex items-center px-3 py-2.5 rounded-xl font-medium transition-colors ${
                  activeTab === "history"
                    ? "bg-blue-50 text-blue-600"
                    : "text-slate-600 hover:bg-slate-50"
                }`}
              >
                <History className="w-5 h-5 mr-3" /> Lịch sử đăng nhập
              </button>
              <button
                onClick={() => setActiveTab("security")}
                className={`w-full flex items-center px-3 py-2.5 rounded-xl font-medium transition-colors ${
                  activeTab === "security"
                    ? "bg-blue-50 text-blue-600"
                    : "text-slate-600 hover:bg-slate-50"
                }`}
              >
                <ShieldCheck className="w-5 h-5 mr-3" /> Bảo mật & MFA
              </button>
              <button className="w-full flex items-center justify-between px-3 py-2.5 text-slate-600 hover:bg-slate-50 rounded-xl font-medium">
                <div className="flex items-center">
                  <Bell className="w-5 h-5 mr-3" /> Cảnh báo
                </div>
                <span className="bg-red-100 text-red-600 text-xs font-bold px-2 py-0.5 rounded-full">
                  2
                </span>
              </button>
              <button className="w-full flex items-center px-3 py-2.5 text-slate-600 hover:bg-slate-50 rounded-xl font-medium">
                <Settings className="w-5 h-5 mr-3" /> Cài đặt
              </button>
            </nav>
          </div>
        </div>

        {/* User Profile Footer */}
        <div className="p-4 border-t border-slate-100 flex items-center">
          <div className="w-10 h-10 rounded-full bg-blue-100 text-blue-600 flex items-center justify-center font-bold text-lg mr-3">
            N
          </div>
          <div>
            <p className="text-sm font-bold text-slate-900">Nguyễn Văn A</p>
            <p className="text-xs text-slate-500 font-medium">USER</p>
          </div>
        </div>
      </aside>

      {/* ================= MAIN CONTENT AREA ================= */}
      <main className="flex-1 overflow-y-auto">
        {activeTab === "dashboard" && (
          <DashboardView setActiveTab={setActiveTab} />
        )}
        {/* {activeTab === "history" && <HistoryView />} */}
        {activeTab === "security" && <SecurityView />}
      </main>
    </div>
  );
};

/* ======================================================================
   1. VIEW: LỊCH SỬ ĐĂNG NHẬP
   ====================================================================== */
// const HistoryView = () => {
//   return (
//     <div className="p-8 max-w-7xl mx-auto animate-in fade-in duration-300">
//       <div className="mb-8">
//         <h1 className="text-3xl font-bold text-slate-900 mb-2">
//           Lịch sử đăng nhập
//         </h1>
//         <p className="text-slate-500">
//           Toàn bộ phiên đăng nhập của tài khoản bạn
//         </p>
//       </div>

//       <div className="bg-white rounded-2xl shadow-sm border border-slate-200 overflow-hidden">
//         {/* Filters */}
//         <div className="p-4 border-b border-slate-100 flex flex-col sm:flex-row gap-4 bg-slate-50/50">
//           <div className="relative flex-1">
//             <Search className="absolute left-3 top-2.5 w-5 h-5 text-slate-400" />
//             <input
//               type="text"
//               placeholder="Lọc theo thiết bị, IP, trạng thái..."
//               className="w-full pl-10 pr-4 py-2 border border-slate-200 rounded-xl focus:ring-2 focus:ring-blue-500 outline-none text-sm bg-white"
//             />
//           </div>
//           <select className="border border-slate-200 rounded-xl px-4 py-2 text-sm text-slate-600 outline-none focus:ring-2 focus:ring-blue-500 bg-white">
//             <option>30 ngày</option>
//             <option>7 ngày</option>
//             <option>Hôm nay</option>
//           </select>
//           <select className="border border-slate-200 rounded-xl px-4 py-2 text-sm text-slate-600 outline-none focus:ring-2 focus:ring-blue-500 bg-white">
//             <option>Tất cả trạng thái</option>
//             <option>Thành công</option>
//             <option>Bị chặn</option>
//           </select>
//         </div>

//         {/* Table */}
//         <div className="overflow-x-auto">
//           <table className="w-full text-left text-sm">
//             <thead className="bg-slate-50 text-slate-500 font-bold uppercase text-[11px] tracking-wider border-b border-slate-200">
//               <tr>
//                 <th className="px-6 py-4">Thời gian</th>
//                 <th className="px-4 py-4">Thiết bị / Trình duyệt</th>
//                 <th className="px-4 py-4">IP</th>
//                 <th className="px-4 py-4">Vị trí</th>
//                 <th className="px-4 py-4 text-center">Phương thức MFA</th>
//                 <th className="px-4 py-4 text-center">Risk</th>
//                 <th className="px-6 py-4 text-center">Trạng thái</th>
//               </tr>
//             </thead>
//             <tbody className="divide-y divide-slate-100 text-slate-700">
//               <tr className="hover:bg-slate-50/50">
//                 <td className="px-6 py-4 font-mono text-xs text-slate-500">
//                   2026-04-05 08:42:31
//                 </td>
//                 <td className="px-4 py-4 font-medium">Chrome 120 / Win 11</td>
//                 <td className="px-4 py-4 font-mono text-xs">27.74.210.55</td>
//                 <td className="px-4 py-4">Hà Nội</td>
//                 <td className="px-4 py-4 text-center">
//                   <span className="bg-blue-50 text-blue-700 font-bold px-2.5 py-1 rounded-full text-[11px]">
//                     TOTP
//                   </span>
//                 </td>
//                 <td className="px-4 py-4 text-center font-bold text-orange-500">
//                   0.58
//                 </td>
//                 <td className="px-6 py-4 text-center">
//                   <span className="bg-green-100 text-green-700 px-3 py-1 rounded-full text-xs font-bold">
//                     Thành công
//                   </span>
//                 </td>
//               </tr>
//               <tr className="hover:bg-slate-50/50">
//                 <td className="px-6 py-4 font-mono text-xs text-slate-500">
//                   2026-04-04 22:17:05
//                 </td>
//                 <td className="px-4 py-4 font-medium">Safari / iOS 17</td>
//                 <td className="px-4 py-4 font-mono text-xs">113.185.44.22</td>
//                 <td className="px-4 py-4">TP. HCM</td>
//                 <td className="px-4 py-4 text-center">
//                   <span className="bg-green-50 text-green-700 font-bold px-2.5 py-1 rounded-full text-[11px]">
//                     Email OTP
//                   </span>
//                 </td>
//                 <td className="px-4 py-4 text-center font-bold text-green-600">
//                   0.09
//                 </td>
//                 <td className="px-6 py-4 text-center">
//                   <span className="bg-green-100 text-green-700 px-3 py-1 rounded-full text-xs font-bold">
//                     Thành công
//                   </span>
//                 </td>
//               </tr>
//               <tr className="hover:bg-red-50/30 bg-red-50/10">
//                 <td className="px-6 py-4 font-mono text-xs text-slate-500">
//                   2026-04-03 23:54:09
//                 </td>
//                 <td className="px-4 py-4 font-medium">Firefox 121 / Ubuntu</td>
//                 <td className="px-4 py-4 font-mono text-xs">14.211.88.140</td>
//                 <td className="px-4 py-4">Đà Nẵng</td>
//                 <td className="px-4 py-4 text-center">
//                   <span className="bg-red-50 text-red-700 font-bold px-2.5 py-1 rounded-full text-[11px]">
//                     Không qua
//                   </span>
//                 </td>
//                 <td className="px-4 py-4 text-center font-bold text-red-600">
//                   0.91
//                 </td>
//                 <td className="px-6 py-4 text-center">
//                   <span className="bg-red-100 text-red-700 px-3 py-1 rounded-full text-xs font-bold">
//                     Bị chặn
//                   </span>
//                 </td>
//               </tr>
//               <tr className="hover:bg-slate-50/50">
//                 <td className="px-6 py-4 font-mono text-xs text-slate-500">
//                   2026-04-03 09:05:18
//                 </td>
//                 <td className="px-4 py-4 font-medium">Chrome / macOS 14</td>
//                 <td className="px-4 py-4 font-mono text-xs">192.168.1.100</td>
//                 <td className="px-4 py-4">Nội bộ</td>
//                 <td className="px-4 py-4 text-center">
//                   <span className="bg-green-50 text-green-700 font-bold px-2.5 py-1 rounded-full text-[11px]">
//                     Email OTP
//                   </span>
//                 </td>
//                 <td className="px-4 py-4 text-center font-bold text-green-600">
//                   0.04
//                 </td>
//                 <td className="px-6 py-4 text-center">
//                   <span className="bg-green-100 text-green-700 px-3 py-1 rounded-full text-xs font-bold">
//                     Thành công
//                   </span>
//                 </td>
//               </tr>
//               <tr className="hover:bg-slate-50/50">
//                 <td className="px-6 py-4 font-mono text-xs text-slate-500">
//                   2026-04-02 15:22:44
//                 </td>
//                 <td className="px-4 py-4 font-medium">Edge / Windows 10</td>
//                 <td className="px-4 py-4 font-mono text-xs">192.168.1.105</td>
//                 <td className="px-4 py-4">Nội bộ</td>
//                 <td className="px-4 py-4 text-center">
//                   <span className="bg-green-50 text-green-700 font-bold px-2.5 py-1 rounded-full text-[11px]">
//                     Email OTP
//                   </span>
//                 </td>
//                 <td className="px-4 py-4 text-center font-bold text-green-600">
//                   0.03
//                 </td>
//                 <td className="px-6 py-4 text-center">
//                   <span className="bg-green-100 text-green-700 px-3 py-1 rounded-full text-xs font-bold">
//                     Thành công
//                   </span>
//                 </td>
//               </tr>
//             </tbody>
//           </table>
//         </div>
//       </div>
//     </div>
//   );
// };

/* ======================================================================
   2. VIEW: BẢO MẬT & MFA (CÓ MODAL CHỈNH SỬA HỒ SƠ)
   ====================================================================== */
const SecurityView = () => {
  const [showEditModal, setShowEditModal] = useState(false);

  return (
    <div className="p-8 max-w-7xl mx-auto animate-in fade-in duration-300">
      {/* --- Modal Chỉnh sửa hồ sơ --- */}
      {showEditModal && (
        <div className="fixed inset-0 bg-slate-900/50 backdrop-blur-sm z-50 flex items-center justify-center p-4 animate-in fade-in">
          <div className="bg-white rounded-2xl shadow-xl w-full max-w-md overflow-hidden">
            <div className="flex justify-between items-center p-6 border-b border-slate-100">
              <h3 className="font-bold text-lg text-slate-900">
                Chỉnh sửa hồ sơ
              </h3>
              <button
                onClick={() => setShowEditModal(false)}
                className="text-slate-400 hover:text-slate-600"
              >
                <X className="w-5 h-5" />
              </button>
            </div>
            <div className="p-6 space-y-4">
              <div>
                <label className="text-xs font-bold text-slate-500 uppercase">
                  Họ và tên
                </label>
                <input
                  type="text"
                  defaultValue="Nguyễn Văn A"
                  className="w-full mt-1 px-4 py-2 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-blue-500 outline-none"
                />
              </div>
              <div>
                <label className="text-xs font-bold text-slate-500 uppercase">
                  Email
                </label>
                <input
                  type="email"
                  defaultValue="nguyen.van.a@email.com"
                  disabled
                  className="w-full mt-1 px-4 py-2 bg-slate-100 text-slate-500 border border-slate-200 rounded-xl cursor-not-allowed"
                />
                <p className="text-xs text-slate-400 mt-1">
                  Email không thể thay đổi do liên kết với MFA.
                </p>
              </div>
            </div>
            <div className="p-6 border-t border-slate-100 flex justify-end gap-3 bg-slate-50">
              <button
                onClick={() => setShowEditModal(false)}
                className="px-4 py-2 font-bold text-slate-600 hover:bg-slate-200 rounded-xl transition-colors"
              >
                Hủy
              </button>
              <button
                onClick={() => setShowEditModal(false)}
                className="px-4 py-2 font-bold text-white bg-blue-600 hover:bg-blue-700 rounded-xl transition-colors shadow-sm"
              >
                Lưu thay đổi
              </button>
            </div>
          </div>
        </div>
      )}
      {/* ----------------------------- */}

      <div className="mb-8">
        <h1 className="text-3xl font-bold text-slate-900 mb-2">
          Hồ sơ & Bảo mật
        </h1>
        <p className="text-slate-500">Quản lý tài khoản và cài đặt xác thực</p>
      </div>

      {/* Profile Card */}
      <div className="bg-white p-6 rounded-2xl shadow-sm border border-slate-200 flex flex-col md:flex-row justify-between items-center mb-8 gap-4">
        <div className="flex items-center gap-5">
          <div className="w-16 h-16 rounded-2xl bg-blue-100 text-blue-600 flex items-center justify-center font-bold text-3xl shrink-0">
            N
          </div>
          <div>
            <h2 className="text-2xl font-bold text-slate-900 mb-1">
              Nguyễn Văn A
            </h2>
            <p className="text-slate-500 text-sm mb-3">
              nguyen.van.a@email.com · Tham gia 01/2026
            </p>
            <div className="flex gap-2">
              <span className="bg-green-100 text-green-700 text-[10px] font-bold px-2 py-0.5 rounded uppercase">
                ✓ MFA Bật
              </span>
              <span className="bg-blue-100 text-blue-700 text-[10px] font-bold px-2 py-0.5 rounded uppercase">
                TOTP
              </span>
              <span className="bg-green-50 text-green-600 border border-green-200 text-[10px] font-bold px-2 py-0.5 rounded uppercase">
                Tài khoản hoạt động
              </span>
            </div>
          </div>
        </div>
        <button
          onClick={() => setShowEditModal(true)}
          className="px-5 py-2 border border-slate-300 text-slate-700 font-bold rounded-xl hover:bg-slate-50 transition-colors shadow-sm whitespace-nowrap"
        >
          Chỉnh sửa hồ sơ
        </button>
      </div>

      {/* Main Grid */}
      <div className="grid grid-cols-1 lg:grid-cols-2 gap-8">
        {/* Cột trái: Thiết lập TOTP */}
        <div className="bg-white rounded-2xl shadow-sm border border-slate-200 overflow-hidden">
          <div className="p-6 border-b border-slate-100 flex justify-between items-center bg-slate-50/50">
            <h3 className="font-bold text-lg text-slate-900 flex items-center gap-2">
              <Smartphone className="w-5 h-5 text-blue-600" /> Thiết lập TOTP
            </h3>
            <span className="bg-green-100 text-green-700 text-xs font-bold px-3 py-1 rounded-full">
              Đang hoạt động
            </span>
          </div>
          <div className="p-8 flex flex-col items-center text-center">
            <p className="text-sm text-slate-500 mb-6 font-medium">
              Quét QR bằng Google Authenticator
            </p>

            {/* Fake QR Code */}
            <div className="w-48 h-48 bg-white border-2 border-slate-200 rounded-xl flex items-center justify-center mb-6 relative overflow-hidden">
              <QrCode className="w-40 h-40 text-slate-800" strokeWidth={1} />
            </div>

            <div className="w-full bg-slate-50 border border-slate-200 p-3 rounded-xl mb-2">
              <p className="font-mono font-bold text-blue-600 tracking-widest text-lg">
                J B S W Y 3 D P E H P K 3 P X P
              </p>
            </div>
            <p className="text-xs text-slate-400 mb-8">
              Secret key — nhập thủ công nếu không quét được QR
            </p>

            <div className="w-full text-left">
              <label className="text-xs font-bold text-slate-500 uppercase tracking-wider block mb-2">
                Nhập mã 6 số để xác nhận
              </label>
              <input
                type="text"
                placeholder="-  -  -  -  -  -"
                className="w-full text-center text-2xl tracking-[1em] font-bold py-4 bg-white border border-slate-300 rounded-xl focus:ring-2 focus:ring-blue-500 outline-none mb-4"
              />
              <button className="w-full bg-green-600 hover:bg-green-700 text-white font-bold py-3.5 rounded-xl transition-colors shadow-sm flex justify-center items-center gap-2">
                ✓ Kích hoạt TOTP
              </button>
            </div>
          </div>
        </div>

        {/* Cột phải: Cài đặt chung & Thống kê */}
        <div className="space-y-8">
          {/* Cài đặt bảo mật */}
          <div className="bg-white rounded-2xl shadow-sm border border-slate-200 overflow-hidden">
            <div className="p-6 border-b border-slate-100 bg-slate-50/50">
              <h3 className="font-bold text-lg text-slate-900 flex items-center gap-2">
                <Lock className="w-5 h-5 text-orange-500" /> Cài đặt bảo mật
              </h3>
            </div>
            <div className="divide-y divide-slate-100">
              <div className="p-6 flex justify-between items-center">
                <div>
                  <p className="font-bold text-slate-900">Phương thức MFA</p>
                  <p className="text-sm text-slate-500">Hiện dùng TOTP</p>
                </div>
                <button className="px-4 py-1.5 border border-slate-300 text-slate-600 text-sm font-bold rounded-lg hover:bg-slate-50">
                  Đổi sang Email
                </button>
              </div>
              <div className="p-6 flex justify-between items-center">
                <div>
                  <p className="font-bold text-slate-900">Đổi mật khẩu</p>
                  <p className="text-sm text-slate-500">
                    Cập nhật 14 ngày trước
                  </p>
                </div>
                <button className="px-4 py-1.5 border border-slate-300 text-slate-600 text-sm font-bold rounded-lg hover:bg-slate-50">
                  Đổi
                </button>
              </div>
              <div className="p-6 flex justify-between items-center">
                <div>
                  <p className="font-bold text-slate-900">Thiết bị tin cậy</p>
                  <p className="text-sm text-slate-500">3 thiết bị đã lưu</p>
                </div>
                <button className="px-4 py-1.5 border border-slate-300 text-slate-600 text-sm font-bold rounded-lg hover:bg-slate-50">
                  Quản lý
                </button>
              </div>
              <div className="p-6 flex justify-between items-center bg-red-50/30">
                <div>
                  <p className="font-bold text-red-700">Đăng xuất tất cả</p>
                  <p className="text-sm text-red-500/80">Hủy toàn bộ phiên</p>
                </div>
                <button className="px-4 py-2 bg-red-600 text-white text-sm font-bold rounded-lg hover:bg-red-700 shadow-sm flex items-center gap-2">
                  Đăng xuất <LogOut className="w-4 h-4" />
                </button>
              </div>
            </div>
          </div>

          {/* Thống kê bảo mật */}
          {/* Thống kê bảo mật (Đã được chuẩn hóa UX) */}
          <div className="bg-white rounded-2xl shadow-sm border border-slate-200 overflow-hidden">
            <div className="p-5 border-b border-slate-100 bg-slate-50/50 flex justify-between items-center">
              <h3 className="font-bold text-lg text-slate-900 flex items-center gap-2">
                <BarChart3 className="w-5 h-5 text-indigo-500" /> Thống kê bảo
                mật
              </h3>
              <span className="text-xs font-bold text-slate-400 bg-white px-2.5 py-1 rounded-md border border-slate-200 shadow-sm">
                30 ngày qua
              </span>
            </div>

            <div className="divide-y divide-slate-100">
              {/* 1. Trạng thái tài khoản */}
              <div className="p-4 flex justify-between items-center hover:bg-slate-50 transition-colors">
                <div className="flex items-center gap-3">
                  <div className="p-2 bg-green-100 text-green-600 rounded-lg">
                    <ShieldCheck size={18} />
                  </div>
                  <div>
                    <p className="font-bold text-slate-700 text-sm">
                      Trạng thái tài khoản
                    </p>
                  </div>
                </div>
                <span className="px-3 py-1 bg-green-100 text-green-700 text-xs font-bold rounded-full">
                  Tuyệt đối an toàn
                </span>
              </div>

              {/* 2. Ngăn chặn xâm nhập */}
              <div className="p-4 flex justify-between items-center hover:bg-slate-50 transition-colors">
                <div className="flex items-center gap-3">
                  <div className="p-2 bg-red-100 text-red-600 rounded-lg">
                    <ShieldAlert size={18} />
                  </div>
                  <div>
                    <p className="font-bold text-slate-700 text-sm">
                      Ngăn chặn xâm nhập
                    </p>
                    <p className="text-[11px] text-slate-400 mt-0.5">
                      Sai mật khẩu / OTP
                    </p>
                  </div>
                </div>
                <p className="font-bold text-red-600 bg-red-50 px-2 py-1 rounded text-sm">
                  2 lần
                </p>
              </div>

              {/* 3. Cảnh báo thiết bị lạ */}
              <div className="p-4 flex justify-between items-center hover:bg-slate-50 transition-colors">
                <div className="flex items-center gap-3">
                  <div className="p-2 bg-orange-100 text-orange-600 rounded-lg">
                    <AlertTriangle size={18} />
                  </div>
                  <div>
                    <p className="font-bold text-slate-700 text-sm">
                      Đăng nhập từ vị trí lạ
                    </p>
                    <p className="text-[11px] text-slate-400 mt-0.5">
                      Phát hiện bất thường
                    </p>
                  </div>
                </div>
                <p className="font-bold text-slate-400 text-sm">0 lần</p>
              </div>

              {/* 4. Bảo vệ bởi MFA */}
              <div className="p-4 flex justify-between items-center hover:bg-slate-50 transition-colors">
                <div className="flex items-center gap-3">
                  <div className="p-2 bg-blue-100 text-blue-600 rounded-lg">
                    <Lock size={18} />
                  </div>
                  <div>
                    <p className="font-bold text-slate-700 text-sm">
                      Xác thực MFA thành công
                    </p>
                    <p className="text-[11px] text-slate-400 mt-0.5">
                      Mã OTP hợp lệ
                    </p>
                  </div>
                </div>
                <p className="font-bold text-blue-600 text-sm">18 lần</p>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  );
};

/* ======================================================================
   3. VIEW: DASHBOARD (Giữ nguyên code cũ của bạn)
   ====================================================================== */
const DashboardView = ({ setActiveTab }) => {
  return (
    <div className="p-8 max-w-7xl mx-auto animate-in fade-in duration-300">
      <div className="mb-8">
        <h1 className="text-3xl font-bold text-gray-900 mb-1">
          Xin chào, Nguyễn Văn A 👋
        </h1>
        <p className="text-gray-500">
          Tài khoản đang được bảo vệ bởi MFA + AI · localhost:3000
        </p>
      </div>
      {/* ... (Đoạn Code 4 thẻ Cards của bạn để nguyên ở đây) ... */}

      {/* Nút Xem tất cả trong Recent Activity giờ có thể chuyển sang tab History */}
      <div className="bg-white rounded-2xl shadow-sm border border-gray-100 overflow-hidden mt-8">
        <div className="px-6 py-5 border-b border-gray-100 flex justify-between items-center bg-slate-50/50">
          <h3 className="font-bold text-lg">Hoạt động gần đây</h3>
          <button
            onClick={() => setActiveTab("history")}
            className="text-sm font-bold text-blue-600 border border-blue-200 bg-blue-50 px-4 py-1.5 rounded-lg hover:bg-blue-100 transition-colors"
          >
            Xem tất cả →
          </button>
        </div>
        {/* ... (Table Dashboard cũ của bạn) ... */}
        <div className="p-6 text-center text-slate-400 font-medium">
          (Bảng Dashboard Summary hiển thị ở đây)
        </div>
      </div>
    </div>
  );
};

export default UserLayout;
