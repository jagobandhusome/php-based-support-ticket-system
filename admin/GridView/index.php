
<!DOCTYPE HTML>
<html>
    <head>
        <script type="text/javascript" src="jquery.min.js"></script>
        <script type="text/javascript">
            function hideLoading()
            {
                $("#load").hide();
            }
            
            function showLoading()
            {
                $("#tableWrap").append("<span id=\"load\">Loading...</span>");
            }
            function loadAJAX(targetUrl)
            {
                $("#tableWrap").load(targetUrl, hideLoading);
            }

            $(document).ready(function(){
                $("#search").val("Search...");
                $("#search").live('click', function(){
                    $(this).val("");
                });


                $("#search").live('keyup', function(){
                    var str = $(this).val();
                    var url = $("#url").val() + "?ajax=true&q=" + str;
                    $("#tableWrap").load(url, function(){
                        $("#search").focus().val(str);
                    });

                });

                $(".pg_class a").live('click',function(){
                    showLoading();
                    $("#load").fadeIn("slow");
                    loadAJAX(this+"&ajax=true");
                    return false;
                });
                $("#tableWrap th").live('click',function(){
                    showLoading();
                    $("#load").fadeIn("slow");
                    loadAJAX($(this).children("a").attr("href") + "&ajax=true");
                    return false;
                });
                $("#tableWrap th a").live('click',function(){
                    showLoading();
                    $("#load").fadeIn("slow");
                    loadAJAX($(this).attr("href") + "&ajax=true");
                    return false;
                });
                $(".header select").live('change',function(){
                    showLoading();
                    $("#load").fadeIn("slow");
                    var pageSize = $('.header select option:selected').text();
                    var url = $('.header select').val();
                    alert(url+pageSize+"&ajax=true");
                    loadAJAX(url+pageSize+"&ajax=true");
                });
            });
        </script>
        <style type="text/css">
          
            body
            {
                line-height: 1.6em;
            }

            #gridView
            {

                width: 700px;
            }
            #gridView .header
            {
                height:30px;
                padding-left: 20px;
                font-size: 12px;
                color: #039;
                background: #b9c9fe;
                border-top: 4px solid #aabcfe;
            }
            #gridView .header select
            {
                width:50px;
            }
            #gridView .header span
            {
                padding-left:350px;
            }
            #gridView .header span input
            {
                border:3px solid #aabcfe;
            }
            .search
            {
                font-style: italic;
                color: gray;
            }
            #tableWrap table
            {
                width: 700px;
                font-family: "Lucida Sans Unicode", "Lucida Grande", Sans-Serif;
                font-size: 12px;
                text-align: left;
                border-collapse: collapse;
                clear: both;
            }
            #tableWrap table th
            {
                clear: both;
                font-size: 13px;
                font-weight: normal;
                padding: 8px 15px;
                background: #b9c9fe;
                border-top: 4px solid #aabcfe;
                border-bottom: 1px solid #fff;
                color: #039;
            }
            /* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * *
 * DataTables sorting
            */

            #tableWrap table tr .sorting_asc {
                background:#b9c9fe url('images/sort_asc.png') no-repeat center right;
            }

            #tableWrap table tr .sorting_desc {
                background: #b9c9fe url('images/sort_desc.png') no-repeat center right;
            }

            #tableWrap table tr .sorting {
                background: #b9c9fe url('images/sort_both.png') no-repeat center right;
            }

            #tableWrap table tr .sorting_asc_disabled {
                background: #b9c9fe url('images/sort_asc_disabled.png') no-repeat center right;
            }

            #tableWrap table tr .sorting_desc_disabled {
                background:#b9c9fe url('images/sort_desc_disabled.png') no-repeat center right;
            }
            #tableWrap table td
            {
                padding: 8px;
                background: #e8edff;
                border-bottom: 1px solid #fff;
                color: #669;
                border-top: 1px solid transparent;
            }
            #tableWrap table td a
            {
                color: #669;
            }
            #tableWrap table tr:hover td
            {
                background: #d0dafd;
                color: #339;
            }
            #tableWrap table a:hover
            {
                text-decoration: none;
                color: #339;
            }

            #tableWrap .pg_class
            {
                width:700px;
                font-size: 13px;
                font-weight: normal;
                background: #b9c9fe;
                border-bottom: 4px solid #aabcfe;
                border-top: 1px solid #fff;
                color: #039;
            }
            #load
            {
                font-size: 11px;
                background-color: #aabcfe;
                color: #fff;
            }

        </style>
        <?php
        include 'GridView.php';
        ?>
        
    </head>
    <body>
        <?php
        $conn = mysql_connect("localhost", "root", "");
        mysql_select_db ("gridViewTest");
        if (!$conn) {
            die('Could not connect: ' . mysql_error());
    }

        $gridview = new GridView($conn, "SELECT * FROM sample");
        // $gridview->
       $gridview->setAllowPaging(TRUE, "pg_class",2,"2,4,6,8,10");
        $gridview->setAllowSorting(true);
        $gridview->setAllowSearch(true,"LastName");
        $gridview->setGridCaption("Grid Caption");
        $gridProperties = array(
                array("ID","id",Type::Label,""),
                array("FN","FirstName",Type::Link,"www.{0}{1}.com:LastName,FirstName:{FirstName}"),
                array("LN","LastName",Type::Label,""),
                array("email","email",Type::Label,""),
                array("phone","phone",Type::Label,""),
                array("blog","blog",Type::Link,"::myblog"), 
                array("comments","comments",Type::Label,""),
                array("yes/no","bool",Type::CheckBox,"")
        );
        $gridview->setStyleID("gridView");
        $gridview->setGridProperties($gridProperties);
        $gridview->show();
        ?>
</body>
</html>
