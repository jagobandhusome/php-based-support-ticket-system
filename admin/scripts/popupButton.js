
$(document).ready(function() {
    $(".popupClick").click(function(e) {
        $("body").append('<div class="popup"></div>');
		$(".popup").show();
		
		$(".close").click(function(e) {
			$(".popup").hide();
		});
    });
});