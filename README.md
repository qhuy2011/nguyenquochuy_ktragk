# nguyenquochuy_ktragk

Ứng dụng Flutter hiển thị tin tức, hỗ trợ đăng ký/đăng nhập bằng Firebase, tìm kiếm và lưu bài viết yêu thích.

---

## 1. Giới thiệu

Đây là ứng dụng được xây dựng bằng Flutter nhằm mục đích:

* Hiển thị danh sách tin tức từ API
* Cho phép người dùng đăng ký và đăng nhập bằng Firebase Authentication
* Tìm kiếm bài viết theo tiêu đề
* Lưu và quản lý danh sách bài viết yêu thích

Ứng dụng được xây dựng theo mô hình tách biệt giữa giao diện (UI), dữ liệu (Model) và xử lý logic (Provider).

---

## 2. Yêu cầu hệ thống

* Flutter SDK (>= 3.x)
* Dart SDK
* Trình duyệt Chrome (để chạy web)
* Kết nối Internet
* Tài khoản Firebase

---

## 3. Cài đặt project

### Bước 1: Clone project

```bash
git clone <link-repo>
cd nguyenquochuy_ktragk
```

### Bước 2: Cài đặt thư viện

```bash
flutter pub get
```

---

## 4. Cấu hình Firebase

### Bước 1: Tạo project Firebase

* Truy cập: https://console.firebase.google.com
* Nhấn "Create Project"
* Đặt tên project

---

### Bước 2: Thêm Web App

* Nhấn biểu tượng Web (</>)
* Đặt tên app
* Sao chép Firebase config

---

### Bước 3: Tạo file cấu hình

Tạo file:

```
lib/firebase_options.dart
```

Thêm nội dung (thay bằng config của bạn):

```dart
import 'package:firebase_core/firebase_core.dart';

class DefaultFirebaseOptions {
  static FirebaseOptions get web => FirebaseOptions(
    apiKey: "YOUR_API_KEY",
    authDomain: "YOUR_PROJECT.firebaseapp.com",
    projectId: "YOUR_PROJECT_ID",
    storageBucket: "YOUR_PROJECT.appspot.com",
    messagingSenderId: "YOUR_SENDER_ID",
    appId: "YOUR_APP_ID",
  );
}
```

---

### Bước 4: Bật Authentication

* Vào Firebase Console
* Chọn Authentication
* Vào Sign-in method
* Bật Email/Password

---

### Bước 5: Thêm domain cho web

* Vào Authentication → Settings
* Thêm:

  * localhost
  * 127.0.0.1

---

## 5. Chạy ứng dụng

```bash
flutter clean
flutter pub get
flutter run -d chrome
```

---

## 6. Chức năng chính

* Đăng ký tài khoản bằng Firebase
* Đăng nhập bằng email và mật khẩu
* Hiển thị danh sách bài viết từ API
* Tìm kiếm bài viết
* Xem chi tiết bài viết
* Thêm / xóa bài viết yêu thích
* Menu Drawer (Contact, About, Setting)

---


## 8. Công nghệ sử dụng

* Flutter (UI framework)
* Provider (quản lý trạng thái)
* Firebase Authentication (đăng nhập/đăng ký)
* HTTP (gọi API)

---

## 9. Lưu ý

* Email phải đúng định dạng ([example@gmail.com](mailto:example@gmail.com))
* Mật khẩu tối thiểu 6 ký tự
* Cần cấu hình Firebase trước khi chạy
* Cần kết nối Internet để lấy dữ liệu API

---

## 10. Tài liệu tham khảo

* https://docs.flutter.dev/
* https://firebase.google.com/docs
* https://pub.dev/packages/provider
