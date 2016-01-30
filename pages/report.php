<?php
    Login::restrictFront(); 

    require_once("_header.php");

?>
    <script type="text/javascript" src="scripts/jquery.min.js"></script>

    <script type="text/javascript" src="scripts/tableScript.js"></script>
    <link rel="stylesheet" type="text/css" href="css/dynamicTableStyle.css">


       <?Php
       $objApplication = new Application();
       $tb = "SELECT * FROM `information`";

       $gridview = new GridView($objApplication->db->_dbcon,$objApplication->db->escape($tb));
        
        $gridview->setAllowPaging(TRUE, "pg_class",20,"10,15,20,30,40,50,60,70,80,90,100"); //for pagination only and data per page no
        $gridview->setAllowSorting(FALSE);  //allow sorting data in page
        $gridview->setAllowSearch(TRUE,"username");
        $gridview->setGridCaption("Detailed Report");//Table caption
        $gridProperties = array(
                array("SL","id",Type::Label,""),
                array("User","username",Type::Label,""),//Link,"www.{0}{1}.com:username:{username}"),
                array("Problem","problem",Type::Label,""),
                array("Location","location",Type::Label,""),
                array("Reporting Time","datetime-local",Type::Label,""),
                array("Called From","mnumber",Type::Label,""),//Link,"::myblog"), 
                array("Intercom","intercom",Type::Label,""),
                array("Responsed on","datetime-local-solve",Type::Label,""),
                array("Satus","problem-status",Type::Label,""),
                array("Reported To","reported",Type::Label,""),
                array("Email","email",Type::Label,""),
                array("Disposal","disposal",Type::Label,""),
<<<<<<< HEAD
                array("Entry by", "by",Type::Label,"")
=======
                array("Entry by", "entry-by",Type::Label,""),
                array("Entry Time", "entrytime",Type::Label,"")
>>>>>>> 35a6efb5c85250bb6c9cd3e3792800e85eb607d9
                //array("comments","comments",Type::Label,""),
                //array("yes/no","",Type::CheckBox,"")
        );
        $gridview->setStyleID("gridView");
        $gridview->setCellSpacing(2);
        $gridview->setGridProperties($gridProperties);
        $gridview->setPrintPage(TRUE);
        $gridview->show();

    
    include_once("_footer.php");  ?>