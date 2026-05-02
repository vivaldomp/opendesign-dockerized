#!/bin/bash
set -e

echo "🔧 Modifying network bindings to allow container access..."

# List of files to modify
FILES=(
  "packages/sidecar-proto/src/index.ts"
  "packages/sidecar/src/index.ts"
  "apps/packaged/src/index.ts"
  "apps/daemon/src/server.ts"
  "apps/daemon/src/cli.ts"
  "apps/web/next.config.ts"
  "apps/web/sidecar/server.ts"
)

for file in "${FILES[@]}"; do
  if [ -f "$file" ]; then
    echo "  Updating $file..."
    sed -i 's/127\.0\.0\.1/0.0.0.0/g' "$file"
  else
    echo "  ⚠️ Warning: $file not found, skipping."
  fi
done

echo "🚀 Starting Open Design..."

# Execute the requested command
# Using exec to replace the shell process with the application process
exec pnpm tools-dev run web --daemon-port 7457 --web-port 5175
