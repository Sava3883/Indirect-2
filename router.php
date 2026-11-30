<?php
// Маршрутизатор для встроенного сервера PHP (php -S 0.0.0.0:8080 router.php).
// Встроенный сервер не читает .htaccess, поэтому доступ к папке data
// (файл базы app.sqlite) и к скрытым файлам закрывается здесь.

$path = rawurldecode((string)parse_url($_SERVER['REQUEST_URI'] ?? '/', PHP_URL_PATH));

if (preg_match('#/(data|\.[^/]*)(/|$)#i', $path)) {
    http_response_code(403);
    header('Content-Type: text/plain; charset=UTF-8');
    echo 'Доступ запрещён';
    return true;
}

// Остальные запросы обрабатываются как обычно: .php выполняются, файлы отдаются.
return false;
