# GuitarSense Android — Bộ mã nguồn đóng gói file APK

Dự án này đóng gói ứng dụng **GuitarSense** thành app Android gốc (`.apk`) dùng **Capacitor**, đã tích hợp sẵn:
- Giao diện tối ưu cho màn hình cảm ứng điện thoại.
- Script tự động cấp quyền **Micro trực tiếp** (`RECORD_AUDIO` + `WebChromeClient.onPermissionRequest`) và đọc file nhạc trên Android.
- Cấu hình **GitHub Actions** giúp build ra file `.apk` tự động trên mây mà **không cần cài Android Studio**.

---

## Cách 1: Xuất file APK miễn phí trên GitHub (Không cần cài Android Studio — Khuyên dùng)
1. Giải nén file `GuitarSense-Android.zip`.
2. Tạo một repository mới trên [GitHub](https://github.com/new) (chọn Public hoặc Private đều được).
3. Tải toàn bộ các file và thư mục bên trong `GuitarSense-Android` lên repository đó (đảm bảo có cả thư mục `.github/workflows/build-apk.yml`).
4. Vào tab **Actions** trên GitHub -> chọn workflow **Build GuitarSense Android APK** -> bấm **Run workflow** (hoặc chờ tự chạy sau khi push).
5. Đợi khoảng 2–3 phút, kéo xuống mục **Artifacts** và tải file **`GuitarSense-Android-APK`** về. Bên trong là file `app-debug.apk` — chép sang điện thoại Android và bấm cài đặt là dùng ngay!

---

## Cách 2: Tự build file APK trên máy tính (Nếu đã có Node.js + Android Studio)
1. Cài đặt **Node.js (v18+)** và **Android Studio** (có Android SDK & Java 17).
2. Giải nén thư mục dự án, sau đó:
   - **Windows:** Nhấp đúp file `build_local.bat`.
   - **macOS / Linux:** Mở Terminal chạy `chmod +x build_local.sh && ./build_local.sh`.
3. Sau khi chạy xong, lấy file cài đặt tại:
   `android/app/build/outputs/apk/debug/app-debug.apk`
