<?php

class Validation {
	public $objForm;
	public $_message = array(
		'login' => '<b>Username and Password combination error!</b>',
		'first_name' => "Please provide your first name.",
		'last_name' => "Please provide your last name.",
		'email' =>  "Please provide your valid email",
		'password' => "Please provide your password",
		'password_not_valid' => "Password must be 10 to 20 character !",
		'confirm_password' => "Please provide your password again",
		'password_mismatch' => "Password didn't match",
		'email_duplicate' => "Email already exits",
		'already_registered_not_activated'=> "This email is already registered but your account is not activated ! check your inbox",
		'first_name_length_not_valid' => "You should input between 2 to 20 character in the First Name field !",
		'last_name_length_not_valid' => "You should input between 2 to 20 character in the Last Name field !",
		'wrong-email' => "Email not found"
		);

	public $_errors = array();

	public $_expected = array();

	public $_required = array();

	public $_special = array();

	public $_posts = array();

	public $_post_remove = array();

	public $_post_format = array();

	public function __construct($objForm) {

		$this->objForm = $objForm;

	}


	public function process(){
		if($this->objForm->isPost() && !empty($this->_expected)) {
			$this->_posts = $this->objForm->getPostArray($this->_expected);
			if(!empty($this->_posts)) {
				foreach($this->_posts as $key => $value){
					$this->check($key, $value);
				}
			}
		}
	}


	public function add2Errors($key) {
		$this->_errors[] = $key;
	}


	public function check($key, $value) {
		if(!empty($this->_special) && array_key_exists($key, $this->_special)) {
			$this->checkSpecial($key, $value);
		} else {
			if(in_array($key, $this->_required) && empty($value)) {
				$this->add2Errors($key);
			}
		}
	}


	public function checkSpecial($key, $value) {
		switch ($this->_special[$key]) {
			case 'email':
				if(!$this->isEmail($value)) {
					$this->add2Errors($key);
				}
				break;
		}
	}


	public function isEmail($value) {
		if(!empty($value)) {
			$result = filter_var($value, FILTER_VALIDATE_EMAIL);
			return !$result ? false : true;
		}
	}


	public function isValid(){
		$this->process();
		if(empty($this->_errors) && !empty($this->_posts)) {
			if(!empty($this->_post_remove)) {
				foreach($this->_post_remove as $value) {
					unset($this->_posts[$value]);
				}
			}
			if(!empty($this->_post_format)){
				foreach ($this->_post_format as $key => $value) {
					$this->format($key, $value);
				}
			}
			return true;			
		}
		return false;
	}



	public function format($key, $value){
		switch($value){
			case 'password':
			$this->_posts[$key] = Helper::string2hash($value);
			break;
		}
	}



	public function validate($field = null) {
		if(!empty($this->_errors) && in_array($field, $this->_errors)) {
			return $this->wrapWarn($field);
		}

	}

	public function wrapWarn($key) {
		echo "<span style='color:red'>".$this->_message[$key]."</span><br>";
	}
}