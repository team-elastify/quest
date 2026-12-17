/*
_________________________________________________________________________________________________________________________________

(c)2012-2017 elastify 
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

		(IF YOU ARE NO FRAMEWORK AUTHOR)

   </description>
    <require>
    </require>
	<changelog>
    	<v n="0.3.5"> added onShowCompletedClick															(2020-06-25, douici) </v>
    	<v n="0.3.4"> introduce ItemsShowLimitMoreCount														(2019-10-30, douici) </v>
    	<v n="0.3.3"> fixed the guid and added some features												(2019-07-18, douici) </v>
    	<v n="0.3.2"> removed the error when completedActivityDate is an empty value						(2019-07-12, douici) </v>
    	<v n="0.3.1"> get an error when completedActivityDate is an empty value								(2019-05-24, douici) </v>
    	<v n="0.3.0"> globalized the entire component, completed the header									(2019-04-26, heim) </v>
    	<v n="0.2.9"> hide compo until first callback completed by CSS. moved spinner insede root			(2019-02-23, heim) </v>
	    <v n="0.2.4"> introduced new attrs to remove LoadResult												(2019-01-10, douici) </v>
    	<v n="0.2.3"> fixed limit display, added "show more" handling										(2019-01-08, heim) </v>
    	<v n="0.2.2"> implemented customSubject on generateFollowUp()										(2018-12-21, douici) </v>
    	<v n="0.2.1"> implemented absolute/relative mode for TaskPostpone()									(2018-12-20, douici) </v>
    	<v n="0.2.0"> CSS-Outbleed error fixed by jailing all CSS using cssPrefix-technique					(2018-12-05, heim) </v>
    	<v n="0.1.4"> changed followup, close_complete and postpone											(2018-11-06, douici) </v>
    	<v n="0.1.3"> Refactored generateWhatChange and added statusChange									(2018-04-06, douici) </v>
    	<v n="0.1.2"> added New Task																		(2018-04-05, heim) </v>
    	<v n="0.1.1"> renamed from elfTaskOverview to elfLCXTaskManager, migrated from xe325				(2018-03-30, douici) </v>
        <v n="0.1.0"> created                                                                               (2017-11-13, heim) </v>
    </changelog>
</aura:componentHelper>
___________________________________________________________________________________________________________________________________

*/
/*global µµ*/
/*global $*/

({

	load : function(cmp, evt, hlp) { µµ(cmp,function(µ){
		// $('.elfSpinner.'+µ.val('guid')+'').show();
		µ.profiler.add('Load start');
		let ids = hlp.collectTaskIds(µ.val('guid'));
		console.log(µ.val('ItemsFilterKeywords'));
		µ.apex_es6('Load', { params : {
			// ItemsShowLimit 							: 100,
			ItemsShowCompleted 						: µ.val('ItemsShowCompleted'),
			ItemsShowAll 							: µ.val('ItemsShowAll'),
			ItemsShowLimit 							: µ.val('ItemsShowLimit'),
			ItemsFilterDate							: µ.val('ItemsFilterDate') || null,
			ItemsFilterOwner						: µ.val('ItemsFilterOwner'),
			ItemsFilterKeywords						: µ.val('ItemsFilterKeywords')
		}})
			.then(function(  result ) {
				console.log(' *** ('+µ.val('componentName')+') load() : result = ', result );
				// µ.val('LoadResult', result);
				µ.val('ItemsCount', result.ItemsCount);
				µ.val('ItemsOpen', result.ItemsOpen);
				µ.val('ItemsClosed', result.ItemsClosed);
				µ.val('ItemsTotalCount', result.ItemsTotalCount);
				µ.val('ItemsClosedCount', result.ItemsClosedCount);
				µ.val('ItemsOpenCount', result.ItemsOpenCount);
				hlp.renderData(cmp, evt, hlp);
				$('.'+µ.val('guid')+' .elfItemRow').each(function() {
					if( hlp.equalId(ids, $(this).attr('data-item-id')) ) {
						//console.log($(this).find('.elfItemId input'));
						$(this).find('.elfItemId input').prop('checked', true);
					}
				})
				let date = new Date();
				// µ.val('completedActivityDate', date.toISOString());
				date.setDate(date.getDate()+µ.val('defautFollowupOffsetDays'));
				µ.val('followupDate', date.toISOString());
				µ.val('postponeDate', date.toISOString());

				// µ.val('Labels', result.Labels);
				// µ.val('visibleComponent', true);
				µ.profiler.add('Load callback done.');
				
				hlp.tweakUI(cmp, evt, hlp);
			})
		;	
		
	
	})},
	

	setupEvents : function(cmp, evt, hlp) { µµ(cmp,function(µ){ 
		
		let $messageQueue = $('.forceVisualMessageQueue')[0]; 
		
		console.log($messageQueue);
		
		let MutationObserver = window.MutationObserver || window.WebKitMutationObserver;
		let observer          = new MutationObserver(function (mut, obs) {
			// console.log({ mutations: mut, observers: obs });
			
			console.log('activeEditForm', µ.val('activeEditForm'));
			
			if(µ.val('activeEditForm')) {
				hlp.onUpdateClick(cmp, evt, hlp);
				µ.val('activeEditForm', false);
				
				console.log('access');
			}
			
		});
		
		observer.observe($messageQueue, { childList: true, characterData: true, attributes: true, subtree: true });
		
		// observer.disconnect();	
		
	})},


	tweakUI : function(cmp, evt, hlp) { µµ(cmp,function(µ){ 
		
		let $layoutHeader = $('.'+µ.val('guid')+' .elfLCXLayoutHeader');
		let top$layoutHeader = Number($layoutHeader.css('top').replace('px',''));
		let height$layoutHeader = $layoutHeader.outerHeight();
		$('.'+µ.val('guid')+' .slds-table thead th').css('top', (top$layoutHeader+$layoutHeader.outerHeight()-5));
		
		$('.'+µ.val('guid')+' .elfItemRow input:checkbox').click(function(event) {
			
			$checked = $('.'+µ.val('guid')+' .elfItemRow input:checked');
			
			if(event.shiftKey && $checked.length > 1) {
				first$checked = $checked[0]; 
				last$checked = $checked[$checked.length-1];
				
				checkItem = false;
				
				for(let elm of $('.'+µ.val('guid')+' .elfItemRow input:checkbox')) {
					
					if($(elm).val() == $(first$checked).val()) {
						checkItem = true;
					}
					if(checkItem) {
						$(elm).prop('checked', true);
					}
					if($(elm).val() == $(last$checked).val()) {
						checkItem = false;
					}
				}
			}
		});
		
	})},

	renderData : function(cmp, evt, hlp) { µµ(cmp,function(µ){ 
		try {
			// let result									= µ.val('LoadResult');
			let ItemsOpen						= µ.val('ItemsOpen');
			let ItemsClosed						= µ.val('ItemsClosed');
			µ.profiler.add('Load callback');
			// result.OpportunityStages.push({MasterLabel:'Reset Filters',ApiName:'-'});
			let ItemsShowLimit 					= µ.val('ItemsShowLimit');
			let ShowItems						= [];
			let rowCount						= 0;
			console.log(' #### ItemsShowLimit', ItemsShowLimit ); 
			// µ.val('ItemsCount'					, result.Items.length );
			// let itemsOpen	= result.ItemsOpen;
			let items		= (ItemsOpen || new Array() ).concat(ItemsClosed || new Array() );
			// for(let i in result.Items ) { let item = result.Items[ i ];
			// for(let item of result.Items ) { 
			for(let item of items ) { 
				rowCount++;
				// if( rowCount <= ItemsShowLimit ) {
					item.___who			= item.Who  ? item.Who.Name  : ''; 
					item.___what		= item.What ? item.What.Name : ''; 
					// console.log('WHO', item.Who, item.What ); 				
					//µstring(item.elfTAFFBuildingType__c).substringBefore(' - ').s;
					ShowItems.push( item );
				// }
			}
			// console.log('Load :: result :: ',result);
			// console.log(' *** ('+µ.val('componentName')+') load() : result = ', result );
			
			try {
				µ.val('Items'	, ShowItems	);
				
			} catch (e) { console.error('cmp.set()', e );  }
			// $('lightning-output-field').unwrap();
			$('.'+µ.val('guid')).show();
			$('.'+µ.val('guid')+' .elfSpinner').hide();
			// $('.elfSpinner.'+µ.val('guid')+'').hide();
			$('.'+µ.val('guid')+' .elfHeaderMenu').show();
			// $('.elfRoot').slideDown();
			µ.profiler.add('Render Data done.');
		}catch(e){
			console.error(e);
		}
	})},

	
	equalId: function(ids, spefId) {
		for(let id of ids) {
			if(id == spefId) { return true; }
		}
		return false;
	},


	onUpdateClick		 		: function(cmp, evt, hlp) { µµ(cmp,function(µ){
		$('.'+µ.val('guid')+' .elfSpinner').show();
		// $('.elfSpinner.'+µ.val('guid')+'').show();
		hlp.load(cmp, evt, hlp);
	})},


	onNewTaskClick		 		: function(cmp, evt, hlp) { µµ(cmp,function(µ){
		// $('.elfSpinner.'+µ.val('guid')+'').show();
		// hlp.load(cmp, evt, hlp);
		// console.log('New Task', 123 ); 
	    var createRecordEvent = $A.get("e.force:createRecord");
	    createRecordEvent.setParams({
	        "entityApiName": "Task",
			"navigationLocation": "LOOKUP",
	        "panelOnDestroyCallback": (evt) => {
	        	// console.log(evt);
	        	hlp.onUpdateClick(cmp, evt, hlp);
	        }
	    });
	    createRecordEvent.fire();
	})},
	
	
	onEditClick		 		: function(cmp, evt, hlp) { µµ(cmp,function(µ){
		µ.val('activeEditForm', true);
		// $('.elfSpinner.'+µ.val('guid')+'').show();
		// hlp.load(cmp, evt, hlp);
		// console.log('New Task', $(evt.target).closest('.elfItemRow').data('item-id') ); 
	    var editRecordEvent = $A.get("e.force:editRecord");
	    editRecordEvent.setParams({
	        "recordId": $(evt.target).closest('.elfItemRow').data('item-id'),
			"navigationLocation": "LOOKUP",
	        "panelOnDestroyCallback": (evt) => {
	        	console.log('editClick', evt);
	        	hlp.onUpdateClick(cmp, evt, hlp);
	        }
	    });
	    editRecordEvent.fire();
	    
		// console.log('activeEditForm::onEdit', µ.val('activeEditForm'));

	})},

	onShowCompletedClick	: function(cmp, evt, hlp) { µµ(cmp,function(µ){
		// µ.val('ItemsFilterDate'				,'#FUTURE');
		// µ.val('ItemsFilterOwner'			,'My');
		µ.val('ItemsShowCompleted'			, !µ.val('ItemsShowCompleted'));
		$('.'+µ.val('guid')+' .elfTaskSearch').val('');
		// µ.val('ItemsShowLimit'				,100);
		$('.'+µ.val('guid')+' .elfSpinner').show();
		// $('.elfSpinner.'+µ.val('guid')+'').show();
		hlp.load(cmp, evt, hlp);
	})},

	onResetClick		 		: function(cmp, evt, hlp) { µµ(cmp,function(µ){
		µ.val('ItemsFilterDate'				,'#FUTURE');
		µ.val('ItemsFilterOwner'			,'My');
		µ.val('ItemsFilterKeywords'			,'');
		µ.val('ItemsShowCompleted'			,false);
		$('.'+µ.val('guid')+' .elfTaskSearch').val('');
		// µ.val('ItemsShowLimit'				,100);
		$('.'+µ.val('guid')+' .elfSpinner').show();
		// $('.elfSpinner.'+µ.val('guid')+'').show();
		hlp.load(cmp, evt, hlp);
	})},

	onShowMoreClick		 		: function(cmp, evt, hlp) { µµ(cmp,function(µ){
		$('.'+µ.val('guid')+' .elfSpinner').show();
		// $('.'+µ.val('guid')+' .elfSpinner').show();
		// $('.elfSpinner.'+µ.val('guid')+'').show();
		µ.val('ItemsShowLimit'				, µ.val('ItemsCount') + µ.val('ItemsShowLimitMoreCount') );
		$('.'+µ.val('guid')+' .elfSpinner').show();
		// $('.elfSpinner.'+µ.val('guid')+'').show();
		hlp.load(cmp, evt, hlp);
	})},

	onMenuActionClick			: function(cmp, evt, hlp) { µµ(cmp,function(µ){
		var value = evt.getParam("value");
		switch(value) { 
			case("close_complete") : hlp.generateCompleteActivityDate(cmp, evt, hlp); 		break; // done
			case("followup") 	   : hlp.generateFollowUp(cmp, evt, hlp);					break; // done
			case("postpone") 	   : hlp.generatePostpone(cmp, evt, hlp);					break; // done
			case("delegatetoUser") : hlp.generateUserDelegation(cmp, evt, hlp); 			break; // done
			case("delete") 		   : hlp.taskDelete(cmp, evt, hlp);							break; // done
			case("who_change")     : hlp.generateWhoChange(cmp, evt, hlp); 					break; // 
			case("what_change")    : hlp.generateWhatChange(cmp, evt, hlp);					break; // done
			case("status_change")  : hlp.generateStatusChange(cmp, evt, hlp);				break; // done
			case("select_all")     : hlp.selectTasks(cmp, evt, hlp, value);					break; // done
			case("select_invert")  : hlp.selectTasks(cmp, evt, hlp, value);					break; // done
			case("select_none")    : hlp.selectTasks(cmp, evt, hlp, value);					break; // done
		}
		
		µ.val('ItemsSelectedCount', $('.'+µ.val('guid')+' .elfItemRow input:checked').length);
	})},
	
	selectTasks : function(cmp, evt, hlp, mode) { µµ(cmp,function(µ){
		switch(mode) {
			case('select_all'):
				$('.'+µ.val('guid')+' .elfItemId input:checkbox').prop('checked', true);
				break;
			case('select_invert'): 
				$('.'+µ.val('guid')+' .elfItemId input:checkbox').each(function() {
					let state = $(this).prop('checked');
					if(state) {
						$(this).prop('checked', false);
					} else {
						$(this).prop('checked', true);
					}
				});
				break;
			case('select_none'): 
				$('.'+µ.val('guid')+' .elfItemId input:checkbox').prop('checked', false);
				break;
		}
		
	})},
	
	reloadWhoChangeCaterogyList	: function(cmp, evt, hlp) { µµ(cmp,function(µ){
		// console.log(µ.val('categoryWhoChange'));
		console.log(' *** ('+µ.val('componentName')+') reloadWhoChangeCaterogyList() : categoryWhoChange = ', µ.val('categoryWhoChange') );
		µ.apex_es6('LoadWhoFromCategory', {
			category : µ.val('categoryWhoChange')
		})
			.then(function(result) {
				// console.log(result);
				if($('.'+µ.val('guid')+' .elfWhoCategoryList select option').length) {
					$('.'+µ.val('guid')+' .elfWhoCategoryList select option').remove();	
				}
				$('.'+µ.val('guid')+' .elfWhoCategoryList select').append('<option value="" selected>-</option>')
				for(let categoryRow of result.CategoryRows) {
					$('.'+µ.val('guid')+' .elfWhoCategoryList select').append('<option value="'+categoryRow.Id+'">'+categoryRow.FirstName+' '+categoryRow.LastName+'</option>')
				}
			})
		;
	})},

	reloadWhatChangeCaterogyList: function(cmp, evt, hlp) { µµ(cmp,function(µ){
		// console.log(µ.val('categoryWhatChange'));
		µ.apex_es6('LoadWhatFromCategory', {
			category : µ.val('categoryWhatChange')
		})
			.then(function(result) {
				// console.log(result);
				if($('.'+µ.val('guid')+' .elfWhatCategoryList select option').length) {
					$('.'+µ.val('guid')+' .elfWhatCategoryList select option').remove();	
				}
				$('.'+µ.val('guid')+' .elfWhatCategoryList select').append('<option value="" selected>-</option>')
				for(let categoryRow of result.CategoryRows) {
					$('.'+µ.val('guid')+' .elfWhatCategoryList select').append('<option value="'+categoryRow.Id+'">'+categoryRow.Name+'</option>')
				}
			})
		;
	})},
	
	generateCompleteActivityDate: function(cmp, evt, hlp) { µµ(cmp,function(µ){
		cmp.find('elfModal').show();
		µ.val('stateAction', 'completeActivityDate');
	})},

	generateFollowUp			: function(cmp, evt, hlp) { µµ(cmp,function(µ){
		cmp.find('elfModal').show();
		let Ids = hlp.collectTaskIds(µ.val('guid'));
		let	Items = µ.val('Items');
		let selectedItems = []; 
		for(let item of Items) {
			for(let id of Ids) {
				if(item.Id == id) {
					selectedItems = [...selectedItems, item];
				}
			}
		}
		console.log();
		if(selectedItems.length == 1) {
			µ.val('followupOneSelectedTask', true);
			µ.val('followupOneSelectedTaskSubject', 'Follow-up: '+selectedItems[0].Subject);
		}
		µ.val('stateAction', 'followUp');
	})},
	
	generateWhatChange			: function(cmp, evt, hlp) { µµ(cmp,function(µ){
		cmp.find('elfModal').show();
		µ.val('stateAction', 'whatChange');
		µ.apex_es6('LoadRelatedTo', {})
			.then(function(result) {
				// console.log(result);
				if($('.'+µ.val('guid')+' .elfWhatCategories select option').length) {
					$('.'+µ.val('guid')+' .elfWhatCategories select option').remove();	
				}
				$('.'+µ.val('guid')+' .elfWhatCategories select').append('<option value="" selected>-</option>')
				for(let relatedTo of result.soRelatedTo) {
					$('.'+µ.val('guid')+' .elfWhatCategories select').append('<option value="'+relatedTo+'">'+result.labelRelatedTo[relatedTo]+'</option>')
				}
			})
		;
	})},
	
	generateWhoChange			: function(cmp, evt, hlp) { µµ(cmp,function(µ){
		cmp.find('elfModal').show();
		µ.val('stateAction', 'whoChange');
	})},
	
	generatePostpone			: function(cmp, evt, hlp) { µµ(cmp,function(µ){
		cmp.find('elfModal').show();
		µ.val('stateAction', 'postponeTask');
	})},
	
	generateUserDelegation		: function(cmp, evt, hlp) { µµ(cmp,function(µ){
		var Ids = hlp.collectTaskIds(µ.val('guid'));
		cmp.find('elfModal').show();
		µ.val('stateAction', 'delegateUser');
		µ.apex_es6('LoadUsers', {})
			.then(function(result) {
				// console.log(result);
				if($('.'+µ.val('guid')+' .elfDelegateUserSelect select option').length) {
					$('.'+µ.val('guid')+' .elfDelegateUserSelect select option').remove();	
				}
				$('.'+µ.val('guid')+' .elfDelegateUserSelect select').append('<option value="" selected>-</option>')
				for(let user of result.Users) {
					$('.'+µ.val('guid')+' .elfDelegateUserSelect select').append('<option value="'+user.Id+'">'+user.Name+'</option>')
				}
			})
		;
	})},
	
	generateStatusChange		: function(cmp, evt, hlp) { µµ(cmp,function(µ){
		var Ids = hlp.collectTaskIds(µ.val('guid'));
		cmp.find('elfModal').show();
		µ.val('stateAction', 'statusChange');
		µ.apex_es6('LoadStatuses', {})
			.then(function(result) {
				// console.log(result);
				if($('.'+µ.val('guid')+' .elfTaskStatusSelect select option').length) {
					$('.'+µ.val('guid')+' .elfTaskStatusSelect select option').remove();	
				}
				$('.'+µ.val('guid')+' .elfTaskStatusSelect select').append('<option value="" selected>-</option>')
				for(let status of result.PicklistStatus) {
					$('.'+µ.val('guid')+' .elfTaskStatusSelect select').append('<option value="'+status+'">'+status+'</option>')
				}
			})
		;
	})},
	
	taskDelete					: function(cmp, evt, hlp) { µµ(cmp,function(µ){
		var Ids = hlp.collectTaskIds(µ.val('guid'));
		µ.apex_es6('TaskDelete', {
			TaskIds : Ids
		})		
			.then(function(result){ 
				// console.log(result);
				$('.'+µ.val('guid')+' .elfSpinner').show();
				// $('.elfSpinner.'+µ.val('guid')+'').show();
				hlp.load(cmp, evt, hlp);
			})
		;
	})},
	
	taskFollowUp				: function(cmp, evt, hlp) { µµ(cmp,function(µ){
		var Ids = hlp.collectTaskIds(µ.val('guid'));
		µ.apex_es6('TaskFollowUp', {
			TaskIds : Ids,
			customSubject : µ.val('followupOneSelectedTaskSubject'), 
			selectedDate : µ.val('followupDate'), 
			otClose: µ.val('defaultFollowupOriginalTaskClosing')
		})
			.then(function (result) {
				// console.log(result);
				$('.'+µ.val('guid')+' .elfSpinner').show();
				// $('.elfSpinner.'+µ.val('guid')+'').show();
				cmp.find('elfModal').hide();
				µ.val('followupOneSelectedTask', false);
				µ.val('followupOneSelectedTaskSubject', '');
				hlp.load(cmp, evt, hlp);
			})
		;
	})},
	
	taskComplete				: function(cmp, evt, hlp) { µµ(cmp,function(µ){
		var Ids = hlp.collectTaskIds(µ.val('guid'));
		
		// console.log(µ.val('completedActivityDate'));
		// if(µ.val('completedActivityDate') == '') {
		// 	$('.elfErrorPanel').css('display','block');
		// 	$('.elfErrorPanel').append('<span>'+µ.val('Labels').elfLCXLabel_ErrorMarkCompleted+'</span>');
		// 	setTimeout(() => $('.elfErrorPanel').remove(), 4000);
		// 	return null;
		// }
		µ.apex_es6('TaskComplete', {
			TaskIds : Ids,
			selectedDate: µ.val('completedActivityDate')
		})
			.then(function (result) {
				// console.log(result);
				$('.'+µ.val('guid')+' .elfSpinner').show();
				// $('.elfSpinner.'+µ.val('guid')+'').show();
				cmp.find('elfModal').hide();
				hlp.load(cmp, evt, hlp);
			})
		;
	})}, 
	
	taskStatusChange			: function(cmp, evt, hlp) { µµ(cmp,function(µ){
		var Ids = hlp.collectTaskIds(µ.val('guid'));
		// console.log($('.elfTaskStatusSelect select :selected').val());
		µ.apex_es6('TaskStatusChange', {
			TaskIds : Ids,
			selectedStatus: $('.'+µ.val('guid')+' .elfTaskStatusSelect select :selected').val()
		})
			.then(function (result) {
				// console.log(result);
				$('.'+µ.val('guid')+' .elfSpinner').show();
				// $('.elfSpinner.'+µ.val('guid')+'').show();
				cmp.find('elfModal').hide();
				hlp.load(cmp, evt, hlp);
			})
		;
	})}, 
	
	taskPostpone				: function(cmp, evt, hlp) { µµ(cmp,function(µ){
		var Ids = hlp.collectTaskIds(µ.val('guid'));
		let selectedOffset = µ.val('postponeMode') == 'absolute' ?  µ.val('postponeDate') :  µ.val('postponeNumberDays');
		console.log(selectedOffset);
		µ.apex_es6('TaskPostpone', {
			TaskIds : Ids,
			selectedOffset : selectedOffset+'',
			postponeMode : µ.val('postponeMode')
		})
			.then(function (result) {
				// console.log(result);
				$('.'+µ.val('guid')+' .elfSpinner').show();
				// $('.elfSpinner.'+µ.val('guid')+'').show();
				cmp.find('elfModal').hide();
				hlp.load(cmp, evt, hlp);
			})
		;
	})},
	
	taskDelegateUser			: function(cmp, evt, hlp) { µµ(cmp,function(µ){
		var Ids = hlp.collectTaskIds(µ.val('guid'));
		// console.log($('.elfDelegateUserSelect select'));
		// console.log($('.elfDelegateUserSelect select :selected').val());
		µ.apex_es6('TaskDelegateUser', {
			TaskIds : Ids,
			selectedUser : $('.'+µ.val('guid')+' .elfDelegateUserSelect select :selected').val()
		})
			.then(function (result) {
				// console.log(result);
				$('.'+µ.val('guid')+' .elfSpinner').show();
				// $('.elfSpinner.'+µ.val('guid')+'').show();
				cmp.find('elfModal').hide();
				hlp.load(cmp, evt, hlp);
			})
		;
	})},
	
	taskWhoChange				: function(cmp, evt, hlp) { µµ(cmp,function(µ){
		var Ids = hlp.collectTaskIds(µ.val('guid'));
		// console.log($('.elfLBBLookup .slds-pill__label').text());
		// console.log(µ.val('categoryWhoChangeId'));
		// console.log(µ.val('categoryWhoChange'));
		if(µ.val('categoryWhoChange') === 'Lead') {
			let selectedTasks = []
			
			let whatSelectedTasks = []; 
			let nonWhatSelectedTasks = []; 
			for(let item of µ.val('Items')) {
				for(let id of Ids) {
					if(item.Id === id) selectedTasks = [ ...selectedTasks, item ];
				}
			}
			// console.log("selectedTasks",selectedTasks);
			for(let selectedTask of selectedTasks) {
				if(typeof selectedTask.WhatId == 'undefined') { nonWhatSelectedTasks = [...nonWhatSelectedTasks, selectedTask ]; } 
				else { whatSelectedTasks = [ ...whatSelectedTasks, selectedTask ]; }
			}
			// console.log("nonWhatSelectedTasks",nonWhatSelectedTasks);
			// console.log("whatSelectedTasks",whatSelectedTasks);
			
			let errorMessage = "";
			
			for(let whatSelectedTask of whatSelectedTasks) {
				errorMessage = errorMessage + whatSelectedTask.Id + " ";
			}
			errorMessage = errorMessage + " are related to other objects like accounts, opportunities, ...";
			
			if(errorMessage) {µ.val('allowCloseModal', true);}
			
			$('.'+µ.val('guid')+' .elfLCXModal').addClass('slds-modal__header_empty');
			$('.'+µ.val('guid')+' .elfErrorPanel').css('display','block');
			$('.'+µ.val('guid')+' .elfErrorPanel').append('<span>'+errorMessage+'</span>');
			
		}
		µ.apex_es6('TaskWhoChange', {
			TaskIds : Ids,
			whoId : µ.val('categoryWhoChangeId')
		})
			.then(function (result) {
				console.log(result);
				$('.elfSpinner.'+µ.val('guid')+'').show();
				cmp.find('elfModal').hide();
				hlp.load(cmp, evt, hlp);
			})
		;

	})},
	
	taskWhatChange				: function(cmp, evt, hlp) { µµ(cmp,function(µ){
		var Ids = hlp.collectTaskIds(µ.val('guid'));
		// console.log(µ.val('categoryWhatChangeId'));
		µ.apex_es6('TaskWhatChange', {
			TaskIds : Ids,
			whatId : µ.val('categoryWhatChangeId')
		})
			.then(function (result) {
				// console.log(result);
				$('.'+µ.val('guid')+' .elfSpinner').show();
				// $('.elfSpinner.'+µ.val('guid')+'').show();
				cmp.find('elfModal').hide();
				µ.val('categoryWhatChangeId', '');
				hlp.load(cmp, evt, hlp);
			})
		;
	})},
	
	processAction				: function(cmp, evt, hlp) { µµ(cmp,function(µ){
		switch(µ.val('stateAction')) {
			case('completeActivityDate') 	: hlp.taskComplete(cmp, evt, hlp); 		break;
			case('followUp') 				: hlp.taskFollowUp(cmp, evt, hlp); 		break;
			case('postponeTask') 			: hlp.taskPostpone(cmp, evt, hlp); 		break;
			case('delegateUser') 			: hlp.taskDelegateUser(cmp, evt, hlp); 	break;
			case('whoChange') 				: hlp.taskWhoChange(cmp, evt, hlp); 	break;
			case('whatChange') 				: hlp.taskWhatChange(cmp, evt, hlp); 	break;
			case('statusChange') 			: hlp.taskStatusChange(cmp, evt, hlp); 	break;
		}
	})},
	
	collectTaskIds				: function(guid) {
		var taskIds = [];
		$('.'+guid+' .elfItemId input:checked').each(function() {
			taskIds = [ ...taskIds, $(this).val() ];
		})
		return taskIds;
	},

	onFilterChange		 		: function(cmp, evt, hlp) { µµ(cmp,function(µ){
		µ.profiler.reset();
		$('.'+µ.val('guid')+' .elfSpinner').show();
		// $('.elfSpinner.'+µ.val('guid')+'').show();
		// console.log('DATE',  µ.val('OpportunityDateFilter') ); 
		hlp.load(cmp, evt, hlp);
	})},


	
})