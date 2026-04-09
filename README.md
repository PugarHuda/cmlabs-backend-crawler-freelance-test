# Web Crawler - cmlabs Backend Test

Aplikasi crawler website yang dapat meng-crawl website tipe SPA (Single Page Application), SSR (Server-Side Rendering), dan PWA (Progressive Web App).

## 🚀 Fitur

- ✅ Crawling website SPA, SSR, dan PWA
- ✅ Menangani JavaScript rendering menggunakan Puppeteer
- ✅ Auto-scroll untuk trigger lazy loading content
- ✅ Menyimpan hasil crawling dalam format HTML
- ✅ Support untuk multiple websites sekaligus
- ✅ Error handling yang baik

## 📋 Requirements

- Node.js (v14 atau lebih tinggi)
- npm atau yarn

## 🔧 Instalasi

1. Clone repository ini:
```bash
git clone https://github.com/your-username/cmlabs-backend-crawler-freelance-test.git
cd cmlabs-backend-crawler-freelance-test
```

2. Install dependencies:
```bash
npm install
```

## 🎯 Cara Penggunaan

Jalankan crawler dengan perintah:

```bash
npm start
```

atau

```bash
node index.js
```

## 📁 Struktur Project

```
cmlabs-backend-crawler-freelance-test/
├── index.js                 # Main crawler application
├── package.json            # Project dependencies
├── README.md              # Documentation
└── crawled-results/       # Output directory (auto-generated)
    ├── cmlabs.html       # Hasil crawl https://cmlabs.co
    ├── sequence.html     # Hasil crawl https://sequence.day
    └── github.html       # Hasil crawl website bebas
```

## 🌐 Website yang Di-crawl

1. **https://cmlabs.co** - Website company profile cmlabs
2. **https://sequence.day** - Website Sequence
3. **https://github.com** - Website bebas (GitHub)

## 🛠️ Teknologi yang Digunakan

- **Node.js** - Runtime environment
- **Puppeteer** - Headless browser untuk crawling
- **ES6 Modules** - Modern JavaScript syntax

## 📝 Cara Kerja

1. **Launch Browser**: Membuka headless Chrome browser
2. **Navigate**: Mengunjungi URL target
3. **Wait for Content**: Menunggu hingga network idle (semua resource loaded)
4. **Auto Scroll**: Scroll otomatis untuk trigger lazy loading
5. **Extract HTML**: Mengambil fully rendered HTML
6. **Save File**: Menyimpan hasil ke file HTML

## 🎨 Konfigurasi

Untuk menambah website yang ingin di-crawl, edit array `WEBSITES` di `index.js`:

```javascript
const WEBSITES = [
  { url: 'https://example.com', name: 'example' },
  // tambahkan website lain di sini
];
```

## ⚙️ Browser Options

Crawler menggunakan konfigurasi berikut untuk menangani berbagai tipe website:

- `headless: 'new'` - Mode headless terbaru
- `--no-sandbox` - Disable sandbox untuk compatibility
- `--disable-web-security` - Handle CORS issues
- `networkidle2` - Wait hingga network activity minimal

## 📊 Output

Setiap website akan menghasilkan file HTML dengan nama sesuai konfigurasi:
- File disimpan di folder `crawled-results/`
- Format nama: `{name}.html`
- Berisi fully rendered HTML termasuk dynamic content

## 🐛 Troubleshooting

### Error: "Could not find Chrome"
Install Chromium secara manual:
```bash
npx puppeteer browsers install chrome
```

### Timeout Error
Tingkatkan timeout di `page.goto()`:
```javascript
await page.goto(url, {
  waitUntil: 'networkidle2',
  timeout: 90000 // increase to 90 seconds
});
```

## 📄 License

ISC

## 👨‍💻 Author

Dibuat untuk memenuhi test cmlabs Backend Developer
