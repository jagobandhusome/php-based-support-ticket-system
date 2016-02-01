<?php 
	
	require_once("_header.php"); 

		$code = URL::getParam('code');

		if(!empty($code)) {
			$objUser = new User();
			$user = $objUser->getByHash($code);

			if(!empty($user) && $user['hash'] == $code) {
				//if ($user['hash']=='0') {
					//echo "Invalid reset link!";
					//header('Refresh: 3;forgotpassword');
				/*}else{*/
					$values = array(
						'hash' => 'r'
					);	

					if ($objUser->updateUser($values, $user['id'])){
						echo "Your password changed successfully";
						//Helper::redirect('?page=index');
						header('Refresh: 4;index');
					}
			} else {
				echo "Sorry this is not related to our site";
				header('Refresh: 3; index');
			}
		}else{
			echo "Invalid try!";
		}


	?>
			
  <body>
    <div class="wrapper">
		<div class="container">
	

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