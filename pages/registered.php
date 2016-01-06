<?php require_once("_header.php"); ?>
<link rel="stylesheet" type="text/css" href="css/bootstrap.min.css">
			
  <body>
    <div class="wrapper">
		<div class="container">
			<?php
				echo "Your data Successfully Inserted to Database";
			?>
			<br/>
			<br/>
			<br/>
				<a href="?page=index" class="btn btn-primary btn-lg active" role="button">Home</a> ||
				<a href="?page=insert" class="btn btn-primary btn-lg active" role="button">Insert New</a> || 
				<a href="?page=report" class="btn btn-primary btn-lg active" role="button">View Report</a>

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
    <script src='http://cdnjs.cloudflare.com/ajax/libs/jquery/2.1.3/jquery.min.js'></script>
    <script src="js/index.js"></script>

	
<?php require_once("_footer.php"); ?>