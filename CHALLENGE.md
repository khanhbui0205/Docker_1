# 🔧 Challenge A: Fix Dockerfile Lỗi & Deploy Thành Công

## 🎯 Mục tiêu

Bạn nhận được một **Dockerfile có 6 lỗi**. Nhiệm vụ:
1. Tìm và sửa **tất cả lỗi** trong Dockerfile
2. Build image thành công
3. Run container và truy cập được app
4. Image phải nhỏ (< 200MB)
5. Container không chạy bằng root user

---

## 📁 Files có sẵn (KHÔNG cần copy gì thêm — cd vào folder là làm!)

```
challenge-a/
├── src/index.js          ← Source code app (KHÔNG SỬA)
├── package.json
├── package-lock.json
├── .dockerignore
├── .gitignore
├── Dockerfile            ← 🐛 FILE CÓ 6 LỖI — SỬA FILE NÀY!
└── CHALLENGE.md          ← Bạn đang đọc
```

---

## 🐛 6 Lỗi Cần Tìm & Sửa

### Lỗi #1: Base Image Nặng & Cũ 🏷️
### Lỗi #2: Không Có Thư Mục Làm Việc 📂
### Lỗi #3: Sai Thứ Tự COPY — Build Cực Chậm 📦
### Lỗi #4: Dùng Sai Lệnh Install 📥
### Lỗi #5: Dòng COPY Thừa — File Không Tồn Tại 📋
### Lỗi #6: Port & CMD Sai — App Không Truy Cập Được 🔌
### ⭐ BONUS: Security Issue — Chạy Bằng Root! 🔒

## ✅ Cách Kiểm Tra

```bash
# 1. Build (không được lỗi!)
docker build -t challenge-a .

# 2. Run
docker run -d -p 3000:3000 --name test-a challenge-a

# 3. Test
curl http://localhost:3000
# → {"message": "🐳 Hello from Docker Workshop!"}

curl http://localhost:3000/health
# → {"status": "ok"}

# 4. Kiểm tra size
docker images challenge-a
# → SIZE nên < 200MB

# 5. Dọn dẹp
docker stop test-a && docker rm test-a
```
