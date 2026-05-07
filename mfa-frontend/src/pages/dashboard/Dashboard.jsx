// import React from "react";
// import {
//   LayoutDashboard,
//   History,
//   ShieldCheck,
//   Bell,
//   Settings,
//   Key,
//   CalendarDays,
//   Bot,
//   AlertTriangle,
// } from "lucide-react";

// const Dashboard = () => {
//   return (
//     <div className="flex h-screen bg-gray-50 font-sans text-gray-800">
//       {/* ================= SIDEBAR ================= */}
//       <aside className="w-64 bg-white border-r border-gray-200 flex flex-col justify-between">
//         <div>
//           {/* Logo */}
//           <div className="h-16 flex items-center px-6 border-b border-gray-100 mb-4">
//             <ShieldCheck className="w-8 h-8 text-blue-600 mr-2" />
//             <span className="text-xl font-bold text-gray-800">SecureMFA</span>
//           </div>

//           {/* Menu */}
//           <div className="px-4">
//             <p className="text-xs font-semibold text-gray-400 uppercase tracking-wider mb-2 px-2">
//               Cá nhân
//             </p>
//             <nav className="space-y-1">
//               <a
//                 href="#"
//                 className="flex items-center px-3 py-2.5 bg-blue-50 text-blue-600 rounded-lg font-medium"
//               >
//                 <LayoutDashboard className="w-5 h-5 mr-3" /> Dashboard
//               </a>
//               <a
//                 href="#"
//                 className="flex items-center px-3 py-2.5 text-gray-600 hover:bg-gray-50 rounded-lg"
//               >
//                 <History className="w-5 h-5 mr-3" /> Lịch sử đăng nhập
//               </a>
//               <a
//                 href="#"
//                 className="flex items-center px-3 py-2.5 text-gray-600 hover:bg-gray-50 rounded-lg"
//               >
//                 <ShieldCheck className="w-5 h-5 mr-3" /> Bảo mật & MFA
//               </a>
//               <a
//                 href="#"
//                 className="flex items-center justify-between px-3 py-2.5 text-gray-600 hover:bg-gray-50 rounded-lg"
//               >
//                 <div className="flex items-center">
//                   <Bell className="w-5 h-5 mr-3" /> Cảnh báo
//                 </div>
//                 <span className="bg-red-100 text-red-600 text-xs font-bold px-2 py-0.5 rounded-full">
//                   2
//                 </span>
//               </a>
//               <a
//                 href="#"
//                 className="flex items-center px-3 py-2.5 text-gray-600 hover:bg-gray-50 rounded-lg"
//               >
//                 <Settings className="w-5 h-5 mr-3" /> Cài đặt
//               </a>
//             </nav>
//           </div>
//         </div>

//         {/* User Profile Footer */}
//         <div className="p-4 border-t border-gray-100 flex items-center">
//           <div className="w-10 h-10 rounded-full bg-blue-100 text-blue-600 flex items-center justify-center font-bold text-lg mr-3">
//             N
//           </div>
//           <div>
//             <p className="text-sm font-semibold">Nguyễn Văn A</p>
//             <p className="text-xs text-gray-500">USER</p>
//           </div>
//         </div>
//       </aside>

//       {/* ================= MAIN CONTENT ================= */}
//       <main className="flex-1 overflow-y-auto p-8">
//         {/* Header Greeting */}
//         <div className="mb-8">
//           <h1 className="text-3xl font-bold text-gray-900 mb-1">
//             Xin chào, Nguyễn Văn A 👋
//           </h1>
//           <p className="text-gray-500">
//             Tài khoản đang được bảo vệ bởi MFA + AI · localhost:3000
//           </p>
//         </div>

//         {/* 4 Summary Cards */}
//         <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6 mb-8">
//           {/* Card 1: MFA */}
//           <div className="bg-white p-6 rounded-2xl shadow-sm border border-gray-100">
//             <div className="flex justify-between items-start mb-4">
//               <div className="p-3 bg-yellow-50 rounded-lg">
//                 <Key className="w-6 h-6 text-yellow-500" />
//               </div>
//               <span className="bg-green-100 text-green-700 text-xs font-semibold px-2.5 py-1 rounded-full">
//                 Đang bật
//               </span>
//             </div>
//             <h3 className="text-2xl font-bold mb-1">MFA</h3>
//             <p className="text-gray-500 text-sm mb-3">Xác thực 2 bước (TOTP)</p>
//             <p className="text-green-600 text-sm font-medium flex items-center">
//               ✓ Google Authenticator
//             </p>
//           </div>

//           {/* Card 2: Login Count */}
//           <div className="bg-white p-6 rounded-2xl shadow-sm border border-gray-100">
//             <div className="flex justify-between items-start mb-4">
//               <div className="p-3 bg-blue-50 rounded-lg">
//                 <CalendarDays className="w-6 h-6 text-blue-500" />
//               </div>
//             </div>
//             <h3 className="text-2xl font-bold mb-1">24</h3>
//             <p className="text-gray-500 text-sm mb-3">
//               Lần đăng nhập (30 ngày)
//             </p>
//             <p className="text-green-600 text-sm font-medium flex items-center">
//               ↑ +3 so với tháng trước
//             </p>
//           </div>

//           {/* Card 3: Risk Score */}
//           <div className="bg-white p-6 rounded-2xl shadow-sm border border-gray-100">
//             <div className="flex justify-between items-start mb-4">
//               <div className="p-3 bg-purple-50 rounded-lg">
//                 <Bot className="w-6 h-6 text-purple-500" />
//               </div>
//               <span className="bg-green-100 text-green-700 text-xs font-semibold px-2.5 py-1 rounded-full">
//                 Thấp
//               </span>
//             </div>
//             <h3 className="text-2xl font-bold mb-1">0.12</h3>
//             <p className="text-gray-500 text-sm mb-3">Risk score trung bình</p>
//             <p className="text-green-600 text-sm font-medium flex items-center">
//               ↓ Hành vi bình thường
//             </p>
//           </div>

//           {/* Card 4: Alerts */}
//           <div className="bg-white p-6 rounded-2xl shadow-sm border border-gray-100">
//             <div className="flex justify-between items-start mb-4">
//               <div className="p-3 bg-orange-50 rounded-lg">
//                 <AlertTriangle className="w-6 h-6 text-orange-500" />
//               </div>
//               <span className="bg-orange-100 text-orange-700 text-xs font-semibold px-2.5 py-1 rounded-full">
//                 Chú ý
//               </span>
//             </div>
//             <h3 className="text-2xl font-bold mb-1">2</h3>
//             <p className="text-gray-500 text-sm mb-3">Cảnh báo chưa đọc</p>
//             <p className="text-orange-600 text-sm font-medium flex items-center">
//               ↑ +2 tuần này
//             </p>
//           </div>
//         </div>

//         {/* Alert Banners */}
//         <div className="space-y-4 mb-8">
//           <div className="bg-white border border-gray-100 border-l-4 border-l-red-500 p-4 rounded-xl shadow-sm flex justify-between items-center">
//             <div>
//               <p className="font-bold text-gray-800 flex items-center">
//                 <span className="w-2 h-2 rounded-full bg-red-500 mr-2"></span>
//                 Đăng nhập từ thiết bị & IP mới
//               </p>
//               <p className="text-sm text-gray-500 mt-1">
//                 Chrome / Windows 11 · IP: 27.74.210.55 · Hà Nội · Risk: 0.58
//               </p>
//               <p className="text-xs text-gray-400 mt-1">2026-04-05 08:42:31</p>
//             </div>
//             <button className="px-4 py-1.5 border border-gray-200 text-gray-600 text-sm rounded-lg hover:bg-gray-50">
//               Đã hiểu
//             </button>
//           </div>

//           <div className="bg-white border border-gray-100 border-l-4 border-l-blue-500 p-4 rounded-xl shadow-sm flex justify-between items-center">
//             <div>
//               <p className="font-bold text-gray-800 flex items-center">
//                 <span className="w-2 h-2 rounded-full bg-blue-500 mr-2"></span>
//                 OTP gửi thành công • Đăng nhập OK
//               </p>
//               <p className="text-sm text-gray-500 mt-1">
//                 Safari / iOS 17 · IP: 113.185.44.22 · TP. HCM · Risk: 0.09
//               </p>
//               <p className="text-xs text-gray-400 mt-1">2026-04-04 22:17:05</p>
//             </div>
//             <button className="px-4 py-1.5 border border-gray-200 text-gray-600 text-sm rounded-lg hover:bg-gray-50">
//               Đã hiểu
//             </button>
//           </div>
//         </div>

//         {/* Recent Activity Table */}
//         <div className="bg-white rounded-2xl shadow-sm border border-gray-100 overflow-hidden">
//           <div className="px-6 py-5 border-b border-gray-100 flex justify-between items-center">
//             <h3 className="font-bold text-lg">Hoạt động gần đây</h3>
//             <button className="text-sm text-gray-500 border border-gray-200 px-3 py-1.5 rounded-lg hover:bg-gray-50">
//               Xem tất cả →
//             </button>
//           </div>
//           <div className="overflow-x-auto">
//             <table className="w-full text-left text-sm text-gray-600">
//               <thead className="bg-gray-50 text-gray-400 uppercase text-xs font-semibold">
//                 <tr>
//                   <th className="px-6 py-4">Thời gian</th>
//                   <th className="px-6 py-4">Thiết bị</th>
//                   <th className="px-6 py-4">IP / Vị trí</th>
//                   <th className="px-6 py-4">Risk</th>
//                   <th className="px-6 py-4">Trạng thái</th>
//                 </tr>
//               </thead>
//               <tbody className="divide-y divide-gray-100">
//                 <tr className="hover:bg-gray-50">
//                   <td className="px-6 py-4">2026-04-05 08:42</td>
//                   <td className="px-6 py-4">Chrome / Windows 11</td>
//                   <td className="px-6 py-4">27.74.x.x · Hà Nội</td>
//                   <td className="px-6 py-4 font-bold text-orange-500">0.58</td>
//                   <td className="px-6 py-4">
//                     <span className="bg-green-100 text-green-700 px-2.5 py-1 rounded-full text-xs font-medium">
//                       ● Thành công
//                     </span>
//                   </td>
//                 </tr>
//                 <tr className="hover:bg-gray-50">
//                   <td className="px-6 py-4">2026-04-04 22:17</td>
//                   <td className="px-6 py-4">Safari / iOS 17</td>
//                   <td className="px-6 py-4">113.x.x.x · TP. HCM</td>
//                   <td className="px-6 py-4 font-bold text-green-500">0.09</td>
//                   <td className="px-6 py-4">
//                     <span className="bg-green-100 text-green-700 px-2.5 py-1 rounded-full text-xs font-medium">
//                       ● Thành công
//                     </span>
//                   </td>
//                 </tr>
//                 <tr className="hover:bg-gray-50">
//                   <td className="px-6 py-4">2026-04-03 23:54</td>
//                   <td className="px-6 py-4">Firefox / Ubuntu</td>
//                   <td className="px-6 py-4">14.211.x.x · Đà Nẵng</td>
//                   <td className="px-6 py-4 font-bold text-red-500">0.91</td>
//                   <td className="px-6 py-4">
//                     <span className="bg-red-100 text-red-700 px-2.5 py-1 rounded-full text-xs font-medium">
//                       ● Bị chặn
//                     </span>
//                   </td>
//                 </tr>
//                 <tr className="hover:bg-gray-50">
//                   <td className="px-6 py-4">2026-04-03 09:05</td>
//                   <td className="px-6 py-4">Chrome / macOS</td>
//                   <td className="px-6 py-4">192.168.1.x · Nội bộ</td>
//                   <td className="px-6 py-4 font-bold text-green-500">0.04</td>
//                   <td className="px-6 py-4">
//                     <span className="bg-green-100 text-green-700 px-2.5 py-1 rounded-full text-xs font-medium">
//                       ● Thành công
//                     </span>
//                   </td>
//                 </tr>
//               </tbody>
//             </table>
//           </div>
//         </div>
//       </main>
//     </div>
//   );
// };

// export default Dashboard;
