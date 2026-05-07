// import React, { useState, useEffect, useRef } from "react";
// import {
//   ArrowRight,
//   Bot,
//   ShieldCheck,
//   Smartphone,
//   AlertCircle,
//   Loader2,
// } from "lucide-react";
// import { Link, useNavigate } from "react-router-dom";
// // import axios from "axios";
// import axiosClient from "../utils/axiosClient";

// const OtpPage = () => {
//   const navigate = useNavigate();

//   // Quản lý 6 ô nhập mã OTP
//   const [otp, setOtp] = useState(["", "", "", "", "", ""]);
//   const inputRefs = useRef([]);

//   // Quản lý trạng thái gọi API
//   const [isLoading, setIsLoading] = useState(false);
//   const [error, setError] = useState("");

//   // Bộ đếm ngược 5 phút (300 giây)
//   const [timeLeft, setTimeLeft] = useState(300);

//   useEffect(() => {
//     if (timeLeft <= 0) return;
//     const timerId = setInterval(() => setTimeLeft((prev) => prev - 1), 1000);
//     return () => clearInterval(timerId);
//   }, [timeLeft]);

//   // Format thời gian hiển thị (MM:SS)
//   const formatTime = (seconds) => {
//     const m = Math.floor(seconds / 60);
//     const s = seconds % 60;
//     return `${m.toString().padStart(2, "0")}:${s.toString().padStart(2, "0")}`;
//   };

//   // Logic tự động nhảy ô khi nhập số
//   const handleChange = (e, index) => {
//     const value = e.target.value;
//     if (isNaN(value)) return; // Chỉ cho phép nhập số

//     const newOtp = [...otp];
//     // Lấy ký tự cuối cùng (để đè lên nếu gõ nhanh)
//     newOtp[index] = value.substring(value.length - 1);
//     setOtp(newOtp);

//     // Tự động nhảy sang ô tiếp theo nếu có dữ liệu
//     if (value && index < 5) {
//       inputRefs.current[index + 1].focus();
//     }
//   };

//   // Logic lùi ô khi bấm Backspace
//   const handleKeyDown = (e, index) => {
//     if (e.key === "Backspace" && !otp[index] && index > 0) {
//       inputRefs.current[index - 1].focus();
//     }
//   };

//   // Hàm xử lý gửi API xác thực OTP
//   const handleVerifyOtp = async (e) => {
//     e.preventDefault();
//     setError("");

//     // Gom 6 phần tử mảng thành 1 chuỗi (VD: "123456")
//     const mfaCode = otp.join("");
//     if (mfaCode.length < 6) {
//       setError("Vui lòng nhập đầy đủ 6 số xác thực.");
//       return;
//     }

//     // Lấy sessionToken đã lưu từ bước Login
//     const sessionToken = localStorage.getItem("sessionToken");
//     if (!sessionToken) {
//       setError(
//         "Phiên đăng nhập không hợp lệ hoặc đã hết hạn. Vui lòng đăng nhập lại.",
//       );
//       setTimeout(() => navigate("/login"), 2000); // Chờ 2s rồi quay về trang login
//       return;
//     }

//     setIsLoading(true);

//     try {
//       const response = await axiosClient.post("/api/auth/verify-login-otp", {
//         sessionToken: sessionToken,
//         mfaCode: mfaCode,
//       });

//       const data = response.data.data; // Bóc dữ liệu từ ApiResponse

//       // Thành công: Lưu accessToken, xóa bỏ sessionToken rác và vào Dashboard
//       localStorage.setItem("accessToken", data.accessToken);
//       localStorage.removeItem("sessionToken");

//       navigate("/dashboard");
//     } catch (err) {
//       const code = err.response?.data?.code;
//       const message = err.response?.data?.message;

//       if (code === "OTP_EXPIRED") {
//         setError("⏰ OTP đã hết hạn, vui lòng gửi lại");
//       } else if (code === "OTP_INVALID") {
//         setError("❌ " + message);
//       } else if (code === "OTP_LOCKED") {
//         setError("🔒 " + message);
//       } else if (code === "OTP_RATE_LIMIT") {
//         setError("🚫 " + message);
//       } else {
//         setError("⚠️ Lỗi hệ thống");
//       }
//       // Tùy chọn: Làm sạch các ô OTP khi nhập sai để user gõ lại
//       // setOtp(["", "", "", "", "", ""]);
//       // inputRefs.current[0].focus();
//     } finally {
//       setIsLoading(false);
//     }
//   };

//   return (
//     <div className="min-h-screen flex flex-col items-center justify-center p-4">
//       <div className="text-center mb-6">
//         <h1 className="text-4xl font-bold text-white mb-2 flex items-center justify-center gap-2">
//           <span className="bg-blue-600 p-2 rounded-lg text-2xl">🛡️</span>{" "}
//           SecureMFA
//         </h1>
//         <p className="text-slate-400">Bước 2 — Xác thực đa yếu tố</p>
//       </div>

//       <div className="bg-white rounded-3xl shadow-2xl w-full max-w-md overflow-hidden">
//         <div className="flex border-b">
//           <div className="flex-1 p-4 text-center text-green-600 font-medium flex items-center justify-center gap-1">
//             <ShieldCheck size={18} /> Mật khẩu
//           </div>
//           <div className="flex-1 p-4 text-center border-b-4 border-blue-600 bg-blue-50 text-blue-600 font-bold">
//             2. Xác thực OTP
//           </div>
//           <div className="flex-1 p-4 text-center text-gray-400">
//             3. AI kiểm tra
//           </div>
//         </div>

//         <div className="p-8">
//           <div className="text-center mb-6">
//             <h2 className="text-xl font-bold text-slate-800">
//               Nhập mã xác thực
//             </h2>
//             <p className="text-sm text-slate-500 mt-1">
//               Mã OTP đã gửi đến{" "}
//               <span className="font-bold text-slate-700">email của bạn</span>
//             </p>
//           </div>

//           {/* Vùng hiển thị lỗi */}
//           {error && (
//             <div className="mb-6 p-3 bg-red-50 border border-red-200 text-red-600 text-sm rounded-xl flex items-center gap-2 animate-pulse">
//               <AlertCircle size={18} />
//               <span className="font-medium">{error}</span>
//             </div>
//           )}

//           <form className="space-y-6" onSubmit={handleVerifyOtp}>
//             <div className="flex justify-between gap-2">
//               {otp.map((digit, index) => (
//                 <input
//                   key={index}
//                   ref={(el) => (inputRefs.current[index] = el)}
//                   type="text"
//                   maxLength={1}
//                   value={digit}
//                   onChange={(e) => handleChange(e, index)}
//                   onKeyDown={(e) => handleKeyDown(e, index)}
//                   className="w-12 h-14 text-center text-2xl font-bold text-blue-600 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-blue-500 focus:border-blue-500 outline-none transition"
//                 />
//               ))}
//             </div>

//             <div className="flex justify-between items-center text-sm">
//               <span className="text-slate-500">
//                 Hết hạn sau:{" "}
//                 <span className="font-bold text-red-500">
//                   {formatTime(timeLeft)}
//                 </span>
//               </span>
//               <button
//                 type="button"
//                 className="text-blue-600 font-bold hover:underline"
//               >
//                 Gửi lại OTP
//               </button>
//             </div>

//             <div className="mt-6 p-4 bg-green-50 border border-green-100 rounded-xl">
//               <div className="flex justify-between items-center mb-2">
//                 <span className="flex items-center gap-2 text-sm font-bold text-slate-700">
//                   <Bot size={16} className="text-blue-600" /> AI đang phân tích
//                   hành vi...
//                 </span>
//                 <span className="px-2 py-0.5 bg-green-200 text-green-700 text-xs font-bold rounded-full">
//                   An toàn
//                 </span>
//               </div>
//               <div className="w-full bg-slate-200 rounded-full h-1.5 mb-2">
//                 <div
//                   className="bg-green-500 h-1.5 rounded-full"
//                   style={{ width: "18%" }}
//                 ></div>
//               </div>
//               <div className="flex justify-between text-xs text-slate-500">
//                 <span>
//                   Risk score: <strong className="text-green-600">0.18</strong>
//                 </span>
//                 <span>Thiết bị quen thuộc</span>
//               </div>
//             </div>

//             <button
//               type="submit"
//               disabled={isLoading || timeLeft <= 0}
//               className={`w-full text-white font-bold py-4 rounded-xl transition flex items-center justify-center gap-2 ${
//                 isLoading || timeLeft <= 0
//                   ? "bg-slate-400 cursor-not-allowed"
//                   : "bg-slate-900 hover:bg-slate-800"
//               }`}
//             >
//               {isLoading ? (
//                 <>
//                   Đang xác thực...{" "}
//                   <Loader2 className="animate-spin" size={20} />
//                 </>
//               ) : (
//                 <>
//                   Xác nhận <ArrowRight size={20} />
//                 </>
//               )}
//             </button>

//             <button
//               type="button"
//               className="w-full bg-yellow-50 hover:bg-yellow-100 text-yellow-700 border border-yellow-200 font-bold py-3 rounded-xl transition flex items-center justify-center gap-2 mt-3"
//             >
//               <Smartphone size={18} /> Dùng Google Authenticator (TOTP)
//             </button>
//           </form>

//           <div className="mt-6 text-center">
//             <Link
//               to="/login"
//               className="text-sm text-slate-400 hover:text-slate-600 hover:underline"
//             >
//               ← Quay lại trang đăng nhập
//             </Link>
//           </div>
//         </div>
//       </div>
//     </div>
//   );
// };

// export default OtpPage;
