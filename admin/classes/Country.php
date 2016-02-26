<?php 
class Country extends Application{
	public function getCountries() {
		$sql = "SELECT * FROM `status` ORDER BY `problem-status` ASC";
		return $this->db->fetchAll($sql);
	}
}