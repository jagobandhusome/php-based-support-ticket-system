<?php
debug_backtrace() || die ('Direct access not permitted');

/**
 * Copy db_config.local.php.example to db_config.local.php and edit it.
 * db_config.local.php is gitignored so secrets are not published.
 */
$local = __DIR__ . DIRECTORY_SEPARATOR . 'db_config.local.php';
if (file_exists($local)) {
	require_once $local;
}

if (!defined('DB_HOST')) {
	define('DB_HOST', 'localhost');
}
if (!defined('DB_USER')) {
	define('DB_USER', 'root');
}
if (!defined('DB_PASS')) {
	define('DB_PASS', '');
}
if (!defined('DB_NAME')) {
	define('DB_NAME', 'support_tickets');
}
if (!defined('MAIL_FROM')) {
	define('MAIL_FROM', 'noreply@example.com');
}
if (!defined('SITE_BASE')) {
	define('SITE_BASE', '');
}
if (!defined('DEBUG_LOCAL')) {
	define('DEBUG_LOCAL', false);
}
