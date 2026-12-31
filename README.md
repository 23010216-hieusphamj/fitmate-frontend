# FitMate Frontend

FitMate là ứng dụng Flutter hỗ trợ tập luyện tại nhà và theo dõi tiến trình.
Phiên bản hiện tại hiển thị màn hình Home với lịch tập và tiến trình ở trạng thái trống.
Bạn có thể chạy ứng dụng độc lập vì Home chưa gọi [FitMate Backend](https://github.com/23010216-hieusphamj/fitmate-backend).

## Chạy trên Android

Dùng Flutter 3.41.4 stable như trên CI, Dart theo ràng buộc `^3.11.1` trong
[pubspec.yaml](pubspec.yaml), Android SDK và một máy ảo hoặc điện thoại Android đã bật USB debugging.
Ứng dụng đã được kiểm tra trên máy ảo Android 16 (API 36).

Nếu chưa có mã nguồn, chạy trong PowerShell từ thư mục chứa dự án.

```powershell
git clone https://github.com/23010216-hieusphamj/fitmate-frontend.git
cd fitmate-frontend
if (-not (Test-Path pubspec.yaml)) { git switch chore/project-bootstrap }
```

Lệnh cuối chọn nhánh khởi tạo nếu `main` chưa có dự án Flutter.
Từ thư mục chứa `pubspec.yaml`, kiểm tra Android toolchain và tải các gói đã khai báo.

```powershell
flutter doctor -v
flutter pub get
flutter devices
```

Nếu chưa thấy thiết bị Android, mở máy ảo trong Android Studio Device Manager
hoặc kết nối điện thoại và chấp nhận yêu cầu gỡ lỗi USB. Chạy lại `flutter devices`.
Thay `emulator-5554` bằng ID Android trong kết quả.

```powershell
flutter run -d emulator-5554
```

Khi chạy thành công, Home hiển thị **FitMate**, **Lịch tập tại nhà** và **Tiến trình tập luyện**.
Nhấn `q` trong terminal để dừng.

## Kiểm tra và tạo APK debug

```powershell
dart format --output=none --set-exit-if-changed lib test
flutter analyze --no-pub
flutter build apk --debug --no-pub
```

APK nằm tại `build/app/outputs/flutter-apk/app-debug.apk`.
[Flutter CI](.github/workflows/flutter-ci.yml) chạy `flutter test --reporter expanded`
để kiểm tra Home và bố cục màn hình nhỏ khi tăng cỡ chữ.
Nếu Windows Smart App Control chặn `flutter_tester.exe`, giữ nguyên bảo mật Windows
và xem kết quả ở bước **Run Flutter tests** trong [GitHub Actions](https://github.com/23010216-hieusphamj/fitmate-frontend/actions).

## Cấu trúc Feature-first

- [lib/main.dart](lib/main.dart) khởi chạy [FitMateApp](lib/app/app.dart).
- [lib/app](lib/app/) chứa cấu hình ứng dụng và theme Material 3.
- [lib/features/home](lib/features/home/) chứa giao diện Home.
- [lib/core](lib/core/) và [lib/shared](lib/shared/) dành cho tiện ích, mô hình và widget dùng chung.
- [test/widget_test.dart](test/widget_test.dart) chứa các widget test.
