// import React from "react";
// import {
//   BrowserRouter as Router,
//   Routes,
//   Route,
//   Navigate,
// } from "react-router-dom";
// import LoginPage from "./pages/auth/LoginPage";
// import RegisterPage from "./pages/auth/RegisterPage";
// import AdminPages from "./pages/admin/AdminPages";
// import UserLayout from "./pages/dashboard/UserLayout";
// import DashboardView from "./pages/dashboard/DashboardView";
// import HistoryView from "./pages/dashboard/HistoryView";
// import SecurityView from "./pages/dashboard/SecurityView";
// import ProtectedRoute from "./pages/dashboard/ProtectedRoute";
// import VerifyMfaPage from "./pages/auth/VerifyMfaPage";

// // 👉 IMPORT HOOK VÀ COMPONENT HIỂN THỊ
// import useRealtimeLogout from "./hooks/useRealtimeLogout";
// import SecurityTerminal from "./components/SecurityTerminal";

// function App() {
//   // 👉 1. Lấy logs từ Hook ra
//   // Hook này sẽ tự động chạy ngầm mỗi khi App render (nếu có token)
//   const { logs } = useRealtimeLogout();

//   return (
//     <Router>
//       {/* 👉 2. Đặt SecurityTerminal ở đây để nó "nổi" trên mọi trang */}
//       {/* Nó sẽ chỉ hiện nếu trong logs có dữ liệu */}
//       <SecurityTerminal logs={logs} />

//       <Routes>
//         {/* Nếu vào trang chủ "/" thì tự chuyển hướng sang "/login" */}
//         <Route path="/" element={<Navigate to="/login" />} />

//         {/* Public Routes */}
//         <Route path="/login" element={<LoginPage />} />
//         <Route path="/register" element={<RegisterPage />} />
//         <Route path="/verify-mfa" element={<VerifyMfaPage />} />

//         {/* Protected Routes (Các trang yêu cầu Login) */}
//         <Route
//           path="/dashboard"
//           element={
//             <ProtectedRoute>
//               <UserLayout />
//             </ProtectedRoute>
//           }
//         >
//           <Route index element={<DashboardView />} />
//           <Route path="history" element={<HistoryView />} />
//           <Route path="security" element={<SecurityView />} />
//         </Route>

//         <Route path="/admin" element={<AdminPages />} />
//       </Routes>
//     </Router>
//   );
// }

// export default App;
import React from "react";
import {
  BrowserRouter as Router,
  Routes,
  Route,
  Navigate,
} from "react-router-dom";

// Các trang Auth
import LoginPage from "./pages/auth/LoginPage";
import RegisterPage from "./pages/auth/RegisterPage";
import VerifyMfaPage from "./pages/auth/VerifyMfaPage";

// Các trang Dashboard và Layout
import UserLayout from "./pages/dashboard/UserLayout";
import DashboardView from "./pages/dashboard/DashboardView";
import HistoryView from "./pages/dashboard/HistoryView";
import SecurityView from "./pages/dashboard/SecurityView";
import DashboardViewTest from "./pages/dashboard/dashboardtest";
// Bảo vệ Route
import ProtectedRoute from "./pages/dashboard/ProtectedRoute";

// Các trang khác
import AdminPages from "./pages/admin/AdminPages";
// import Notification from "./pages/dashboard/NotificationBell";

function App() {
  return (
    <Router>
      {/* LƯU Ý: Đã xóa useRealtimeLogout() và <SecurityTerminal /> tại đây.
         Chúng hiện đã nằm bên trong UserLayout.
      */}
      <Routes>
        {/* Điều hướng mặc định */}
        <Route path="/" element={<Navigate to="/login" />} />

        {/* Các trang công khai (Không cần Login) */}
        <Route path="/login" element={<LoginPage />} />
        <Route path="/register" element={<RegisterPage />} />
        <Route path="/register" element={<RegisterPage />} />
        <Route path="/verify-mfa" element={<VerifyMfaPage />} />
        <Route path="/dashboard-test" element={<DashboardViewTest />} />
        {/* <Route path="/notification" element={<Notification />} /> */}

        {/* Cụm trang Bảo mật (Yêu cầu Login) */}
        <Route
          path="/dashboard"
          element={
            <ProtectedRoute>
              <UserLayout /> {/* 👈 Hook Real-time sẽ bắt đầu chạy từ đây */}
            </ProtectedRoute>
          }
        >
          {/* Các trang con nằm bên trong UserLayout */}
          <Route index element={<DashboardView />} />
          <Route path="history" element={<HistoryView />} />
          <Route path="security" element={<SecurityView />} />
        </Route>

        {/* Quản trị viên */}
        <Route path="/admin" element={<AdminPages />} />
      </Routes>
    </Router>
  );
}

export default App;
