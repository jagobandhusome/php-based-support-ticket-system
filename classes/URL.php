<?php

class URL{
	public static $page = "page";
	public static $folder = PAGES_DIR;

	public static function getParam($param = null){
		if(!empty($param)) {
			return isset($_GET[$param]) && $_GET[$param] != "" ? $_GET[$param] : null;
		}
	}

	public static function cPage(){
		return isset($_GET[self::$page]) ? $_GET[self::$page] : "index";
	}

	public static function getPage(){
		$page = self::$folder.DS.self::cPage().".php";
		$error = self::$folder.DS."error.php";

		return is_file($page) ? $page : $error;
	}

	public static function getReferrerUrl() {
		$page = self::getParam(Login::$_referrer);
		return !empty($page) ? "/?page={$page}" : null;
	}	
}

?>