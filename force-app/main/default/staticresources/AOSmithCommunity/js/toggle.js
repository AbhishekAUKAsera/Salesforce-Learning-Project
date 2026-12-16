  $(document).ready(function(){
		var url = String(window.location);
		var arrowDown;
		var arrowUp;
    	if(url != null && url.indexOf('customer') != -1)
		{
			arrowDown = "/customer/resource/AOSmithCommunity/images/arrowDown.png";
			arrowUp = "/customer/resource/AOSmithCommunity/images/arrowUp.png";
		}
		else
		{
			arrowDown = "/resource/AOSmithCommunity/images/arrowDown.png";
			arrowUp = "/resource/AOSmithCommunity/images/arrowUp.png";
		}
        //1st
        $(".slide1").click(function(){
			$("#contentDiv1").slideToggle("slow");
			$(this).toggleClass("active"); 
			var img = $(this).find("img");
			if( img.attr("alt") == "up"){
				 img.attr("alt","down");
				 img.attr("src", arrowDown);
			}else{
				img.attr("alt","up");
				img.attr("src", arrowUp);
			}
			return false;
        });
		
		//2nd
		$(".slide2").click(function(){
			$("#contentDiv2").slideToggle("slow");
			$(this).toggleClass("active"); 
			var img = $(this).find("img");
			if( img.attr("alt") == "up"){
				 img.attr("alt","down");
				 img.attr("src", arrowDown);
			}else{
				img.attr("alt","up");
				img.attr("src", arrowUp);
			}
			return false;
        });
		
		//3rd
		$(".slide3").click(function(){
			$("#contentDiv3").slideToggle("slow");
			$(this).toggleClass("active"); 
			var img = $(this).find("img");
			if( img.attr("alt") == "up"){
				 img.attr("alt","down");
				 img.attr("src", arrowDown);
			}else{
				img.attr("alt","up");
				img.attr("src", arrowUp);
			}
			return false;
        });
		
		//4th
		$(".slide4").click(function(){
			$("#contentDiv4").slideToggle("slow");
			$(this).toggleClass("active"); 
			var img = $(this).find("img");
			if( img.attr("alt") == "up"){
				 img.attr("alt","down");
				 img.attr("src", arrowDown);
			}else{
				img.attr("alt","up");
				img.attr("src", arrowUp);
			}
			return false;
        });
		
		//5th
		$(".slide5").click(function(){
			$("#contentDiv5").slideToggle("slow");
			$(this).toggleClass("active"); 
			var img = $(this).find("img");
			if( img.attr("alt") == "up"){
				 img.attr("alt","down");
				 img.attr("src", arrowDown);
			}else{
				img.attr("alt","up");
				img.attr("src", arrowUp);
			}
			return false;
        });
		
		//6th
		$(".slide6").click(function(){
			$("#contentDiv6").slideToggle("slow");
			$(this).toggleClass("active"); 
			var img = $(this).find("img");
			if( img.attr("alt") == "up"){
				 img.attr("alt","down");
				 img.attr("src", arrowDown);
			}else{
				img.attr("alt","up");
				img.attr("src", arrowUp);
			}
			return false;
        });
		
		//7th
		$(".slide7").click(function(){
			$("#contentDiv7").slideToggle("slow");
			$(this).toggleClass("active"); 
			var img = $(this).find("img");
			if( img.attr("alt") == "up"){
				 img.attr("alt","down");
				 img.attr("src", arrowDown);
			}else{
				img.attr("alt","up");
				img.attr("src", arrowUp);
			}
			return false;
        });
		
		//8th
		$(".slide8").click(function(){
			$("#contentDiv8").slideToggle("slow");
			$(this).toggleClass("active"); 
			var img = $(this).find("img");
			if( img.attr("alt") == "up"){
				 img.attr("alt","down");
				 img.attr("src", arrowDown);
			}else{
				img.attr("alt","up");
				img.attr("src", arrowUp);
			}
			return false;
        });
		
		//9th
		$(".slide9").click(function(){
			$("#contentDiv9").slideToggle("slow");
			$(this).toggleClass("active"); 
			var img = $(this).find("img");
			if( img.attr("alt") == "up"){
				 img.attr("alt","down");
				 img.attr("src", arrowDown);
			}else{
				img.attr("alt","up");
				img.attr("src", arrowUp);
			}
			return false;
        });
		
		//10th
		$(".slide10").click(function(){
			$("#contentDiv10").slideToggle("slow");
			$(this).toggleClass("active"); 
			var img = $(this).find("img");
			if( img.attr("alt") == "up"){
				 img.attr("alt","down");
				 img.attr("src", arrowDown);
			}else{
				img.attr("alt","up");
				img.attr("src", arrowUp);
			}
			return false;
        });
		
		//11th
		$(".slide11").click(function(){
			$("#contentDiv11").slideToggle("slow");
			$(this).toggleClass("active"); 
			var img = $(this).find("img");
			if( img.attr("alt") == "up"){
				 img.attr("alt","down");
				 img.attr("src", arrowDown);
			}else{
				img.attr("alt","up");
				img.attr("src", arrowUp);
			}
			return false;
        });
		
		//12th
		$(".slide12").click(function(){
			$("#contentDiv12").slideToggle("slow");
			$(this).toggleClass("active"); 
			var img = $(this).find("img");
			if( img.attr("alt") == "up"){
				 img.attr("alt","down");
				 img.attr("src", arrowDown);
			}else{
				img.attr("alt","up");
				img.attr("src", arrowUp);
			}
			return false;
        });


  });
