import React, { useState } from "react";
import {
  User,
  Mail,
  Lock,
  Eye,
  EyeOff,
  UserPlus,
  ArrowLeft,
  Loader2,
  AlertCircle,
  ShieldCheck,
} from "lucide-react";
import { Link, useNavigate } from "react-router-dom";
import axiosClient from "../utils/axiosClient";

const RegisterPage = () => {
  const navigate = useNavigate();

  // State quản lý UI
  const [showPassword, setShowPassword] = useState(false);
  const [isLoading, setIsLoading] = useState(false);
  const [error, setError] = useState("");

  // State lưu dữ liệu form
  const [fullName, setFullName] = useState("");
  const [username, setUsername] = useState("");
  const [email, setEmail] = useState("");
  const [password, setPassword] = useState("");

  // Hàm xử lý Submit Form
  const handleRegister = async (e) => {
    e.preventDefault();
    setError("");
    setIsLoading(true);

    try {
      // 1. Gọi API Đăng ký
      const response = await axiosClient.post("/api/auth/register", {
        fullName: fullName,
        username: username,
        email: email,
        password: password,
      });

      // 💡 LƯU Ý QUAN TRỌNG:
      // Đảm bảo Backend của bạn trả về `userId` trong response.data.data
      // Ví dụ: { success: true, message: "...", data: { userId: 15 } }
      const userId = response.data.data?.userId;

      // 2. Chuyển hướng sang trang Xác thực Email, truyền theo userId và email
      navigate("/verify-email", {
        state: {
          email: email,
          userId: userId,
        },
      });
    } catch (err) {
      if (err.response) {
        // Bắt lỗi từ Server (ví dụ: Trùng email, trùng username)
        setError(
          err.response.data?.message ||
            "Đăng ký thất bại, vui lòng kiểm tra lại.",
        );
      } else {
        setError("Không thể kết nối đến máy chủ.");
      }
    } finally {
      setIsLoading(false);
    }
  };

  return (
    <div className="min-h-screen flex flex-col items-center justify-center p-4 bg-slate-50">
      {/* Header / Logo */}
      <div className="text-center mb-6">
        <h1 className="text-4xl font-bold text-slate-900 mb-2 flex items-center justify-center gap-2">
          <ShieldCheck className="text-blue-600 w-10 h-10" />
          SecureMFA
        </h1>
        <p className="text-slate-500 font-medium">
          Tạo tài khoản mới để bắt đầu trải nghiệm
        </p>
      </div>

      {/* Register Card */}
      <div className="bg-white rounded-3xl shadow-xl border border-slate-100 w-full max-w-md overflow-hidden">
        <div className="bg-blue-600 p-6 text-center text-white">
          <h2 className="text-xl font-bold uppercase tracking-widest">
            Đăng ký hệ thống
          </h2>
          <p className="text-blue-100 text-sm mt-1">
            Bảo vệ bởi AI & Xác thực đa lớp
          </p>
        </div>

        <div className="p-8">
          {/* Vùng hiển thị lỗi */}
          {error && (
            <div className="mb-6 p-4 bg-red-50 border border-red-200 text-red-700 text-sm rounded-xl flex items-start gap-3 animate-in fade-in">
              <AlertCircle size={20} className="shrink-0 mt-0.5" />
              <span className="font-semibold leading-relaxed">{error}</span>
            </div>
          )}

          <form className="space-y-4" onSubmit={handleRegister}>
            {/* Full Name */}
            <div className="space-y-1">
              <label className="text-xs font-bold text-slate-500 uppercase ml-1">
                Họ và tên
              </label>
              <div className="relative">
                <input
                  type="text"
                  required
                  value={fullName}
                  onChange={(e) => setFullName(e.target.value)}
                  placeholder="Nguyễn Văn A"
                  className="w-full pl-4 pr-10 py-3 bg-slate-50 border border-slate-200 rounded-xl focus:bg-white focus:ring-2 focus:ring-blue-500/20 focus:border-blue-500 outline-none transition font-medium text-slate-900"
                />
                <User
                  className="absolute right-3 top-3.5 text-slate-400"
                  size={18}
                />
              </div>
            </div>

            {/* Username */}
            <div className="space-y-1">
              <label className="text-xs font-bold text-slate-500 uppercase ml-1">
                Tên đăng nhập
              </label>
              <div className="relative">
                <input
                  type="text"
                  required
                  value={username}
                  onChange={(e) => setUsername(e.target.value)}
                  placeholder="nguyen.van.a"
                  className="w-full pl-4 pr-10 py-3 bg-slate-50 border border-slate-200 rounded-xl focus:bg-white focus:ring-2 focus:ring-blue-500/20 focus:border-blue-500 outline-none transition font-medium text-slate-900"
                />
                <UserPlus
                  className="absolute right-3 top-3.5 text-slate-400"
                  size={18}
                />
              </div>
            </div>

            {/* Email */}
            <div className="space-y-1 md:col-span-2">
              <label className="text-xs font-bold text-slate-500 uppercase ml-1">
                Email
              </label>
              <div className="relative">
                <input
                  type="email"
                  required
                  value={email}
                  onChange={(e) => setEmail(e.target.value)}
                  placeholder="a@gmail.com"
                  className="w-full pl-4 pr-10 py-3 bg-slate-50 border border-slate-200 rounded-xl focus:bg-white focus:ring-2 focus:ring-blue-500/20 focus:border-blue-500 outline-none transition font-medium text-slate-900"
                />
                <Mail
                  className="absolute right-3 top-3.5 text-slate-400"
                  size={18}
                />
              </div>
            </div>

            {/* Password */}
            <div className="space-y-1">
              <label className="text-xs font-bold text-slate-500 uppercase ml-1">
                Mật khẩu
              </label>
              <div className="relative">
                <input
                  type={showPassword ? "text" : "password"}
                  required
                  value={password}
                  onChange={(e) => setPassword(e.target.value)}
                  placeholder="Tối thiểu 8 ký tự"
                  className="w-full pl-4 pr-10 py-3 bg-slate-50 border border-slate-200 rounded-xl focus:bg-white focus:ring-2 focus:ring-blue-500/20 focus:border-blue-500 outline-none transition font-medium text-slate-900"
                />
                <button
                  type="button"
                  onClick={() => setShowPassword(!showPassword)}
                  className="absolute right-3 top-3.5 text-slate-400 hover:text-blue-600"
                >
                  {showPassword ? <EyeOff size={18} /> : <Eye size={18} />}
                </button>
              </div>
            </div>

            {/* Submit Button */}
            <button
              type="submit"
              disabled={isLoading}
              className={`w-full text-white font-bold py-4 rounded-xl mt-4 transition-all shadow-md flex items-center justify-center gap-2 ${
                isLoading
                  ? "bg-slate-400 cursor-not-allowed"
                  : "bg-slate-900 hover:bg-slate-800 active:scale-95"
              }`}
            >
              {isLoading ? (
                <>
                  Đang xử lý... <Loader2 className="animate-spin" size={20} />
                </>
              ) : (
                "ĐĂNG KÝ NGAY"
              )}
            </button>
          </form>

          {/* Footer Link */}
          <div className="mt-6 text-center">
            <p className="text-slate-500 text-sm">
              Đã có tài khoản?{" "}
              <Link
                to="/login"
                className="text-blue-600 font-bold hover:underline inline-flex items-center gap-1"
              >
                <ArrowLeft size={14} /> Đăng nhập
              </Link>
            </p>
          </div>
        </div>
      </div>
    </div>
  );
};

export default RegisterPage;
