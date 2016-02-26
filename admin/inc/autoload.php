<?php
debug_backtrace() || die ('Direct access not permitted');
	require_once("_config.php");
	function __autoload($class_name){
		require_once($class_name.".php");
	}
?>