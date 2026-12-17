//_______________________________________________________________________________________________________________
/*
* (c)2012-2018 elastify GmbH & Co. KG
* All rights reserved.

<class name="" longname="">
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
    	<v n="0.3.5"> added ShowCompleted																	(2020-06-25, douici) </v>
    	<v n="0.3.4"> added ShowAll																			(2019-10-30, douici) </v>
    	<v n="0.3.3"> fixed the LoadUser to ignore the system and automated process users					(2019-07-12, douici) </v>
    	<v n="0.3.2"> completed task gets today as ActivityDate if selectedDate is null						(2019-07-12, douici) </v>
    	<v n="0.3.1"> pass down certain labels to front-end controller										(2019-05-24, douici) </v>
    	<v n="0.3.0"> completed the header																	(2019-04-26, heim) </v>
		<v n="0.2.3"> added ItemsCount, fixed limit-soql, closing no longer overrides ActivityDate			(2019-01-08, heim) </v>
		<v n="0.1.5"> implemented customSubject for TaskFollowUp()											(2018-12-21, douici) </v>
		<v n="0.1.4"> fixed ItemsFilterOwner for delegated tasks											(2018-12-21, douici) </v>
		<v n="0.1.3"> implemented absolute/relative mode for TaskPostpone()									(2018-12-20, douici) </v>
		<v n="0.1.2"> fixed bugs and implemented features													(2018-11-08, heim) </v>
		<v n="0.1.1"> renamed from elfTaskOverview to elfLCXTaskManager, migrated from xe325				(2018-03-29, heim) </v>
		<v n="0.1.0"> create																				(2017-11-13, heim) </v>
	</changelog>
</class>
*/
//_______________________________________________________________________________________________________________

public class elfLCXTaskManager { 
	
	@AuraEnabled public static Map<String,Object> Load(Map<String, object> params) { params = xt.initParams( params );
		Integer 			ItemsShowLimit					= Integer.valueOf(	xt.initFrom(params, 'ItemsShowLimit'				, 100)); 
		Boolean				ItemsShowCompleted				= (Boolean)(		xt.initFrom(params, 'ItemsShowCompleted'			, true)); 
		Boolean				ItemsShowAll					= (Boolean)(		xt.initFrom(params, 'ItemsShowAll'					, true)); 
		String 				ItemsFilterDate					= (String)(			xt.initFrom(params, 'ItemsFilterDate'				, null)); 
		String 				ItemsFilterOwner				= (String)(			xt.initFrom(params, 'ItemsFilterOwner'				, 'My')); // My / All
		String 				ItemsFilterKeywords				= (String)(			xt.initFrom(params, 'ItemsFilterKeywords'			, null)); 
		Id					currentUserId					= UserInfo.getUserId();
		String				soqlItemsTotal;
		String				soqlItems;
		String				soqlFilter;
		Map<String,Object> 	result;
		try {
			soqlFilter = ''
				+( ItemsFilterDate!=null ? ''
					+ ( ItemsFilterDate.startsWith('#') ? ''
							+ (ItemsFilterDate=='#FUTURE' ? ''
								+ ' and ( ActivityDate >= THIS_MONTH or IsClosed=false ) '	
							:'')
						: ''
							+' and ( ActivityDate = '+ItemsFilterDate+' ) '
					)
				:'')
				+( ItemsFilterOwner=='My' ? '' 
						+' and OwnerId = :currentUserId '
				  	: ItemsFilterOwner=='Delegated' ? ''
						+' and (OwnerId != :currentUserId and CreatedById = :currentUserId)'
				:'')
				+ ( ItemsFilterKeywords!= null ? ''
					+ ( ItemsFilterKeywords.contains(':') ? ''
							+ ( 'and ( '+ItemsFilterKeywords.substringBefore(':') + ' like \'%' + ( ItemsFilterKeywords.substringAfter(':') == '' ? '%' : ItemsFilterKeywords.substringAfter(':') ) + '%\' )')
						: '' 
							+ ( 'and ( Subject like \'%'+ItemsFilterKeywords+'%\' or What.Name like \'%'+ItemsFilterKeywords+'%\' or Who.Name like \'%'+ItemsFilterKeywords+'%\' )')
					)
				:'')
				+( ItemsShowCompleted ? '' 
					+ ' and IsClosed=true ' : '' 
						+ ' and ( IsClosed=false or LastModifiedDate=THIS_WEEK ) '
						+( !ItemsShowAll ? 'and IsClosed=false' : '') 				// pass to condition a param 'ShowAll' which is activatable from the Builder
				)
			;
			// xt.logMail(ItemsShowLimit);
			soqlItemsTotal = xs.soql(''
				+ ' select *, What.Name, Who.Name, Owner.Name from Task '
				+ ' where Id!=null '
					+ soqlFilter + ' '
				+ ' order by '
					+ ' IsClosed, ActivityDate ASC '
			);
			soqlItems = 
				+ soqlItemsTotal
				+ ' limit :ItemsShowLimit '
			;
			Integer			itemsTotalCount					= database.query( soqlItemsTotal ).size();
			SObject[]		items							= database.query( soqlItems );
			SObject[]		itemsClosed						= new SObject[]{};
			SObject[]		itemsOpen						= new SObject[]{};
			for(SObject item : items) {
				if((Boolean)item.get('IsClosed')) {
					itemsClosed.add( item );
				} else {
					itemsOpen.add( item );
				}
			}
			result = xt.denull( new Map<String,Object>{null=>null
				,'Items' 					=> items
				,'ItemsCount' 				=> items.size()
				,'ItemsOpen' 				=> itemsOpen
				,'ItemsOpenCount' 			=> itemsOpen.size()
				,'ItemsClosed' 				=> itemsClosed
				,'ItemsClosedCount'			=> itemsClosed.size()
				,'ItemsTotalCount'			=> itemsTotalCount
				,'Soql'						=> soqlItems
				// ,'Labels'					=> xt.denull(new Map<String,String>{null=>null
				// 	,'elfLCXLabel_ErrorMarkCompleted'	=>	Label.elfLCXLabel_ErrorMarkCompleted
				// })
			});
			// xt.logMail('RECEIVED',new Object[]{null
			// 	,'openCount = '				, itemsOpen.size()
			// 	,'closeCoun t= '			, itemsClosed.size()
			// 	,params,result,soqlItems,ItemsFilterDate
				
			// });
		} catch( Exception e) { xt.logMail('error',e); }
		return result;
	}
	
	@AuraEnabled public static void TaskDelete(Id[] TaskIds) {
		try {
			delete database.query('select Id from Task where Id in :TaskIds');
		} catch(Exception e) {
			xt.logMail(e);
		}
	}
	
	@AuraEnabled public static void TaskFollowUp(Id[] TaskIds, String customSubject, String selectedDate, Boolean otClose) {
		try {
			Task[] 	originalTasks	     	= database.query(xs.soql('select * from Task where Id in :TaskIds'));
			Task[] 	followUpTasks	     	= new Task[]{};
			String openApiName   	 	 	= (String)(database.query('select MasterLabel, ApiName from TaskStatus where IsDefault = true')[0]).get('MasterLabel');
			String completeApiName   	 	= (String)(database.query('select MasterLabel, ApiName from TaskStatus where IsClosed = true')[0]).get('MasterLabel');
			
			for(Task task : originalTasks) {
				Task tempTask 				= task.clone(false, false, false, false);
				tempTask.OwnerId 			= UserInfo.getUserId();
				if(customSubject != null && customSubject != '') {
					tempTask.Subject 		= customSubject;
				} else {
					tempTask.Subject 		= 'Follow up: '+task.Subject;
				}
				tempTask.ActivityDate 		= Date.valueOf(selectedDate);
				tempTask.Status 			= openApiName;
				followUpTasks.add(tempTask);
			}
			insert followUpTasks;	
			if(otClose) {
				for(Task task : originalTasks) { task.Status = completeApiName; }
				update originalTasks;
			}
		} catch(Exception e) {
			xt.logMail(e);	
		}
	}
	
	@AuraEnabled public static void TaskComplete(Id[] TaskIds, String selectedDate) {
		try {
			Task[] 	completeTasks	     	= database.query('select Status, ActivityDate from Task where Id in :TaskIds');
			String 	completeApiName   	 	= (String)(database.query('select MasterLabel, ApiName from TaskStatus where IsClosed = true')[0]).get('MasterLabel');
			for(Task task : completeTasks) {
				task.Status 				= completeApiName;
				task.ActivityDate		= selectedDate!=null && selectedDate!='' ? Date.valueOf(selectedDate) : Date.today();
			}
			update completeTasks;	
		} catch(Exception e) {
			xt.logMail(e);	
		}
	}

	@AuraEnabled public static void TaskStatusChange(Id[] TaskIds, String selectedStatus) {
		try {
			Task[] 	statusTasks	     		= database.query('select Status from Task where Id in :TaskIds');
			for(Task task : statusTasks) {
				task.Status 				= selectedStatus;
			}
			update statusTasks;	
		} catch(Exception e) {
			xt.logMail(e);	
		}
	}
	
	@AuraEnabled public static void TaskPostpone(Id[] TaskIds, String selectedOffset, String postponeMode) {
		Task[] 	postponeTasks	     		= new Task[]{};
		xt.log(postponeMode, selectedOffset);
		try {
			postponeTasks	     	 		= database.query('select Id, ActivityDate from Task where Id in :TaskIds');
			for(Task task : postponeTasks) {
				if(postponeMode == 'absolute') {
					task.ActivityDate 		= Date.valueOf(selectedOffset);
				} else {
					Date d 					= task.ActivityDate; 
					task.ActivityDate 		= d != null ? d.addDays(Integer.valueOf(selectedOffset)) : Date.today().addDays(Integer.valueOf(selectedOffset));
				}
			}
			update postponeTasks;
			
		} catch(Exception e) {
			xt.logMail(e);	
		}
	}
	
	@AuraEnabled public static void TaskDelegateUser(Id[] TaskIds, Id selectedUser) {
		Task[] 	delegateTasks	     		= new Task[]{};
		try {
			delegateTasks	     	 		= database.query('select Id, OwnerId from Task where Id in :TaskIds');
			xt.logMail(delegateTasks);
			for(Task task : delegateTasks) {
				task.OwnerId 				= selectedUser;
			}
			update delegateTasks;
		} catch(Exception e) {
			xt.logMail(e);	
		}
	}
	
	@AuraEnabled public static void TaskWhoChange(Id[] TaskIds, Id whoId) {
		Task[] 	whoChangeTasks	     		= new Task[]{};
		try {
			whoChangeTasks	     	 		= database.query('select Id, WhoId from Task where Id in :TaskIds');
			for(Task task : whoChangeTasks) {
				task.WhoId 					= whoId;
			}
			update whoChangeTasks;
		} catch(Exception e) {
			xt.logMail(e);	
		}
	}

	@AuraEnabled public static void TaskWhatChange(Id[] TaskIds, Id whatId) {
		Task[] 	whatChangeTasks	     		= new Task[]{};
		try {
			whatChangeTasks	     	 		= database.query('select Id, WhatId from Task where Id in :TaskIds');
			for(Task task : whatChangeTasks) {
				task.WhatId 				= whatId;
			}
			update whatChangeTasks;
		} catch(Exception e) {
			xt.logMail(e);	
		}
	}
	
	@AuraEnabled public static Map<String,Object> LoadUsers() {
		Map<String, Object> result;
		try {
			result = xt.denull(new Map<String, Object>{null=>null
				,'Users' 					=> xs.query('select Id, Name from User where IsActive = true and Name != \'Automated Process\' and Name != \'System\'')
			});
		} catch(Exception e) {
			xt.logMail(e);
		}
		return result; 
	}
	
	@AuraEnabled public static Map<String,Object> LoadStatuses() {
		Map<String, Object> result;
		try {
			result = xt.denull(new Map<String, Object>{null=>null
				,'PicklistStatus' 			=> xs.org.get('Task').get('Status').getPicklistValues()
			});
		} catch(Exception e) {
			xt.logMail(e);
		}
		return result; 
	}

	@AuraEnabled public static Map<String,Object> LoadRelatedTo() {
		Map<String, Object> result;
		try {
			List<String> relatedTos 		= xs.org.get('Task').get('WhatId').polymorphicReferenceTypes;
			List<String> usableRelatedTo 	= new List<String>();
			Map<String, String> usableRelatedToLabels = new Map<String, String>();
			for(String relatedTo : relatedTos) {
				if(xs.org.get(relatedTo).isQueryable) {
					usableRelatedTo.add(relatedTo);
					usableRelatedToLabels.put(relatedTo, xs.org.get(relatedTo).label);
				}
			}
			
			result = xt.denull(new Map<String, Object>{null=>null
				,'soRelatedTo' 				=> usableRelatedTo
				,'labelRelatedTo' 			=> usableRelatedToLabels
			});
		} catch(Exception e) {
			xt.logMail(e);
		}
		return result; 
	}
	
	// ONLY WORKS FOR CONTACT AND MISSING FOR LEADS
	@AuraEnabled public static Map<String,Object> LoadWhoFromCategory(String category) {
		Map<String, Object> result;
		try {
			result = xt.denull(new Map<String, Object>{null=>null
				,'CategoryRows' 			=> xs.query('select Id, FirstName, LastName from '+category)
			});
		} catch(Exception e) {
			xt.logMail(e);
		}
		return result; 
	}

	@AuraEnabled public static Map<String,Object> LoadWhatFromCategory(String category) {
		Map<String, Object> result;
		try {
			result = xt.denull(new Map<String, Object>{null=>null
				,'CategoryRows' 			=> xs.query('select Id, Name from '+category)
			});
		} catch(Exception e) {
			xt.logMail(e);
		}
		return result; 
	}
	

}