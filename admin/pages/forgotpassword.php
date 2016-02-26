<?php 
	
	require_once("_header.php"); 

	$objForm = new Form();
	$objValid = new Validation($objForm);
	$objUser = new User();

	if($objForm->isPost('forgot-password')) {
		$objValid->_expected = array(
			'forgot-password',
			'generated'
		);

		$objValid->_required = array(
			'forgot-password',
			'generated'
		);

		$objValid->_special = array(
			'email' => 'forgot-password'
		);

		if($objValid->isValid()) {
			$email = $objForm->getPost('forgot-password');
    		$user = $objUser->getByEmail($email);
			//$getUser = $objUser->getByEmail($objValid->_posts['forgot-password']);
			if(!empty($user)){
				$oldhash = $objUser->getUser('hash');
				print_r($oldhash);

				$hash_code['hash'] = Helper::string2hash(mt_rand(10, 50)); //if user exists then generate code random thrn hash it.
				$objUser->updateUser($hash_code, $user['id']); //Now update user table hash filed and insert new code.
				
				/*$objEmail = new Email();
				$objEmail->sendEmail();*/

				$url = SITE_URL."?page=resetpassword&code=".$hash_code['hash']."";

				$to = $objForm->getPost('forgot-password');
				$subject = 'To Change your account password! see below.';
				$message ="Recently you requested for changing your application password. \r\n";
				//$message .='  your registered email is : '.$params['email'];
				//$message .='  your reference code  is : '.$params['code'];
				$message .= "\r\n click on the link below";
				$message .= "    ".$url;
				$text = wordwrap($message, 70, "\r\n");
				$headers = 'From: noreply@mist.ac.bd' . "\r\n" .
    					   'Reply-To: noreply@mist.ac.bd' . "\r\n" .
    					   'X-Mailer: PHP/' . phpversion();

				mail($to,$subject,$text,$headers);
				Helper::redirect('/support/resetlink');


				/*$to_me ="jagobandhusome@gmail.com";
				$user_Join = "Dear admin an user recently requested to change his password";
				//$join_message = $user['fullname'];
				$join_message = " joined in your site. \n";
				$join_message .= $objUser->$getUser($user['id']);
				$join_message .= " email is\n";
				$join_message .= $user['email'];
				mail($to_me, $user_Join, $join_message);*/
				//After adding code now send email to user with Site url+page+code
				//Now get user details from database then call email class and pass required parameters.
				//when user check email and click on the link just redirect to the update password link page 
				//After click check databse that hash for match and redirect to update password page
				//after password update then update user table two column hash = 0 and pass
			//$sum == intval($objValid->_posts['generated']);

			//echo $sum;

			 
			//print_r($user);
				//echo "success";
			}else {
				//print_r($getUser);
				$objValid->add2Errors('wrong-email');
			}
			//
		}
	}
	?>
			
  <body>
    <div class="wrapper">
		<div class="container">
			
			
			<form class="form" action="" name="forgot-password-form" method="post">
			<span><?php echo $objValid->validate('wrong-email'); ?></span>
				<?php 
					/*$num1 = mt_rand(1, 10);
					$num2 = mt_rand(3, 9);
					$sum = $num2 + $num1;*/

				?>

				<input type="email" name="forgot-password" size="12" autocomplete="on" placeholder="Enter your email address" value="<?php echo $objForm->stickyText('reset-password'); ?>" required />					

					<?php /*echo $num1;?> + <?php echo $num2;*/?> <!-- = -->

					<!-- <input type="text" name="generated"  value=""></input>	 -->

					<input type="submit" id="btn_login" class="btn" value="Reset Password" />	

			</form>

			<div><h3><a class="custom-a-color" href="index"> Go to login page</a></h3></div>
			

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