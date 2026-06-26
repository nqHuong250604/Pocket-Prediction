FROM pytorch/pytorch:2.1.0-cuda12.1-cudnn8-runtime

# Thiết lập thư mục làm việc
WORKDIR /workspace

# Cài đặt các system packages cần thiết (nếu có)
RUN apt-get update && apt-get install -y \
    git \
    wget \
    && rm -rf /var/lib/apt/lists/*

# Copy và cài đặt thư viện Python
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Mở port cho TensorBoard
EXPOSE 6006

# Giữ container chạy ngầm để team có thể attach/exec vào
CMD ["tail", "-f", "/dev/null"]
