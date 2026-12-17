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
		<v n="0.1.7"> deactivated some console.log() and cleanup											(2019-12-13, heim) </v>
        <v n="0.1.3"> fixed error at the explosion of fields into fieldNames where .replace acted on null	(2019-08-08, heim) </v>
        <v n="0.1.2"> changed the value of fieldWrappers from "" to null in case there is no default	 	(2019-02-19, awad) </v>
        <v n="0.1.1"> added header, new using Hjson.parse() instead of JSON.parse() for relaxed notation 	(2019-01-30, heim) </v>
        <v n="0.1.0"> create																				(2019-01-25, douici) </v>
    </changelog>
</aura:componentHelper>
___________________________________________________________________________________________________________________________________

*/



({
	buildWrapper: function(cmp) { 
		let µ = µµ(cmp);
		// let defaultValues 							= JSON.parse(µ.val('defaultValues'));
		let defaultValues 							= Hjson.parse( µ.val('defaultValues') );
		let fieldNames 								= ( µ.val('fields') || ''  ).replace(/\s/g,'').split(',');
		let fieldWrappers 							= [];
		for(let fieldName of fieldNames) {
			fieldWrappers 							= [ ...fieldWrappers, {
				name								: fieldName, 
				value								: (defaultValues[fieldName]!=null?defaultValues[fieldName]: null),
			}];
		}
		return fieldWrappers;
	},

	load: function(cmp, evt, hlp) {µµ(cmp,function(µ){
		µ.apex_es6('Load' , { params : {
			"itemObjectName"						: µ.val("objectName")
		}}).then(function (result){
			// console.log('result', result);
			if( result == null ) return;
			µ.val('objectLabel'						, result.itemObjectLabel);
		})
	})},
	
	
	
	
})