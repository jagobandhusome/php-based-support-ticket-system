<?php
debug_backtrace() || die ('Direct access not permitted');
if(!isset($_SESSION)){
	session_start();
}
require_once dirname(dirname(__DIR__)) . DIRECTORY_SEPARATOR . 'inc' . DIRECTORY_SEPARATOR . 'db_config.php';
//Set directory separator
defined("DS") 
	|| define("DS", DIRECTORY_SEPARATOR);
$host = isset($_SERVER['HTTP_HOST']) ? $_SERVER['HTTP_HOST'] : 'localhost';
$https = (!empty($_SERVER['HTTPS']) && $_SERVER['HTTPS'] !== 'off');
defined("SITE_URL") 
	|| define("SITE_URL", ($https ? "https://" : "http://").$host.SITE_BASE);
//Set directory separator
defined("PS") 
	|| define("PS", PATH_SEPARATOR);

//Set Root path
defined("ROOT_PATH") 
	|| define("ROOT_PATH", realpath(dirname(__FILE__).DS."..".DS));

//Classes Folder

defined("CLASSES_DIR") 
	|| define("CLASSES_DIR", "classes");

//Classes Folder

defined("PAGES_DIR") 
	|| define("PAGES_DIR", "pages");
//Classes Folder

defined("TEMPLATE_DIR") 
	|| define("TEMPLATE_DIR", "template");


//set all above path
	
set_include_path(implode(PS, 
	array(
		realpath(ROOT_PATH.DS.CLASSES_DIR),
		realpath(ROOT_PATH.DS.PAGES_DIR),
		realpath(ROOT_PATH.DS.TEMPLATE_DIR)
	))
);

?>