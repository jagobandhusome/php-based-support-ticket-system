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