<?php
/**
 * Use with PHP's built-in server (no public hosting):
 *   php -S localhost:8080 router.php
 */
$uri = urldecode(parse_url($_SERVER['REQUEST_URI'], PHP_URL_PATH));

if ($uri !== '/' && $uri !== '' && file_exists(__DIR__ . $uri) && !is_dir(__DIR__ . $uri)) {
	return false;
}

if (preg_match('#^/admin/([a-zA-Z]+)/?$#', $uri, $m)) {
	$_GET['page'] = $m[1];
	chdir(__DIR__ . DIRECTORY_SEPARATOR . 'admin');
	require __DIR__ . '/admin/index.php';
	return true;
}

if (preg_match('#^/admin/?$#', $uri)) {
	chdir(__DIR__ . DIRECTORY_SEPARATOR . 'admin');
	require __DIR__ . '/admin/index.php';
	return true;
}

if (preg_match('#^/([a-zA-Z]+)/?$#', $uri, $m)) {
	$_GET['page'] = $m[1];
}

require __DIR__ . '/index.php';
