// import React, { useState } from "react";
// import { Link, useLocation, useNavigate } from "react-router-dom";
// import {
//   ShieldCheck,
//   MailOpen,
//   ArrowLeft,
//   Loader2,
//   AlertCircle,
// } from "lucide-react";
// import axiosClient from "../utils/axiosClient";

// const VerifyEmailPage = () => {
//   const navigate = useNavigate();
//   const location = useLocation();

//   // Lấy email và userId được truyền từ trang Đăng ký sang
//   const email = location.state?.email || "email của bạn";
//   const userId = location.state?.userId;

//   const [otp, setOtp] = useState("");
//   const [isLoading, setIsLoading] = useState(false);
//   const [error, setError] = useState("");
//   const [success, setSuccess] = useState(false);

//   const handleVerify = async (e) => {
//     e.preventDefault();
//     if (!userId) {
//       setError("Không tìm thấy thông tin tài khoản. Vui lòng đăng ký lại.");
//       return;
//     }

//     setError("");
//     setIsLoading(true);

//     try {
//       // Gọi API Xác thực Email
//       await axiosClient.post("/api/auth/verify-email", {
//         userId: userId,
//         otp: otp,
//       });

//       setSuccess(true);
//       // Đợi 2 giây để người dùng đọc thông báo thành công rồi đẩy về trang Login
//       setTimeout(() => {
//         navigate("/login");
//       }, 2000);
//     } catch (err) {
//       setError(
//         err.response?.data?.message || "Mã OTP không hợp lệ hoặc đã hết hạn.",
//       );
//     } finally {
//       setIsLoading(false);
//     }
//   };

//   return (
//     <div className="min-h-screen bg-slate-50 flex flex-col items-center justify-center p-4">
//       <div className="bg-white rounded-3xl shadow-xl border border-slate-100 w-full max-w-md p-8 text-center">
//         <div className="flex justify-center mb-6">
//           <div className="bg-blue-100 p-4 rounded-full">
//             <MailOpen className="text-blue-600 w-12 h-12" />
//           </div>
//         </div>

//         <h2 className="text-2xl font-bold text-slate-900 mb-2">
//           Kiểm tra Email
//         </h2>
//         <p className="text-slate-500 mb-8 leading-relaxed">
//           Chúng tôi đã gửi mã xác nhận gồm 6 chữ số đến email <br />
//           <span className="font-bold text-slate-800">{email}</span>
//         </p>

//         {error && (
//           <div className="mb-6 p-4 bg-red-50 border border-red-200 text-red-700 text-sm rounded-xl flex items-start gap-3 text-left">
//             <AlertCircle size={20} className="shrink-0 mt-0.5" />
//             <span className="font-semibold">{error}</span>
//           </div>
//         )}

//         {success ? (
//           <div className="mb-6 p-4 bg-green-50 border border-green-200 text-green-700 text-sm rounded-xl flex flex-col items-center gap-2">
//             <ShieldCheck size={32} />
//             <span className="font-bold text-lg">Xác thực thành công!</span>
//             <span>Đang chuyển hướng đến trang đăng nhập...</span>
//           </div>
//         ) : (
//           <form onSubmit={handleVerify} className="space-y-6">
//             <input
//               type="text"
//               required
//               maxLength={6}
//               value={otp}
//               onChange={(e) => setOtp(e.target.value.replace(/\D/g, ""))} // Chỉ cho phép nhập số
//               placeholder="Nhập mã OTP..."
//               className="w-full text-center tracking-[0.5em] text-2xl py-4 bg-slate-50 border border-slate-200 rounded-xl focus:bg-white focus:ring-2 focus:ring-blue-500 outline-none font-bold text-slate-900"
//             />

//             <button
//               type="submit"
//               disabled={isLoading || otp.length < 6}
//               className={`w-full text-white font-bold py-4 rounded-xl transition-all flex items-center justify-center gap-2 ${
//                 isLoading || otp.length < 6
//                   ? "bg-blue-400 cursor-not-allowed"
//                   : "bg-blue-600 hover:bg-blue-700"
//               }`}
//             >
//               {isLoading ? (
//                 <Loader2 className="animate-spin" size={20} />
//               ) : (
//                 "XÁC NHẬN TÀI KHOẢN"
//               )}
//             </button>
//           </form>
//         )}

//         <div className="mt-8">
//           <Link
//             to="/login"
//             className="text-slate-500 text-sm font-medium hover:text-slate-800 inline-flex items-center gap-1"
//           >
//             <ArrowLeft size={16} /> Quay lại trang chủ
//           </Link>
//         </div>
//       </div>
//     </div>
//   );
// };

// export default VerifyEmailPage;
