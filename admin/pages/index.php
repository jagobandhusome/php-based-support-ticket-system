<?php 

if (Login::isLogged(Login::$_login_front)) {
	Helper::redirect(Login::$_dashboard_front);
}


require_once("_header.php");


	$objForm = new Form();
	$objValid = new Validation($objForm);
	$objUser = new User();

	if ($objForm->isPost('login_email')) {
		if (
			$objUser->isUser(
				$objForm->getPost('login_email'), 
				$objForm->getPost('login_password')
			)
		) {
			Login::loginFront($objUser->_id);
		} else {
			$objValid->add2Errors('login');
		}
}
?>
  <body>
    <div class="wrapper">
		<div class="container">
			<h1>Welcome To Internet Support Register admin panel</b></h1>
			
			<form class="form" action="" name="login-form" method="post">

			<span><?php echo $objValid->validate('login'); ?></span>

				<input type="text" name="login_email" autocomplete="on" placeholder="Username"/>

				<input type="password" name="login_password" autocomplete="off" placeholder="Password"/>

					<input type="submit" id="btn_login" class="btn" value="Login" />
					<!-- <button type="submit" id="login-button">Login</button></a> -->  
			</form>
			<!-- <div><h3><a class="custom-a-color" href="forgotpassword"> Forgot password ?</a></h3></div> -->

		</div>

		<ul class="bg-bubbles">
			<li></li>
			<li></li>
			<li></li>
			<li></li>
			<li></li>
			<li></li>
			<li></li>
			<li></li>
			<li></li>
			<li></li>
		</ul>
	</div>
    <!-- <script src='http://cdnjs.cloudflare.com/ajax/libs/jquery/2.1.3/jquery.min.js'></script> -->
    <script src="js/index.js"></script>

	
<?php require_once("_footer.php"); ?>