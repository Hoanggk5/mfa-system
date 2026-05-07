import React, { useState, useEffect } from "react";
import { NavLink, Outlet, Link } from "react-router-dom";
import {
  LayoutDashboard,
  History,
  ShieldCheck,
  Bell,
  Settings,
  Cpu,
  Users,
} from "lucide-react";

// 👉 IMPORT CÁC THÀNH PHẦN REAL-TIME
import useRealtimeLogout from "../../hooks/useRealtimeLogout";
import SecurityTerminal from "../../components/SecurityTerminal";
import NotificationBell from "./NotificationBell";

const UserLayout = () => {
  // 👉 KÍCH HOẠT REAL-TIME TẠI ĐÂY
  // Hook này sẽ chạy ngay khi UserLayout xuất hiện (ngay sau khi Login)
  // Nó trả về danh sách logs để Terminal hiển thị
  const { logs } = useRealtimeLogout();

  // 👉 LẤY THÔNG TIN USER TỪ BỘ NHỚ
  const [userRole, setUserRole] = useState("USER");
  const [userName, setUserName] = useState("Đang tải...");

  useEffect(() => {
    const storedUser = localStorage.getItem("userInfo");
    if (storedUser && storedUser !== "undefined") {
      try {
        const parsed = JSON.parse(storedUser);
        const user = parsed.data?.user || parsed.data || parsed.user || parsed;
        setUserRole(user.role || "USER");
        setUserName(user.fullName || user.username || "Người dùng");
      } catch (e) {
        console.error("Lỗi khi đọc dữ liệu user:", e);
      }
    }
  }, []);

  const avatarLetter = userName.charAt(0).toUpperCase();

  return (
    <div className="flex h-screen bg-slate-50 font-sans text-slate-800 relative">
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
              <NavLink
                to="/dashboard"
                end
                className={({ isActive }) =>
                  `w-full flex items-center px-3 py-2.5 rounded-xl font-medium transition-colors ${
                    isActive
                      ? "bg-blue-50 text-blue-600"
                      : "text-slate-600 hover:bg-slate-50"
                  }`
                }
              >
                <LayoutDashboard className="w-5 h-5 mr-3" /> Dashboard
              </NavLink>
              <NavLink
                to="/dashboard/history"
                className={({ isActive }) =>
                  `w-full flex items-center px-3 py-2.5 rounded-xl font-medium transition-colors ${
                    isActive
                      ? "bg-blue-50 text-blue-600"
                      : "text-slate-600 hover:bg-slate-50"
                  }`
                }
              >
                <History className="w-5 h-5 mr-3" /> Lịch sử đăng nhập
              </NavLink>
              <NavLink
                to="/dashboard/security"
                className={({ isActive }) =>
                  `w-full flex items-center px-3 py-2.5 rounded-xl font-medium transition-colors ${
                    isActive
                      ? "bg-blue-50 text-blue-600"
                      : "text-slate-600 hover:bg-slate-50"
                  }`
                }
              >
                <ShieldCheck className="w-5 h-5 mr-3" /> Bảo mật & MFA
              </NavLink>
              <NotificationBell />
              <button className="w-full flex items-center px-3 py-2.5 text-slate-600 hover:bg-slate-50 rounded-xl font-medium">
                <Settings className="w-5 h-5 mr-3" /> Cài đặt
              </button>
            </nav>
          </div>

          {/* 👉 NẾU LÀ ADMIN THÌ SẼ XUẤT HIỆN THÊM KHỐI MENU NÀY */}
          {userRole === "ADMIN" && (
            <div className="px-4 mt-6 border-t border-slate-100 pt-4">
              <p className="text-xs font-bold text-slate-400 uppercase tracking-wider mb-3 px-2">
                Quản trị viên
              </p>
              <nav className="space-y-1.5">
                <Link
                  to="/admin"
                  className="w-full flex items-center px-3 py-2.5 rounded-xl font-medium transition-colors text-slate-600 hover:bg-slate-50"
                >
                  <Cpu className="w-5 h-5 mr-3" /> Dashboard AI
                </Link>
                <Link
                  to="/admin"
                  className="w-full flex items-center px-3 py-2.5 rounded-xl font-medium transition-colors text-slate-600 hover:bg-slate-50"
                >
                  <Users className="w-5 h-5 mr-3" /> Quản lý Users
                </Link>
                <Link
                  to="/admin"
                  className="w-full flex items-center px-3 py-2.5 rounded-xl font-medium transition-colors text-slate-600 hover:bg-slate-50"
                >
                  <Users className="w-5 h-5 mr-3" /> Quản lý Logs
                </Link>
              </nav>
            </div>
          )}
        </div>

        {/* User Profile Footer */}
        <div className="p-4 border-t border-slate-100 flex items-center">
          <div className="w-10 h-10 rounded-full bg-blue-100 text-blue-600 flex items-center justify-center font-bold text-lg mr-3">
            {avatarLetter}
          </div>
          <div>
            <p className="text-sm font-bold text-slate-900">{userName}</p>
            <p className="text-xs text-slate-500 font-medium uppercase">
              {userRole}
            </p>
          </div>
        </div>
      </aside>

      {/* ================= MAIN CONTENT AREA ================= */}
      <main className="flex-1 overflow-y-auto relative">
        <Outlet />

        {/* 👉 ĐẶT TERMINAL Ở ĐÂY */}
        {/* Nó sẽ luôn "nổi" ở góc màn hình dù bạn đang ở trang con nào */}
        {/* <SecurityTerminal logs={logs} /> */}
      </main>
    </div>
  );
};

export default UserLayout;
