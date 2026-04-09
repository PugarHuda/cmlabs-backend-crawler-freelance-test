# Technical Details - Web Crawler

## 🎯 Solusi untuk Crawling SPA, SSR, dan PWA

### Mengapa Puppeteer?

Puppeteer dipilih karena kemampuannya untuk:

1. **Menjalankan JavaScript** - Penting untuk SPA (Single Page Application)
2. **Headless Browser** - Menggunakan Chrome/Chromium untuk rendering penuh
3. **Wait for Network Idle** - Menunggu semua resource (JS, CSS, images) selesai dimuat
4. **Auto Scroll** - Trigger lazy loading untuk konten dinamis

### Perbedaan dengan Crawler Biasa

| Fitur | HTTP Request (axios/fetch) | Puppeteer |
|-------|---------------------------|-----------|
| HTML Statis | ✅ | ✅ |
| JavaScript Rendering | ❌ | ✅ |
| SPA Support | ❌ | ✅ |
| Lazy Loading | ❌ | ✅ |
| Dynamic Content | ❌ | ✅ |

## 🔧 Implementasi Teknis

### 1. Browser Launch Options

```javascript
{
  headless: 'new',              // Mode headless terbaru
  args: [
    '--no-sandbox',             // Disable sandbox untuk compatibility
    '--disable-setuid-sandbox',
    '--disable-dev-shm-usage',  // Mengatasi memory issues
    '--disable-web-security',   // Handle CORS
  ]
}
```

### 2. Page Navigation Strategy

```javascript
await page.goto(url, {
  waitUntil: 'networkidle2',  // Tunggu hingga network activity minimal
  timeout: 60000               // 60 detik timeout
});
```

**networkidle2**: Menunggu hingga tidak ada lebih dari 2 network connections selama 500ms. Ini memastikan:
- Semua JavaScript telah dieksekusi
- Semua API calls selesai
- Semua images/assets dimuat

### 3. Auto Scroll Implementation

```javascript
async function autoScroll(page) {
  await page.evaluate(async () => {
    await new Promise((resolve) => {
      let totalHeight = 0;
      const distance = 100;
      const timer = setInterval(() => {
        const scrollHeight = document.body.scrollHeight;
        window.scrollBy(0, distance);
        totalHeight += distance;

        if (totalHeight >= scrollHeight) {
          clearInterval(timer);
          resolve();
        }
      }, 100);
    });
  });
}
```

**Fungsi**: Scroll otomatis dari atas ke bawah untuk:
- Trigger lazy loading images
- Load infinite scroll content
- Activate viewport-based animations

### 4. User Agent Spoofing

```javascript
await page.setUserAgent(
  'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36...'
);
```

**Tujuan**: Menghindari bot detection dan mendapatkan konten yang sama dengan user biasa.

## 📊 Hasil Crawling

### Website 1: cmlabs.co (5.8 MB)
- **Tipe**: SPA/SSR Hybrid
- **Framework**: Likely React/Next.js
- **Konten**: Fully rendered dengan semua dynamic content
- **Fitur**: Hero sections, animations, lazy-loaded images

### Website 2: sequence.day (149 KB)
- **Tipe**: SSR/Static
- **Konten**: Clean HTML dengan minimal JavaScript
- **Fitur**: Landing page dengan modern design

### Website 3: github.com (575 KB)
- **Tipe**: SSR dengan Progressive Enhancement
- **Konten**: Homepage dengan navigation dan featured content
- **Fitur**: Dynamic components, user-specific content

## 🚀 Performance Optimizations

1. **Sequential Processing**: Crawl satu per satu untuk menghindari memory issues
2. **Browser Reuse**: Buka-tutup browser per website untuk clean state
3. **Timeout Management**: 60 detik timeout untuk handle slow websites
4. **Error Handling**: Try-catch untuk setiap website, tidak stop jika ada error

## 🔍 Verifikasi Hasil

Untuk memverifikasi bahwa HTML yang di-crawl benar:

1. **Buka file HTML di browser**
   ```bash
   # Windows
   start crawled-results/cmlabs.html
   ```

2. **Check file size** - File besar = banyak konten
   - cmlabs.co: ~5.8 MB (banyak assets inline)
   - sequence.day: ~149 KB (clean & minimal)
   - github.com: ~575 KB (medium complexity)

3. **Search for dynamic content**
   ```bash
   # Check jika ada konten JavaScript-rendered
   grep -i "react" crawled-results/cmlabs.html
   ```

## 🎓 Lessons Learned

1. **SPA Crawling**: Harus menggunakan headless browser, tidak bisa pakai HTTP request biasa
2. **Wait Strategy**: `networkidle2` lebih reliable daripada `load` event
3. **Scroll Important**: Banyak website modern pakai lazy loading
4. **User Agent**: Beberapa website block request dari bot

## 📝 Alternatif Solusi

Jika tidak menggunakan Puppeteer, alternatif lain:

1. **Playwright** - Similar dengan Puppeteer, support multi-browser
2. **Selenium** - Lebih mature tapi lebih lambat
3. **Cheerio + Axios** - Hanya untuk static HTML (tidak support SPA)
4. **Scrapy** - Python framework, perlu Splash untuk JavaScript

## 🔐 Ethical Considerations

- ✅ Crawling dilakukan untuk tujuan test/learning
- ✅ Tidak melakukan excessive requests
- ✅ Respect robots.txt (dalam production)
- ✅ Tidak menyimpan data sensitif user
