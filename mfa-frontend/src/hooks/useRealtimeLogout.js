// File: src/hooks/useRealtimeLogout.js
import { useEffect, useState } from "react";

const useRealtimeLogout = () => {
  const [logs, setLogs] = useState([]);

  const addLog = (message, type = "info") => {
    const time = new Date().toLocaleTimeString();
    setLogs((prev) => [{ time, message, type }, ...prev].slice(0, 10));
  };

  useEffect(() => {
    const token = localStorage.getItem("accessToken");
    if (!token) return;

    const eventSource = new EventSource(
      `http://localhost:8080/api/security/devices/stream?token=${token}`,
    );

    eventSource.onopen = () =>
      addLog("Hệ thống giám sát bảo mật đang hoạt động.", "success");

    eventSource.addEventListener("LOGOUT", (event) => {
      addLog(`YÊU CẦU ĐĂNG XUẤT: ${event.data}`, "warning");

      // Tạo một cái thẻ div thông báo tạm thời bằng JavaScript thuần
      const notify = document.createElement("div");
      notify.innerHTML = `
        <div style="position: fixed; top: 50%; left: 50%; transform: translate(-50%, -50%); 
                    background: white; padding: 20px; border: 2px solid red; border-radius: 10px; 
                    z-index: 9999; box-shadow: 0 0 20px rgba(0,0,0,0.5); text-align: center;">
          <h2 style="color: red;">CẢNH BÁO BẢO MẬT</h2>
          <p style="color: red;">${event.data}</p>
          <p style="color: red;">Đang chuyển hướng sau 5 giây...</p>
        </div>
      `;
      document.body.appendChild(notify);

      setTimeout(() => {
        localStorage.removeItem("accessToken");
        window.location.href = "/login";
      }, 5000);
    });

    eventSource.onerror = () => {
      eventSource.close();
    };

    return () => eventSource.close();
  }, []);

  return { logs };
};

export default useRealtimeLogout;
