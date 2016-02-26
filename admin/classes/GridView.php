<?php

class GridView{
   
    public $conn;
    private $styleID = "";
    private $allowPaging = true;
    private $rowsPerPage = 20;   
    private $perPageValues = array();   
    private $page_no = 1;    
    private $allowSorting = false;   
    private $gridCaption = "";   
    private $SQL_query;  
    private $result;  
    private $gridProperties;  
    private $pagenos_style_class;
    private $cellPadding = "";
    private $cellSpacing = "";
    private $sortDir = "ASC";
    private $sortby = "";
    private $sortClass = "sorting";
    private $url = "";
    private $q = "";
    private $search_col;
    private $allowSearch;
    private $sqlErrMsg;
    private $show_mysql_error;
    private $noRowsFoundMsg = "No rows found, so i am exiting";
    private $setPrintPage = FALSE;
    private $pageCount;

    function __construct($conn,$SQL_query) {
        $this->conn = $conn;
        $this->SQL_query = $SQL_query;
        $this->url = $_SERVER['PHP_SELF'];
    }

    public function setStyleID($styleID) {
        $this->styleID = $styleID;
    }
   
    public function setAllowPaging($allowPaging,$style_class,$rowsPerPage,$perPageValues=null) {
        $this->allowPaging = $allowPaging;
        $this->rowsPerPage = $rowsPerPage;
        $this->pagenos_style_class = $style_class;
        $this->perPageValues = explode(",",$perPageValues);
    }
  
    public function setAllowSorting($allowSorting) {
        $this->allowSorting = $allowSorting;
    }

    public function setGridCaption($gridCaption) {
        $this->gridCaption = $gridCaption;
    }
   
    public function setCellPadding($cellPadding) {
        $this->cellPadding = 'cellpadding="'.$cellPadding.'"';
    }

    public function setCellSpacing($cellSpacing) {
        $this->cellSpacing = 'cellspacing="'.$cellSpacing.'"';
    }

    public function setAllowSearch($allowSearch,$search_col) {
        $this->allowSearch = $allowSearch;
        $this->search_col = $search_col;
    }
    public function setPrintPage($value){
        $this->setPrintPage = $value;
    }
   
    public function setGridProperties($gridProperties) {
        $this->gridProperties = $gridProperties;
    }
       
    public function setSqlErrMsg($sqlErrMsg,$show_mysql_error) {
        $this->sqlErrMsg = $sqlErrMsg;
        $this->show_mysql_error = $show_mysql_error;
    }

    public function setNoRowsFoundMsg($noRowsFoundMsg) {
        $this->noRowsFoundMsg = $noRowsFoundMsg;
    }

    public function show() {
        $pg_sql = "";
        $sort_sql = "";
        if(isset($_GET['q'])) {
            $this->q = " WHERE $this->search_col LIKE \"".$_GET['q']."%\" ";
        }
        if(isset($_GET['pageSize'])) {
            $this->rowsPerPage = $_GET['pageSize'];
        }
        if(isset($_GET['sortby'])) {
            $this->sortby = $_GET['sortby'];
            $this->sortDir = $_GET['sortdir'];
            $sort_sql = " ORDER BY $this->sortby $this->sortDir ";
        }
        //$this->SQL_query = $this->SQL_query. $this->q .$sort_sql;
        //echo $this->SQL_query;
        $this->result = mysqli_query($this->conn,$this->SQL_query);
        if (!$this->result) {
            echo "$this->sqlErrMsg\n";
            echo ($this->show_mysql_error)?mysqli_error():"";
            exit;
        }
        $numrows = mysqli_num_rows($this->result);
        if ($numrows == 0) {
            echo "$this->noRowsFoundMsg";
            exit;
        }
        //echo "ok i am here $numrows";
        if($this->allowPaging) {
            $pg_sql = $this->calculatePages($numrows);
            //echo "pg_sql" . $pg_sql;
        }
        $this->SQL_query = $this->SQL_query . $pg_sql;
        //echo $this->SQL_query;
        $this->result = mysqli_query($this->conn,$this->SQL_query);

        echo '<div id="'.$this->styleID.'">';
        //do not render the search box if its ajax request;
        isset($_GET['ajax'])?null:$this->renderInputs();
        echo '<div id="tableWrap">';

        echo '<table '.$this->cellPadding.' '.$this->cellSpacing.' >';
        echo $this->gridCaption != "" ? "<caption class='grid-caption'>$this->gridCaption</caption>" : "";        
        $this->renderTableHeaders();
        $this->renderTableBody();
        echo '</table>';
        $this->renderPageNos();
        echo '</div>';
        echo '</div>';
        mysqli_close($this->conn);
    }
    /**
     * @access PRIVATE
     * This function builds the url and displays the page numbers
     */
    private function renderPageNos()
    {
        echo '<div class="'.$this->pagenos_style_class.'">';
        for($i=1;$i <= $this->pageCount;$i++) {
            if($this->page_no == $i)
                echo $i;
            else {
                echo " <a href=\"$this->url?pg=$i";
                echo $this->sortby==""?"":"&sortby=$this->sortby";
                echo $this->sortDir=="ASC" || $this->sortDir==""?"":"&sortdir=$this->sortDir";
                echo "&pageSize=$this->rowsPerPage";
                echo "\">$i</a> ";
            }
            //echo $i;
        }
        echo '</div>';
    }
    /**
     *@access PRIVATE
     * @param $row
     */
    private function renderTableBody()
    {
        $array_size = count($this->gridProperties);
        echo '<tbody>';
        while ($row = mysqli_fetch_assoc($this->result)) {
            echo '<tr>';
            for($i=0;$i<$array_size;$i++) {
                if($this->gridProperties[$i][2] == Type::Link) {
                    $this->renderLink($row,$i);
                    continue;
                }
                if($this->gridProperties[$i][2] == Type::CheckBox) {
                    $this->renderChkBox($row,$i);
                    continue;
                }
                echo '<td>'.$row[$this->gridProperties[$i][1]].'</td>';
            }
            echo '</tr>';
        }
        echo '</tbody>';
    }
    /**
     * @access PRIVATE
     */
    private function renderTableHeaders()
    {
        $array_size = count($this->gridProperties);
        echo '<thead><tr>';
        for($i = 0;$i < $array_size;$i++) {
            //echo '<th>'.$this->gridProperties[$i][0].'</th>';
            $table_cell = $this->gridProperties[$i][0];

            if($this->allowSorting) {
                $sortdir = $this->sortDir;
                $sortclass = $this->sortClass;
                $header_link = $this->gridProperties[$i][1];
                if($this->sortby == $header_link) {
                    //echo "($header_link,$this->sortby)ok i am here: sortdir is $sortdir and class is $sortclass";
                    $sortdir == "ASC"?$sortdir = "DESC":$sortdir = "ASC";
                    $sortdir == "ASC"?$sortclass = "sorting_asc":$sortclass = "sorting_desc";
                    //echo ", now i am here and sortdir is $sortdir and class is $sortclass";
                }
                else {
                    $sortdir = "ASC";
                    $sortclass = "sorting";
                }
                echo '<th class ="'.$sortclass.'"><a href="'.$this->url.'?sortby='.$header_link.'&sortdir='.$sortdir.'&pageSize='.$this->rowsPerPage.'">'.$table_cell.'</th>';
                
            }
            else {
                echo '<th>'.$this->gridProperties[$i][0].'</th>';
            }
        }
             
        echo '</tr></thead>';
    }
    /**
     *
     * @param <type> $numrows
     * @return <string> partial sql query for getting paged results " LIMIT 0,5"
     *
     */
    private function calculatePages($numrows)
    {
        $this->pageCount = intval($numrows/$this->rowsPerPage);
            if ($numrows%$this->rowsPerPage) {
                $this->pageCount++;
            } // has remainder so add one page
            if(isset($_GET['pg'])) {
                if($_GET['pg'] <= 0 || $_GET['pg'] > $this->pageCount) {
                    $this->page_no = 1;
                }
                else {
                    $this->page_no = $_GET['pg'];
                }
            }
            $offset = ($this->page_no - 1) * $this->rowsPerPage;
            return " LIMIT $offset,$this->rowsPerPage";
    }
    /**
     *@access private
     * this class renders the the search text field and the pageSize dropdown
     */
    private function renderInputs() {
        echo "<div class=\"header\">";
        if($this->perPageValues != NULL && count($this->perPageValues) > 1) {
            echo "Show <select>";
            for($i=0;$i<count($this->perPageValues);$i++) {
                $selected = $this->perPageValues[$i] == $this->rowsPerPage?"selected=\"selected\"":"";
                echo "<option value=\"$this->url?page=report&pageSize=\" $selected >".$this->perPageValues[$i]."</option>";
            }
            echo "</select>entries";
        }
        echo "<span class='search-margin'> Search:<input type=\"text\" class=\"search\" id=\"search\" name=\"search\" /></span>";

          if ($this->setPrintPage = TRUE) {
                echo '<a class="myButton padding-over-write" href="javascript:window.print()">Print</a> ';
                echo "&nbsp;&nbsp;";
                echo '<a class="myReportButton padding-over-write" href="index"> Home </a>';
                echo "&nbsp;&nbsp;";
                echo '<a class="mySubmitButton padding-over-write" href="insert"> Insert New  </a>';
                echo "&nbsp;&nbsp;";
                echo '<a class="myRedButton padding-over-write" href="logout"> Logout</a>';
            }
        echo "<span> <input type=\"hidden\" id=\"url\" name=\"url\" value=\"$this->url\" /></span></div>";
    }
    /**
     * @access private
     * @param $row the mysql result row
     * @param $index current index to extractthe respective property from the $gridProperties
     */
    private function renderChkBox($row,$index) {
        if($row[$this->gridProperties[$index][14]] == 1) {
            echo '<td><input type="checkbox" name="'.$this->gridProperties[$index][0].'" checked="checked" /></td>';
        }
        else if($row[$this->gridProperties[$index][1]] == 0) {
            echo '<td><input type="checkbox" name="'.$this->gridProperties[$index][0].'" /></td>';
        }
    }
    /**
     * @access private
     * @param $row the mysql result row
     * @param $index current index to extractthe respective property from the $gridProperties
     */
    private function renderLink($row,$index) {
        $find = array();
        $url_formatter_values = array();
        $url = "";
        /*
         * $this->gridProperties[$index][4] contains a string
         * like url:bindings:url_text
        */
        $link_vars = explode(":",$this->gridProperties[$index][3]);
        /**
         * if the first index of array is empty then using the
         * specified database value as url
         */

        if($link_vars[0] == "") {
            $url = $row[$this->gridProperties[$index][1]];
        }
        else {
            //echo $link_vars[1];
            $url_formatter_values = explode(",",$link_vars[1]);
            //echo $url_formatter_values[0];
            //echo $url_formatter_values[1];
            $count_formatter_values = count($url_formatter_values);
            if($count_formatter_values == 1) {
                $url_formatter_values[0] = $link_vars[1];
            }
            //echo $count_formatter_values;

            for($i=0;$i<$count_formatter_values;$i++) {
                $find[$i] = '{'.$i.'}';
                $t = $row[$url_formatter_values[$i]];
                $url_formatter_values[$i] = $t;

            }
            $url = str_replace($find,$url_formatter_values, $link_vars[0]);
            //echo $url;
        }
        if(strpos($link_vars[2],"{") !== false) {
            $find = array("{","}");
            $str = str_replace($find, "", $link_vars[2]);
            $link_vars[2] = $row[$str];
        }
        echo '<td><a href="http://'.$url.'">'.$link_vars[2].'</a></td>';
    }

}

/**
 * This internal class is used like an enum
 * for specifying the type of table cells
 */
class Type {
    /**
     * use label for displaying static text
     * Not mandatory, this is the default behaviour
     * if no type is specified
     */
    const Label = 0;
    /**
     *use this for rendering hyperlinks
     */
    const Link = 1;
    /**
     * This is used for rendering checkboxes.
     * This type should only be used on Booleans.
     * If used on a non boolean value the expression
     * evaluates to false.
     */
    const CheckBox = 2;
}
?>
