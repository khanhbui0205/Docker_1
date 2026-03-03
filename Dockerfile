# ===================================================
# 🐛 CHALLENGE A — Dockerfile CÓ 6 LỖI
# ===================================================
# File này có 6 lỗi. Nhiệm vụ: TÌM VÀ SỬA TẤT CẢ!
# ===================================================

FROM node:14

COPY . .

RUN npm install

COPY src/app.js ./src/

EXPOSE 8080

CMD ["node", "index.js"]
