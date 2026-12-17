/*
_________________________________________________________________________________________________________________________________

(c)2012-2019 elastify 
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
		<v n="0.1.7"> deactivated some console.log() and cleanup											(2019-12-13, heim) </v>
        <v n="0.1.2"> override handleSubmit to fix bug of empty fields or incompatible types				(2019-02-19, awad) </v>
        <v n="0.1.1"> added header, cleanup																	(2019-01-30, heim) </v>
        <v n="0.1.0"> create																				(2019-01-25, douici) </v>
    </changelog>
</aura:componentController>
___________________________________________________________________________________________________________________________________

*/

({
	afterScriptsLoaded 		: function(cmp, evt, hlp) { µµ(cmp,function(µ){
		µ.profiler.enable();
		µ.profiler.reset();
		// console.log('afterScriptsLoaded', µ);
		// console.log(µ.val('objectName'));
		µ.val( 'guid'		  , µ.guid() );
		µ.val( 'fieldWrappers', hlp.buildWrapper(cmp) );
		hlp.load(cmp, evt, hlp);
	})},
	
	handleLoad : function(cmp, evt, hlp) { µµ(cmp,function(µ){
		µ.val('showSpinner', false);
		// console.log('handleLoad', µ.deprox(evt.getParams()));
	})},
	
	handleSubmit : function(cmp, evt, hlp) { µµ(cmp,function(µ){
		µ.val('showSpinner', true);
		// console.log('defaultValue', µ.val('defaultValues') ); 
		//awad : override the default submitting , clean the empty fields and then submit.
		evt.preventDefault();		// stop the form from submitting
		let fields = evt.getParam('fields');
		for(let field in fields){
			if(fields[field] == '' || fields[field] == null){
				delete fields[field];
			}
		}
		cmp.find('myRecordForm').submit(fields);
		// console.log('handleSubmit', µ.deprox(evt.getParams()));
	})},
	
	handleSuccess : function (cmp, evt, hlp) { µµ(cmp,function(µ){
		µ.val('showSpinner', false);
		let response = µ.deprox(evt.getParams()).response;
		// console.log('handleSuccess::onsuccess', response); 
		let toastEvent = $A.get("e.force:showToast");
		toastEvent.setParams({
			type: 'success',
			title: "Success!",
        	message: "The record has been updated successfully."
		});
		toastEvent.fire();
		µ.val( 'hideModal'		, true);
		µ.val( 'fieldWrappers'	, hlp.buildWrapper(cmp) );
		// console.log( 'fieldWrappers', µ.val('fieldWrappers'));
		if( µ.val('onSave') != null ) {
			$A.enqueueAction( µ.val('onSave') );
		}
	})},
	
})