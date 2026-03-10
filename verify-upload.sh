#!/bin/bash
# Verification script to check if all files are uploaded correctly
# Run this on VPS: bash verify-upload.sh

cd /var/www/ranksage.in

echo "=== UPLOAD VERIFICATION ==="
echo ""

# Check folders
echo "1. Checking Folders:"
[ -d "app" ] && echo "  ✅ app/" || echo "  ❌ app/ MISSING"
[ -d "lib" ] && echo "  ✅ lib/" || echo "  ❌ lib/ MISSING"
[ -d "prisma" ] && echo "  ✅ prisma/" || echo "  ❌ prisma/ MISSING"
echo ""

# Check main files
echo "2. Checking Main Files:"
[ -f "package.json" ] && echo "  ✅ package.json" || echo "  ❌ package.json MISSING"
[ -f "server.js" ] && echo "  ✅ server.js" || echo "  ❌ server.js MISSING"
[ -f "next.config.js" ] && echo "  ✅ next.config.js" || echo "  ❌ app/ MISSING"
[ -f "tsconfig.json" ] && echo "  ✅ tsconfig.json" || echo "  ❌ tsconfig.json MISSING"
[ -f "ecosystem.config.js" ] && echo "  ✅ ecosystem.config.js" || echo "  ❌ ecosystem.config.js MISSING"
echo ""

# Check critical app files
echo "3. Checking Critical App Files:"
[ -f "app/login/page.tsx" ] && echo "  ✅ app/login/page.tsx" || echo "  ❌ app/login/page.tsx MISSING"
[ -f "app/page.tsx" ] && echo "  ✅ app/page.tsx" || echo "  ❌ app/page.tsx MISSING"
[ -f "app/layout.tsx" ] && echo "  ✅ app/layout.tsx" || echo "  ❌ app/layout.tsx MISSING"
echo ""

# Check lib files
echo "4. Checking Lib Files:"
[ -f "lib/auth.ts" ] && echo "  ✅ lib/auth.ts" || echo "  ❌ lib/auth.ts MISSING"
[ -f "lib/prisma.ts" ] && echo "  ✅ lib/prisma.ts" || echo "  ❌ lib/prisma.ts MISSING"
[ -f "lib/session.ts" ] && echo "  ✅ lib/session.ts" || echo "  ❌ lib/session.ts MISSING"
[ -f "lib/middleware.ts" ] && echo "  ✅ lib/middleware.ts" || echo "  ❌ lib/middleware.ts MISSING"
echo ""

# Check prisma
echo "5. Checking Prisma:"
[ -f "prisma/schema.prisma" ] && echo "  ✅ prisma/schema.prisma" || echo "  ❌ prisma/schema.prisma MISSING"
echo ""

# Count files
echo "6. File Counts:"
echo "  app/: $(find app -type f 2>/dev/null | wc -l) files"
echo "  lib/: $(find lib -type f 2>/dev/null | wc -l) files"
echo "  prisma/: $(find prisma -type f 2>/dev/null | wc -l) files"
echo ""

# Check file sizes
echo "7. Key File Sizes:"
[ -f "app/login/page.tsx" ] && echo "  app/login/page.tsx: $(wc -l < app/login/page.tsx) lines" || echo "  app/login/page.tsx: MISSING"
[ -f "lib/session.ts" ] && echo "  lib/session.ts: $(wc -l < lib/session.ts) lines" || echo "  lib/session.ts: MISSING"
[ -f "package.json" ] && echo "  package.json: $(wc -l < package.json) lines" || echo "  package.json: MISSING"
echo ""

# Check if .env exists
echo "8. Environment:"
[ -f ".env" ] && echo "  ✅ .env exists" || echo "  ⚠️  .env MISSING (create it)"
echo ""

# Check node_modules
echo "9. Dependencies:"
[ -d "node_modules" ] && echo "  ✅ node_modules/ exists" || echo "  ⚠️  node_modules/ MISSING (run: npm install)"
echo ""

# Check build
echo "10. Build:"
[ -d ".next" ] && echo "  ✅ .next/ exists (app is built)" || echo "  ⚠️  .next/ MISSING (run: npm run build)"
echo ""

echo "=== VERIFICATION COMPLETE ==="

