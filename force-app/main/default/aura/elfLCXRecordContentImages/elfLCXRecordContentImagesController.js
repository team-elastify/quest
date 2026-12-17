/*
_________________________________________________________________________________________________________________________________

(c)2012-2018 elastify 
All rights reserved.

<aura:componentController name="" longname="">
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
        <v n="0.2.0"> added availability for Community and fixed Community bugs/irregularities.				(2019-07-05, heim) </v>
        <v n="0.1.9"> added HideEmpty																		(2019-06-23, heim) </v>
        <v n="0.1.1"> added this header, added buttonRefresh_onClick()										(2018-09-04, heim) </v>
        <v n="0.1.0"> create																				(2018-08-09, douici) </v>
    </changelog>
</aura:componentController>
___________________________________________________________________________________________________________________________________

*/
({

	afterScriptsLoaded : function(cmp, evt, hlp) { µµ(cmp,function(µ){
		µ.profiler.enable();
		µ.profiler.reset();
		µ.val( 'guid'				, µ.guid() );
		µ.val( 'cssPrefix'			, '.elfRoot.'+µ.val('guid')+'.'+µ.val('componentName')+'');
		// console.log('(elfLCXRecordContentImages) afterScriptsLoaded()');

		// window.setTimeout(function() {
		// 	if(µ.val('HideEmpty') ) {
		// 		console.log('HIDE', $('.'+µ.val('guid')) ); 
		// 		try{ $($(µ.val('cssPrefix')).get(0).closest('flexipage-component2')).hide(); } catch(e) {}
		// 		$(µ.val('cssPrefix')).closest('.flexipageComponent').hide();
		// 	}
			
		// }, 10);

		
		hlp.load(cmp, evt, hlp);

		// window.setTimeout( function(){

		// 	 // EVENTS
		// 		let eventShowReceivedOnce = false;
		// 		$(µ.val('cssPrefix')).on('elf:show',function(){ // we need to subscribe to the opening of the elfLCXLayoutSection, because the flexslider can not initialize when beeing invisible and needs to be initialized on the first opening (in case it's closed by default)
		// 			if(!eventShowReceivedOnce) {
		// 				console.log(' ::: test  ::: ', 'received elf:show' ); 	
		// 				eventShowReceivedOnce = true;
						
		// 				hlp.initFlexslider(cmp,evt,hlp);
		// 				/// initialize stuff here
						
		// 			}
		// 		});

			
			
		// } , 100 );
		
		
		
	})},

	onRefreshClick : function(cmp, evt, hlp) { µµ(cmp,function(µ){
		µ.profiler.reset();
		// console.log('(elfLCXRecordContentImages) onRefreshClick()');
		$('.'+µ.val('guid')+' .elfSpinner').show();
		hlp.load(cmp, evt, hlp);
	})},

	onResetClick : function(cmp, evt, hlp) { µµ(cmp,function(µ){
		µ.profiler.reset();
		// console.log('(elfLCXRecordContentImages) onResetClick()');
		µ.val('SearchFilterName'				, null );
		$('.'+µ.val('guid')+' .elfSpinner').show();
		hlp.load(cmp, evt, hlp);
	})},

	onSearchChange : function(cmp, evt, hlp) { µµ(cmp,function(µ){
		µ.profiler.reset();
		//console.log('(elfLCXRecordContentImages) onSearchChange()');
		$('.'+µ.val('guid')+' .elfSpinner').show();
		hlp.load(cmp, evt, hlp);
	})},

	
})