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
        <v n="0.1.3"> added linkVisibility, linkShareType													(2019-10-23, heim) </v>
		<v n="0.1.1"> added onUploadComplete action															(2019-05-25, heim) </v>
		<v n="0.1.0"> created																				(2019-05-09, awad) </v>
    </changelog>
</aura:componentController>
___________________________________________________________________________________________________________________________________

*/

({

	afterScriptsLoaded : function(cmp,evt,hlp) { µµ(cmp,function(µ){
		$('.elfDragAndDrop').each(function(){
			this.addEventListener('drop',       function(evt){
                evt.stopPropagation();
                evt.preventDefault();
                var files = evt.dataTransfer.files; // FileList object.
                $A.util.removeClass(cmp.find("mySpinner"), "slds-hide");
                hlp.uploadContentFiles(cmp , evt , hlp , files);
            },false);
            this.addEventListener('dragover',   function(evt){ // Explicitly show this is a copy.
                evt.stopPropagation();
                evt.preventDefault();
                evt.dataTransfer.dropEffect = 'copy'; 
            },false); 
		});
		$A.util.toggleClass(cmp.find("mySpinner"), "slds-hide");
		// window hj =  
	})},
	
	
})