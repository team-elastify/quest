/*
_________________________________________________________________________________________________________________________________

(c)2012-2019 elastify 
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

		(IF YOU ARE NO APP AUTHOR)

    </description>
    <require>
    </require>
    <changelog>
        <v n="0.1.2"> added output of namespace																(2019-07-11, heim) </v>
        <v n="0.1.1"> improved logic																		(2019-07-09, heim) </v>
        <v n="0.1.0"> created																				(2019-06-24, heim) </v>
    </changelog>
</aura:componentHelper>
___________________________________________________________________________________________________________________________________

*/


({
	load : function(cmp,evt,hlp){µµ(cmp,function(µ) {

		function scrollDown() {
			var element = $('.'+µ.val('guid')+' .elfLog').get(0);
   			element.scrollTop = element.scrollHeight - element.clientHeight;
		}

		function log(){
			try {
				console.log(' ***** ('+µ.val('componentName')+') ', ...arguments ); 
				let out 								= '';
				for(argument of arguments) {
					out 								+= µs(JSON.stringify(argument)).substringAfter('"').substringBeforeLast('"').s + ' ';
				}
				$('.'+µ.val('guid')+' .elfLog').html('' 
					// + JSON.stringify(arguments)
					+ $('.'+µ.val('guid')+' .elfLog').html()
					+ out + '<br>'
				);
				scrollDown();
			} catch(e) {}
		}


		µ.apex_es6('Load' , { params : {
			"recordId"										: µ.val("recordId"),
		}})
			.then(function (result){
				try {
				 	console.log(' ***** ('+µ.val('componentName')+') load() : result = ', result ); 
				 	µ.val('loadedRecordId'					, µ.val('recordId'));
					if(result.record) {
						µ.val('recordName' 					, result.record.Name || result.record.Subject || result.record.Title || null );
					}
					if(!µ.val('isInjected')){
				 		log('elastify '+µ.val('componentName') + ' @ ' + cmp.getConcreteComponent().getDef().getDescriptor().getNamespace() ); 
				 		log('DO NOT POP-OUT THIS TOOL ! ' ); 
				 		log('injection: executing... ' ); 
						window.setInterval( function(){
							 //if( ! µ.val('isActive') ) return;
							 if( µ.val('navigationUrl') != document.location.href ) {
							 	µ.val('navigationUrl'		, document.location.href)
							 	log('navigation detect to ', µ.val('recordId') ); 
							 	µ.val('recordName'			, null );
							 	hlp.load(cmp,evt,hlp);
							 } 
							 µ.val('interval'				, µ.val('interval') + 1 );
							 if( µ.val('recordName') && document.title != µ.val('recordName') ){ 
							 // if(µ.val('loadedRecordName')!=µ.val('recordName')){ 
							 	µ.val('loadedRecordName'	, µ.val('recordName'));
							 	console.log(' ***** ('+µ.val('componentName')+') :: interval', µ.val('interval') , µ.val('recordId'), $('.'+µ.val('guid')).is(":visible"), µ.val('recordName')  ); 
							 	log('renaming title to',µ.val('recordName'));
							 	document.title 				= µ.val('recordName');
							 }
						} ,1000 );
						µ.val('isInjected'					, true);
				 		log('injection: done.' ); 
					}
				} catch(e) {
					console.log('error', e ); 
				}	
			})
		;	
	})},
	
})
			 	
			 // spinner
				// $('.'+µ.val('guid')+' .elfSpinner').hide();
				


			 			// if( $('.'+µ.val('guid')).is(":visible") ) {
			 			// }
			 			// var recordId				= µ.val("recordId");
			 			// if(µs(document.location.pathname).endsWith('/view')) {
			 			// 	recordId 				= µs(document.location.pathname).substringBeforeLast('/').substringAfterLast('/').s;
			 				
			 			// }