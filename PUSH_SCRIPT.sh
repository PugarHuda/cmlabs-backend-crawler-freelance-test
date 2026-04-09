#!/bin/bash

# Script untuk Push ke GitHub
# Jalankan dengan: bash PUSH_SCRIPT.sh

echo ""
echo "╔════════════════════════════════════════════════════════════╗"
echo "║          PUSH TO GITHUB - AUTOMATED SCRIPT                ║"
echo "╚════════════════════════════════════════════════════════════╝"
echo ""

# Minta username GitHub
read -p "🔑 Masukkan GitHub username Anda: " GITHUB_USERNAME

if [ -z "$GITHUB_USERNAME" ]; then
    echo "❌ Username tidak boleh kosong!"
    exit 1
fi

echo ""
echo "📋 Repository yang akan dibuat:"
echo "   https://github.com/$GITHUB_USERNAME/cmlabs-backend-crawler-freelance-test"
echo ""

read -p "❓ Apakah Anda sudah membuat repository di GitHub? (y/n): " REPO_CREATED

if [ "$REPO_CREATED" != "y" ] && [ "$REPO_CREATED" != "Y" ]; then
    echo ""
    echo "⚠️  Silakan buat repository dulu:"
    echo "   1. Buka: https://github.com/new"
    echo "   2. Repository name: cmlabs-backend-crawler-freelance-test"
    echo "   3. Visibility: Public"
    echo "   4. Jangan centang apapun"
    echo "   5. Klik 'Create repository'"
    echo ""
    read -p "Tekan ENTER setelah repository dibuat..."
fi

echo ""
echo "🚀 Memulai push ke GitHub..."
echo ""

# Check if remote already exists
if git remote | grep -q "origin"; then
    echo "⚠️  Remote 'origin' sudah ada, menghapus..."
    git remote remove origin
fi

# Add remote
echo "📡 Menambahkan remote origin..."
git remote add origin "https://github.com/$GITHUB_USERNAME/cmlabs-backend-crawler-freelance-test.git"

if [ $? -ne 0 ]; then
    echo "❌ Gagal menambahkan remote!"
    exit 1
fi

# Rename branch to main
echo "🔄 Mengubah branch ke main..."
git branch -M main

# Push to GitHub
echo "⬆️  Pushing ke GitHub..."
echo ""
git push -u origin main

if [ $? -eq 0 ]; then
    echo ""
    echo "╔════════════════════════════════════════════════════════════╗"
    echo "║                    ✅ PUSH BERHASIL!                      ║"
    echo "╚════════════════════════════════════════════════════════════╝"
    echo ""
    echo "🎉 Repository Anda:"
    echo "   https://github.com/$GITHUB_USERNAME/cmlabs-backend-crawler-freelance-test"
    echo ""
    echo "📝 Submit link ini ke Google Form yang disediakan cmlabs"
    echo ""
else
    echo ""
    echo "❌ Push gagal!"
    echo ""
    echo "💡 Troubleshooting:"
    echo "   1. Pastikan repository sudah dibuat di GitHub"
    echo "   2. Pastikan Anda sudah login (git config user.name & user.email)"
    echo "   3. Jika diminta password, gunakan Personal Access Token (PAT)"
    echo ""
    echo "📖 Cara membuat PAT:"
    echo "   1. Buka: https://github.com/settings/tokens"
    echo "   2. Generate new token (classic)"
    echo "   3. Pilih scope: repo"
    echo "   4. Copy token dan gunakan sebagai password"
    echo ""
fi
