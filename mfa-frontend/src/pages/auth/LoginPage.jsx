import React, { useState } from "react";
import {
  User,
  Lock,
  Eye,
  EyeOff,
  ArrowRight,
  UserPlus,
  AlertCircle,
  Loader2,
  ShieldCheck,
} from "lucide-react";
import { Link, useNavigate } from "react-router-dom";
import axiosClient from "../utils/axiosClient";

// 👉 Hàm tự động sinh mã Fingerprint cho thiết bị
const getOrCreateDeviceFingerprint = () => {
  const FINGERPRINT_KEY = "deviceFingerprint";
  let deviceId = localStorage.getItem(FINGERPRINT_KEY);

  if (!deviceId) {
    const uuid =
      window.crypto && window.crypto.randomUUID
        ? crypto.randomUUID()
        : Math.random().toString(36).substring(2) + Date.now().toString(36);

    deviceId = "WEB_" + uuid;
    localStorage.setItem(FINGERPRINT_KEY, deviceId);
  }
  return deviceId;
};

const LoginPage = () => {
  const navigate = useNavigate();

  const [showPassword, setShowPassword] = useState(false);
  const [isLoading, setIsLoading] = useState(false);
  const [error, setError] = useState("");

  const [usernameOrEmail, setUsernameOrEmail] = useState("");
  const [password, setPassword] = useState("");

  const handleLogin = async (e) => {
    e.preventDefault();
    setError("");
    setIsLoading(true);

    const currentDeviceId = getOrCreateDeviceFingerprint();

    try {
      // 👉 BƯỚC 2: Gọi API Login
      const response = await axiosClient.post("/api/auth/login", {
        usernameOrEmail: usernameOrEmail,
        password: password,
        deviceFingerprint: currentDeviceId,
      });

      const data = response.data.data;

      // 👉 BƯỚC 3: ĐIỀU HƯỚNG THÔNG MINH

      // Trường hợp 1: Đăng nhập thẳng (Máy quen)
      if (data.accessToken) {
        console.log("✅ Đăng nhập thành công!");
        localStorage.setItem("accessToken", data.accessToken);
        localStorage.setItem("userInfo", JSON.stringify(data));
        navigate("/dashboard");
      }

      // Trường hợp 2: Cần xác thực thêm (Máy lạ hoặc đã bật MFA)
      else if (data.sessionToken) {
        localStorage.setItem("sessionToken", data.sessionToken);

        navigate("/verify-mfa", {
          state: {
            isTotp: data.mfaEnabled, // 🔥 KEY QUAN TRỌNG
            email: data.email,
          },
        });
      } else {
        setError("❌ Hệ thống không trả về quyền truy cập hợp lệ.");
      }
    } catch (err) {
      if (err.response) {
        const status = err.response.status;
        const message = err.response.data?.message;

        if (status === 429) {
          setError("🚫 Đăng nhập quá nhanh. Hãy đợi 1 chút!");
        } else if (status === 401) {
          setError("❌ Sai tài khoản hoặc mật khẩu");
        } else if (status === 404) {
          setError("❌ Tài khoản không tồn tại");
        } else {
          setError(message || "⚠️ Lỗi hệ thống, vui lòng thử lại sau");
        }
      } else {
        setError("❌ Không thể kết nối đến máy chủ.");
      }
    } finally {
      setIsLoading(false);
    }
  };

  return (
    <div className="min-h-screen bg-slate-50 flex flex-col items-center justify-center p-4 font-sans text-slate-800">
      <div className="text-center mb-8">
        <h1 className="text-4xl font-bold text-slate-900 mb-2 flex items-center justify-center gap-2">
          <ShieldCheck className="text-blue-600 w-10 h-10" />
          SecureMFA
        </h1>
        <p className="text-slate-500 font-medium text-lg">
          Hệ thống bảo mật đa lớp
        </p>
      </div>

      <div className="bg-white rounded-3xl shadow-xl border border-slate-100 w-full mx-auto max-w-md overflow-hidden">
        {/* Progress Bar */}
        <div className="flex border-b border-slate-100 bg-slate-50/50">
          <div className="flex-1 p-4 text-center border-b-2 border-blue-600 bg-blue-50 text-blue-700 font-bold text-sm">
            1. Mật khẩu
          </div>
          <div className="flex-1 p-4 text-center text-slate-400 font-medium text-sm">
            2. Xác thực OTP
          </div>
          <div className="flex-1 p-4 text-center text-slate-400 font-medium text-sm">
            3. AI Security
          </div>
        </div>

        <div className="p-8">
          {error && (
            <div className="mb-6 p-4 bg-red-50 border border-red-200 text-red-700 text-sm rounded-xl flex items-start gap-3 animate-in fade-in slide-in-from-top-2">
              <AlertCircle size={20} className="shrink-0 mt-0.5" />
              <span className="font-semibold leading-relaxed">{error}</span>
            </div>
          )}

          <form className="space-y-5" onSubmit={handleLogin}>
            {/* Username/Email Input */}
            <div className="space-y-1.5">
              <label className="text-xs font-bold text-slate-500 uppercase tracking-wide">
                Tên đăng nhập / Email
              </label>
              <div className="relative">
                <input
                  type="text"
                  required
                  value={usernameOrEmail}
                  onChange={(e) => setUsernameOrEmail(e.target.value)}
                  placeholder="Nhập username hoặc email..."
                  className="w-full pl-4 pr-10 py-3 bg-slate-50 border border-slate-200 rounded-xl focus:bg-white focus:ring-2 focus:ring-blue-500/20 focus:border-blue-500 outline-none transition-all font-medium text-slate-900"
                />
                <User
                  className="absolute right-3 top-3.5 text-slate-400"
                  size={20}
                />
              </div>
            </div>

            {/* Password Input */}
            <div className="space-y-1.5">
              <div className="flex justify-between items-center">
                <label className="text-xs font-bold text-slate-500 uppercase tracking-wide">
                  Mật khẩu
                </label>
                <Link
                  to="/forgot-password"
                  size="sm"
                  className="text-xs font-bold text-blue-600 hover:underline"
                >
                  Quên mật khẩu?
                </Link>
              </div>
              <div className="relative">
                <input
                  type={showPassword ? "text" : "password"}
                  required
                  value={password}
                  onChange={(e) => setPassword(e.target.value)}
                  placeholder="••••••••"
                  className="w-full pl-10 pr-10 py-3 bg-slate-50 border border-slate-200 rounded-xl focus:bg-white focus:ring-2 focus:ring-blue-500/20 focus:border-blue-500 outline-none transition-all font-medium text-slate-900"
                />
                <Lock
                  className="absolute left-3 top-3.5 text-slate-400"
                  size={20}
                />
                <button
                  type="button"
                  onClick={() => setShowPassword(!showPassword)}
                  className="absolute right-3 top-3.5 text-slate-400 hover:text-slate-600"
                >
                  {showPassword ? <EyeOff size={20} /> : <Eye size={20} />}
                </button>
              </div>
            </div>

            {/* Submit Button */}
            <button
              type="submit"
              disabled={isLoading}
              className={`w-full mt-2 text-white font-bold py-3.5 rounded-xl transition-all duration-200 flex items-center justify-center gap-2 group shadow-sm ${
                isLoading
                  ? "bg-slate-400 cursor-not-allowed"
                  : "bg-blue-600 hover:bg-blue-700 active:scale-95"
              }`}
            >
              {isLoading ? (
                <>
                  Đang kiểm tra...{" "}
                  <Loader2 className="animate-spin" size={20} />
                </>
              ) : (
                <>
                  TIẾP TỤC{" "}
                  <ArrowRight
                    size={20}
                    className="group-hover:translate-x-1 transition-transform"
                  />
                </>
              )}
            </button>
          </form>

          <div className="mt-8 text-center border-t border-slate-100 pt-6">
            <p className="text-slate-500 text-sm font-medium">
              Chưa có tài khoản?{" "}
              <Link
                to="/register"
                className="text-blue-600 font-bold hover:underline"
              >
                Đăng ký ngay
              </Link>
            </p>
          </div>
        </div>
      </div>
      <p className="mt-8 text-slate-400 text-xs uppercase tracking-widest font-bold">
        Security System — 2026
      </p>
    </div>
  );
};

export default LoginPage;
