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
			$getUser = $objUser->getByEmail($objValid->_posts['forgot-password']);
			if(!empty($getUser)){
			//$sum == intval($objValid->_posts['generated']);

			//echo $sum;

			 
			print_r($getUser);
			}
			//
		}
	}
	?>
			
  <body>
    <div class="wrapper">
		<div class="container">
			
			
			<form class="form" action="" name="forgot-password-form" method="post">
				<?php 
					/*$num1 = mt_rand(1, 10);
					$num2 = mt_rand(3, 9);
					$sum = $num2 + $num1;*/
				?>

				<input type="email" name="forgot-password" size="12" autocomplete="on" placeholder="Enter your email address" value="<?php echo $objForm->stickyText('reset-password'); ?>" />					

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