<?php  
Login::restrictFront();
<<<<<<< HEAD
=======

>>>>>>> 35a6efb5c85250bb6c9cd3e3792800e85eb607d9

$objForm = new Form();
$objValid = new Validation($objForm);
$objUser = new User();

$presentUser = $objUser->getById($_SESSION['id']);

if($objForm->isPost('username')) {
	$objValid->_expected = array(
		'username',
		'problem',
		'location',
		'datetime-local',
		'mnumber',
		'intercom',
		'datetime-local-solve',
		'problem-status',
		'reported',
		'disposal',
		'email',
		'entrytime',
		'by'
	);

	$objValid->_required = array(
		'username',
		'problem',
		'location',
		'datetime-local',
		'mnumber',
		'datetime-local-solve',
		'problem-status'
	);

	/*$objValid->_special = array(
		'email' => 'email'
	);*/

	if($objValid->isValid()) {
<<<<<<< HEAD
		$objValid->_posts['entrytime'] = time();
		$objValid->_posts['by'] =  $objUser->getById($_SESSION['id']);
=======
		$objValid->_posts['entry-by'] = $presentUser['full-name'];
		$objValid->_posts['entrytime'] = date("h:i:sa");
		
>>>>>>> 35a6efb5c85250bb6c9cd3e3792800e85eb607d9

		//print_r($objValid->_posts);

		
		if($objUser->addUser($objValid->_posts, $objForm->getPost('username'))) {			
			Helper::redirect('?page=inserted');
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
				<?php echo 'You are logged in as: '.$presentUser['full-name'];?>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<a href="?page=logout" class="myRedButton">Logout</a></div>
			<div class="container">
				
				<form action="" method="post" name="insert-complain" enctype="multipart/form-data">		    
				    <table align="centre">
					    <tr>
					        <td>
					          <label for="username"><span><font size="5em" color="red">*</font></span>
					           User Name:
					          </label>
					          <br />
					          <input type="text" id="username" name="username" placeholder="Write user name here" value="<?php echo $objForm->stickyText('username'); ?>" autofocus="autofocus" required/>
					        </td>


					        <td>
					          <label for="problem"><span><font size="5em" color="red">*</font></span>
					           Problem/Issue Details:
					          </label>
					          <br />
					          <input type="text" id="problem" name="problem" value="<?php echo $objForm->stickyText('problem'); ?>" placeholder="Write problem details here" required />
					        </td>


					        <td>
					          <label for="location"><span><font size="5em" color="red">*</font></span>
					            Location/Address:
					          </label>
					          <br />
					          <input type="text" id="location" name="location" value="<?php echo $objForm->stickyText('location'); ?>" placeholder="Like Shapla/Palash" required/>
					        </td>
					    </tr>

					    <tr>
					        <td>
					          <label for="datetime-local"><span><font size="5em" color="red">*</font></span>
					            Reporting Date & Time:	
					          </label>
					          <br />
					          <input type="datetime-local" id="datetime-local" value="<?php echo $objForm->stickyText('datetime-local'); ?>" name="datetime-local" required/>
					        </td>

					        <td>
					          <label for="mnumber"><span><font size="5em" color="red">*</font></span>
					            Caller Mobile Number:
					          </label>
					          <br />
					          <input type="number" id="mnumber" name="mnumber" value="<?php echo $objForm->stickyText('mnumber'); ?>" maxlength="14" min="0" max="1000000000000" step="1" required />
					        </td>

					        <td>
					          <label for="intercom"><span><font size="5em" color="white">*</font></span>
					            Intercom/Army No: (if any):
					          </label>
					          <br />
					          <input type="number" id="intercom" name="intercom" value="<?php echo $objForm->stickyText('intercom'); ?>" maxlength="4"/>
					        </td>
					    </tr>

				    	<tr>
					        <td>
					        	<label for="datetime-local-solve"><span><font size="5em" color="red">*</font></span>
					            Response Date & Time:	
					        	</label>
					        	<br />
					        	<input type="datetime-local" id="datetime-local" value="<?php echo $objForm->stickyText('datetime-local-solve'); ?>" name="datetime-local-solve" required/>
					        </td>


					    	<td>
					        	<label for="problem-status"><span><font size="5em" color="red">*</font></span>
					            	Problem/Issue Status:
					        	</label>
					        	<br />
					        	<?php echo $objForm->getCoutriesSelect(1);?>
						       
					        </td>
					        
				        	<td>
					          <label for="reported"><span><font size="5em" color="red"></font></span>
					            Reported to:
					          </label>
					          <br />
					          <input type="text" id="reported" name="reported" value="<?php echo $objForm->stickyText('reported'); ?>"/>
					        </td>
				        </tr>

				        <tr>

				        	<td>
				        		<label for="email">
					            	Email:
					        	</label>
					          <br />
					          <input type="email" id="email" name="email" placeholder="Email address of user if any" value="<?php echo $objForm->stickyText('email'); ?>"/>
				        	</td>

				        	<td>
				        		<label for="disposal">
					            	Disposal:
					        	</label>
					          <br />
					          <textarea id="disposal" class="custom-td" name="disposal" value="<?php echo $objForm->stickyText('disposal'); ?>"></textarea>
				        	</td>				        	
				        </tr>

				        <tr>
					        <td>
					        	  <input class="mySubmitButton" type="submit" value="Submit" />
					        </td>
					        <td>
					        	  <input class="myRedButton" type="reset" value="Reset" />
					       	</td>
					       	<td>			     
							      <input class="myReportButton" type="button" value="View Report"  onclick="window.location.href='?page=report'"/>
							</td>

				        </tr>
				        


					</table>
		  		</form>
			</div>
		</div>	
	</div>
    <script src='scripts/jquery-1.12.0.min.js'></script>
    <script src="js/index.js"></script>


<?php include_once("_footer.php");	?>