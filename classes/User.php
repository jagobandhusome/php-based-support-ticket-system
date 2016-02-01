<?php
class User extends Application{
	public $ip=null;
	private $_table = 'users';
	private $_table2 = 'information';
	public $_id;


	public function isUser($username, $password){
		$password = Helper::string2hash($password);
		$sql = "SELECT * FROM `{$this->_table}`
				WHERE `username` = '".$this->db->escape($username)."'
				AND `password` = '".$this->db->escape($password)."'
				AND `active` = 1";
		$result = $this->db->fetchOne($sql);
		if (!empty($result)) {
			$this->_id = $result['id'];
			return true;
		}
		return false;

	}


	public function updateUser($values = null, $id = null){
		if(!empty($values) && !empty($id)) {
			if($this->db->update($this->_table, $values, $id)) {
				return true;
			}
		}
	}


public function addUser($params = null, $username) {
		if(!empty($params) && !empty($username)) {
			if($this->db->insert($this->_table2, $params)) {

				//require_once("sendMail.php");
				return true;
			}
		}
	}





	public function getByHash($hash = null) {
		if(!empty($hash)) {
			$sql = "SELECT * FROM ".$this->_table." WHERE hash='".$hash."'";
			return $this->db->fetchOne($sql);
		}
	}

	public function getByEmail($email = null) {
		if(!empty($email)) {
			$sql = "SELECT `id` FROM `{$this->_table}` WHERE `email` = '".$this->db->escape($email)."' 
			AND `active` = '1'";
			return $this->db->fetchOne($sql);
		}
	}

	public function getById($id = null) {
		if(!empty($id)) {
			$sql = "SELECT `full-name` FROM `{$this->_table}` WHERE `id` = '".$this->db->escape($id)."' 
			AND `active` = '1'";
			return $this->db->fetchOne($sql);
		}
	}


	/*public function getByEmailNotActivated($email = null){
		if(!empty($email)) {
			$sql = "SELECT `id` FROM `{$this->_table2}` WHERE `email` = '".$this->db->escape($email)."' 
			AND `active` = '1'";
			return $this->db->fetchOne($sql);
		}

	}*/

	public function getUsers(){
		$sql  = "SELECT * FROM ".$this->_table."";
		return $this->db->fetchAll($sql);
	}
	

	public function getUser($id = null) {
        if (!empty($id)) {
            $sql = "SELECT * FROM `{$this->_table}`
                    WHERE `id` = '".$this->db->escape($id)."'";
            return $this->db->fetchOne($sql);
        }
    }

	function getUserIP(){
	    $client  = @$_SERVER['HTTP_CLIENT_IP'];
	    $forward = @$_SERVER['HTTP_X_FORWARDED_FOR'];
	    $remote  = $_SERVER['REMOTE_ADDR'];

	    if(filter_var($client, FILTER_VALIDATE_IP)){
	        $this->ip = $client;
	    }
	    elseif(filter_var($forward, FILTER_VALIDATE_IP)){
	        $this->ip = $forward;
	    }
	    else{
	        $this->ip = $remote;
	    }

	   return $this->ip;
	   // $iptolocation = 'http://api.hostip.info/country.php?ip=' . $ip;
		//echo $creatorlocation = file_get_contents($iptolocation);
	}
}
?>