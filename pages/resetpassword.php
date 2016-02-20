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
						echo 'Your password changed successfully';
						//Helper::redirect('?page=index');
						header('Refresh: 10;index');			
				} 
					
				?>


				<script type="text/javascript">
							/*function deselect(e) {
								  $('.pop').slideFadeToggle(function() {
								    e.removeClass('selected');
								  });    
								}

								$(function() {
								  $('#contact').on('click', function() {
								    if($(this).hasClass('selected')) {
								      deselect($(this));               
								    } else {
								      $(this).addClass('selected');
								      $('.pop').slideFadeToggle();
								    }
								    return false;
								  });

								  $('.close').on('click', function() {
								    deselect($('#contact'));
								    return false;
								  });
								});

								$.fn.slideFadeToggle = function(easing, callback) {
								  return this.animate({ opacity: 'toggle', height: 'toggle' }, 'fast', easing, callback);
								};*/
						</script>


					<div class="custom-popup">
						<!-- <div class="messagepop pop"> -->
							<form name="password-reset-form" id="new_message" action="" method="POST">
								<p align="center"><label for="password">Please enter your new password</label></p>
								<input type="text" name="password" required/>
								<p align="center">Enter your new password again</p>
								<input type="text" name="password2" required/>
								<input type="submit" name="submit" id="message_submit" value="submit"/>	
							</form>
						<!-- </div>	 -->					
					</div>

				<?php	

					
			}else{
				echo "Sorry this is not related to our site";
				header('Refresh: 10; index');
			}
		}/*else{
			echo "Invalid try!";
		}*/


	?>
			
  <body>
    <div class="wrapper">
		<div class="container">
	

			<div><p>Perhaps! You are in wrong location.</p>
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