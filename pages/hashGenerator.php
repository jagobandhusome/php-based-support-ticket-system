<?php

 function hashGenerator($string){
		echo hash('sha512', $string);
	}
	hashGenerator($_GET['string']);
?>