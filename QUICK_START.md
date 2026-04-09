# 🚀 Quick Start Guide

## Untuk Reviewer / Penguji

### 1️⃣ Clone Repository

```bash
git clone https://github.com/YOUR-USERNAME/cmlabs-backend-crawler-freelance-test.git
cd cmlabs-backend-crawler-freelance-test
```

### 2️⃣ Install Dependencies

```bash
npm install
```

### 3️⃣ Run Crawler

```bash
npm start
```

### 4️⃣ Check Results

Hasil crawling ada di folder `crawled-results/`:
- `cmlabs.html` - Hasil crawl https://cmlabs.co
- `sequence.html` - Hasil crawl https://sequence.day  
- `github.html` - Hasil crawl https://github.com

Buka file HTML di browser untuk melihat hasil:
```bash
# Windows
start crawled-results/cmlabs.html

# Mac/Linux
open crawled-results/cmlabs.html
```

---

## Untuk Developer (Upload ke GitHub)

### Step 1: Create GitHub Repository

1. Buka https://github.com/new
2. Repository name: `cmlabs-backend-crawler-freelance-test`
3. Visibility: **Public**
4. **JANGAN** centang "Add a README file"
5. Click "Create repository"

### Step 2: Push Code

```bash
# Ganti YOUR-USERNAME dengan username GitHub Anda
git remote add origin https://github.com/YOUR-USERNAME/cmlabs-backend-crawler-freelance-test.git
git branch -M main
git push -u origin main
```

### Step 3: Verify

Buka repository di browser dan pastikan semua file ada:
- ✅ README.md
- ✅ index.js
- ✅ package.json
- ✅ crawled-results/ (dengan 3 file HTML)

### Step 4: Submit

Copy link repository dan submit ke Google Form:
```
https://github.com/YOUR-USERNAME/cmlabs-backend-crawler-freelance-test
```

---

## 📚 Dokumentasi Lengkap

- **README.md** - Dokumentasi utama
- **INSTRUCTIONS.md** - Panduan detail upload GitHub
- **TECHNICAL_DETAILS.md** - Penjelasan teknis implementasi
- **PROJECT_SUMMARY.md** - Summary project

---

## ⚡ One-Liner Commands

```bash
# Install & Run
npm install && npm start

# Check file sizes
ls -lh crawled-results/

# View git status
git status

# View commit history
git log --oneline
```

---

## 🐛 Troubleshooting

### Error: "Could not find Chrome"
```bash
npx puppeteer browsers install chrome
```

### Error: "EACCES: permission denied"
```bash
sudo npm install
```

### Error: "git: command not found"
Install Git dari https://git-scm.com/downloads

---

## 📞 Need Help?

Check dokumentasi lengkap di file-file berikut:
1. README.md - Untuk cara penggunaan
2. INSTRUCTIONS.md - Untuk upload GitHub
3. TECHNICAL_DETAILS.md - Untuk detail teknis
