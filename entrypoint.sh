#!/bin/sh
set -e

echo "Injecting runtime environment variables..."

for var in $(env | grep '^NEXT_PUBLIC_' | cut -d= -f1); do
  value=$(printenv "$var")
  if [ ! -z "$value" ]; then
    echo "Replacing $var"
    find .next -type f -name "*.js" -exec sed -i "s|$var|$value|g" {} \; 2>/dev/null || true
    find .next -type f -name "*.html" -exec sed -i "s|$var|$value|g" {} \; 2>/dev/null || true
  fi
done

echo "Runtime injection done"
exec "$@"