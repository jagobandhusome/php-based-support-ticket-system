# PHP Support Ticket System

A small PHP/MySQL help-desk app for logging internet and IT support tickets: who reported the issue, where, status, and how it was closed.

> **Note:** This project was created in **2016** while I was first learning PHP. It is beginner-level work (procedural-style classes, duplicated `admin/` copy, SHA-512 password hashing, older MySQL APIs). I am publishing it as a learning archive, not as production software.

## Features

- Staff login (front desk) to register a complaint
- Admin panel to create users and manage tickets
- Ticket fields: reporter, problem, location, phone, status, remarks
- Status list (solved, in progress, hardware needed, and so on)
- Searchable / pageable ticket report table
- Forgot-password flow (email + reset hash)
- Local config file so database secrets stay off GitHub

## Tech stack

| Piece | Used here |
|---|---|
| Language | PHP 5-era code (runs on PHP 7/8 with `mysqli`) |
| Database | MySQL / MariaDB |
| Front end | HTML, CSS, jQuery, a small custom table grid |
| Server | Apache (`.htaccess`) or PHP built-in server (`router.php`) |

## Project layout

```text
├── admin/                 # Admin UI (users + tickets)
├── classes/               # Core PHP classes (DB, login, forms)
├── css/  js/  scripts/    # Assets
├── database/schema.sql    # Empty schema (no personal data)
├── inc/                   # Config + autoload
├── pages/                 # Front-desk screens
├── template/              # Header / footer
├── index.php
└── router.php             # For `php -S` local preview
```

## Requirements

- PHP 5.6+ (7.x or 8.x recommended)
- MySQL or MariaDB
- `mysqli` extension

## Getting started

### 1. Config

```bash
cp inc/db_config.local.php.example inc/db_config.local.php
```

Edit `inc/db_config.local.php` if your MySQL user is not `root` with an empty password.

Do **not** commit `inc/db_config.local.php`.

### 2. Database

Import `database/schema.sql` (phpMyAdmin → Import, or the `mysql` CLI).  
Tables are empty on purpose. Old live data was removed before this public release.

### 3. First admin user

In `db_config.local.php` keep `DEBUG_LOCAL` as `true` on your PC only. Open:

```text
http://localhost:8080/pages/hashGenerator.php?string=YourPassword
```

Paste the hash:

```sql
INSERT INTO `users`
(`username`, `password`, `hash`, `active`, `email`, `mobile-no`, `designation`, `category`, `full-name`)
VALUES
('admin', 'PASTE_HASH_HERE', '0', 1, 'admin@example.com', 0, 'Administrator', 1, 'Admin User');
```

Turn `DEBUG_LOCAL` back to `false` if you ever put this on a real server.

## Run locally (no public hosting)

You only need PHP and MySQL on your machine.

### XAMPP / Laragon / WAMP

1. Copy the project into `htdocs` (or `www`).
2. Start Apache and MySQL.
3. Import `database/schema.sql`.
4. If the folder is not the web root, set `SITE_BASE` to that path, for example:

```php
define('SITE_BASE', '/php-based-support-ticket-system');
```

5. Open:

- Front desk: `http://localhost/php-based-support-ticket-system/`
- Admin: `http://localhost/php-based-support-ticket-system/admin/`

### PHP built-in server

```bash
php -S localhost:8080 router.php
```

Keep `SITE_BASE` as `''`. Then open:

- [http://localhost:8080/](http://localhost:8080/)
- [http://localhost:8080/admin/](http://localhost:8080/admin/)

Stop with `Ctrl+C`. This is only on your computer.

## Known limitations (2016 beginner code)

- Not hardened for the public internet (SQL building, old hashing, mixed admin/front copies)
- Login URLs assume a simple rewrite (`index.php?page=...`)
- No Composer, no PHPUnit, no modern framework
- Treat this as a study project unless you rewrite the security parts

## License

MIT — use and modify freely. This is personal sample code, not an official product of any organisation.
