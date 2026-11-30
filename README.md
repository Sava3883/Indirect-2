# Тестовый сайт

Небольшой сайт для практики: Git, GitHub Pages, GitHub Codespaces, тестирование веб-приложений и PHP с базой данных.

## Страницы

| Файл | Что на странице |
|---|---|
| `index.html` | Главная со ссылками |
| `products.html` | Три товара, кнопки «В корзину» и счётчик (`#cart-count`); корзина со списком товаров (`#cart-items`, строки `#cart-item-<id>`), кнопками «−» (`#remove-<id>`), суммой (`#cart-total`) и кнопкой `#clear-cart` |
| `login.html` | Форма входа (`#user-name`, `#password`, `#login-button`) и сообщение (`#message`) |
| `notes.php` | Заметки: форма (`#note-author`, `#note-text`, `#add-note`) и список (`#notes-list`), хранятся в базе SQLite |

Тестовые данные для входа: `student` / `test1234` (вымышленные).

## PHP и база данных

- `notes.php` работает с базой данных через `db.php` (PDO, SQLite). Файл базы `data/app.sqlite` создаётся автоматически при первом открытии страницы и **не попадает в репозиторий** (см. `.gitignore`).
- Запросы к базе выполняются через подготовленные выражения (защита от SQL-инъекций), весь вывод экранируется (защита от XSS).
- **GitHub Pages не выполняет PHP.** Статические страницы (`.html`) работают на Pages, а `notes.php` нужно запускать на PHP-сервере: локально или в Codespaces.

## Как запустить

**Локально** (нужен установленный PHP 8 с расширением `pdo_sqlite`):

```
php -S localhost:8080 router.php
```

и адрес `http://localhost:8080/notes.php`. Файл `router.php` закрывает доступ к папке `data` (встроенный сервер PHP не читает `.htaccess`).

**В GitHub Codespaces** (ничего не нужно устанавливать): Code → Codespaces → Create codespace. Сервер запускается сам скриптом `.devcontainer/start-server.sh`; сайт открывается на порту 8080 во вкладке Ports (значок глобуса «Open in Browser»).

Если codespace был создан раньше, после обновления репозитория выполните `git pull`, а затем F1 → **Codespaces: Rebuild Container**. Если страница всё равно не открывается, запустите сервер вручную в терминале codespace:

```
bash .devcontainer/start-server.sh
```

Лог сервера: `cat /tmp/php-server.log`.

## Публикация статической части

GitHub Pages: Settings → Pages → Deploy from a branch → `master` / `(root)`.
