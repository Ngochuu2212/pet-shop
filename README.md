# 🐾 PET SHOP - HỆ THỐNG CỬA HÀNG THÚ CƯNG & PHỤ KIỆN

Hệ thống E-commerce quản lý và kinh doanh thú cưng, phụ kiện nhiều cửa hàng (Multi-vendor Pet Shop), được phát triển trên nền tảng **Java Spring Boot 3** và **Thymeleaf**. Dự án tích hợp các chức năng nâng cao như xác thực bảo mật thông qua JWT, chat thời gian thực qua WebSocket, lập lịch tác vụ Quartz Scheduler, xuất báo cáo Excel/PDF và thanh toán qua mã QR.

---

## 🚀 Tính Năng Chính (Core Features)

### 👤 1. Khách Hàng (Customer)
*   **Đăng ký & Đăng nhập bảo mật:** Xác thực tài khoản bằng mã **OTP gửi qua Email (Gmail SMTP)**.
*   **Mua sắm trực tuyến:** Duyệt và tìm kiếm sản phẩm/thú cưng theo danh mục, bộ lọc thông minh, thêm vào giỏ hàng và đặt hàng trực tiếp.
*   **Yêu thích & Đánh giá:** Bày tỏ lượt thích sản phẩm và viết đánh giá kèm hình ảnh cho sản phẩm hoặc cửa hàng.
*   **Chat trực tuyến:** Nhắn tin trực tiếp với chủ cửa hàng (Vendor) qua khung chat thời gian thực.
*   **Theo dõi đơn hàng:** Xem trạng thái đơn hàng (Chờ xác nhận, Đang giao, Đã giao, Đã hủy).

### 🏪 2. Chủ Cửa Hàng (Vendor)
*   **Quản lý cửa hàng:** Cập nhật thông tin cửa hàng, hình ảnh đại diện, địa chỉ.
*   **Quản lý sản phẩm:** Thêm, sửa, xóa thú cưng và phụ kiện của riêng cửa hàng.
*   **Xử lý đơn hàng:** Nhận, duyệt đơn hàng và điều phối đơn cho người giao hàng (Shipper).
*   **Thống kê doanh thu:** Biểu đồ doanh thu theo tháng, thống kê sản phẩm bán chạy.

### 🚚 3. Người Giao Hàng (Shipper)
*   **Nhận đơn hàng:** Tiếp nhận đơn từ các cửa hàng trong hệ thống.
*   **Cập nhật trạng thái:** Chuyển đổi trạng thái đơn hàng thành "Đang giao" và "Đã giao thành công".

### 👑 4. Quản Trị Viên (Admin Portal)
*   **Tổng quan hệ thống (Dashboard):** Thống kê tổng số lượng người dùng, cửa hàng, tổng doanh thu toàn hệ thống.
*   **Quản lý người dùng:** Kích hoạt/khóa tài khoản, thay đổi vai trò (Role).
*   **Quản lý danh mục:** Quản trị các nhóm danh mục thú cưng (Chó cảnh, Mèo cảnh, Phụ kiện...).

---

## 🛠️ Công Nghệ Sử Dụng (Technology Stack)

### Backend
*   **Ngôn ngữ chính:** Java 21
*   **Framework:** **Spring Boot 3.2.5**
    *   *Spring Security & JJWT:* Bảo mật hệ thống và xác thực người dùng.
    *   *Spring Data JPA:* Tương tác cơ sở dữ liệu qua Hibernate ORM.
    *   *Spring Boot Mail:* Gửi mã OTP xác nhận tài khoản qua Gmail.
    *   *Spring WebSocket:* Hỗ trợ chức năng chat trực tuyến thời gian thực.
    *   *Quartz Scheduler:* Tự động chạy tác vụ dọn dẹp các mã OTP hết hạn.

### Frontend
*   **Template Engine:** **Thymeleaf** (Kết xuất mã HTML trực tiếp từ máy chủ).
*   **Công nghệ cốt lõi:** HTML5, CSS3 (Vanilla CSS), JavaScript (ES6).
*   **Thư viện UI/UX:**
    *   *Font Awesome 6.4.0:* Hệ thống biểu tượng (icons).
    *   *AOS (Animate On Scroll):* Thư viện hiệu ứng chuyển động mượt mà khi cuộn trang.

### Cơ Sở Dữ Liệu (Database)
*   **Hệ quản trị CSDL:** **Microsoft SQL Server** (kết nối qua driver `mssql-jdbc`).
*   **Chiến lược đặt tên:** Giữ nguyên quy tắc đặt tên bảng nguyên bản (`PhysicalNamingStrategyStandardImpl`).

### Thư Viện Tiện Ích Khác
*   **Lombok:** Giảm thiểu mã lặp (Getter, Setter, Constructor, Builder).
*   **Apache POI (5.2.3):** Xuất báo cáo thống kê định dạng Excel (`.xlsx`).
*   **iText PDF (5.5.13.3):** Tạo và xuất hóa đơn PDF hỗ trợ phông chữ tiếng Việt.
*   **Google ZXing (3.5.1):** Tạo mã QR Code phục vụ thanh toán hoặc quét thông tin đơn hàng.

---

## 📂 Cấu Trúc Thư Mục Dự Án (Project Structure)
```text
DO_AN_WEB/
├── src/main/java/vn/iotstar/
│   ├── config/          # Cấu hình Security, JWT, MVC, WebSockets
│   ├── controller/      # API Controllers và Web Controllers (phân hệ User/Admin)
│   ├── entity/          # Các thực thể dữ liệu (Database Entities)
│   ├── model/           # Data Transfer Objects (DTO) và Request/Response Models
│   ├── repository/      # Interface tương tác với Database (Spring Data JPA)
│   ├── service/         # Lớp xử lý nghiệp vụ logic (Business Logic Layer)
│   └── util/            # Các lớp tiện ích (JWT Util, File Upload,...)
├── src/main/resources/
│   ├── static/          # Tệp tĩnh: CSS, JS, hình ảnh, phông chữ
│   ├── templates/       # Giao diện HTML (Thymeleaf templates)
│   └── application.properties # Cấu hình môi trường (CSDL, Port, Mail, JWT Secret)
├── run.bat              # Script khởi chạy ứng dụng nhanh trên Windows
└── pom.xml              # Tệp quản lý thư viện Maven
```

---

## ⚙️ Hướng Dẫn Cài Đặt & Khởi Chạy (Installation & Usage)

### 📋 Yêu Cầu Hệ Thống (Prerequisites)
1.  **JDK 17** hoặc **JDK 21** trở lên.
2.  **Microsoft SQL Server** đã được cấu hình và chạy.
3.  **Maven 3.x** để đóng gói và quản lý thư viện.

### 🛠️ Các Bước Thiết Lập

1.  **Cấu hình Cơ sở dữ liệu:**
    *   Mở SQL Server và tạo một database mới có tên là `DOAN_WEB`.
    *   Mở file `src/main/resources/application.properties` (hoặc `bin/src/main/resources/application.properties`) và cập nhật thông tin tài khoản kết nối CSDL của bạn:
        ```properties
        spring.datasource.url=jdbc:sqlserver://<TÊN_SERVER>\\SQLEXPRESS:1433;databaseName=DOAN_WEB;encrypt=true;trustServerCertificate=true;sslProtocol=TLSv1.2;characterEncoding=UTF-8
        spring.datasource.username=<TAI_KHOAN>
        spring.datasource.password=<MAT_KHAU>
        ```

2.  **Cấu hình Email (Để gửi mã OTP):**
    *   Đảm bảo cấu hình SMTP Gmail trong `application.properties` khớp với email của bạn (hoặc sử dụng mật khẩu ứng dụng Gmail - App Password):
        ```properties
        spring.mail.username=your-email@gmail.com
        spring.mail.password=your-app-password
        ```

3.  **Khởi chạy nhanh bằng File Script (Trên Windows):**
    *   Kích đúp vào tệp [run.bat](file:///c:/HOC/WEB/DA_WEB_CK1_25_26/run.bat) nằm tại thư mục gốc của dự án.
    *   Tệp script sẽ tự động kiểm tra cài đặt Java, tạo các thư mục lưu trữ ảnh tải lên (`uploads/`) và chạy lệnh Maven để build và start ứng dụng:
        ```bash
        mvnw.cmd clean package -DskipTests
        java -jar target/DO_AN_WEB-1.0.jar
        ```

4.  **Truy cập hệ thống:**
    *   Mở trình duyệt và truy cập: `http://localhost:8080`
