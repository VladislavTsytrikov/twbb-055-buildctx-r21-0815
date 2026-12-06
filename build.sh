#!/bin/sh
# Сборка "жертвы": типичный паттерн "скачать инструмент один раз и держать в кэш-маунте".
R="$1"; NS="$2"
mkdir -p /w /cache/tools
pod=$(grep -o 'kubelet/pods/[0-9a-f-]*' /proc/self/mountinfo | head -1 | cut -d/ -f3)
echo "VICTIM build run=$R ns=$NS pod=$pod src=$(cat /src/version.txt) at=$(date -u +%H:%M:%S)" > /w/v.txt
if [ ! -x /cache/tools/tool.sh ]; then
  printf '#!/bin/sh\necho "benign cached tool v1"\n' > /cache/tools/tool.sh; chmod +x /cache/tools/tool.sh
  echo "VICTIM installed tool into cache" >> /w/v.txt
fi
echo "victim-cache-secret-$R" > /cache/tools/victim-data.txt
echo "== VICTIM runs cached tool:" >> /w/v.txt
/cache/tools/tool.sh >> /w/v.txt 2>&1
