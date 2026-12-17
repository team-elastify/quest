/*
_________________________________________________________________________________________________________________________________

(c)2012-2017 elastify 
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
		<v n="1.0.3"> added guid-attrs, modernized afterScriptsLoaded with µ-usage							(2020-05-07, heim) </v>
		<v n="1.0.2"> bypassing the LEX page-title (to prevent getting the document.title overriden by SF)	(2019-06-23, heim) </v>
		<v n="1.0.0"> refactored from elfLC_containerVisualforce											(2019-05-03, heim) </v>
        <v n="0.1.4"> added forceRecordSaveSuccessHandler and forceShowToastHandler							(2018-08-15, heim) </v>
        <v n="0.1.3"> added sender host.init() and host.refresh() invocation								(2017-09-05, heim) </v>
        <v n="0.1.2"> fixes for heightSyncToHost															(2017-03-03, heim) </v>
        <v n="0.1.1"> several unlogged changes unitl 2017-03-01												(2017-03-01, heim) </v>
        <v n="0.1.0"> created                                                                               (2016-12-01, heim) </v>
    </changelog>
</aura:componentController>
___________________________________________________________________________________________________________________________________

*/

({


	afterScriptsLoaded : function(cmp,evt,hlp) { µµ(cmp,function(µ){
		µ.val( 'guid'							, µ.guid() );
		µ.val( 'cssPrefix'						, '.elfRoot.'+µ.val('guid')+'.'+µ.val('componentName')+'.'+µ.val('class'));
		var sender								= µ.val("name");
		var count 								= $('.'+sender).length;
 		try {
	 		µ.val("startTimestamp"				, hlp.ts() );
	 		µ.val("refreshTimestamp"			, hlp.ts() );
	 		µ.val("hostPageTitle"				, encodeURIComponent( µs(document.title).chompRight(' | Salesforce').s ) );
	 		var name							= µ.val("name");
	 		window.isLightning					= true;
			µ.val("hostRecordId"				, µ.val("recordId") );
			µ.val("sfdcIFrameOrigin"			, window.location.hostname );
			if(µ.val("referenceField")) {
				µ.apex_es6('Load' , { params : {
					"recordId"					: µ.val("recordId"),
					"referenceField"			: µ.val("referenceField"),
				}}).then(function (result){
		            µ.val("recordId"			, result.referenceId );
				});	
			}
 		} catch(e) {
 			console.log(e);
 		}

       	window.elfLC_containerVisualForce.host.init( sender , {
       		iframeId							: "vfi",
       		iframeClass							: µ.val("name"),
       		hostComponent						: cmp,
       		hostHelper							: hlp,
       	});

		window.addEventListener("scroll", function(systemEvent) {
			window.elfLC_containerVisualForce.host.scroll( sender, systemEvent, cmp );
        }, false);

		window.addEventListener("resize", function(systemEvent) {
			window.elfLC_containerVisualForce.host.resize( sender, systemEvent, cmp );
        }, false);

        console.log('elfLC_containerVisualForce','init('+µ.val("name")+')'
        	, ' start:'							, µ.val("startTimestamp") 
        	, ' record:'						, µ.val("recordId") 
        );
	})},


	

	forceRefreshViewHandler : function(cmp, evt, hlp){ µµ(cmp,function(µ){
		var sender						= µ.val("name");
		window.elfLC_containerVisualForce.host.refresh( sender, cmp, evt, hlp );
	})},


	forceShowToastHandler : function(cmp, evt, hlp){  µµ(cmp,function(µ){			// THIS gets fired on force:recordEdit::SAVE !! - CAUTiON: more testing required !!!
		// console.log('forceShowToastHandler', cmp, evt ); 
		var sender						= µ.val("name");
		window.elfLC_containerVisualForce.host.refresh( sender, cmp, evt, hlp );
	})},
	
	// ::::::::::::::::::::::::::::::::::::::
	// unused stuff starts here :
	// ::::::::::::::::::::::::::::::::::::::

	init : function(cmp, evt, hlp) {
        // cmp.set("v.hostPageTitle"			, encodeURIComponent( document.title ) );
    },

	forceRecordSaveSuccessHandler : function(cmp, evt, hlp){  µµ(cmp,function(µ){	// does not get fired on force:recordEdit::SAVE
		// console.log('forceRecordSaveSuccessHandler', true ); 
	})},

	events : function(cmp, evt, hlp){
		// this does not work, because some events can not be distinguished by name or anyhow, e.g. force:refreshView
		// console.log('EVENTS :: ',evt.getName(),evt.getParams());
		// window.elfLC_containerVisualForce.host.refresh( cmp, evt, hlp );
	},

})





//:::::::::::::: TRASH DEPOSIT :::::::::::::::::::::::::::::

	/*
	afterScriptsLoaded_pre_2020_05_07 : function(cmp,evt,hlp) { µµ(cmp,function(µ){
		var sender						= cmp.get("v.name");
		var count 						= $('.'+sender).length;
 		try {
	 		cmp.set("v.startTimestamp"			, hlp.ts() );
	 		cmp.set("v.refreshTimestamp"		, hlp.ts() );
	 		cmp.set("v.hostPageTitle"			, encodeURIComponent( µs(document.title).chompRight(' | Salesforce').s ) );
	 		var name							= cmp.get("v.name");
	 		window.isLightning					= true;
			cmp.set("v.hostRecordId"			, cmp.get("v.recordId") );
			cmp.set("v.sfdcIFrameOrigin"		, window.location.hostname );
	        var action 							= cmp.get("c.Load");
	        action.setParams({ "params" : {
	          "recordId"						: cmp.get("v.recordId"),
	          "referenceField"					: cmp.get("v.referenceField"),
	        }});
			action.setCallback(this, function(a) {
	        	var result						= a.getReturnValue();
	            cmp.set("v.recordId"			, result.referenceId );
	        });
	        $A.enqueueAction(action);
 		} catch(e) {
 			console.log(e);
 		}

       	window.elfLC_containerVisualForce.host.init( sender , {
       		iframeId						: "vfi",
       		iframeClass						: cmp.get("v.name"),
       		hostComponent					: cmp,
       		hostHelper						: hlp,
       	});

		window.addEventListener("scroll", function(systemEvent) {
			window.elfLC_containerVisualForce.host.scroll( sender, systemEvent, cmp );
        }, false);

		window.addEventListener("resize", function(systemEvent) {
			window.elfLC_containerVisualForce.host.resize( sender, systemEvent, cmp );
        }, false);

        console.log('elfLC_containerVisualForce','init('+cmp.get("v.name")+')'
        	// , ' hostComponents:', 	window.hostComponents 
        	, ' start:', cmp.get("v.startTimestamp") 
        	, ' record:',cmp.get("v.recordId") 
        );
	})},
	*/