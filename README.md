# BookingPhoto

Ứng dụng iOS đặt lịch chụp ảnh.

## Tech Stack

- **Swift 5+** / **UIKit** (Programmatic UI, Auto Layout)
- Kiến trúc **MVVM** — ViewModel bind UI qua callback
- **URLSession** + async/await — gọi REST API
- **Keychain** — lưu token xác thực
- **UserDefaults** — lưu thông tin người dùng
- **Swift Package Manager** — quản lý dependencies

### Thư viện

- **Kingfisher** 8.7.0 — tải và cache hình ảnh
- **ViewAnimator** 3.1.0 — animation cho view
- **Toast-Swift** 5.1.1 — thông báo toast
- **SwiftMessages** 10.0.2 — thông báo dạng banner

## Cấu trúc

```
BookingPhoto/
├── App/                 # AppDelegate, SceneDelegate
├── Core/
│   ├── API/             # REST API (Login, Register, Package, Feedback)
│   └── Storage/         # Keychain & UserDefaults
├── Module/
│   ├── Auth/            # Đăng nhập, Đăng ký
│   └── LandingPage/     # Trang chính (Introduce, Booking, Feedback)
├── Components/          # UI tái sử dụng
└── Resource/            # Assets
```

## Chạy dự án

1. Mở `BookingPhoto.xcodeproj` bằng Xcode
2. Chạy backend server tại `localhost:8080`
3. Run (⌘R)
