<?php 
	
	require_once("_header.php"); 

		$code = URL::getParam('code');

		if(!empty($code)) {
			$objUser = new User();
			$user = $objUser->getByHash($code);

			if(!empty($user) && $user['hash'] == $code) {				

				$objForm = new Form();
							
				if ($objForm->isPost('password') && $objForm->isPost('password2') 
				&& $objForm->getPost('password') == $objForm->getPost('password2')){

					$new_password = Helper::string2hash($objForm->getPost('password'));
						
					$values = array();
						$values['hash'] = 'r';
						$values['password'] = $new_password;

						$objUser->updateUser($values, $user['id']);
						Helper::redirect('/support/reseted');	
				} 
					
				?>

					<div class="custom-popup">
							<form name="password-reset-form" id="new_message" action="" method="POST">
								<p align="center"><label for="password">Please enter your new password</label></p>
								<input type="password" name="password" required/>
								<p align="center">Enter your new password again</p>
								<input type="password" name="password2" required/>
								<input type="submit" name="submit" id="message_submit" value="submit"/>	
							</form>				
					</div>

				<?php	

					
			}else{
				echo "Sorry this is not related to our site";
				header('Refresh: 10; index');
			}
		}


	?>
			
  <body>
	<div class="wrapper">
		<div class="container">
	

			<div>
			<h3><a class="custom-a-color" href="index"> Go to login page</a></h3></div>
			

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
	<script src='scripts/jquery-1.12.0.min.js'></script>
	<script src="js/index.js"></script>

	
<?php require_once("_footer.php"); ?>