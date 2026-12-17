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
		<v n="0.1.1"> added header																			(2021-02-02, heim)></v>
		<v n="0.1.0"> created																				(2021-01-27, villalta) </v>
	</changelog>
</aura:componentController>
___________________________________________________________________________________________________________________________________

*/
({
	load : function(cmp,evt,hlp){µµ(cmp,function(µ){
		µ.apex_es6('Load' , { params : {
			'recordId'											: µ.val('recordId'),
			'fieldName'											: µ.val('fieldName'),
			'objectName'										: µ.val('objectName'), // What are we loading this attribute for?
		}})
			.then(function (result){
				console.log( " >>> (" + µ.val("componentName")+")" ,  result);
				try {
					µ.val("fieldLabel"							, result.fieldLabel  ); 
					µ.val("fieldValue"							, result.record[ µ.val("fieldName") ].replace(/\n/g, "<br />")	); 
				} catch(e) {
					
				}
			})
		;	
			
	})},
	

})

/* // TRASH DEPOSIT 

				// µ.val("fieldValue"								, result.record[ µ.val("fieldName") ]  ); 
				// let aceEditor 									= ace.edit("elfFieldValue");
				
*/