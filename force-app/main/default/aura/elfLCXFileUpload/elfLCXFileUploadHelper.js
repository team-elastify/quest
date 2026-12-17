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
        <v n="0.1.2"> get defaultFieldValues as JSON Object and send it to UploadFiles.cls					(2019-10-23, Aji) </v>
        <v n="0.1.1"> added onUploadComplete action															(2019-05-25, heim) </v>
        <v n="0.1.0"> created																				(2019-05-09, awad) </v>
    </changelog>
</aura:componentHelper>
___________________________________________________________________________________________________________________________________

*/
({
	uploadContentFiles : function(cmp,evt,hlp,files) { µµ(cmp,function(µ){
		let countTotal 										= files.length;
        let countCurrent 									= 0;
        let droppedContentVersions							= [];
        let filesTotalSize									= 0; // sum of all files sizes
        let readyToUploadFilesSize							= 0; // readyToUpload files size.
        let defaultValuesJSON								= Hjson.parse(µ.val('defaultFieldValues'));
        let defaultValuesByFieldNames						= {}; 

        for(let i in files){  if(!files.hasOwnProperty(i)) continue;
        	(function(file) {
        		filesTotalSize += file.size;
        	})(files[i]);
        }
        for(let i in files){  if(!files.hasOwnProperty(i)) continue;
        		let reader 									= new FileReader();
        		let contentFile								= files[i];
        		reader.readAsDataURL(contentFile);			//convert to base64.
        		reader.onload =  function () {
        			countCurrent++;
        			droppedContentVersions.push({
        				'Title'								: contentFile.name,
        				'VersionData'						: µstring('' + reader.result).substringAfter('base64,').s,
        				'Description'						: contentFile.name,
        				'PathOnClient'						: '/' + contentFile.name,
        			});
        			readyToUploadFilesSize += contentFile.size;
				    if(countCurrent == countTotal){
				    	µ.apex_es6('UploadFiles' , { params : {
				    		'recordId'						: µ.val('recordId'),
				    		'defaultFieldValues'			: µ.val('defaultFieldValues'),
				    		'defaultValuesByFieldNames'		: JSON.stringify(defaultValuesJSON),
				    		'destinationReference'			: µ.val('destinationReference'),
				    		'droppedContentVersions'		: JSON.stringify(droppedContentVersions),
				    		'linkShareType'					: µ.val('linkShareType'),
				    		'linkVisibility'				: µ.val('linkVisibility'),
				    	}})
				    	  .then(function(result){
				    	  	console.log('done');
				    	  	$A.util.toggleClass(cmp.find("mySpinner"), "slds-hide");
							if( µ.val('onUploadComplete') != null ) {
								console.log('executing complete action', 1 ); 
								$A.enqueueAction( µ.val('onUploadComplete') );
							}
				    	  })
				    	;  
				    }
				};
        	}
	})}
})