/*
_________________________________________________________________________________________________________________________________

(c)2018 elastify 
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
        <v n="0.1.2"> added hrefOutput to rewrite urls for community. rewriting href itself FAILS!			(2019-07-03, heim) </v>
        <v n="0.1.1"> disabled console.log() from afterScriptsLoaded() and onClick()						(2018-11-28, heim) </v>
        <v n="0.1.0"> created 																				(2018-07-03, heim) </v>
    </changelog>
</aura:componentController>
___________________________________________________________________________________________________________________________________

*/

({

    afterScriptsLoaded : function(cmp, evt, hlp){ µµ(cmp,function(µ){
		// console.log('*** '+'elfLCXLink.afterScriptsLoaded() ' , '\nenv =', µ.env() );		
		µ.val('hrefOutput',µ.val('href'));
		if( µ.env().isCommunity ) {
			 if( µs(µ.val('href')).endsWith('/view') ) {
			 	let recordId = µs(µ.val('href')).substringBeforeLast('/').substringAfterLast('/').s;
			 	// console.log('elfLCXLink 1 recordId==>', recordId ); 
			 	// console.log('elfLCXLink 1 com.path==>', µ.env().communityPath ); 
		 		µ.val('hrefOutput','/'+µ.env().communityPath+'s/detail/'+recordId);
		 		// µ.val('hrefOutput','/detail/'+recordId);
			 }
		}
    })}, 

	onClick : function(cmp, evt, hlp) { µµ(cmp,function(µ){
		evt.preventDefault();
		// console.log('::::: onClick'				, evt );
        var e = $A.get("e.force:navigateToURL");
        e.setParams({
            "url"				: µ.val("hrefOutput"),
        });
        e.fire();
        if(µ.val('onclick')) {
        	$A.enqueueAction( µ.val('onclick') );	
        }
	})}, 
	
})