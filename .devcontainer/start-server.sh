#!/usr/bin/env bash
# Запускает встроенный сервер PHP на порту 8080, если он ещё не запущен.
# setsid + nohup отвязывают сервер от команды запуска, поэтому Codespaces
# не завершает его, когда postStartCommand / postAttachCommand заканчивается.

cd "$(dirname "$0")/.." || exit 1

if (echo > /dev/tcp/127.0.0.1/8080) 2>/dev/null; then
  echo "Сервер уже работает: порт 8080"
  exit 0
fi

setsid nohup php -S 0.0.0.0:8080 router.php > /tmp/php-server.log 2>&1 < /dev/null &

for _ in $(seq 1 20); do
  if (echo > /dev/tcp/127.0.0.1/8080) 2>/dev/null; then
    echo "Сервер запущен: порт 8080 (лог: /tmp/php-server.log)"
    exit 0
  fi
  sleep 0.25
done

echo "Не удалось запустить сервер. Лог:" >&2
cat /tmp/php-server.log >&2
exit 1
