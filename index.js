import puppeteer from 'puppeteer';
import fs from 'fs';
import path from 'path';
import { fileURLToPath } from 'url';

const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);

// Configuration
const WEBSITES = [
  { url: 'https://cmlabs.co', name: 'cmlabs' },
  { url: 'https://sequence.day', name: 'sequence' },
  { url: 'https://github.com', name: 'github' }
];

const OUTPUT_DIR = path.join(__dirname, 'crawled-results');

/**
 * Create output directory if it doesn't exist
 */
function ensureOutputDirectory() {
  if (!fs.existsSync(OUTPUT_DIR)) {
    fs.mkdirSync(OUTPUT_DIR, { recursive: true });
    console.log(`✓ Created output directory: ${OUTPUT_DIR}`);
  }
}

/**
 * Crawl a website and save the HTML content
 * @param {string} url - The URL to crawl
 * @param {string} name - The name for the output file
 */
async function crawlWebsite(url, name) {
  console.log(`\n🕷️  Starting to crawl: ${url}`);
  
  let browser;
  try {
    // Launch browser with options to handle different types of websites
    browser = await puppeteer.launch({
      headless: 'new',
      args: [
        '--no-sandbox',
        '--disable-setuid-sandbox',
        '--disable-dev-shm-usage',
        '--disable-web-security',
        '--disable-features=IsolateOrigins,site-per-process'
      ]
    });

    const page = await browser.newPage();
    
    // Set viewport for consistent rendering
    await page.setViewport({ width: 1920, height: 1080 });
    
    // Set user agent to avoid bot detection
    await page.setUserAgent(
      'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36'
    );

    console.log(`⏳ Loading page...`);
    
    // Navigate to the page with extended timeout
    await page.goto(url, {
      waitUntil: 'networkidle2',
      timeout: 60000
    });

    // Wait for additional time to ensure dynamic content is loaded
    console.log(`⏳ Waiting for dynamic content...`);
    await new Promise(resolve => setTimeout(resolve, 3000));

    // Scroll to bottom to trigger lazy loading
    await autoScroll(page);

    // Get the fully rendered HTML
    const html = await page.content();
    
    // Save to file
    const filename = `${name}.html`;
    const filepath = path.join(OUTPUT_DIR, filename);
    fs.writeFileSync(filepath, html, 'utf-8');
    
    console.log(`✅ Successfully crawled and saved: ${filename}`);
    console.log(`   File size: ${(html.length / 1024).toFixed(2)} KB`);
    console.log(`   Location: ${filepath}`);

  } catch (error) {
    console.error(`❌ Error crawling ${url}:`, error.message);
  } finally {
    if (browser) {
      await browser.close();
    }
  }
}

/**
 * Auto-scroll the page to trigger lazy loading
 * @param {Page} page - Puppeteer page object
 */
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

/**
 * Main function to crawl all websites
 */
async function main() {
  console.log('🚀 Web Crawler Started');
  console.log('='.repeat(50));
  
  ensureOutputDirectory();
  
  for (const site of WEBSITES) {
    await crawlWebsite(site.url, site.name);
  }
  
  console.log('\n' + '='.repeat(50));
  console.log('✨ Crawling completed!');
  console.log(`📁 All results saved in: ${OUTPUT_DIR}`);
}

// Run the crawler
main().catch(console.error);
