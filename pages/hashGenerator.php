<?php
require_once dirname(__DIR__) . DIRECTORY_SEPARATOR . 'inc' . DIRECTORY_SEPARATOR . 'db_config.php';

if (!DEBUG_LOCAL) {
	header('HTTP/1.0 404 Not Found');
	exit;
}

if (empty($_GET['string'])) {
	echo 'Add ?string=yourpassword to the URL (local use only).';
	exit;
}

echo hash('sha512', $_GET['string']);
