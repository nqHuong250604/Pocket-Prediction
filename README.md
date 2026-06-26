# Pocket Prediction - AI & HPC Environment

Dự án Pocket Prediction - Môi trường làm việc và quy ước phát triển.

## 👥 Nhóm phát triển
- **Đức** - Trí tuệ nhân tạo (AI)
- **Hòa** - Tính toán hiệu năng cao (HPC)
- **Hiếu** - Tiền xử lý dữ liệu sinh học (BioData)
- **Hướng** - Hạ tầng (DevOps/MLOps)

---

## 🐳 Hướng dẫn sử dụng Docker

Môi trường đã được thiết lập sẵn dựa trên image chính hãng **PyTorch 2.1 + CUDA 12.1** của NVIDIA, đi kèm các công cụ tăng tốc và xử lý sinh học (`MDAnalysis`, `cupy-cuda12x`, `numba`,...).

### 1. Khởi động môi trường
Mở Terminal/PowerShell tại thư mục gốc của dự án và chạy:
```bash
docker-compose up -d --build
```

### 2. Tiện ích và Cấu hình
- **Truy cập VSCode**: Mở VSCode, cài đặt extension `Dev Containers`. Sau đó nhấn `F1` > chọn `Dev Containers: Attach to Running Container` để code trực tiếp trong môi trường.
- **TensorBoard**: Hệ thống tự chạy TensorBoard ở thư mục `logs/`. Xem biểu đồ tại trình duyệt: [http://localhost:6006](http://localhost:6006)
- Thư mục code hiện tại và thư mục `data/` được đồng bộ hóa (mount) tự động vào container. **Chú ý:** Các file dữ liệu sinh học nặng (`.pdb`, `.xtc`) hãy đặt vào thư mục `data/` để không bị push nhầm lên Git.

---

## 🌿 Git & Branching Strategy

Team sử dụng mô hình Git tinh gọn cho quá trình 30 ngày để tối giản việc conflict code.

### Các nhánh (Branches) chính:
- **`main`**: Nhánh Production. Chỉ chứa code đã chạy ổn định 100%. (Chỉ DevOps mới thao tác merge).
- **`dev`**: Nhánh hội tụ code. Các thành viên sẽ merge code tính năng của mình vào đây để test chung.
- **Nhánh tính năng**: Mọi người làm việc trên nhánh của riêng mình với cú pháp: `[role]/[tên]-[tính_năng]`.
  - *Ví dụ nhánh của Đức*: `ai/duc-model-v1`
  - *Ví dụ nhánh của Hòa*: `hpc/hoa-cuda-kernel`
  - *Ví dụ nhánh của Hiếu*: `bio/hieu-data-loader`

### Quy trình làm việc hàng ngày (Daily Workflow)

**Bước 1: Lấy code mới nhất về trước khi code**
```bash
git checkout dev
git pull origin dev
```

**Bước 2: Tạo nhánh tính năng riêng**
```bash
# Thay thế tên nhánh tương ứng
git checkout -b ai/duc-feature-xyz
```

**Bước 3: Viết code, commit và đẩy lên repo**
```bash
git add .
git commit -m "feat: thêm tính năng xyz"
git push -u origin ai/duc-feature-xyz
```

**Bước 4: Tạo Pull Request (PR)**
Lên giao diện web của GitHub, tạo 1 Pull Request từ nhánh `ai/duc-feature-xyz` yêu cầu gộp vào nhánh `dev`. Thông báo cho team review và merge.
