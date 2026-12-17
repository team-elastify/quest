/*
_________________________________________________________________________________________________________________________________

(c)2012-2018 elastify 
All rights reserved.

<aura:componentHelper name="" longname="">
    <description>

		C A U T I O N  !
		==============================================================================================
		
		██████╗  ██████╗ ███╗   ██╗██╗████████╗    ███████╗██████╗ ██╗████████╗    ████████╗██╗  ██╗██╗███████╗    ███████╗██╗██╗     ███████╗    ██╗
		██╔══██╗██╔═══██╗████╗  ██║██║╚══██╔══╝    ██╔════╝██╔══██╗██║╚══██╔══╝    ╚══██╔══╝██║  ██║██║██╔════╝    ██╔════╝██║██║     ██╔════╝    ██║
		██║  ██║██║   ██║██╔██╗ ██║╚═╝   ██║       █████╗  ██║  ██║██║   ██║          ██║   ███████║██║███████╗    █████╗  ██║██║     █████╗      ██║
		██║  ██║██║   ██║██║╚██╗██║      ██║       ██╔══╝  ██║  ██║██║   ██║          ██║   ██╔══██║██║╚════██║    ██╔══╝  ██║██║     ██╔══╝      ╚═╝
		██████╔╝╚██████╔╝██║ ╚████║      ██║       ███████╗██████╔╝██║   ██║          ██║   ██║  ██║██║███████║    ██║     ██║███████╗███████╗    ██╗
		╚═════╝  ╚═════╝ ╚═╝  ╚═══╝      ╚═╝       ╚══════╝╚═════╝ ╚═╝   ╚═╝          ╚═╝   ╚═╝  ╚═╝╚═╝╚══════╝    ╚═╝     ╚═╝╚══════╝╚══════╝    ╚═╝

		(IF YOU ARE NO FRAMEWORK AUTHOR)

    </description>
    <require>
    </require>
    <changelog>
    	<v n="0.2.5"> create initFlexslider() to create and resize flexslider 								(2019-10-25, kan) </v>
        <v n="0.2.4"> added trigger() for wrapper  															(2019-10-18, kan) </v>
        <v n="0.2.3"> added condition for flexslider creation												(2019-10-17, kan) </v>
        <v n="0.2.2"> removed the use of pseudo :before in jQuery selector (error since Winter'20 update)	(2019-10-07, heim) </v>
        <v n="0.2.1"> added marking in local mode															(2019-07-11, heim) </v>
        <v n="0.2.0"> added availability for Community and fixed Community bugs/irregularities.				(2019-07-05, heim) </v>
        <v n="0.1.9"> added HideEmpty																		(2019-06-23, heim) </v>
        <v n="0.1.7"> added ParentObjectReference and Title													(2019-05-13, heim) </v>
        <v n="0.1.6"> added Heigt-management and Carousel and new attributes to control them				(2019-05-03, heim) </v>
        <v n="0.1.4"> added FilterBaseSoql																	(2019-04-24, heim) </v>
        <v n="0.1.1"> added several attributes, added this header											(2018-09-04, heim) </v>
        <v n="0.1.0"> create																				(2018-08-09, douici) </v>
    </changelog>
</aura:componentHelper>
___________________________________________________________________________________________________________________________________

*/
({

	load : function(cmp, evt, hlp) { µµ(cmp,function(µ){
		function loadCompleted(result) {
			// $('.elfSpinner.elfLCXRecordContentImages').hide();
			// $('.elfRoot.elfLCXRecordContentImages').show();
			// $('.elfRoot.elfLCXRecordContentImages .elfHeader.elfHeaderToolbar').show();
			if(µ.val('HideEmpty') && !(result.ImageCount) ) {
				// console.log('HIDE', $('.'+µ.val('guid')) ); 
				// window.ZZ2 = $('.'+µ.val('guid'));
				// window.P = µ.val('cssPrefix');
				// window.ZZ3 = $('flexipage-component2');
				// $('.'+µ.val('guid')).closest('flexipage-component2').hide();
				try{ $($(µ.val('cssPrefix')).get(0).closest('flexipage-component2')).hide(); } catch(e) {}
				$(µ.val('cssPrefix')).closest('.flexipageComponent').hide();
			} else {
				$(µ.val( 'cssPrefix')).show();
			}
			$('.'+µ.val('guid')+' .elfSpinner').hide();

			$(µ.val( 'cssPrefix')+' .elfHeader.elfHeaderToolbar').show();
		}
		
		µ.apex_es6('loadImages', { params : {
			"recordId"					: µ.val("recordId"),
			"ParentObjectReference"		: µ.val("ParentObjectReference"),
			// "Title"						: µ.val("Title"),
			"FilterName"				: µ.val("FilterName"),
			"FilterNameNot"				: µ.val("FilterNameNot"),
			"SearchFilterName"			: µ.val("SearchFilterName"),
			"FilterBaseSoql"			: µ.val("FilterBaseSoql"),
			// "orderMode"					: "",
		}})
			.then(function( result ) {
				//console.log("result ",result);
				let images = [];
				for(let imageId in result.Images) {
					images = [ ...images, result.Images[imageId] ];
				}
				µ.val('Images'				, images );
				µ.val('ImageCount'			, result.ImageCount );
				// console.log( ' >> Images ', µ.val('Images')  );
				if(µ.val('Mode')=='slider') {
					µ.val('Mode'			, ''); µ.val('Mode'			, 'slider'); // 2018-09-04, heim: force redraw! important, because otherwise flexslider will be initialized over an already initialized DOM, causing severe issues. redraw kill the current flexslider and let it re-initialize totally from scratch, which is good!
					
					$('.'+µ.val('guid')+' .elfLCXLayoutSection').off('elf:expand');

					hlp.initFlexslider(cmp,evt,hlp);
					$('.'+µ.val('guid')+' .elfLCXLayoutSection').one('elf:expand',() => hlp.initFlexslider(cmp,evt,hlp) );
					loadCompleted(result);
					//if ( $('.'+µ.val('guid')+' .elfLCXLayoutSection').hasClass("collapsed")){
					// $('.'+µ.val('guid')+' .elfLCXLayoutSection').one('elf:expand',function(){ // we need to subscribe to the opening of the elfLCXLayoutSection, because the flexslider can not initialize when beeing invisible and needs to be initialized on the first opening (in case it's closed by default)
					// 	hlp.initFlexslider(cmp,evt,hlp);
					// });
					
					
					
					//}
								 
					//window.setTimeout(function() {
				
						// let flexsliderParams 		= $.extend(
						// 	{
						// 		animation				: "slide",
						// 		slideshowSpeed			: µ.val('SliderInterval'),
						// 		smoothHeight			: ( µ.val('SliderCarousel') ? false : true ),
						// 		touch					: true,
						// 		pauseOnAction			: false,
						// 		pauseOnHover			: true,
						// 	},( µ.val('SliderCarousel') ? {
						// 	    itemWidth: µ.val('SliderCarouselImageWidth'),
						// 	    i_temMargin: 5,
						// 	    minItems: 1,
						// 	    maxItems: 9999,
								
						// 	}:{})
						// );
						
						// let flexslider 					=	$('.'+µ.val('guid')+' .flexslider');
						// ( flexslider.data('flexslider') === undefined )? flexslider.flexslider(flexsliderParams):flexslider.resize();

						// $('.'+µ.val('guid')+' .elfLCXLayoutSection').off('onExpanded');

						// (function( func ) {
				  //  		$.fn.addClass = function() { 		// replace the existing function on $.fn
				  //      	func.apply( this , arguments ); 	// invoke the original function
				  //      	if (true
				  //      		&& arguments[0]=='expanded' 
				  //      		&& $('.'+µ.val('guid')+' .flexslider .slides li').length 
				  //      		){
				  //      		this.trigger('onExpand'); 
				  //      	}									// trigger the custom event
				  //      	return this; 						// retain jQuery chainability
				  //  		}
						// })($.fn.addClass); 

						// $('.'+µ.val('guid')+' .elfLCXLayoutSection').one('onExpand', function(){
						// 	console.log("flexslider | this | hasExpanded ",$('.'+µ.val('guid')+' .elfLCXLayoutSection').hasClass("expanded"));
 					// 		flexslider.data('flexslider').setup();
						// 	});

						
						//Original code
						// $('.'+µ.val('guid')+' .flexslider').flexslider($.extend(
						// 	{
						// 		animation				: "slide",
						// 		slideshowSpeed			: µ.val('SliderInterval'),
						// 		smoothHeight			: ( µ.val('SliderCarousel') ? false : true ),
						// 		touch					: true,
						// 		pauseOnAction			: true,
						// 		pauseOnHover			: true,
						// 	},( µ.val('SliderCarousel') ? {
						// 	    itemWidth: µ.val('SliderCarouselImageWidth'),
						// 	    i_temMargin: 5,
						// 	    minItems: 1,
						// 	    maxItems: 9999,
								
						// 	}:{})
						// ));
						

						// $('.'+µ.val('guid')+' .flex-prev').html('');
						// $('.'+µ.val('guid')+' .flex-prev').css('height', '60px');
						// // $('.'+µ.val('guid')+' .flex-prev:before').css('color', 'white'); // 2019-10-07, heim: starting with Salesforce-Winter'20, this line will cause an exception
						// $('.'+µ.val('guid')+' .flex-next').html('');
						// $('.'+µ.val('guid')+' .flex-next').css('height', '60px');
						// // $('.'+µ.val('guid')+' .flex-next:before').css('color', 'white'); // 2019-10-07, heim: starting with Salesforce-Winter'20, this line will cause an exception
						// if(µ.val('SliderBackgroundColor')) {
						// 	$('.'+µ.val('guid')+' .flex-viewport').css('background-color', µ.val('SliderBackgroundColor') );
						// }

						//loadCompleted(result);
				//	}, 500);
				}
				
			 	if( µ.namespace() == 'c' ) {
			 	// if( $('.'+µ.val('guid')).hasClass('cElfLCXListview') ) {
			 		// console.log(µ.val('guid')+' LOCAL', true ); 
			 		$('.'+µ.val('guid')+' .elfLCXLayoutSection_Table td').css('background','rgb(220,225,230)');
			 		$('.'+µ.val('guid')+' .elfLCXLayoutSection_Title span').html( ''
			 			+ $('.'+µ.val('guid')+' .elfLCXLayoutSection_Title span').html()
			 			// + '<span style="font-size:9px; color:silver;"> '+ µ.namespace() +'</span>'
			 			// + '<span style="font-size:9px; color:silver;"> '+ cmp.getConcreteComponent().getDef().getDescriptor().getNamespace() +'</span>'
			 		);
			 	}
				if(µ.val('Mode')=='tiles') { 
					loadCompleted();
				}
				
				
				
				
			})
		;
	})},
	
	
	initFlexslider : function(cmp, evt, hlp) { µµ(cmp,function(µ){
		let flexslider 					=	$('.'+µ.val('guid')+' .flexslider');
		if(	flexslider.data('flexslider') === undefined  ){
			window.setTimeout(function() {
				flexslider.flexslider($.extend(
					{
						animation				: "slide",
						slideshowSpeed			: µ.val('SliderInterval'),
						smoothHeight			: ( µ.val('SliderCarousel') ? false : true ),
						touch					: true,
						pauseOnAction			: false, //true,
						pauseOnHover			: true,
					},( µ.val('SliderCarousel') ? {
					    itemWidth: µ.val('SliderCarouselImageWidth'),
					    i_temMargin: 5,
					    minItems: 1,
					    maxItems: 9999,
						
					}:{})
				));
			}, 1000);
			 console.log(" flexslider | create ")
		}else{
			window.setTimeout( () => flexslider.data('flexslider').setup(), 500);
		 	console.log(" flexslider | resize ")
		}
		

		$('.'+µ.val('guid')+' .flex-prev').html('');
		$('.'+µ.val('guid')+' .flex-prev').css('height', '60px');
		// $('.'+µ.val('guid')+' .flex-prev:before').css('color', 'white'); // 2019-10-07, heim: starting with Salesforce-Winter'20, this line will cause an exception
		$('.'+µ.val('guid')+' .flex-next').html('');
		$('.'+µ.val('guid')+' .flex-next').css('height', '60px');
		// $('.'+µ.val('guid')+' .flex-next:before').css('color', 'white'); // 2019-10-07, heim: starting with Salesforce-Winter'20, this line will cause an exception
		if(µ.val('SliderBackgroundColor')) {
			$('.'+µ.val('guid')+' .flex-viewport').css('background-color', µ.val('SliderBackgroundColor') );
		}



	})},
	
})