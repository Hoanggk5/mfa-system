import React, { useState, useEffect } from "react";
import { useLocation, useNavigate } from "react-router-dom";
import {
  Smartphone,
  Mail,
  ArrowLeft,
  Loader2,
  ShieldCheck,
  AlertCircle,
} from "lucide-react";
import axiosClient from "../utils/axiosClient";

const VerifyMfaPage = () => {
  const location = useLocation();
  const navigate = useNavigate();

  // Lấy dữ liệu được truyền từ trang Login qua (isTotp, email)
  const { isTotp, email } = location.state || { isTotp: false, email: "" };

  const [otpCode, setOtpCode] = useState("");
  const [isLoading, setIsLoading] = useState(false);
  const [error, setError] = useState("");

  // Kiểm tra nếu không có token tạm thì đá về login ngay
  useEffect(() => {
    const sessionToken = localStorage.getItem("sessionToken");
    if (!sessionToken) {
      navigate("/login");
    }
  }, [navigate]);

  const handleVerify = async (e) => {
    e.preventDefault();
    if (otpCode.length < 6) return;

    setIsLoading(true);
    setError("");

    try {
      const sessionToken = localStorage.getItem("sessionToken");
      const deviceFingerprint = localStorage.getItem("deviceFingerprint");

      // API này sẽ xử lý chung việc verify tùy theo loại OTP
      const response = await axiosClient.post("/api/auth/verify-login-otp", {
        otpCode: otpCode,
        sessionToken: sessionToken,
        deviceFingerprint: deviceFingerprint,
      });

      const data = response.data.data;

      // Thành công: Lưu token chính và vào Dashboard
      localStorage.setItem("accessToken", data.accessToken);
      localStorage.setItem("userInfo", JSON.stringify(data));
      localStorage.removeItem("sessionToken");
      navigate("/dashboard");
    } catch (err) {
      setError(err.response?.data?.message || "Mã xác thực không chính xác");
    } finally {
      setIsLoading(false);
    }
  };

  return (
    <div className="min-h-screen bg-slate-50 flex flex-col items-center justify-center p-4 font-sans">
      <div className="text-center mb-8">
        <h1 className="text-3xl font-bold text-slate-900 flex items-center justify-center gap-2">
          <ShieldCheck className="text-blue-600 w-8 h-8" /> SecureMFA
        </h1>
        <p className="text-slate-500 font-medium">
          Bước 2 — Xác minh danh tính
        </p>
      </div>

      <div className="bg-white p-8 rounded-3xl shadow-xl border border-slate-100 w-full max-w-md">
        <div className="text-center mb-8">
          <div
            className={`w-20 h-20 rounded-2xl flex items-center justify-center mx-auto mb-4 animate-in zoom-in duration-500 ${isTotp ? "bg-purple-100 text-purple-600" : "bg-blue-100 text-blue-600"}`}
          >
            {isTotp ? <Smartphone size={40} /> : <Mail size={40} />}
          </div>
          <h2 className="text-2xl font-bold text-slate-900">
            {isTotp ? "Mã xác thực App" : "Xác thực Email"}
          </h2>
          <p className="text-slate-500 mt-2 text-sm leading-relaxed px-4">
            {isTotp
              ? "Mở ứng dụng Google Authenticator để lấy mã 6 số."
              : `Chúng tôi đã gửi mã xác minh đến ${email || "email của bạn"}.`}
          </p>
        </div>

        <form onSubmit={handleVerify} className="space-y-6">
          <div className="space-y-4">
            <input
              type="text"
              maxLength={6}
              value={otpCode}
              onChange={(e) =>
                setOtpCode(e.target.value.replace(/[^0-9]/g, ""))
              }
              placeholder="000000"
              autoFocus
              className="w-full text-center text-4xl tracking-[0.4em] font-black py-4 bg-slate-50 border-2 border-slate-200 rounded-2xl focus:border-blue-500 focus:bg-white outline-none transition-all"
            />

            {error && (
              <div className="flex items-center justify-center gap-2 text-red-500 text-sm font-bold animate-shake">
                <AlertCircle size={16} /> {error}
              </div>
            )}
          </div>

          <button
            type="submit"
            disabled={isLoading || otpCode.length < 6}
            className="w-full bg-slate-900 text-white font-bold py-4 rounded-2xl hover:bg-slate-800 active:scale-[0.98] transition-all disabled:bg-slate-300 disabled:cursor-not-allowed flex items-center justify-center gap-2"
          >
            {isLoading ? (
              <Loader2 className="animate-spin" />
            ) : (
              "XÁC NHẬN ĐĂNG NHẬP"
            )}
          </button>
        </form>

        {!isTotp && (
          <button className="w-full mt-6 text-sm font-bold text-blue-600 hover:text-blue-800 transition-colors">
            Gửi lại mã qua Email
          </button>
        )}

        <button
          onClick={() => navigate("/login")}
          className="w-full mt-6 flex items-center justify-center gap-2 text-slate-400 text-sm font-medium hover:text-slate-600 transition-colors"
        >
          <ArrowLeft size={16} /> Quay lại đăng nhập
        </button>
      </div>
    </div>
  );
};

export default VerifyMfaPage;
