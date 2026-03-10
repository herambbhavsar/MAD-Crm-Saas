#!/bin/bash
# Run this on VPS to check which files are missing

cd /var/www/ranksage.in

echo "=== Checking Files and Folders ==="
echo ""

# Check folders
echo "Folders:"
[ -d "app" ] && echo "  ✅ app/" || echo "  ❌ app/ MISSING"
[ -d "lib" ] && echo "  ✅ lib/" || echo "  ❌ lib/ MISSING"
[ -d "prisma" ] && echo "  ✅ prisma/" || echo "  ❌ prisma/ MISSING"
echo ""

# Check files
echo "Files:"
[ -f "package.json" ] && echo "  ✅ package.json" || echo "  ❌ package.json MISSING"
[ -f "server.js" ] && echo "  ✅ server.js" || echo "  ❌ server.js MISSING"
[ -f "next.config.js" ] && echo "  ✅ next.config.js" || echo "  ❌ next.config.js MISSING"
[ -f "tsconfig.json" ] && echo "  ✅ tsconfig.json" || echo "  ❌ tsconfig.json MISSING"
[ -f "ecosystem.config.js" ] && echo "  ✅ ecosystem.config.js" || echo "  ❌ ecosystem.config.js MISSING"
[ -f "package-lock.json" ] && echo "  ✅ package-lock.json" || echo "  ⚠️  package-lock.json (optional)"
echo ""

# List what's actually there
echo "=== Current Directory Contents ==="
ls -la

