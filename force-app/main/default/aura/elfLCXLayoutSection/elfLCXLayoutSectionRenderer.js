/*
_________________________________________________________________________________________________________________________________

(c)2012-2017 elastify 
All rights reserved.

<aura:componentRenderer name="" longname="">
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
        <v n="0.1.1"> added rerendering mechanism with jquery loaded										(2017-08-22, heim) </v>
        <v n="0.1.0"> created                                                                               (2016-12-01, heim) </v>
    </changelog>
</aura:componentRenderer>
___________________________________________________________________________________________________________________________________

*/

({
	// render 			: function(){
		// CAUTION: you cant use render here because jquery is not loaded at this time.
		// in other words: this is called too early!
		// var ret 					= this.superRender();
		// return ret;
	// },
	
	rerender		: function(component, helper) {
		// rerender will be called using the aura:attribute "afterScriptsLoaded" which will be set to true, after ltng:required finished loading
		// so here we DO HAVE jquery available and can do our work!
		// var ret 					= this.superRender();								// NO RETURN in rerender() - only in render() !!
		var rootElement 			= component.find("container").getElement(); 		// this obtains the DOM-root-node of the compo. in the markup there must be a wrapper <div aura:id="container"> around the entire markup
		// console.log('elfLC_layoutSection.rerender() ','rootElement=', rootElement ); 
		if(typeof($)!='undefined') {
			// console.log('jquery loaded', $(window) ); 
			$('.elfLCXLayoutSection .elfHeader',rootElement) // new class-names
				.appendTo($('.elfLCXLayoutSection .elfLCXLayoutSection_HeaderButtonWrapper',rootElement))
			;
			$('.elfLC_layoutSection .elfHeader',rootElement) // half-old class-names for backward compatibility
				.appendTo($('.elfLCXLayoutSection .elfLCXLayoutSection_HeaderButtonWrapper',rootElement))
			;

		}
		// return ret; 																	// NO RETURN in rerender() - only in render() !!
	}
})