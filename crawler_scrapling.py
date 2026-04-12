"""
Web Crawler using Scrapling - Modern & Powerful
Supports SPA, SSR, and PWA websites
"""
import os
from pathlib import Path
from scrapling.fetchers import StealthyFetcher

# Configuration
WEBSITES = [
    {'url': 'https://cmlabs.co', 'name': 'cmlabs'},
    {'url': 'https://sequence.day', 'name': 'sequence'},
    {'url': 'https://github.com', 'name': 'github'}
]

OUTPUT_DIR = Path('crawled-results-scrapling')

def ensure_output_directory():
    """Create output directory if it doesn't exist"""
    OUTPUT_DIR.mkdir(exist_ok=True)
    print(f'✓ Output directory ready: {OUTPUT_DIR}')

def crawl_website(url: str, name: str):
    """
    Crawl a website and save the HTML content using Scrapling
    
    Args:
        url: The URL to crawl
        name: The name for the output file
    """
    print(f'\n🕷️  Starting to crawl: {url}')
    
    try:
        print('⏳ Fetching page with stealth mode...')
        
        # Fetch with Scrapling's StealthyFetcher
        # This handles SPA, SSR, and PWA automatically
        response = StealthyFetcher.fetch(
            url,
            headless=True,
            network_idle=True,
            google_search=False,
            timeout=60000  # 60 seconds timeout
        )
        
        # Get the fully rendered HTML content
        html = response.body.decode('utf-8') if isinstance(response.body, bytes) else response.body
        
        # Save to file
        filename = f'{name}.html'
        filepath = OUTPUT_DIR / filename
        filepath.write_text(html, encoding='utf-8')
        
        print(f'✅ Successfully crawled and saved: {filename}')
        print(f'   File size: {len(html) / 1024:.2f} KB')
        print(f'   Location: {filepath}')
        
    except Exception as error:
        print(f'❌ Error crawling {url}: {error}')

def main():
    """Main function to crawl all websites"""
    print('🚀 Web Crawler Started (Scrapling Edition)')
    print('=' * 50)
    
    ensure_output_directory()
    
    for site in WEBSITES:
        crawl_website(site['url'], site['name'])
    
    print('\n' + '=' * 50)
    print('✨ Crawling completed!')
    print(f'📁 All results saved in: {OUTPUT_DIR}')

if __name__ == '__main__':
    main()
