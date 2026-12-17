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
        <v n="0.1.0"> created																				(2019-06-23, heim) </v>
    </changelog>
</aura:componentHelper>
___________________________________________________________________________________________________________________________________

*/


({
	load : function(cmp,evt,hlp){µµ(cmp,function(µ){
		
		µ.apex_es6('Load' , { params : {
			"recordId"								: µ.val("recordId"),
		}})
			.then(function (result){
			 	console.log(' *** ('+µ.val('componentName')+') load() : result = ', result ); 
			 	µ.val('loadedRecordId'		, µ.val('recordId'));
		 		if(result.record) {
		 			µ.val('recordName' , result.record.Name || result.record.Subject || result.record.Title );
		 		}
			 	if(!µ.val('isActive')){
			 		
			 		window.setInterval( function(){
			 			if( µ.val('loadedRecordId') != µ.val('recordId')) {
			 				console.log(' *** ('+µ.val('componentName')+') ****** NAVI detect to ', µ.val('recordId') ); 
			 				// µ.val('recordId'		, recordId);
			 				hlp.load(cmp,evt,hlp);
			 			} 
			 			
			 			
		 				µ.val('interval'			, µ.val('interval') + 1 );
		 				if(µ.val('loadedRecordName')!=µ.val('recordName')){ 
		 					µ.val('loadedRecordName',µ.val('recordName'));
		 					console.log(' *** ('+µ.val('componentName')+') :: interval', µ.val('interval') , µ.val('recordId'), $('.'+µ.val('guid')).is(":visible"), µ.val('recordName')  ); 
		 				}
		 				document.title = µ.val('recordName');
			 		} ,1000 );
			 		
			 		µ.val('isActive',true);
			 		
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