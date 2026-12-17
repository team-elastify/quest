/*
_________________________________________________________________________________________________________________________________

(c)2017-2018 elastify 
All rights reserved.

<aura:componentController name="" longname="">
    <description>
    </description>
    <require>
    </require>
    <changelog>
        <v n="0.1.2"> updates for spring'21	to support lwc app pages										(2021-04-22, heim) </v>
		<v n="0.1.1"> updated to work with Winter'18 Update 												(2018-10-08, heim) </v>
		<v n="0.1.0"> created 																				(2018-08-30, heim) </v>
    </changelog>
</aura:componentController>
___________________________________________________________________________________________________________________________________

*/

({

	afterScriptsLoaded : function(cmp, evt, hlp) { µµ(cmp,function(µ){
		µ.profiler.enable();
		µ.profiler.reset();
		
		console.log(':: mueMyHome_LayoutOverride.afterScriptsLoaded()',1);
		
		// $('iframe[title="dashboard"]')
		// 	// .css('border','red solid 10px')
		// 	.attr('scrolling','no')
		// ;
		
		var hack = function() {
			// $('.flexipageComponent header h2 .slds-text-heading--small:contains("★")') 				// 2018-10-08, heim: changed structure by Salesforce
			$('.flexipageComponent header h2.header-title-container .slds-truncate:contains("★")') 		// new 2018-version
				.closest('.flexipageCard').addClass('elfPerspectiveMy')
			;
			$('header h2.header-title-container .slds-truncate:contains("★")') 							// new 2021-version. will occur additionlally to the 2018-version
				.closest('article').addClass('elfPerspectiveMy')												// strong issues because of web-components
			;
			var $listview =	$('.flexipageFilterListCard .forceListViewManagerHeader h2.slds-page-header__title a:contains("★")') // .css('border','red solid 10px')
				$listview.closest('.flexipageFilterListCard').addClass('elfPerspectiveMy')
				$listview.closest('.slds-card').addClass('elfPerspectiveMy')
				$listview.closest('.slds-page-header--object-home').addClass('elfPerspectiveMy')
			;


			console.log(' ############ HACKING ############# ', 1 ); 
		};
		
		hack();
		
		window.setTimeout(function() { hack() }, 1000);
		window.setTimeout(function() { hack() }, 2000);
		window.setTimeout(function() { hack() }, 4000);
		window.setTimeout(function() { hack() }, 8000);
		window.setTimeout(function() { hack() }, 16000);
		
		// window.setTimeout( hack() , 1000);
		// window.setTimeout( hack() , 2000);
		// window.setTimeout( hack() , 3000);
		// window.setTimeout( hack() , 4000);
		// window.setTimeout( hack() , 5000);
		

	})},
	
	
	
	
	
})