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
    	<v n="0.3.3"> added onShowCompletedClick															(2020-06-25, douici) </v>
    	<v n="0.3.2"> fix onSearchChange																	(2020-06-22, heim) </v>
    	<v n="0.3.1"> changed log in afterScriptsLoaded()													(2019-07-02, heim) </v>
    	<v n="0.3.0"> globalized the entire component, completed the header									(2019-04-26, heim) </v>
    	<v n="0.2.3"> added onShowMoreClick																	(2019-01-08, heim) </v>
    	<v n="0.2.2"> implemented followupOneSelectedTask and followupOneSelectedTaskSubject				(2018-12-21, douici) </v>
    	<v n="0.2.1"> implemented onPostponeModeChange() for absolute/relative mode							(2018-12-20, douici) </v>
    	<v n="0.2.0"> CSS-Outbleed error fixed by jailing all CSS using cssPrefix-technique					(2018-12-05, heim) </v>
		<v n="0.1.3"> added Search input																	(2018-04-09, douici) </v>
		<v n="0.1.2"> added New Task																		(2018-04-05, heim) </v>
		<v n="0.1.1"> renamed from elfTaskOverview to elfLCXTaskManager, migrated from xe325				(2018-03-30, douici) </v>
		<v n="0.1.0"> created																				(2017-11-13, heim) </v>
    </changelog>
</aura:componentController>
___________________________________________________________________________________________________________________________________

*/

({

	afterScriptsLoaded 		: function(cmp, evt, hlp) { µµ(cmp,function(µ){
		µ.profiler.enable();
		µ.profiler.reset();
		µ.val( 'guid'				, µ.guid() );
		µ.val( 'cssPrefix'			, '.elfRoot.'+µ.val('guid')+'.'+µ.val('componentName')+'');
		µ.val( 'visibleComponent'	, true );
		console.log('*** '+µ.val('componentName')+'('+ µ.val('guid')+').afterScriptsLoaded() ' , '\nenv =', µ.env() );		
		hlp.load(cmp, evt, hlp);
		// hlp.setupEvents(cmp, evt, hlp);
	})},

	onTileClick		 		: function(cmp, evt, hlp) { µµ(cmp,function(µ){
		µ.profiler.reset();
		hlp.onTileClick(cmp, evt, hlp);
	})},

	onShowCompletedClick	: function(cmp, evt, hlp) { µµ(cmp,function(µ){
		µ.profiler.reset();
		hlp.onShowCompletedClick(cmp, evt, hlp);
	})},

	onResetClick		 		: function(cmp, evt, hlp) { µµ(cmp,function(µ){
		µ.profiler.reset();
		hlp.onResetClick(cmp, evt, hlp);
	})},

	onUpdateClick		 		: function(cmp, evt, hlp) { µµ(cmp,function(µ){
		µ.profiler.reset();
		hlp.onUpdateClick(cmp, evt, hlp);
	})},

	onEditClick		 		: function(cmp, evt, hlp) { µµ(cmp,function(µ){
		µ.profiler.reset();
		hlp.onEditClick(cmp, evt, hlp);
	})},
	
	onNewTaskClick		 		: function(cmp, evt, hlp) { µµ(cmp,function(µ){
		µ.profiler.reset();
		hlp.onNewTaskClick(cmp, evt, hlp);
	})},

	onFilterChange				: function(cmp, evt, hlp) { µµ(cmp,function(µ){	
		µ.profiler.reset();
		hlp.onFilterChange(cmp, evt, hlp);
	})},
	
	onMenuActionClick			: function(cmp, evt, hlp) { µµ(cmp,function(µ){	
		µ.profiler.reset();	
		hlp.onMenuActionClick(cmp, evt, hlp);
	})},

	// TEMPORARY IMPLEMENTAION
	closeModal 					: function(cmp, evt, hlp) { µµ(cmp,function(µ){	
		cmp.find('elfModal').hide();
		µ.val('followupOneSelectedTask', false);
		µ.val('followupOneSelectedTaskSubject', '');
	})},
	
	saveState					: function(cmp, evt, hlp) { µµ(cmp,function(µ){	
		µ.profiler.reset();	
		hlp.processAction(cmp, evt, hlp);
		// if(µ.val('allowCloseModal')) {cmp.find('elfModal').hide();}
	})},
	
	reloadWhoChangeCaterogyList	: function(cmp, evt, hlp) { µµ(cmp,function(µ){	
		µ.profiler.reset();	
		hlp.reloadWhoChangeCaterogyList(cmp, evt, hlp);
	})},

	reloadWhatChangeCaterogyList: function(cmp, evt, hlp) { µµ(cmp,function(µ){	
		µ.profiler.reset();	
		hlp.reloadWhatChangeCaterogyList(cmp, evt, hlp);
	})},
	
	onSearchChange 				: function(cmp, evt, hlp) { µµ(cmp,function(µ){	
		clearTimeout(µ.val('setTimeoutId'));
		// console.log($(µ.val('cssPrefix')+' .elfTaskSearch').val());
		$('.'+µ.val('guid')+' .elfSpinner').show();
		
		µ.val('ItemsFilterKeywords', $(µ.val('cssPrefix')+' .elfTaskSearch').val());
		searchTimer = setTimeout(() => {hlp.load(cmp, evt, hlp) } , 500);
		µ.val('setTimeoutId', searchTimer);
		console.log(' *** ('+µ.val('componentName')+') onSearchChange() : searchTimer	 = ', searchTimer );
		
	})},
	
	onPostponeModeChange		: function(cmp, evt, hlp) { µµ(cmp,function(µ){	
		let tab 	= evt.getSource(); 
		µ.val('postponeMode', tab.get('v.id'));
	})},
	
	onShowMoreClick		 		: function(cmp, evt, hlp) { µµ(cmp,function(µ){
		µ.profiler.reset();
		hlp.onShowMoreClick(cmp, evt, hlp);
	})},




	// onRenderClick		 		: function(cmp, evt, hlp) { µµ(cmp,function(µ){
	// 	µ.profiler.reset();
	// 	hlp.renderData(cmp, evt, hlp);
	// })},


	// onSortChange: function(cmp, evt, hlp) { µµ(cmp,function(µ){	
	// 	µ.profiler.reset();
	// 	hlp.onSortChange(cmp, evt, hlp);
	// })},

	
	
})