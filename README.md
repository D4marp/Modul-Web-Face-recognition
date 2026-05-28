# Face Recognition Web - Frontend

Single-page Vue 3 app untuk demo face recognition.

## � Related Repositories

- **Backend API**: [modul-Be-Face-Recognition](https://github.com/D4marp/modul-Be-Face-Recognition) — Setup backend ini dulu sebelum run web
- **Mobile App**: [apps-modul-face](https://github.com/D4marp/apps-modul-face)

## �🚀 Quick Start

### Local Development (tanpa Docker)

```bash
# 1. Buat env-config.js (jika belum ada)
echo "window.__ENV__ = { API_BASE_URL: 'http://localhost:8000' };" > env-config.js

# 2. Run dengan simple HTTP server
python3 -m http.server 3000
# atau
npx serve -l 3000

# 3. Buka browser
open http://localhost:3000
```

### Docker

```bash
docker build -t face-web .
# Development
docker run -p 3000:80 -e VITE_API_BASE_URL=http://localhost:8000 face-web
# Production
docker run -p 3000:80 -e VITE_API_BASE_URL=http://modul-be-face-recognition.paas.hcm-lab.id face-web
```

## 🔧 Environment Variables

Copy `.env.example` → `.env`:

```env
# Development
VITE_API_BASE_URL=http://localhost:8000
# Production
VITE_API_BASE_URL=http://modul-be-face-recognition.paas.hcm-lab.id
```

File `env-config.js` akan di-generate otomatis oleh Docker saat runtime.

## 🚢 Deploy ke Production

Lihat [DEPLOYMENT.md](../DEPLOYMENT.md) untuk panduan lengkap.

### Vercel (Recommended)

```bash
# Install Vercel CLI
npm i -g vercel

# Deploy
vercel --prod
```

Set environment variable di dashboard:
- `VITE_API_BASE_URL` = `https://your-api.railway.app`

### Netlify

```bash
# Install Netlify CLI
npm i -g netlify-cli

# Deploy
netlify deploy --prod --dir=.
```

Set env di dashboard:
- `VITE_API_BASE_URL` = `https://your-api.railway.app`

### Railway (Docker)

Railway akan otomatis detect dan build dari `Dockerfile`. Set env var di dashboard.

## 🎨 Features

- ✅ Daftar wajah baru (upload foto + nama)
- ✅ Verifikasi kemiripan wajah
- ✅ List & hapus wajah terdaftar
- ✅ Reactive UI dengan Vue 3 Composition API
- ✅ Toast notifications
- ✅ Image preview
- ✅ Responsive design (Bootstrap 5)

## 📦 Stack

- Vue 3 (CDN - no build step)
- Bootstrap 5
- Vanilla JS (ES6+)
- Nginx (untuk Docker)
