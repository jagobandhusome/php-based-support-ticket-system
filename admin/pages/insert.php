<?php  
Login::restrictFront();


$objForm = new Form();
$objValid = new Validation($objForm);
$objUser = new User();

$presentUser = $objUser->getById($_SESSION['id']);

if($objForm->isPost('username')) {
	$objValid->_expected = array(
		'username',
		'full-name',
		'active',
		'email',
		'mnumber',
		'designation',
		'category'
	);

	$objValid->_required = array(
		'username',
		'full-name',
		'active',
		'email',
		'mnumber',
		'category'
	);

	$objValid->_special = array(
		'email' => 'email'
	);

	if($objValid->isValid()) {
		$objValid->_posts['entry-by'] = $presentUser['full-name'];
		$objValid->_posts['entrytime'] = date("h:i:sa");
		

		//print_r($objValid->_posts);

		
		if($objUser->addUser($objValid->_posts, $objForm->getPost('username'))) {			
			Helper::redirect('/support/inserted');
		} else {
			echo "Error";
		}
	}

}
?>



<?php require_once("_header.php");?>


		

	    <div class="wrapper">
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
			</ul><div class="logged-in-as myButton">
				<?php echo 'You are logged in as: '.$presentUser['full-name'];?>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<a href="logout" class="myRedButton">Logout</a></div>
			<div class="container">
				
				<form action="" method="post" name="insert-complain" enctype="multipart/form-data">		    
				    <table align="centre">
					    <tr>
					        <td>
					          <label for="username"><span><font size="5em" color="red">*</font></span>
					           Username:
					          </label>
					          <br />
					          <input type="text" id="username" name="username" placeholder="Write user name here" value="<?php echo $objForm->stickyText('username'); ?>" autofocus="autofocus" required/>
					        </td>


					        <td>
					          <label for="full-name"><span><font size="5em" color="red">*</font></span>
					           Full Name:
					          </label>
					          <br />
					          <input type="text" id="full-name" list="name" name="full-name" placeholder="Write Full Name here" required />
								  <datalist id="name">
								    <option value="Jagobandhu Some">
								    <option value="Mannan Khan">
								    <option value="Jafour Sadek">
								    <option value="Arif Hossain">
								    <option value="Azmol Hossain">
								    <option value="Raziul Islam">
								    <option value="Jewel Rana">
								    <option value="Rashidul Hossain">
								    <option value="Mohammad Ali">
								    <option value="Sharif">
								    <option value="H.K Pavel">
								    <option value="Mazaharul Islam">
								    <option value="Mohammad Salahuddin">
								  </datalist> 
					        </td>


					        <td>
					          <label for="password"><span><font size="5em" color="red">*</font></span>
					            Active:
					          </label>
					          <br />
					          <select name="active" class="select-tag">
					        			<option value="1">Active</option>
					        			<option value="0">Pause</option>
					        		</select>
					          <!-- <input type="text" id="password" name="password" value="<?php //echo $objForm->stickyText('password'); ?>" placeholder="Desired password of user" required/> -->
					        </td>
					    </tr>

					    <tr>
					        <td>
					          <label for="email"><span><font size="5em" color="red">*</font></span>
					            Email:	
					          </label>
					          <br />
					          <input type="email" id="email" value="<?php echo $objForm->stickyText('email'); ?>" name="datetime-local" required placeholder="Write user email here."/>
					        </td>

					        <td>
					          <label for="mnumber"><span><font size="5em" color="red">*</font></span>
					            Mobile Number:
					          </label>
					          <br />
					          <input type="number" id="mnumber" name="mnumber" value="<?php echo $objForm->stickyText('mnumber'); ?>" maxlength="14" min="0" max="1000000000000" step="1" required />
					        </td>

					        <td>
					          <label for="designation"><span><font size="5em" color="white">*</font></span>
					            Designation:
					          </label>
					          <br />
					          <input type="text" id="designation" name="designation" value="<?php echo $objForm->stickyText('designation'); ?>" maxlength="4"/>
					        </td>
					    </tr>

				    	<tr>
					        <td>
					        	<!-- <label for="problem-status"><span><font size="5em" color="red">*</font></span> -->
					            Category:	
					        	</label>
					        	<br />
					        	<!-- <input type="text" id="category" value="<?php echo $objForm->stickyText('category'); ?>" name="category" required/> -->
					        		<select name="category" class="select-tag">
					        			<option value="1">Admin</option>
					        			<option value="2">General</option>
					        		</select>
					        </td>

<!-- 
					    	<td>
					        	<label for="problem-status"><span><font size="5em" color="red">*</font></span>
					            	Full Name:
					        	</label>
					        	<br />
					        	<?php //echo $objForm->getCoutriesSelect(1);?>
						       
					        </td> -->
					        
				        	<!-- <td>
					          <label for="reported"><span><font size="5em" color="red"></font></span>
					            Reported to:
					          </label>
					          <br />
					          <input type="text" id="reported" name="reported" value="<?php //echo $objForm->stickyText('reported'); ?>"/>
					        </td> -->
				        </tr>

				        <!-- <tr>

				        	<td>
				        		<label for="email">
					            	Email:
					        	</label>
					          <br />
					          <input type="email" id="email" name="email" placeholder="Email address of user if any" value="<?php //echo $objForm->stickyText('email'); ?>"/>
				        	</td>

				        	<td>
				        		<label for="disposal">
					            	Disposal:
					        	</label>
					          <br />
					          <textarea id="disposal" class="custom-td" name="disposal" value="<?php //echo $objForm->stickyText('disposal'); ?>"></textarea>
				        	</td>				        	
				        </tr> -->

				        <tr>
					        <td>
					        	  <input class="mySubmitButton" type="submit" value="Add User" />
					        </td>
					        <td>
					        	  <input class="myRedButton" type="reset" value="Reset" />
					       	</td>
					       	<!-- <td>			     
							      <input class="myReportButton" type="button" value="View Report"  onclick="window.location.href='report'"/>
							</td> -->

				        </tr>
				        


					</table>
		  		</form>
			</div>
		</div>	
	</div>
    <script src='http://cdnjs.cloudflare.com/ajax/libs/jquery/2.1.3/jquery.min.js'></script>
    <script src="js/index.js"></script>


<?php include_once("_footer.php");	?>