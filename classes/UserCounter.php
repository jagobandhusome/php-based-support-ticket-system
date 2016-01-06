<?php
	class UserCounter extends Application{
		    const HIT_OLD_AFTER_SECONDS = 2592000; 
    		const IGNORE_SEARCH_BOTS = true; 
    		private static $IP_IGNORE_LIST = array('127.0.0.1',);
    		private static $DB = false;
		
			public $timeoutseconds = "300";
			public $table='online';





		public function insertUpdate(){
			$timestamp=time();
			$timeout=$timestamp-$this->timeoutseconds;
			$IP=$_SERVER['REMOTE_ADDR'];
			$ADDR=$_SERVER['PHP_SELF'];

			//$objApplication=new Application();
			$array= array('timestamp' =>$timestamp , 
						  'ip'=>$IP,
						  'file'=>$ADDR);
			$this->db->insert($this->table, $array);
			//mysql_db_query($this->dbname,"INSERT INTO online VALUES ('$timestamp','$IP','$ADDR')") or die("Error to insert"); 
			//mysql_db_query($this->db->_dbcon,
			$sql="DELETE FROM online WHERE timestamp<$timeout";
			$this->db->query($sql);
			
			$sql = "SELECT DISTINCT ip FROM online WHERE file='".$ADDR."'";
			$result= $this->db->fetchAll($sql);
			$user  = $this->db->noRows(); 
			if ($user==1) {
				echo'There is currently <font color="red">'.' '.$user.' '.'</font>Person online';
			} else {
				echo'There is currently <font color="orange">'.' '.$user.' '.'</font>People online';
			}                                                                       
			$this->db->close();                                                                                           
			}






			public function hit_counter($ipaddress){
				if (is_file('ip.txt')) {
					$ip_file = file('ip.txt');
				}

		  		foreach ($ip_file as $ip) {
		  			$ip_single = trim($ip);
		  			if ($ipaddress==$ip_single) {
		  				$found = 1;
		  				$filename = 'count.txt';
			  			$handle = fopen($filename, 'r');
			  			$current = fread($handle, filesize($filename));
			  			fclose($handle);
			  			return $current;
		  				break;
		  			}
		  			else{
		  				$found = 2;
		  				}
		  		}
		  		if ($found==2) {
		  			$filename = 'count.txt';
		  			$handle = fopen($filename, 'r');
		  			$current = fread($handle, filesize($filename));
		  			fclose($handle);
		  			$current_inc = $current+1;
		  			$handle = fopen($filename, 'w'); 
		  			fwrite($handle, $current_inc);
		  			fclose($handle);
		  			$handle = fopen('ip.txt','a');
		  			fwrite($handle, $ipaddress."\n");
		  			fclose($handle);
		  			return $current_inc;
		  		}
		  	}

	}
?>