package com.mfasystem.util;

import jakarta.servlet.http.HttpServletRequest;

public class DeviceUtils {

    /**
     * Lấy tên đầy đủ: Browser + OS (Ví dụ: Chrome on Windows)
     */
    public static String getDeviceName(HttpServletRequest request) {
        return getBrowser(request) + " on " + getOs(request);
    }

    /**
     * 1. Nhận diện Trình duyệt (Browser)
     */
    public static String getBrowser(HttpServletRequest request) {
        String userAgent = request.getHeader("User-Agent");
        if (userAgent == null)
            return "Unknown Browser";

        if (userAgent.contains("Edg"))
            return "Edge";
        if (userAgent.contains("Chrome"))
            return "Chrome";
        if (userAgent.contains("Firefox"))
            return "Firefox";
        if (userAgent.contains("Safari") && !userAgent.contains("Chrome"))
            return "Safari";
        if (userAgent.contains("Opera") || userAgent.contains("OPR"))
            return "Opera";

        return "Unknown Browser";
    }

    /**
     * 2. Nhận diện Hệ điều hành (OS)
     */
    public static String getOs(HttpServletRequest request) {
        String userAgent = request.getHeader("User-Agent");
        if (userAgent == null)
            return "Unknown OS";

        String uaLower = userAgent.toLowerCase();
        if (uaLower.contains("windows"))
            return "Windows";
        if (uaLower.contains("mac"))
            return "MacOS";
        if (uaLower.contains("linux"))
            return "Linux";
        if (uaLower.contains("android"))
            return "Android";
        if (uaLower.contains("iphone") || uaLower.contains("ipad"))
            return "iOS";

        return "Unknown OS";
    }

    /**
     * 3. Nhận diện Loại thiết bị (Device Type)
     */
    public static String getDeviceType(HttpServletRequest request) {
        String userAgent = request.getHeader("User-Agent");
        if (userAgent == null)
            return "Desktop"; // Mặc định

        String uaLower = userAgent.toLowerCase();

        if (uaLower.contains("mobi")) {
            return "Mobile";
        } else if (uaLower.contains("tablet") || uaLower.contains("ipad")) {
            return "Tablet";
        }

        return "Desktop";
    }
}