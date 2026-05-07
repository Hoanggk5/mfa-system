import React, { useState, useEffect } from "react";
import { useNavigate } from "react-router-dom"; // 👉 THÊM IMPORT NÀY
import {
  Smartphone,
  Lock,
  LogOut,
  X,
  QrCode,
  BarChart3,
  ShieldAlert,
  ShieldCheck,
  AlertTriangle,
} from "lucide-react";
import axiosClient from "../utils/axiosClient";
import DeviceManager from "./DeviceManager";

const SecurityView = () => {
  const navigate = useNavigate(); // 👉 KHỞI TẠO ĐIỀU HƯỚNG

  const [showEditModal, setShowEditModal] = useState(false);

  // 👉 QUẢN LÝ TRẠNG THÁI
  const [mfaState, setMfaState] = useState("OFF");
  const [otpCode, setOtpCode] = useState("");
  const [qrImage, setQrImage] = useState("");
  const [secretKey, setSecretKey] = useState("");
  const [isLoading, setIsLoading] = useState(true);

  // =================================================================
  // 👉 1. THÊM MỚI: BẢO VỆ ROUTE & LẮNG NGHE REAL-TIME (SSE)
  // =================================================================
  useEffect(() => {
    const token = localStorage.getItem("accessToken");

    // Nếu không có token -> F5 phát là đá văng về login luôn
    if (!token) {
      window.location.replace("/login");
      return;
    }

    // Mở kết nối Real-time tới Server
    const eventSource = new EventSource(
      `http://localhost:8080/api/security/devices/stream?token=${token}`,
    );

    // Lắng nghe lệnh "đá văng"
    eventSource.addEventListener("LOGOUT", (event) => {
      console.warn("Đã nhận lệnh thu hồi từ Server!");
      localStorage.removeItem("accessToken");
      // Dùng window.location.replace để ép trình duyệt tải lại trắng trang (xóa sạch state cũ)
      window.location.replace("/login");
    });

    // Dọn dẹp kết nối khi người dùng rời khỏi trang này
    return () => {
      eventSource.close();
    };
  }, []);
  // 👉 THÊM HÀM NÀY: Tự động hỏi Backend xem User đã bật MFA chưa ngay khi vào trang
  useEffect(() => {
    const fetchMfaStatus = async () => {
      try {
        const response = await axiosClient.get("/api/mfa/status");
        // Đọc giá trị 'enabled' từ DTO MfaStatusResponse của Backend
        const isEnabled = response.data.data.enabled;

        if (isEnabled) {
          setMfaState("ON"); // Đã bật -> Chuyển sang ON ngay lập tức
        } else {
          setMfaState("OFF"); // Chưa bật -> Giữ nguyên OFF
        }
      } catch (error) {
        console.error("Không thể lấy trạng thái MFA", error);
      } finally {
        setIsLoading(false); // Load xong rồi thì tắt màn hình chờ
      }
    };

    fetchMfaStatus();
  }, []);

  // 1. KHI BẤM "BẮT ĐẦU THIẾT LẬP"
  const handleStartSetup = async () => {
    try {
      const response = await axiosClient.get("/api/mfa/setup");
      const data = response.data.data;

      setQrImage(data.qrCode);
      setSecretKey(data.secret);
      setMfaState("SETUP");
    } catch (error) {
      alert("Không thể tải mã QR. Vui lòng thử lại!");
    }
  };

  // 2. KHI BẤM "HỦY" GIỮA CHỪNG
  const handleCancelSetup = () => {
    setMfaState("OFF");
    setOtpCode("");
    setQrImage("");
    setSecretKey("");
  };

  // 3. KHI BẤM "XÁC NHẬN"
  const handleVerifySetup = async () => {
    if (otpCode.length !== 6) {
      alert("Vui lòng nhập đủ 6 số");
      return;
    }

    try {
      await axiosClient.post("/api/mfa/verify-setup", {
        otpCode: otpCode,
      });

      setMfaState("ON");
      setOtpCode("");
      setQrImage("");
      setSecretKey("");
      alert("Kích hoạt thành công!");
    } catch (error) {
      alert(error.response?.data?.message || "Mã OTP không chính xác!");
    }
  };

  // 4. KHI BẤM "TẮT XÁC THỰC 2 BƯỚC"
  const handleDisableMfa = async () => {
    // Trong thực tế, bạn nên dùng một Modal xác nhận (Confirm)
    // hoặc yêu cầu nhập mật khẩu ở đây để tránh bấm nhầm.
    const isConfirm = window.confirm(
      "Bạn có chắc chắn muốn tắt bảo mật 2 lớp không?",
    );

    if (!isConfirm) return;

    try {
      // Gọi xuống Backend để cập nhật Database
      await axiosClient.post("/api/mfa/disable");

      // Thành công rồi mới đổi giao diện
      setMfaState("OFF");
      alert("Đã tắt xác thực 2 bước thành công!");
    } catch (error) {
      alert("Không thể tắt MFA. Vui lòng thử lại!");
    }
  };

  // 👉 THÊM ĐOẠN NÀY: Màn hình chờ lúc F5 để lấy dữ liệu từ Backend
  if (isLoading) {
    return (
      <div className="min-h-screen flex items-center justify-center">
        <div className="flex flex-col items-center gap-3 text-slate-500">
          <Smartphone className="w-8 h-8 animate-pulse text-blue-500" />
          <p className="font-medium">Đang kiểm tra thông tin bảo mật...</p>
        </div>
      </div>
    );
  }

  return (
    <div className="p-8 max-w-7xl mx-auto animate-in fade-in duration-300">
      {/* ... (Giữ nguyên Modal Chỉnh sửa hồ sơ của bạn ở đây nếu có) ... */}

      <div className="mb-8">
        <h1 className="text-3xl font-bold text-slate-900 mb-2">
          Hồ sơ & Bảo mật
        </h1>
        <p className="text-slate-500">Quản lý tài khoản và cài đặt xác thực</p>
      </div>
      {/* Thống kê bảo mật */}
      <div className="bg-white rounded-2xl shadow-sm border border-slate-200 overflow-hidden">
        <div className="divide-y divide-slate-100">
          {/* Trạng thái tài khoản (Kiểm tra tự động theo biến mfaState) */}
          <div className="p-4 flex justify-between items-center hover:bg-slate-50 transition-colors">
            <div className="flex items-center gap-3">
              <div
                className={`p-2 rounded-lg ${
                  mfaState === "ON"
                    ? "bg-green-100 text-green-600"
                    : "bg-orange-100 text-orange-600"
                }`}
              >
                {mfaState === "ON" ? (
                  <ShieldCheck size={18} />
                ) : (
                  <ShieldAlert size={18} />
                )}
              </div>
              <div>
                <p className="font-bold text-slate-700 text-sm">
                  Trạng thái tài khoản
                </p>
              </div>
            </div>

            <span
              className={`px-3 py-1 text-xs font-bold rounded-full ${
                mfaState === "ON"
                  ? "bg-green-100 text-green-700"
                  : "bg-orange-100 text-orange-700"
              }`}
            >
              {mfaState === "ON" ? "An toàn" : "Cần bảo vệ tài khoản"}
            </span>
          </div>
        </div>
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
              {mfaState === "ON" ? (
                <span className="bg-green-100 text-green-700 text-[10px] font-bold px-2 py-0.5 rounded uppercase">
                  ✓ MFA Bật
                </span>
              ) : (
                <span className="bg-orange-100 text-orange-700 text-[10px] font-bold px-2 py-0.5 rounded uppercase">
                  ⚠ MFA Tắt
                </span>
              )}
              <span className="bg-green-50 text-green-600 border border-green-200 text-[10px] font-bold px-2 py-0.5 rounded uppercase">
                Hoạt động
              </span>
            </div>
          </div>
        </div>
        <button className="px-5 py-2 border border-slate-300 text-slate-700 font-bold rounded-xl hover:bg-slate-50 transition-colors shadow-sm whitespace-nowrap">
          Chỉnh sửa hồ sơ
        </button>
      </div>

      {/* Main Grid */}
      <div className="grid grid-cols-1 lg:grid-cols-2 gap-8">
        {/* CỘT TRÁI: KHU VỰC QUẢN LÝ TOTP */}
        {/* Thêm h-full để 2 cột bằng nhau nếu nằm trong grid, không ép min-h */}
        <div className="h-fit self-start bg-white rounded-2xl shadow-sm border border-slate-200 overflow-hidden flex flex-col">
          {" "}
          <div className="p-5 border-b border-slate-100 flex justify-between items-center bg-slate-50/50">
            <h3 className="font-bold text-lg text-slate-900 flex items-center gap-2">
              <Smartphone className="w-5 h-5 text-blue-600" /> Xác thực 2 bước
              (TOTP)
            </h3>
            {mfaState === "ON" && (
              <span className="bg-green-100 text-green-700 text-xs font-bold px-3 py-1 rounded-full">
                Đang hoạt động
              </span>
            )}
            {mfaState === "OFF" && (
              <span className="bg-slate-100 text-slate-600 text-xs font-bold px-3 py-1 rounded-full">
                Chưa bật
              </span>
            )}
          </div>
          {/* Giảm padding từ p-8 xuống p-6 */}
          <div className="p-6 flex-1 flex flex-col justify-center">
            {/* TRẠNG THÁI 1: CHƯA BẬT (OFF) */}
            {mfaState === "OFF" && (
              <div className="text-center">
                {/* Giảm icon w-20 xuống w-16 */}
                <div className="w-16 h-16 bg-orange-50 text-orange-500 rounded-full flex items-center justify-center mx-auto mb-4">
                  <ShieldAlert className="w-8 h-8" />
                </div>
                <h4 className="text-lg font-bold text-slate-900 mb-2">
                  Tài khoản chưa được bảo vệ tối đa
                </h4>
                {/* Giảm margin mb-8 xuống mb-5 */}
                <p className="text-sm text-slate-500 mb-5">
                  Bật xác thực 2 bước bằng ứng dụng Google Authenticator để ngăn
                  chặn truy cập trái phép ngay cả khi lộ mật khẩu.
                </p>
                {/* Giảm padding nút bấm py-3.5 xuống py-2.5 */}
                <button
                  onClick={handleStartSetup}
                  className="w-full bg-blue-600 hover:bg-blue-700 text-white font-bold py-2.5 rounded-xl transition-colors shadow-sm"
                >
                  Bắt đầu thiết lập TOTP
                </button>
              </div>
            )}

            {/* TRẠNG THÁI 2: ĐANG CÀI ĐẶT (SETUP) */}
            {mfaState === "SETUP" && (
              <div className="flex flex-col items-center text-center animate-in fade-in slide-in-from-bottom-4 duration-500">
                <p className="text-sm text-slate-500 mb-3 font-medium">
                  1. Quét QR bằng ứng dụng Authenticator
                </p>

                {/* Giảm khung QR từ w-48 h-48 xuống w-36 h-36 hoặc w-40 h-40 */}
                <div className="w-40 h-40 bg-white border-2 border-slate-200 rounded-xl flex items-center justify-center mb-3 relative overflow-hidden p-2">
                  {qrImage ? (
                    <img
                      src={qrImage}
                      alt="Mã QR TOTP"
                      className="w-full h-full object-contain"
                    />
                  ) : (
                    <div className="flex flex-col items-center">
                      <QrCode
                        className="w-12 h-12 text-slate-200 animate-pulse mb-1"
                        strokeWidth={1}
                      />
                      <p className="text-[10px] text-slate-400">Đang tải...</p>
                    </div>
                  )}
                </div>

                <div className="w-full bg-slate-50 border border-slate-200 p-2 rounded-lg mb-1">
                  <p className="font-mono font-bold text-slate-700 tracking-widest uppercase text-sm">
                    {secretKey || "----------"}
                  </p>
                </div>
                {/* Giảm margin mb-6 xuống mb-4 */}
                <p className="text-[11px] text-slate-400 mb-4">
                  Nhập mã này thủ công nếu không thể quét QR
                </p>

                <div className="w-full text-left">
                  <label className="text-xs font-bold text-slate-500 uppercase tracking-wider block mb-1.5">
                    2. Nhập mã 6 số để xác nhận
                  </label>
                  {/* Giảm padding ô nhập py-3 xuống py-2 */}
                  <input
                    type="text"
                    value={otpCode}
                    onChange={(e) => setOtpCode(e.target.value)}
                    maxLength={6}
                    placeholder="000000"
                    className="w-full text-center text-xl tracking-[0.75em] font-bold py-2 bg-white border border-slate-300 rounded-xl focus:ring-2 focus:ring-blue-500 outline-none mb-3"
                  />
                  <div className="flex gap-3">
                    {/* Giảm padding nút bấm xuống py-2.5 */}
                    <button
                      onClick={handleCancelSetup}
                      className="w-1/3 bg-slate-100 hover:bg-slate-200 text-slate-700 font-bold py-2.5 rounded-xl transition-colors"
                    >
                      Hủy
                    </button>
                    <button
                      onClick={handleVerifySetup}
                      className="w-2/3 bg-green-600 hover:bg-green-700 text-white font-bold py-2.5 rounded-xl transition-colors shadow-sm flex justify-center items-center gap-2"
                    >
                      ✓ Xác nhận
                    </button>
                  </div>
                </div>
              </div>
            )}

            {/* TRẠNG THÁI 3: ĐÃ BẬT (ON) */}
            {mfaState === "ON" && (
              <div className="text-center animate-in zoom-in-95 duration-300">
                {/* Giảm icon từ w-20 xuống w-16 */}
                <div className="w-16 h-16 bg-green-50 text-green-500 rounded-full flex items-center justify-center mx-auto mb-4">
                  <ShieldCheck className="w-8 h-8" />
                </div>
                <h4 className="text-lg font-bold text-slate-900 mb-2">
                  Được bảo vệ bởi TOTP
                </h4>
                <p className="text-sm text-slate-500 mb-6">
                  Tài khoản của bạn đang an toàn. Bạn sẽ cần nhập mã từ ứng dụng
                  Authenticator mỗi khi đăng nhập trên thiết bị mới.
                </p>
                <button
                  onClick={handleDisableMfa}
                  className="w-full border border-red-200 text-red-600 hover:bg-red-50 font-bold py-2.5 rounded-xl transition-colors"
                >
                  Tắt xác thực 2 bước
                </button>
              </div>
            )}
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
              <DeviceManager />
              {/* Thống kê bảo mật (Đã được chuẩn hóa UX) */}
            </div>
          </div>
        </div>
      </div>
    </div>
  );
};

export default SecurityView;
