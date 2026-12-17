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
        <v n="0.5.4"> Files: check if no preview + fix links and thumbs, autoprefixing custom fields to CV	(2019-12-16, heim) </v>
		<v n="0.5.3"> deactivated some console.log() and cleanup											(2019-12-13, heim) </v>
		<v n="0.5.2"> added attrs uploadLinkVisibility, uploadLinkShareType									(2019-10-23, heim) </v>
		<v n="0.5.2"> added attrs uploadLinkVisibility, uploadLinkShareType									(2019-10-23, heim) </v>
		<v n="0.4.6"> Fix refresh bug after editing a record + searchKeyword by clicking on x refresh		(2019-07-26, awad) </v>
		<v n="0.4.5"> added refresh after upload: fileUpload_onUploadComplete								(2019-05-25, heim) </v>
		<v n="0.3.2"> fixed cssPrefix composition (trailing space is not allowed! so I removed it)			(2019-02-26, heim) </v>
		<v n="0.3.1"> add checkInputValidation()															(2019-02-20, heim) </v>
		<v n="0.3.0"> code cleanup																			(2019-01-15, heim) </v>
		<v n="0.1.3"> updated searchKeywords_Change															(2018-12-06, awad) </v>
		<v n="0.1.2"> changes console.log()																	(2018-11-26, heim) </v>
		<v n="0.1.1"> added function resetButton_onClick													(2018-11-26, awad) </v>
		<v n="0.1.0"> create																				(2018-10-26, awad) </v>
    </changelog>
</aura:componentController>
___________________________________________________________________________________________________________________________________

*/

({
	
	init : function(cmp ,evt , hlp){
		// console.log('referesh'); 	
	},
 // Init

	afterScriptsLoaded : function(cmp,evt,hlp) { µµ(cmp,function(µ){
		µ.profiler.enable();
		µ.profiler.reset();
		µ.val( 'guid'							, µ.guid() );
		µ.val( 'cssPrefix'						, '.elfRoot.'+µ.val('guid')+'.'+µ.val('componentName')+'');
		console.log(' ●●● ('+µ.val('componentName')+'|'+µ.val('childRelationshipName')+') afterScriptsLoaded() : ','isModal='+µ.val('isModal') ,µ.val('guid') );
		µ.profiler.add('before APEX of Listview with title : ' + µ.val('title'));
		hlp.load(cmp,evt,hlp);
	})},
	
	onImageError : function(cmp,evt,hlp) { µµ(cmp,function(µ){
		hlp.onImageError(cmp,evt,hlp);
	})},
	
 // General Actions

	refreshButton_onClick : function(cmp,evt,hlp) { µµ(cmp,function(µ){
		if(evt.getSource().getName() == 'forceDetailPanel'){
			if(µ.val('mode') == 'edit'){
				// hlp.quotedStringEscape(cmp , evt , hlp)
				hlp.filterStatusUpdate(µ);
				// $('.elfSpinner.'+µ.val('guid')+'').show();
				$('.'+µ.val('guid')+' .elfSpinner').show();
				hlp.load(cmp,evt,hlp);	
			}
		} else {
			// hlp.quotedStringEscape(cmp , evt , hlp)
			hlp.filterStatusUpdate(µ);
			// $('.elfSpinner.'+µ.val('guid')+'').show();
			$('.'+µ.val('guid')+' .elfSpinner').show();
			hlp.load(cmp,evt,hlp);
		}
	})},

	resetButton_onClick : function(cmp,evt,hlp) { µµ(cmp,function(µ){
		µ.val('searchKeywords' 					, '');
		µ.val('filters' , []);
		window.setTimeout(function() {
			hlp.filterAdd(cmp,evt,hlp); // always add one empty filter
			// $('.elfSpinner.'+µ.val('guid')+'').show();
			$('.'+µ.val('guid')+' .elfSpinner').show();
			hlp.load(cmp,evt,hlp);
		},10);
	})},

	recordCreateButton_onClick : function(cmp,evt,hlp){µµ(cmp,function(µ){
		hlp.recordCreate(cmp,evt,hlp);
	})},

	searchKeywords_Change : function(cmp,evt, hlp) { µµ(cmp,function(µ){
		if(evt.which == 13) { //when enter pressed reloads component
			// $('.elfSpinner.'+µ.val('guid')+'').show();
			$('.'+µ.val('guid')+' .elfSpinner').show();
			hlp.load(cmp,evt ,hlp);
		}
	})},
	
	fileUpload_onUploadComplete : function(cmp,evt,hlp){ µµ(cmp,function(µ){
		$('.'+µ.val('guid')+' .elfSpinner').show();
		hlp.load(cmp,evt,hlp);
	})},
	

 // Filter Actions

	filterViewToggle_onClick : function(cmp,evt, hlp) { µµ(cmp,function(µ){
		hlp.filterViewToggle(cmp,evt,hlp);
	})},

	filterAddButton_onClick : function(cmp,evt,hlp){µµ(cmp,function(µ){
		hlp.filterAdd(cmp,evt,hlp);
	})},
	
	filterReferenceChange : function(cmp,evt,hlp) { µµ(cmp,function(µ){
		hlp.filterReferenceChange(cmp,evt,hlp);
	})}, 
	
	filterOperatorChange : function(cmp,evt,hlp) { µµ(cmp,function(µ){
		hlp.filterStatusUpdate(µ);
	})}, 
	
	filterValueChange : function(cmp,evt,hlp) { µµ(cmp,function(µ){
		hlp.filterStatusUpdate(µ);	
		if(evt.which == 13) { //when enter pressed reloads component
			// $('.elfSpinner.'+µ.val('guid')+'').show();
			//cmp.checkInputValidation(cmp , evt , hlp);
			
			$('.'+µ.val('guid')+' .elfSpinner').show();
			hlp.load(cmp,evt,hlp);
		}
	})}, 

	filterRemoveButton_onClick : function(cmp,evt,hlp) { µµ(cmp,function(µ){
		hlp.filterRemove(cmp,evt ,hlp);
	})},
	
	filterActiveToggle_onClick : function(cmp,evt,hlp) { µµ(cmp,function(µ){
		hlp.filterActiveToggle(cmp,evt,hlp);
	})},
	
	filterDateModeToggle_onClick : function(cmp,evt,hlp) { µµ(cmp,function(µ){
		hlp.filterDateModeToggle(cmp,evt,hlp);
	})},
	//set the selected values of picklist in filterlist.
	multipicklist_onSelect : function(cmp,evt,hlp) { µµ(cmp,function(µ){
		let filters 		= µ.val('filters');
		let filterIndex 	= evt.getParams('values').index; //elfLCXMultipicklist has a attribute called index, which has the index of the multipicklist in filters list.
		let values 			= evt.getParams('values').values;
		filters[filterIndex].value = values;
		µ.val('filters' , filters);
		hlp.filterStatusUpdate(µ);
		// console.log('values of multipicklist', µ.val('filters') ); 
	})},
	checkAllCheckboxes : function(cmp , evt , hlp){ µµ(cmp ,function(){
		hlp.checkAllCheckboxes(cmp , evt , hlp);
	})},
	checkInputValidation : function(cmp , evt , hlp){µµ(cmp , function(){
		hlp.checkInputValidation(cmp, evt , hlp);
		
	})},
	searchKeywordOnChange : function(cmp , evt , hlp){µµ(cmp , function(µ){
		let searchKeywordElem 	= $('.' + µ.val('guid') + ' .elfSearchKeywords');
		let handlerAlreadyExist = $(searchKeywordElem).closest('td').attr('data-eventhandler-inited') == 'true';
		// console.log('handlerAlreadyExist', handlerAlreadyExist ); 
		if(! handlerAlreadyExist){
			window.setTimeout(function(){
				// console.log($(searchKeywordElem).find('button'));	
				$(searchKeywordElem).find('button').click(function(){
					$('.'+µ.val('guid')+' .elfSpinner').show();
					hlp.load(cmp,evt,hlp);
					$(searchKeywordElem).closest('td').attr('data-eventhandler-inited' , 'false');
				});
				$(searchKeywordElem).closest('td').attr('data-eventhandler-inited' , 'true');
			} , 10);
		}
	})},
	
})