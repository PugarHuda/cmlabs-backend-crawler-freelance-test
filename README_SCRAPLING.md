# Web Crawler - cmlabs Backend Test (Scrapling Edition)

Aplikasi crawler website yang dapat meng-crawl website tipe SPA (Single Page Application), SSR (Server-Side Rendering), dan PWA (Progressive Web App) menggunakan **Scrapling** - framework modern untuk Web Scraping.

## 🚀 Fitur

- ✅ Crawling website SPA, SSR, dan PWA
- ✅ Stealth mode dengan Scrapling's StealthyFetcher
- ✅ Automatic network idle detection
- ✅ Bypass anti-bot protection
- ✅ Menyimpan hasil crawling dalam format HTML
- ✅ Support untuk multiple websites sekaligus
- ✅ Error handling yang baik
- ✅ Blazing fast performance

## 📋 Requirements

- Python 3.10 atau lebih tinggi
- pip

## 🔧 Instalasi

1. Clone repository ini:
```bash
git clone https://github.com/PugarHuda/cmlabs-backend-crawler-freelance-test.git
cd cmlabs-backend-crawler-freelance-test
```

2. Install dependencies:
```bash
pip install -r requirements.txt
```

3. Install browser dependencies:
```bash
python -c "from scrapling.cli import install; install([], standalone_mode=False)"
```

## 🎯 Cara Penggunaan

Jalankan crawler dengan perintah:

```bash
python crawler_scrapling.py
```

## 📁 Struktur Project

```
cmlabs-backend-crawler-freelance-test/
├── crawler_scrapling.py        # Main crawler application (Scrapling)
├── requirements.txt            # Python dependencies
├── README_SCRAPLING.md         # Documentation (this file)
└── crawled-results-scrapling/  # Output directory (auto-generated)
    ├── cmlabs.html            # Hasil crawl https://cmlabs.co
    ├── sequence.html          # Hasil crawl https://sequence.day
    └── github.html            # Hasil crawl website bebas
```

## 🌐 Website yang Di-crawl

1. **https://cmlabs.co** - Website company profile cmlabs
2. **https://sequence.day** - Website Sequence
3. **https://github.com** - Website bebas (GitHub)

## 🛠️ Teknologi yang Digunakan

- **Python** - Programming language
- **Scrapling** - Modern Web Scraping framework
- **StealthyFetcher** - Stealth mode crawler with anti-bot bypass

## 📝 Cara Kerja

1. **Stealth Mode**: Menggunakan StealthyFetcher untuk bypass anti-bot
2. **Navigate**: Mengunjungi URL target dengan headless browser
3. **Network Idle**: Menunggu hingga network idle (semua resource loaded)
4. **Extract HTML**: Mengambil fully rendered HTML
5. **Save File**: Menyimpan hasil ke file HTML

## 🎨 Konfigurasi

Untuk menambah website yang ingin di-crawl, edit array `WEBSITES` di `crawler_scrapling.py`:

```python
WEBSITES = [
    {'url': 'https://example.com', 'name': 'example'},
    # tambahkan website lain di sini
]
```

## ⚙️ Scrapling Features

Scrapling menggunakan fitur-fitur canggih:

- **Stealth Mode** - Bypass anti-bot detection
- **Network Idle** - Wait hingga semua resource loaded
- **Headless Browser** - Chromium-based browser automation
- **Timeout Management** - 60 detik timeout untuk website lambat

## 📊 Output

Setiap website akan menghasilkan file HTML dengan nama sesuai konfigurasi:

- File disimpan di folder `crawled-results-scrapling/`
- Format nama: `{name}.html`
- Berisi fully rendered HTML termasuk dynamic content

## 🐛 Troubleshooting

### Error: "No module named scrapling"
Install dependencies:
```bash
pip install -r requirements.txt
```

### Error: Browser not found
Install browser dependencies:
```bash
python -c "from scrapling.cli import install; install([], standalone_mode=False)"
```

### Timeout Error
Tingkatkan timeout di `crawler_scrapling.py`:
```python
response = StealthyFetcher.fetch(
    url,
    timeout=90000  # increase to 90 seconds
)
```

## 🔗 Scrapling Resources

- **GitHub**: https://github.com/D4Vinci/Scrapling
- **Documentation**: https://scrapling.readthedocs.io/
- **PyPI**: https://pypi.org/project/scrapling/

## 📄 License

ISC

## 👨‍💻 Author

Dibuat untuk memenuhi test cmlabs Backend Developer
