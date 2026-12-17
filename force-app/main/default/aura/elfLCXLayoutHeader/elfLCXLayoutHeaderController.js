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
        <v n="0.1.3"> changed logic due to new version of SF and clean up some old code						(2018-10-11, douici) </v>
        <v n="0.1.2"> logic was weak due to hardcoded dimension (133px) and broken							(2018-04-05, heim) </v>
        <v n="0.1.1"> patched stuff from mohameds updates on xe325 into it									(2018-04-05, douici) </v>
        <v n="0.1.0"> create																				(2017-10-02, douici) </v>
    </changelog>
</aura:componentController>
___________________________________________________________________________________________________________________________________

*/
/*global $*/
({
	
	afterScriptsLoaded : function(cmp, evt, hlp) { // 2018-04-05: newer version from xe325
		var LayoutHeader  		= '.elfLCXLayoutHeader';
		
		// var DynamicObjectLogo 	= $('.forceHighlightsPanel:visible');
		// var ConsoleMode 		= $('.split-toggle:visible');
		var sfHeader	 		= $('header.oneHeader:visible'); 
		var consoleView 		= $('.tabBar:not(:contains("slds-sub-tabs")):visible');
		
		// console.log('%cCSS for LEX .forceHighlightsPanel:',	'font-weight: bold; color: green;',		DynamicObjectLogo);
		// console.log('%cCSS for LEX .oneConsoleObjectHome:',	'font-weight: bold; color: green;',		$('.oneConsoleObjectHome'));
		// console.log('%cCSS for LEX .split-toggle:',			'font-weight: bold; color: green;',		ConsoleMode);
		console.log('%cCSS for LEX .oneHeader:',			'font-weight: bold; color: green;', 	sfHeader);
		console.log('%cCSS for LEX .tabBar:',				'font-weight: bold; color: green;',		consoleView);

		if(sfHeader.length > 0) {
			var h = sfHeader.outerHeight();
			console.log('%c sfHeader.outerHeight:', 'font-weight: bold; color: green;', h);
			if(consoleView.length > 0) {
				console.log('%c consoleView', 'font-weight: bold; color: green;', consoleView.length > 0);
				if(h === 133) {
					if(consoleView.length) {
						$(LayoutHeader).css('top'		, ( h + 40 ) +'px');	
					} else {
						$(LayoutHeader).css('top'		, h + 'px');	
					}
				}
			} else {
				if($('.homeDesktopTemplate').length) { 	// HomePage
					$(LayoutHeader).css('top' 			, h + 'px' );		// header.oneHeader is the LEX master-header with the main-tabs
				} else { 								// RecordPage
					$(LayoutHeader).css('top' 			, (h + 64) + 'px' ); 	// 64px is the "shrinked" size of the SF-sticky-header (highlight-panel)
				}
			}
		}
		
	},
	
	
	afterScriptsLoaded_2017_version_TRASH : function(cmp, evt, hlp) {
		console.log('CSS for LEX .oneHeader:',				$('.oneHeader'));
		console.log('CSS for LEX .forceHighlightsPanel:',	$('.forceHighlightsPanel'));
		console.log('CSS for LEX .oneConsoleObjectHome:',	$('.oneConsoleObjectHome'));
		console.log('CSS for LEX .split-toggle:',			$('.split-toggle'));
		var TopHeader 			= $('.oneHeader'); 
		var DynamicObjectLogo 	= $('.forceHighlightsPanel');
		var ConsoleMode 		= $('.split-toggle');
		var TabBar 				= $('.tabBar');
		if(TopHeader.length && DynamicObjectLogo.length) {
			var heightTopHeader = TopHeader.height();
			if(ConsoleMode.length) {
				if(heightTopHeader === 133) {
					if(TabBar.length) {
						$('.elfHeaderMenu').css('top', (heightTopHeader+40).toString()+'px');	
					} else {
						$('.elfHeaderMenu').css('top', heightTopHeader.toString()+'px');	
					}
				} else {
					$('.elfHeaderMenu').css('top', (heightTopHeader+60).toString()+'px');	
				}
			} else {
				if(heightTopHeader === 133) {
					$('.elfHeaderMenu').css('top', (heightTopHeader).toString()+'px');	
				} else {
					$('.elfHeaderMenu').css('top', (heightTopHeader+60).toString()+'px');	
				}				
			}
		}
	},
	
})