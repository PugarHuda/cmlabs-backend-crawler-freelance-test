# Petunjuk Upload ke GitHub

## Langkah-langkah Upload Repository

### 1. Inisialisasi Git Repository

```bash
git init
```

### 2. Tambahkan semua file ke staging

```bash
git add .
```

### 3. Commit perubahan

```bash
git commit -m "Initial commit: Web crawler for cmlabs backend test"
```

### 4. Buat Repository di GitHub

1. Buka https://github.com
2. Klik tombol "+" di pojok kanan atas
3. Pilih "New repository"
4. Nama repository: `cmlabs-backend-crawler-freelance-test`
5. Pilih "Public"
6. **JANGAN** centang "Initialize this repository with a README"
7. Klik "Create repository"

### 5. Hubungkan dengan Remote Repository

Ganti `your-username` dengan username GitHub Anda:

```bash
git remote add origin https://github.com/your-username/cmlabs-backend-crawler-freelance-test.git
```

### 6. Push ke GitHub

```bash
git branch -M main
git push -u origin main
```

## Verifikasi

Setelah push berhasil, pastikan semua file ada di repository GitHub Anda:

- ✅ README.md
- ✅ index.js
- ✅ package.json
- ✅ .gitignore
- ✅ INSTRUCTIONS.md
- ✅ crawled-results/cmlabs.html
- ✅ crawled-results/sequence.html
- ✅ crawled-results/github.html

## Link Repository

Format link yang benar:
```
https://github.com/your-username/cmlabs-backend-crawler-freelance-test
```

Kirimkan link ini ke Google Form yang telah disediakan.

## Troubleshooting

### Error: "remote origin already exists"
```bash
git remote remove origin
git remote add origin https://github.com/your-username/cmlabs-backend-crawler-freelance-test.git
```

### Error: Authentication failed
Gunakan Personal Access Token (PAT) sebagai password:
1. Buka GitHub Settings → Developer settings → Personal access tokens
2. Generate new token (classic)
3. Pilih scope: `repo`
4. Copy token dan gunakan sebagai password saat push

### File terlalu besar
Jika ada warning tentang file size, itu normal karena HTML hasil crawling cukup besar. GitHub masih akan menerima file tersebut selama < 100MB.
