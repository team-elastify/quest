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
        <v n="0.2.0"> added attribute border, cleanup, css-classes changed to elfLCX						(2020-03-20, heim) </v>
        <v n="0.1.8"> added componentName, guid, cssPrefix and made wrapper more standard, cleanup			(2019-07-03, heim) </v>
        <v n="0.1.2"> added logic for collapsible and iconClick												(2018-09-16, heim) </v>
        <v n="0.1.1"> added expand(), collapse() and toggle()												(2017-08-22, heim) </v>
        <v n="0.1.0"> create																				(2016-12-01, heim) </v>
    </changelog>
</aura:componentController>
___________________________________________________________________________________________________________________________________

*/


({

	init : function(cmp, evt, hlp) {
		cmp.set('v.iconDir', cmp.get('v.icon') ? cmp.get('v.icon').split('/')[0] : ''  ); 		// this shit cant reside in initScripts, because too late there !!
		cmp.set('v.iconName',cmp.get('v.icon') ? cmp.get('v.icon').split('/')[1] : '' );    	// this shit cant reside in initScripts, because too late there !!
	},

	afterScriptsLoaded : function(cmp, evt, hlp) { µµ(cmp,function(µ){
		µ.val('guid'							, µ.guid() );
		µ.val('cssPrefix'						, '.elfRoot.'+µ.val('guid')+'.'+µ.val('componentName')+'');
		µ.val('afterScriptsLoaded'				, true );
	})},

	onIconClick : function(cmp,evt,hlp) { µµ(cmp,function(µ){
		console.log('onIconClick', 1 ); 
        // if(µ.val('iconClick')) {
			console.log('onIconClick', 2 ); 
        	$A.enqueueAction( µ.val('iconClick') );	
        // } else {
        	if(µ.val('collapsible')) hlp.toggle(cmp,evt,hlp);
        // }
		
	})},

	expand : function(cmp,evt,hlp) { µµ(cmp,function(µ){
		if(µ.val('collapsible')) hlp.expand(cmp,evt,hlp);
	})},

	collapse : function(cmp,evt,hlp) { µµ(cmp,function(µ){
		if(µ.val('collapsible')) hlp.collapse(cmp,evt,hlp);
	})},

	toggle : function(cmp,evt,hlp) { µµ(cmp,function(µ){
		if(µ.val('collapsible')) hlp.toggle(cmp,evt,hlp);
	})},

})