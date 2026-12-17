public without sharing class elfProcess {
//_____________________________________________________________________________________________________________________________________
/*
* (c)2012-2017 elastify GmbH & Co. KG
* All rights reserved.
*
* THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS" AND
* ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES
* OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE DISCLAIMED. IN NO EVENT SHALL
* THE COPYRIGHT HOLDER OR CONTRIBUTORS BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL,
* EXEMPLARY, OR CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS
* OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY
* OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE)
* ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.


<class name="elfProcess" longname="elastify ProcessFramework Default Enitiy Classes">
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
		
		Here are typical standard features defined, which will be provided by elastify for any Org.
		The will be managed strictly Org independant, meaning UNDER NO CIRCUMSTANCER customer-specific
		stuff is allowed to reside here!
		This file will be overwritten on update and all local adjustments will get LOST.
		For customer-specific settings use elfProcessFramework_Settings.cls together with correspondig
		classes following the pattern elfProcess_ENTITY_NAME.cls 
	
	</description>
	<require>
	</require>
	<changelog>
		<v n="0.4.5"> fixed multi-currency conversion mechanism												(2020-12-10, douici) </v>
		<v n="0.4.4"> use the cache of exchangeRates from xt on mutli-currency handling						(2020-10-14, douici) </v>
		<v n="0.4.3"> added multi-currency handling on rollupSummary.rollupsExecute()						(2020-10-13, douici) </v>
		<v n="0.4.2"> cleanup  																				(2020-06-02, heim) </v>
		<v n="0.4.1"> fixed OwnerToAccountOwner()  															(2020-06-02, heim) </v>
		<v n="0.4.0"> extend OwnerToAccountOwner with a check on elfAccountOwnerInheritanceDisabled__c 		(2020-05-26, douici) </v>
		<v n="0.3.9"> fixed BUG in OwnerToAccountOwner so that new accounts are excluded					(2019-06-21, heim) </v>
		<v n="0.3.8"> patched rollupSummary from xe340 to the current elfProcess 							(2018-12-18, douici) </v>
		<v n="0.3.7"> converted UpdateAccountContactRelation(): use SObject instead AccountContactRelation	(2018-11-01, heim) </v>
		<v n="0.3.6"> fixed entity_Contact.UpdateAccountContactRelation() for insert-case					(2018-10-05, awad) </v>
		<v n="0.3.5"> overloaded getRelatedObjects() to distinct between old and new						(2018-08-24, heim) </v>
		<v n="0.3.4"> extended entity_Contact.UpdateAccountContactRelation()								(2018-08-24, heim) </v>
		<v n="0.3.3"> added entity_Contact.UpdateAccountContactRelation()									(2018-08-23, heim) </v>
		<v n="0.3.2"> added entity.getRelatedObjectsIds()													(2018-06-13, heim) </v>
		<v n="0.3.1"> improved execution counting (differ between invocation and executrion)				(2018-02-04, heim) </v>
		<v n="0.3.0"> optimized UID handling: query for NextUID only when needed							(2018-02-03, heim) </v>
		<v n="0.2.9"> fixed UID increment sort NULL LAST													(2018-01-25, heim) </v>
		<v n="0.2.8"> fixed UID to cover soft-deleted records, added ALL ROWS								(2018-01-25, heim) </v>
		<v n="0.2.7"> fixed UID increment (Too many query rows: 50001)										(2018-01-25, heim) </v>
		<v n="0.2.6"> cleanups																				(2017-07-26, heim) </v>
		<v n="0.2.5"> fixed getRelatedObjects() to work on isDelete											(2017-07-18, heim) </v>
		<v n="0.2.4"> added default Naming Contvention for Standard Opportunity								(2017-03-20, heim) </v>
		<v n="0.2.3"> added SetContactsOwnerToAccountOwnerExecuted to fix batch issues on 3i				(2017-03-17, heim) </v>
		<v n="0.2.2"> integrated UID Management																(2017-01-01, heim) </v>
		<v n="0.2.1"> renamed dispatcherAfter(), added dispatcherBefore(), added documentation for tc		(2017-01-01, heim) </v>
		<v n="0.2.0"> added feature to register custum rollups												(2016-12-19, heim) </v>
		<v n="0.1.6"> removed custom object entitiy definitions												(2016-12-19, heim) </v>
		<v n="0.1.5"> refactored naming of default methods (removed 'set'-prefix)							(2016-12-19, heim) </v>
		<v n="0.1.4"> added generic test for elfProcess_entity()											(2016-11-03, heim) </v>
		<v n="0.1.3"> added execution counters and triggerContext-class										(2016-07-13, heim) </v>
		<v n="0.1.2"> fixed UID generator to kick-in for updates (not only inserts)							(2016-07-06, heim) </v>
		<v n="0.1.1"> changed class elfProcess.entity from abstract to virtual								(2016-07-05, heim) </v>
		<v n="0.1.0"> start track																			(2016-06-29, heim) </v>
	</changelog>
</class>

_____________________________________________________________________________________________________________________________________*/

	private static Boolean 	entityAccount_SetContactsOwnerToAccountOwnerExecuted 	= false;
	
	private static Integer 	UID_START_DEFAULT 										= 10001;

	public interface IEntity { 
		void dispatcher();
	}	


	public static void log(elfProcess.triggerContext tc,  Object o) { 
		// elfProcess.triggerContext tc = this.triggerContext;
	    elfProcessFrameworkLib.sendStatusEmail(new Map<String,Object>{null=>null
	        , 'name'            => 'DEBUG'+'('+ tc.name+'|'+ tc.action+'|'+ tc.timing+')'
	        , 'status'          => 'INFO'
	        , 'body'            => ''
	        	+ xt.dump0(o)
	        	+ '\n\n\n\n'
	        	+ '____________________________________________________\n'
	        	+ 'elfProcess.triggerContext : \n'+
	        	+ '\n\n'
	        	+ xt.dump0( tc )
	    });
	}

	public static Map<String,rollupSummary[]> 	rollupSummariesByDetailObjects		= new Map<String,rollupSummary[]>();
	
	public virtual class entity {
		public  Integer						UIDStart				= UID_START_DEFAULT;
		public 	String 						name 															{ get; set; }

		public  Integer						invocations														{ get; set; } // counts timing 'after' AND 'before'
		public  Integer						invocationSuccesses												{ get; set; }

		public  Integer						executions														{ get; set; } // counts only 'after' ==> full executions
		public  Integer						executionSuccesses												{ get; set; }
		public  Boolean						isExecuted														{ get { return executions!=null&&executions>0 					? true : false; }  }
		public  Boolean						isExecutedSuccessfully											{ get { return executionSuccesses!=null&&executionSuccesses>0 	? true : false; }  }

		public  elfProcess.triggerContext   triggerContext 													{ get; set; }
		public 	rollup[]					rollups															{ get; set; }
		public 	rollupSummary[]				rollupSummaries													{ get; set; }
		
		public entity() {
			this.executions			 		=  0;	// need to start at -1 because we increment in advace
			this.executionSuccesses			=  0;
			this.invocations				=  0;
			this.invocationSuccesses		=  0;
			this.rollups					= new rollup[]{};
			this.rollupSummaries			= new rollupSummary[]{};
			this.init(); 							// do NOT use constructors. Use init() instead. Always go with the implicit default constructor
		}
		public virtual void 				init() {
		}
		public virtual void 				dispatcherBefore() {
			if(!trigger.isExecuting) return;
			elfProcess.triggerContext tc = this.triggerContext; 
			this.rollupSummaryDetailExecute( tc );
		}
		public virtual void 				dispatcher() { 			
			if(!trigger.isExecuting) return; 		// ONLY WORKS IN TRIGGER CONTEXT - use the real system.trigger here
			elfProcess.triggerContext tc = this.triggerContext; 
			this.UIDUpdate( tc );
		}
		public virtual void 				dispatcherAfter() { 	// will be executed by the framework after the dispatcher (and all it's overrrides have been executed)
			if(!trigger.isExecuting) return;
			elfProcess.triggerContext tc = this.triggerContext;
			this.rollupsExecute( tc );
			// xt.log( tc );
			// this.rollupSummaryMasterExecute( tc );
		}
		public virtual void 				tester() {
			xs.SObjectTest( this.name , new Map<String,Object>{null=>null
			  ,'Name' 			=> 'test'   
			});
		}

		public virtual void 				oldUIDUpdate( elfProcess.triggerContext tc ) {			// legacy. REMOVAL is causing deployment issues!!
			if((tc.isInsert || tc.isUpdate) && tc.isBefore ) {
			}
		}

		public virtual Integer 				UIDNextGet( elfProcess.triggerContext tc ) {
			Integer StartUID 			= this.UIDStart;
			// xt.logMail('UIDNextGet t='+tc.timing+' a='+tc.action+' es='+this.executions, new Object[]{ tc.newObjects }); // debugging
			// Integer NextUID = Integer.valueOf( database.query('select max(UIN__c) maxu from '+ this.name )[0].get('maxu') ); // 2018-01-24, heim: bug: Too many query rows: 50001
			Integer NextUID 			= StartUID;
			try {
				NextUID = Integer.valueOf( database.query('select UIN__c from '+ this.name + ' order by UIN__c DESC NULLS LAST LIMIT 1 ALL ROWS ' )[0].get('UIN__c') );
				NextUID++;
			} catch(Exception e) {}
			if(NextUID < StartUID || NextUID==null  ) { NextUID = StartUID; }
			return NextUID;		
		}

		public virtual void 				UIDUpdate( elfProcess.triggerContext tc ) {
			if((tc.isInsert || tc.isUpdate) && tc.isBefore ) {
				SObject[]  	triggerNew 			= tc.newObjects;
				Boolean 	itemsNeedHandling 	= false;											// indicates that one or more items need an UID. Helps to avoid an unnecessary query
				if( triggerNew==null || triggerNew.size()==0 ) return; 
				String objectType = xs.getType( triggerNew.get(0) );
				if( xs.fieldExists(objectType,'UID__c') && xs.fieldExists(objectType,'UIN__c') ) { 	// for object having the required fields, create UID if necessary
					for(SObject item : (List<SObject>) triggerNew) { 								// scan for blank UIDs
						if(item.get('UID__c')==null) { itemsNeedHandling=true; } 					// flag that handling is needed
					}
					if(itemsNeedHandling) {															// process only if there is at least one blank UID
						Integer NextUID = this.UIDNextGet( tc );
						for(SObject item : (List<SObject>) triggerNew) { 
							if(item.get('UID__c')==null) { item.put('UID__c', ''+NextUID); NextUID++; } 
						}
					}
				}
			}
		}

		public virtual Map<Id,SObject> 		getRelatedObjects(String referenceField, Boolean getNewObjects ) {
			if(this.triggerContext.isInsert && getNewObjects==false) return new Map<Id,SObject>(); 
			Set<Id> 			referenceIds	= new Set<Id>(); 
			String				referenceType	= xs.org.get(this.triggerContext.name).get( referenceField ).referenceType;
			SObject[]			items;
			if(false) { 
			} else if(getNewObjects==false) {
				items = this.triggerContext.oldObjects;
			} else if(getNewObjects==true) {
				items = this.triggerContext.newObjects;
			} else if(getNewObjects==null) {
				items = !(this.triggerContext.isDelete) ? this.triggerContext.newObjects : this.triggerContext.oldObjects;
			}	
			for(SObject item : items) { 
				if( item.get(referenceField) != null ) {
					referenceIds.add( (Id)item.get( referenceField ) ); 
				}
			}
			Map<Id,SObject> 	result			= new Map<Id,SObject>( Database.query( xs.soql(
				' select * from '+referenceType+' where Id in : referenceIds '
			)));
			return result;
		}
		public virtual Map<Id,SObject> 		getRelatedObjects(String referenceField) {
			return this.getRelatedObjects( referenceField , null );
/*
			Set<Id> 			referenceIds	= new Set<Id>(); 
			String				referenceType	= xs.org.get(this.name).get( referenceField ).referenceType;
			SObject[]			items 			= !(this.triggerContext.isDelete) ? this.triggerContext.newObjects : this.triggerContext.oldObjects;
			for(SObject item : items) { 
				if( item.get(referenceField) != null ) {
					referenceIds.add( (Id)item.get( referenceField ) ); 
				}
			}
			// xt.logMail('relObj',new Object[]{referenceIds,referenceType, items});			
			Map<Id,SObject> 	result			= new Map<Id,SObject>( Database.query( xs.soql(
				' select * from '+referenceType+' where Id in : referenceIds '
			)));
			return result;
*/
		}
		
		public virtual Set<Id> 				getRelatedObjectsIds(String referenceField) {
			Set<Id>				results			= new Set<Id>();
			Map<Id,SObject> 	relatedObjects 	= this.getRelatedObjects( referenceField );
			for(SObject o : relatedObjects.values()) {
				results.add( o.Id );
			}
			return results;
		}
		

		// public Map<Id,SObject> 		getChildObjects( String childRelationshipName ) {
		// }
		
		public virtual void 				rollupSummaryRegister(Map<String,Object> params) { 
								params						= xt.initParams(params);
			String 				MasterObjectName  			= (String) xt.initFrom( params, 'MasterObject'			, null );
			String 				MasterSummaryFieldName  	= (String) xt.initFrom( params, 'MasterSummaryField'	, null );
			String 				DetailObjectName			= (String) xt.initFrom( params, 'DetailObject'			, null );
			String 				DetailRollupFieldName		= (String) xt.initFrom( params, 'DetailRollupField'		, null );
			String 				DetailLookupFieldName		= (String) xt.initFrom( params, 'DetailLookupField'		, null );
			String 				StringRollupDelimiter		= (String) xt.initFrom( params, 'StringRollupDelimiter'	, ', ' );
			String  			Operation					= (String) xt.initFrom( params, 'Operation'				, 'sum' );
			rollupSummary r = new rollupSummary();
				r.MasterObjectName					= MasterObjectName;
				r.MasterSummaryFieldName			= MasterSummaryFieldName;
				r.DetailObjectName					= DetailObjectName;
				r.DetailRollupFieldName				= DetailRollupFieldName;
				r.DetailLookupFieldName				= DetailLookupFieldName;
				r.StringRollupDelimiter				= StringRollupDelimiter;
				r.Operation							= Operation;
			rollupSummaries.add( r );
				if( !rollupSummariesByDetailObjects.containsKey(r.DetailObjectName) ) 
					rollupSummariesByDetailObjects.put(r.DetailObjectName, new rollupSummary[]{}); 
				rollupSummariesByDetailObjects.get(r.DetailObjectName).add( r ); 
			// xt.log( this.triggerContext );
		}
		
		public virtual void 				rollupSummaryDetailExecute( elfProcess.triggerContext tc ) {
			if( (tc.isInsert || tc.isUpdate || tc.isDelete || tc.isUndelete) && tc.isAfter && rollupSummariesByDetailObjects.containsKey(tc.name) ) {
				Map<String,Set<Id>>		UpdateIdsByMasterObjectNames			= new Map<String,Set<Id>>();
				Map<Id,SObject> 		itemMap									= tc.newMap!=null ? tc.newMap : tc.oldMap;
			
				for( rollupSummary r : rollupSummariesByDetailObjects.get(tc.name) ) {
					if( !UpdateIdsByMasterObjectNames.containsKey( r.MasterObjectName ) )
						UpdateIdsByMasterObjectNames.put(r.MasterObjectName, new Set<Id>());
					for(Id itemId : itemMap.keySet()) {
						UpdateIdsByMasterObjectNames.get(r.MasterObjectName).add( (Id) itemMap.get(itemId).get(r.DetailLookupFieldName) );
					}
				}
				xt.log( 'UpdateIdsByMasterObjectNames', UpdateIdsByMasterObjectNames );
				SObject[]				updateRecords							= new SObject[]{};
				for( String mon : UpdateIdsByMasterObjectNames.keySet() ) {
					Set<Id> 	UpdateIds										= UpdateIdsByMasterObjectNames.get(mon);
					updateRecords.addAll( Database.query('select Id from '+mon+' where Id in :UpdateIds') );
				}
				update updateRecords;
				// xt.log( 'rollupSummariesByDetailObjects', rollupSummariesByDetailObjects );
			}
		}

		public virtual void 				rollupSummaryMasterExecute( elfProcess.TriggerContext tc ) {
			if((tc.isUpdate) && tc.isBefore && rollupSummaries.size() > 0) { 
				List<SObject> 	AllMasterObjects			= new List<SObject>();
				SObject[]		items						= tc.newObjects!=null? tc.newObjects : tc.oldObjects; 
				Set<Id>			MasterIds 					= tc.ids;
				String			itemType 					= xs.getSObjectType(items[0].Id);
				// Map<Id,SObject> itemsByIds					= new Map<Id,SObject>( items );
				
				Map<String,Set<String>> 	DetailLookupFieldNamesByDetailObjectNames 		= new Map<String,Set<String>>();
				Map<String,Set<String>> 	DetailRollupFieldNamesByDetailObjectNames 		= new Map<String,Set<String>>();
				Map<String,String> 			OperationsByMasterSummaryFieldNames 			= new Map<String,String>();
				Map<String,String> 			DetailRollupFieldNamesByMasterSummaryFieldNames = new Map<String,String>();
				Map<String,String> 			StringRollupDelimitersByMasterSummaryFieldNames = new Map<String,String>();
				
				for(rollupSummary r : rollupSummaries ) {
					
					if(elfProcessFramework.settings.logEnabled && elfProcessFramework.settings.logType=='system' ) {
						xt.log('LOG: rollupSummaryMasterExecute('+tc.name+')' , ''
							+('\nMasterObjectName: '		).rightPad(30,'.') + ' '+ r.MasterObjectName
							+('\nMasterSummaryFieldName: '	).rightPad(30,'.') + ' '+ r.MasterSummaryFieldName
							+('\nDetailObjectName:'			).rightPad(30,'.') + ' '+ r.DetailObjectName
							+('\nDetailRollupFieldName:'	).rightPad(30,'.') + ' '+ r.DetailRollupFieldName
							+('\nDetailLookupFieldName:'	).rightPad(30,'.') + ' '+ r.DetailLookupFieldName
							+('\nStringRollupDelimiter:'	).rightPad(30,'.') + ' '+ r.StringRollupDelimiter
							+('\nOperation:'				).rightPad(30,'.') + ' '+ r.Operation
						);
					}
					
					if( !DetailLookupFieldNamesByDetailObjectNames.containsKey(r.DetailObjectName) ) DetailLookupFieldNamesByDetailObjectNames.put(r.DetailObjectName, new Set<String>());
 																									 DetailLookupFieldNamesByDetailObjectNames.get(r.DetailObjectName).add(r.DetailLookupFieldName);
					
					if( !DetailRollupFieldNamesByDetailObjectNames.containsKey(r.DetailObjectName) ) DetailRollupFieldNamesByDetailObjectNames.put(r.DetailObjectName, new Set<String>());
					if( r.DetailRollupFieldName != null && r.DetailRollupFieldName != '') 			 DetailRollupFieldNamesByDetailObjectNames.get(r.DetailObjectName).add(r.DetailRollupFieldName);
					
					if( !OperationsByMasterSummaryFieldNames.containsKey(r.MasterSummaryFieldName) ) OperationsByMasterSummaryFieldNames.put(r.MasterSummaryFieldName, '');
 																									 OperationsByMasterSummaryFieldNames.put(r.MasterSummaryFieldName, r.Operation);
					
					if( !DetailRollupFieldNamesByMasterSummaryFieldNames.containsKey(r.MasterSummaryFieldName) ) DetailRollupFieldNamesByMasterSummaryFieldNames.put(r.MasterSummaryFieldName, '');
 																									 DetailRollupFieldNamesByMasterSummaryFieldNames.put(r.MasterSummaryFieldName, r.DetailRollupFieldName);
				
					if( !StringRollupDelimitersByMasterSummaryFieldNames.containsKey(r.MasterSummaryFieldName) ) StringRollupDelimitersByMasterSummaryFieldNames.put(r.MasterSummaryFieldName, '');
 																									 StringRollupDelimitersByMasterSummaryFieldNames.put(r.MasterSummaryFieldName, r.StringRollupDelimiter);
				}
				// xt.log( 'DetailLookupFieldNamesByDetailObjectNames', 		DetailLookupFieldNamesByDetailObjectNames 		);
				// xt.log( 'DetailRollupFieldNamesByDetailObjectNames', 		DetailRollupFieldNamesByDetailObjectNames 		);
				// xt.log( 'OperationsByMasterSummaryFieldNames',		 		OperationsByMasterSummaryFieldNames 			);
				// xt.log( 'DetailRollupFieldNamesByMasterSummaryFieldNames',	DetailRollupFieldNamesByMasterSummaryFieldNames );
				// xt.log( 'StringRollupDelimitersByMasterSummaryFieldNames',	StringRollupDelimitersByMasterSummaryFieldNames );
				
				for(String doname : DetailRollupFieldNamesByDetailObjectNames.keySet()) {
                    String rollupFields = xt.implode(', ', 			DetailRollupFieldNamesByDetailObjectNames.get(doname));
                    String lookupFields = xt.implode(', ', 			DetailLookupFieldNamesByDetailObjectNames.get(doname));
					String soql = ''
						+' select '
						+' '+(rollupFields != ''?+', '+rollupFields : '')
						+' '+lookupFields
						+' from '+doname
						+' where '+lookupFields+' in :MasterIds '
					;
					
					SObject[] 						records 							= Database.query(xs.soql(soql));
					Map<Id,SObject[]>				RecordsByIds						= new Map<Id,SObject[]>();
					
					for( String lfname :  DetailLookupFieldNamesByDetailObjectNames.get(doname) ) {
						for( SObject record : records ) {
							if( !RecordsByIds.containsKey((Id)record.get(lfname)) ) 	
								RecordsByIds.put( (Id)record.get(lfname), new SObject[]{} );
							RecordsByIds.get( (Id)record.get(lfname) ).add(record);
						}
					}
					// xt.log( 'RecordsByIds', 		RecordsByIds );
					for( SObject item : items ) {
						for( String msfname : OperationsByMasterSummaryFieldNames.keySet() ) {
							// xt.log('msfname', xs.org.get(itemType).get(msfname).type);
							if(RecordsByIds.get(item.Id) != null && RecordsByIds.get(item.Id).size() > 0) {
                                if(false) {
                                } else if ( xs.org.get(itemType).get(msfname).type == 'date' ) {
                                        Date DateStorage					= (Date)RecordsByIds.get(item.Id)[0].get(DetailRollupFieldNamesByMasterSummaryFieldNames.get(msfname));
                                        for( SObject record : RecordsByIds.get(item.Id) ) {
                                            Date PreValue					= (Date)record.get(DetailRollupFieldNamesByMasterSummaryFieldNames.get(msfname));
                                            if(false) {
                                            } else if (OperationsByMasterSummaryFieldNames.get(msfname) == 'max') {
                                                DateStorage 				= PreValue > DateStorage ? PreValue : DateStorage;
                                            } else if (OperationsByMasterSummaryFieldNames.get(msfname) == 'min') {
                                                DateStorage 				= PreValue < DateStorage ? PreValue : DateStorage;
                                            }
                                        }
                                        item.put( msfname, DateStorage );
                                } else if ( xs.org.get(itemType).get(msfname).type == 'string' ) {
                                    String[] StringStorage				= new String[]{}; 
                                    for( SObject record : RecordsByIds.get(item.Id) ) {
                                        StringStorage.add( (String)record.get(DetailRollupFieldNamesByMasterSummaryFieldNames.get(msfname)) );
                                    }
                                    item.put( msfname, xt.implode(StringRollupDelimitersByMasterSummaryFieldNames.get(msfname), StringStorage));
                                } else {
                                    Decimal MaxMinSumStorage 			= 0;
                                    Integer CountStorage 				= 0;
                                    for( SObject record : RecordsByIds.get(item.Id) ) {
                                        Decimal PreValue;
                                        if(false) {
                                        } else if (OperationsByMasterSummaryFieldNames.get(msfname) == 'count'	) {
                                            CountStorage++;
                                        } else if (OperationsByMasterSummaryFieldNames.get(msfname) == 'max'	) {
                                            PreValue 					= (Decimal)record.get(DetailRollupFieldNamesByMasterSummaryFieldNames.get(msfname));
                                            MaxMinSumStorage 			= PreValue > MaxMinSumStorage ? PreValue : MaxMinSumStorage;
                                        } else if (OperationsByMasterSummaryFieldNames.get(msfname) == 'sum'	) {
                                            MaxMinSumStorage 			+= (Decimal)record.get(DetailRollupFieldNamesByMasterSummaryFieldNames.get(msfname));
                                        } else if (OperationsByMasterSummaryFieldNames.get(msfname) == 'min'	) {
                                            PreValue 					= (Decimal)record.get(DetailRollupFieldNamesByMasterSummaryFieldNames.get(msfname));
                                            MaxMinSumStorage 			= PreValue < MaxMinSumStorage ? PreValue : MaxMinSumStorage;
                                        }
                                    }
                                    item.put( msfname, MaxMinSumStorage > 0 ? MaxMinSumStorage : CountStorage > 0 ? CountStorage : 0);
                                } 
                            }
						}
					}
					
					
				}
			}
		} 

		public virtual void 				rollupRegister(Map<String,Object> params) { params = xt.initParams(params);
			String 				MasterObjectName 			= (String) xt.initFrom( params, 'MasterObject'			, null );
			String 				MasterSummaryFieldName  	= (String) xt.initFrom( params, 'MasterSummaryField'	, null );
			String 				DetailObjectName			= (String) xt.initFrom( params, 'DetailObject'			, null );
			String 				DetailRollupFieldName		= (String) xt.initFrom( params, 'DetailRollupField'		, null );
			String 				DetailLookupFieldName		= (String) xt.initFrom( params, 'DetailLookupField'		, null );
			String  			Operation					= (String) xt.initFrom( params, 'Operation'				, 'sum' );
			rollup r = new rollup();
				r.MasterObjectName 					= MasterObjectName;
				r.MasterSummaryFieldName			= MasterSummaryFieldName;
				r.DetailObjectName					= DetailObjectName;
				r.DetailRollupFieldName				= DetailRollupFieldName;
				r.DetailLookupFieldName				= DetailLookupFieldName;
				r.Operation							= Operation;
			rollups.add( r );
		}
	
		private virtual Decimal convertPrice(String orgIsoCode, String buildingsiteIsoCode, String projectIsoCode, Decimal listPrice, Map<String,Decimal> exchangeRates ) {
			// Map<String,Decimal>			exchangeRates	= xt.currencyExchangeRates();
			if(orgIsoCode == buildingsiteIsoCode) {
				return buildingsiteIsoCode==projectIsoCode
					? listPrice
					: listPrice / exchangeRates.get( projectIsoCode );  				
			} else {
				return buildingsiteIsoCode==projectIsoCode
					? listPrice
					: ( listPrice / exchangeRates.get( projectIsoCode ) ) * exchangeRates.get( buildingsiteIsoCode );  				
			}
		}
	
		public virtual void 				rollupsExecute( elfProcess.TriggerContext tc ) {
			if((tc.isInsert || tc.isUpdate || tc.isDelete) && tc.isAfter ) { 
				Map<String , Decimal> CurrencyRatesByCurrencyIsoCodes		= xt.currencyExchangeRates();
			    String 				CorporateCurrency 						= xt.currencyGetCorporateIsoCode();

				List<SObject> AllMasterObjects	= new List<SObject>();
				for(rollup r : rollups ) {
			        // elfProcessFrameworkLib.sendStatusEmail(new Map<String,Object>{null=>null
			        //     , 'name'            => 'elfProcessFramework > dispatcherAfter' //+'('+ name+'|'+ action+'|'+ timing+') : '+e.getTypeName()
			        //     , 'status'          => '?'
			        //     , 'body'            => xt.dump0( tc )
			        // });
			        
					if(elfProcessFramework.settings.logEnabled && elfProcessFramework.settings.logType=='system' ) {
						xt.log('LOG: rollupsExecute('+tc.name+')' , ''
							+('\nMasterObjectName: '		).rightPad(30,'.') + ' '+ r.MasterObjectName
							+('\nMasterSummaryFieldName: '	).rightPad(30,'.') + ' '+ r.MasterSummaryFieldName
							+('\nDetailObjectName:'			).rightPad(30,'.') + ' '+ r.DetailObjectName
							+('\nDetailRollupFieldName:'	).rightPad(30,'.') + ' '+ r.DetailRollupFieldName
							+('\nDetailLookupFieldName:'	).rightPad(30,'.') + ' '+ r.DetailLookupFieldName
							+('\nOperation:'				).rightPad(30,'.') + ' '+ r.Operation
						);
					}
			        
			        
					if( r.Operation==null ) { 
						r.Operation 					= 'sum';
					}
					if( r.DetailRollupFieldName==null || r.DetailRollupFieldName=='') {
						r.Operation					= 'count';
					}
					List<SObject> 		triggerNew					= (tc.newObjects );
					List<SObject> 		triggerOld  				= (tc.oldObjects );
				 	Set<Id>				MasterIds 					= new Set<Id>();
				 	Map<Id,Decimal> 	SummaryNumberByMasterIds	= new Map<Id,Decimal>();
				 	Map<Id,String>  	SummaryStringByMasterIds	= new Map<Id,String>();
				 	Boolean 			MasterSummaryFieldIsNumber	= xs.isNumber(r.MasterObjectName, r.MasterSummaryFieldName);
				 	Boolean 			MasterSummaryFieldIsText 	= xs.isText(r.MasterObjectName, r.MasterSummaryFieldName);
				 	if(triggerNew!=null) for(SObject DetailObject : triggerNew) { 	// fetch all Ids for inserts and updates
				 		if(DetailObject.get(r.DetailLookupFieldName) != null) {
				 			MasterIds.add( (id) DetailObject.get(r.DetailLookupFieldName) );
				 		}
				 	}
				 	if(triggerOld!=null) for(SObject DetailObject : triggerOld) {	// fetch all Ids for delets
				 		if(DetailObject.get(r.DetailLookupFieldName) != null) {
				 			MasterIds.add( (id) DetailObject.get(r.DetailLookupFieldName) );
				 		}
				 	}
				 	List<SObject> DetailObjects = Database.query( ''              	// requery all the detail objects
				   		+'SELECT '
				            +'     Id '
				            +', CurrencyIsoCode'
				            +( r.DetailRollupFieldName!=null && r.DetailRollupFieldName!='' ? 
				            	+','+r.DetailRollupFieldName+' '
				            :'')
				            	+','+r.DetailLookupFieldName+' '
				   		+'FROM  '
					  		+r.DetailObjectName+' '
				    	+'WHERE '
				    	    +r.DetailLookupFieldName+' IN :MasterIds '
					);
					
					// xt.log( 'DetailObjects', DetailObjects );
					List<SObject> MasterObjects = Database.query( ''             // query all the master objects
				   		+'SELECT '
				            +'   Id '
				            +','+r.MasterSummaryFieldName+' '
				            +', CurrencyIsoCode '
				   		+'FROM  '
				    	    +r.MasterObjectName+' '
				    	+'WHERE '
				 			+'Id IN :MasterIds '
					);
					// xt.log( 'MasterObjects' , MasterObjects);
					Map<Id,SObject> MasterObjectsByIds = new Map<Id,SObject>(); 
					for(SObject MasterObject : MasterObjects) {
						MasterObjectsByIds.put(MasterObject.Id, MasterObject);
					}
					// xt.log( 'MasterObjectsByIds' , MasterObjectsByIds);
					for(SObject DetailObject : DetailObjects) {						// execute the summary and put results into a map
						Id 			CurrentId	 = (Id) DetailObject.get(r.DetailLookupFieldName);
						// Decimal		
						{if(false) { // switch
							} else if( MasterSummaryFieldIsNumber ) {				// case: Number
								Decimal CurrentValue		= r.DetailRollupFieldName!=null
									? (Decimal) DetailObject.get(r.DetailRollupFieldName) 
									: null
								;
								// Decimal PreValueInit		= r.DetailRollupFieldName!=null && 
								Decimal PreValue 			= SummaryNumberByMasterIds.containsKey(CurrentId) 
									? SummaryNumberByMasterIds.get( CurrentId ) 			
									: null
								;
								if(PreValue==null && ( r.Operation=='sum' || r.Operation=='count') ) 	PreValue = 0;
								if(PreValue==null && ( r.Operation=='max' || r.Operation=='min') ) 		PreValue = CurrentValue;

								if(r.Operation=='sum') 		{ 
									if( xs.org.get(r.DetailObjectName).get(r.DetailRollupFieldName).type == 'currency' ) {
										SummaryNumberByMasterIds.put( CurrentId , 
											(CurrentValue / CurrencyRatesByCurrencyIsoCodes.get((String)DetailObject.get('CurrencyIsoCode'))) + PreValue ); 
										
									} else {
										SummaryNumberByMasterIds.put( CurrentId , CurrentValue + PreValue ); 
									}
								}	
								if(r.Operation=='max') 		{ SummaryNumberByMasterIds.put( CurrentId , CurrentValue > PreValue ? CurrentValue : PreValue ); }	
								if(r.Operation=='min') 		{ SummaryNumberByMasterIds.put( CurrentId , CurrentValue < PreValue ? CurrentValue : PreValue ); }	
								if(r.Operation=='count') 	{ SummaryNumberByMasterIds.put( CurrentId , 1 			 + PreValue	); }	
							} else if( MasterSummaryFieldIsText ) {  				// case: String
								String PreValue 			= SummaryStringByMasterIds.containsKey(CurrentId) ? (String)  SummaryStringByMasterIds.get( CurrentId ) : '';
								SummaryStringByMasterIds.put( CurrentId ,(''
									+ PreValue
									+ ( PreValue != '' ? r.StringRollupDelimiter : '' )
									+ r.StringRollupPrefix
								    + String.valueOf( DetailObject.get(r.DetailRollupFieldName) )
								));
							}
						}
					}
					
					// xt.log( 'SummaryNumberByMasterIds' , SummaryNumberByMasterIds);
					
					for(SObject MasterObject : MasterObjects) {                  // write data from the map to the master list
						{if(false) { // switch
							} else if( MasterSummaryFieldIsNumber ) { // case Number
								if( SummaryNumberByMasterIds.containsKey((Id) MasterObject.get('Id')) ) {
									if( xs.org.get(r.MasterObjectName).get(r.MasterSummaryFieldName).type == 'currency' ) { 
										MasterObject.put(r.MasterSummaryFieldName, 
											SummaryNumberByMasterIds.get( (Id) MasterObject.get('Id') ) * CurrencyRatesByCurrencyIsoCodes.get((String)MasterObject.get('CurrencyIsoCode'))
										);
										
									} else {
										MasterObject.put(r.MasterSummaryFieldName, SummaryNumberByMasterIds.get( (Id) MasterObject.get('Id') ));
									}
								} else {
									MasterObject.put(r.MasterSummaryFieldName, 0);
								}
							} else if( MasterSummaryFieldIsText ) {  // case String
								if( SummaryStringByMasterIds.containsKey((Id) MasterObject.get('Id')) ) {
									MasterObject.put(r.MasterSummaryFieldName, SummaryStringByMasterIds.get( (Id) MasterObject.get('Id') ));
								} else {
									MasterObject.put(r.MasterSummaryFieldName, '');
								}
							}
						}
					}
					update MasterObjects;										 // upsert all the master objects
					// AllMasterObjects.addAll(MasterObjects);
				} // for()
				// update AllMasterObjects;
				// move the update DML here
			} // if
			// xt.logMail( xl.getAllLimitsText() );
		} // rollupsExecute

		
	}
	
	// class elfProcess.triggerContext 
	// Custom Trigger Context implementation inspired by system.trigger.
	// Goals are to circumvent the weakpoints in system.trigger 
	//  - all values can be changed. In system.trigger: most values are read-only
	//  - execution can be simulated (executed outside any real trigger context)
	//  - implementation is extensible: missing features can be added easily
	public virtual class triggerContext extends xt.InitBase {
		public String			name				{ get; set; }		// extra feature, not in system.trigger
		public Boolean 			isExecuting			{ get; set; }		// initialy equals to system.trigger but can be overridden to simulate trigger execution	
		public Boolean  		isSimulated			{ 					// extra feature, not in system.trigger. Use it to distinct real- vs. simulated-executions
													  get { return isExecuting && !trigger.isExecuting ? true : false; }
		} 
		public String			action 				{ get; set; }		// extra feature, not in system.trigger 
		public Boolean 			isInsert			{ get; set; }		// equals to system.trigger			
		public Boolean 			isUpdate			{ get; set; }		// equals to system.trigger			
		public Boolean 			isDelete			{ get; set; }		// equals to system.trigger			
		public Boolean 			isUndelete			{ get; set; }		// equals to system.trigger			
		public String   		timing				{ get; set; }		// extra feature, not in system.trigger
		public Boolean  		isBefore 			{ get; set; }		// equals to system.trigger
		public Boolean  		isAfter 			{ get; set; }		// equals to system.trigger
		public Integer  		size				{ get; set; }		// equals to system.trigger
		public Map<Id,SObject>	oldMap				{ get; set; }		// equals to system.trigger
		public Map<Id,SObject>	newMap				{ get; set; }		// equals to system.trigger
		public SObject[]		oldObjects			{ get; set; }		// CAUTION: trigger.old in system.trigger
		public SObject[]		newObjects			{ get; set; }		// CAUTION: trigger.new in system.trigger
		public Set<Id>			ids					{ get; set; }		// extra feature, not in system.trigger			

		public override void init() {
			super.init();
			isExecuting 							= xt.initDefault( trigger.isExecuting		, false);	
			name 									= null;													
			action									= null;													
			timing 									= null;													
			newMap									= trigger.newMap;										
			oldMap									= trigger.oldMap;										
			newObjects								= trigger.new;											
			oldObjects								= trigger.old;											
			isUndelete								= xt.initDefault( trigger.isUndelete 		, false);	
			isDelete								= xt.initDefault( trigger.isDelete			, false);	
			isInsert								= xt.initDefault( trigger.isInsert			, false);	
			isUpdate								= xt.initDefault( trigger.isUpdate			, false);	
			isBefore								= xt.initDefault( trigger.isBefore			, false);	
			isAfter									= xt.initDefault( trigger.isAfter			, false);	
			size									= xt.initDefault( trigger.size				, 0);		
			if(isUndelete)		 	action 			= 'undelete';											
			if(isInsert) 			action 			= 'insert';												
			if(isUpdate) 			action 			= 'update';												
			if(isDelete) 			action 			= 'delete';												
			if(isBefore) 			timing 			= 'before';												
			if(isAfter) 			timing 			= 'after';												
			initName();																						 	
			initIds();																						
		}
		private virtual void initName() {
			if(isInsert||isUpdate||isUndelete) name = xs.getType( newObjects[0] );
			if(isDelete ) 					   name	= xs.getType( oldObjects[0] );
		}
		private virtual Set<Id> initIds() {
			Set<Id> result 	= new Set<Id>(); 
			if( isUpdate || (isInsert && isAfter) || (isUndelete && isAfter) ) 	result = newMap.keyset();
			if( isDelete )								 						result = oldMap.keyset();
			this.ids 		= result;
			return result;
		}
	}

	public static triggerContext triggerContextCreate(Map<String,Object> params) { params = xt.initParams(params);
		triggerContext 	tc 							= new triggerContext();
			tc.name 								= (String) 			xt.initFrom( params, 'name'			, tc.name );
			tc.action 								= (String) 			xt.initFrom( params, 'action' 		, xt.initDefault(tc.action,'update'));
			tc.timing 								= (String) 			xt.initFrom( params, 'timing'		, xt.initDefault(tc.timing,'before'));
			tc.newObjects							= (SObject[]) 		xt.initFrom( params, 'newObjects'	, tc.newObjects );
			tc.oldObjects							= (SObject[]) 		xt.initFrom( params, 'oldObjects'	, tc.oldObjects );
			tc.newMap								= (Map<Id,SObject>)	xt.initFrom( params, 'newMap'		, tc.newMap );
			tc.oldMap								= (Map<Id,SObject>)	xt.initFrom( params, 'oldMap'		, tc.oldMap );
			tc.isExecuting							= (Boolean)			xt.initFrom( params, 'isExecuting'	, true );
		if(tc.name!=null && xs.SObjectExists(tc.name) && tc.newObjects==null && tc.newMap==null && tc.oldObjects==null && tc.oldMap==null ) {
			tc.newObjects = Database.query(xs.soql('select * from '+tc.name+' limit 1 '));
		}
		if(tc.newObjects!=null && tc.newMap==null){
			try { tc.newMap 						= new Map<Id,SObject>( tc.newObjects );	} catch(Exception e) {}
		}
		if(tc.oldObjects!=null && tc.oldMap==null){
			try { tc.oldMap 						= new Map<Id,SObject>( tc.oldObjects );	} catch(Exception e) {}
		}
		if(tc.newMap!=null && tc.newObjects==null){
			tc.newObjects = tc.newMap.values();
		}
		if(tc.oldMap!=null && tc.oldObjects==null){
			tc.oldObjects = tc.oldMap.values();
		}
		if( tc.action!=null ) {
			tc.isUpdate=false; tc.isInsert=false; tc.isDelete=false; tc.isUndelete=false;
			if(tc.action=='insert')	tc.isInsert 	= true;	
			if(tc.action=='update')	tc.isUpdate 	= true;	
			if(tc.action=='delete')	tc.isDelete 	= true;	
			if(tc.action=='undelete')  tc.isUndelete = true;	
		}
		if( tc.timing!=null ) {
			tc.isBefore=false; tc.isAfter=false;
			if(tc.timing=='before')  	tc.isBefore = true;	
			if(tc.timing=='after')  	tc.isAfter 	= true;	
		}	
		tc.initName();
		return tc;
	}

	public virtual  class rollup {
		public String 			MasterObjectName 			= null;
		public String 			MasterSummaryFieldName		= null;
		public String 			DetailObjectName 			= null;
		public String 			DetailRollupFieldName 		= null;
		public String 			DetailLookupFieldName 		= null;
		public String 			Operation					= null; // can be 'sum', 'count'

		public String 			StringRollupDelimiter   	= ', ';
		public String 			StringRollupPrefix			= '';

		public List<SObject> 	triggerNew 					= null; // here the fake test data will be injected
		public List<SObject> 	triggerOld  				= null; // here too
	}

	public virtual  class rollupSummary {
		public String 			MasterObjectName 			= null;
		public String 			MasterSummaryFieldName		= null;
		public String 			DetailObjectName 			= null;
		public String 			DetailRollupFieldName 		= null;
		public String 			DetailLookupFieldName 		= null;
		public String 			Operation					= null; // can be 'sum', 'count'

		// public String 		StringRollupDelimiter   	= ', ';
		// public String 		StringRollupPrefix			= '';
		public String 			StringRollupDelimiter   	= null;
		public String 			StringRollupPrefix			= null;
		
		public String 			Filter						= null;

		//public List<SObject> 	triggerNew 					= null; // here the fake test data will be injected
		//public List<SObject> 	triggerOld  				= null; // here too
	}
	
	
	
	
	public virtual class entity_Contact extends entity {
		
		public virtual override void dispatcher() {
			if(!trigger.isExecuting) return;
			super.dispatcher();
		}
		
		public virtual void OwnerToAccountOwner() { 
		// Set Contact.Owner to Account.Owner 
		// Why this is so complicated? Reason: now Account.Owner populated by default in trigger-context
			if(!trigger.isExecuting && !elfProcessFramework.settings.enforceTest) return;
			if(entityAccount_SetContactsOwnerToAccountOwnerExecuted) return; // CAUTION: this is necessary because in Batch/Schedule-Mode the query returns obsolete data. 
			if((trigger.isInsert || trigger.isUpdate) && trigger.isBefore ) {
				Map<Id,Account> 	accByConIds		= new Map<Id,Account>(); // get Account map
				Set<Id>				accIds 			= new Set<Id>();
				for(Contact con : (List<Contact>) trigger.new) { if(con.AccountId!=null) accIds.add(con.AccountId);	}
				Map<Id,Account> 	accs 			= new Map<Id,Account>();
				try { accs = new Map<Id,Account>( [ select Id,Name,OwnerId from Account where Id in : accIds ] );}  catch(Exception e){}
				for(Contact con : (List<Contact>) trigger.new) {
					if(accs.get(con.AccountId)!=null) accByConIds.put(con.Id, accs.get(con.AccountId));
				}
			 // update the records	
				for(Contact con : (List<Contact>) trigger.new) {
					if(accByConIds.get(con.Id)!=null) {
						Id ownerId 					= con.OwnerId;
						if( xs.org.get('Contact').fieldExists('elfAccountOwnerInheritanceDisabled__c') ) {
							if(true 
								&& (Boolean)con.get('elfAccountOwnerInheritanceDisabled__c') != true
							) {
								con.OwnerId 		= accByConIds.get(con.Id).OwnerId; 			
							}
						} else {
							con.OwnerId 			= accByConIds.get(con.Id).OwnerId; 	
						}
					}
				}
			}	
		}
		
		public virtual void UpdateAccountContactRelation() { 
		// if Contact.Account is changed, we want to deactivate the previous AccountContactRelation and set its EndDate as today. 	
			elfProcess.triggerContext 				tc 					= this.triggerContext;
			if( (xs.org.get('AccountContactRelation')!=null) && (tc.isUpdate||tc.isInsert) && tc.isAfter ) {
			// PREPARATION
				String 								TaskStatusClosedName		= (String)(xs.query('select * from TaskStatus where IsClosed=true order by SortOrder')[0].get('ApiName'));
				Task[]								insertTasks					= new Task[]{};
				Set<Id> 							ContactIds 					= new Set<Id>( tc.ids );
				Map<Id,SObject>						relatedNewAccounts			= this.getRelatedObjects('AccountId');
				Map<Id,SObject>						relatedOldAccounts			= tc.isUpdate ? this.getRelatedObjects('AccountId',false) : relatedNewAccounts;
				Map<Id,SObject[]>					acrsByContactIds			= new Map<Id,SObject[]>{}; 				// 2018-11-01, heim: avoid to use AccountContactRelation as type, so that we can deploy this to Orgs having this feature not enabled!!
				SObject[]							acrs						= (SObject[])Database.query(xs.soql(''  // 2018-11-01, heim: avoid to use AccountContactRelation as type
					+' select * from AccountContactRelation where ContactId in : ContactIds '
				)); 
				for(SObject acr : acrs ){
					if( ! acrsByContactIds.keyset().contains( (Id)acr.get('ContactId') ) ) acrsByContactIds.put( (Id)acr.get('ContactId') , new SObject[]{} );
					acrsByContactIds.get( (Id)acr.get('ContactId') ).add( acr );
				}
// xt.logMail('debug',acrsByContactIds);				
			// 1. NEW CONTACTS
				if( tc.isInsert ) {
					for(Id ContactId : tc.newMap.keyset() ) {
						if(acrsByContactIds.get(ContactId)!=null) for( SObject acr : acrsByContactIds.get(ContactId) ) {
							if( acr.get('AccountId') == ((Contact)tc.newMap.get(ContactId)).AccountId ) {
								acr.put('StartDate'			, Date.today() );
								acr 						= UpdateAccountContactRelation_SetAcrRole( acr , (Contact)tc.newMap.get(ContactId) );
							}
						}						
					}
				}
			// 2. CONTACTS WITH CHANGED ACCOUNT (can only happen on update)
				if( tc.isUpdate ) {
					Set<Id>								AccountChangedContactIds 	= new Set<Id>( tc.ids );
					for(Id ContactId : tc.newMap.keyset() ) { // we reduce the list to contact where the Account really has been changed
						if( ((Contact)tc.oldMap.get(ContactId)).AccountId == ((Contact)tc.newMap.get(ContactId)).AccountId ) {
							AccountChangedContactIds.remove( ContactId );
						}
					}
					for(Id ContactId : AccountChangedContactIds ) {
						Contact 						newContact 					= ((Contact)tc.newMap.get(ContactId));
						Contact 						oldContact 					= ((Contact)tc.oldMap.get(ContactId));
						SObject[] 						acrsByContactId				= acrsByContactIds.get(ContactId);
						if(acrsByContactId != null){
							for( SObject acr : acrsByContactIds.get(ContactId) ) {
								if( acr.get('AccountId') == oldContact.AccountId ) {
									acr.put('IsActive'			, false );
									acr.put('EndDate'			, Date.today() );
									Task t = new Task(
										Subject					= ('▟➜'
											+' '+newContact.FirstName
											+' '+newContact.LastName+' has left "'+((Account)(relatedOldAccounts.get( oldContact.AccountId ))).Name+'"'
										).abbreviate(250)
									  , Status					= TaskStatusClosedName
									  , ActivityDate			= Date.today()
									  , WhoId					= newContact.Id
									  , WhatId					= oldContact.AccountId
									);
									insertTasks.add(t);
								}
								if( acr.get('AccountId') == newContact.AccountId ) {
									acr.put('IsActive'			, true );
									acr.put('StartDate'			, Date.today() );
									acr.put('EndDate'			, null );
									acr 						= UpdateAccountContactRelation_SetAcrRole( acr , newContact );
									Task t = new Task(
										Subject					= ('➜▟'
											+' '+newContact.FirstName+
											+' '+newContact.LastName+' has joined "'+((Account)(relatedNewAccounts.get( newContact.AccountId ))).Name+'"'
										).abbreviate(250)	
									  , Status					= TaskStatusClosedName
									  , ActivityDate			= Date.today()
									  , WhoId					= newContact.Id
									  , WhatId					= newContact.AccountId
									);
									insertTasks.add(t);
								}
							}
						}
					}
				}
			// 3. CHANGED ROLE 
				if( tc.isUpdate ) {
					for(Id ContactId : tc.newMap.keyset() ) {
						Contact 					newContact 					= ((Contact)tc.newMap.get(ContactId));
						Contact 					oldContact 					= ((Contact)tc.oldMap.get(ContactId));
						SObject[]					acrsByContactId				= acrsByContactIds.get(ContactId);
						if(acrsByContactId != null){
							for( SObject acr : acrsByContactId ) {
								try { // CAUTiON: field must be accessed via SObject and code must not fail, even if fields are missing
									if( true 
										&& acr.get('AccountId') 		== newContact.AccountId
										&& newContact.get('elfRole__c')	!= oldContact.get('elfRole__c')
									) {
										acr 						= UpdateAccountContactRelation_SetAcrRole( acr , (Contact)tc.newMap.get(ContactId) );
									}
								} catch(Exception e) {}
							}
						}
					}
				}
				
				// xt.logMail('UpdateAccountContactRelation::AfterUpdate', acrs);
			// FINALLY UPDATE acrs;	
				update acrs;
				insert insertTasks;
			}
		}
		
		public virtual SObject UpdateAccountContactRelation_SetAcrRole( SObject acr, Contact c ) { // 2018-11-01, heim: avoid to use AccountContactRelation as type, so that we can deploy this to Orgs having this feature not enabled!!
			try { 
			 // try to get the contacts role and use it for the new acr. 
			 // CAUTiON: field must be accessed via SObject and code must not fail, even if fields are missing 
			 //			 or Picklistvalues might not match								
				if( xs.fieldExists('Contact','elfRole__c') && xs.fieldExists('AccountContactRelation','elfRole__c') ) {
					acr.put( 'elfRole__c'	, c.get('elfRole__c') );
				}
			} catch(Exception e) {}	
			return acr;
		}


		public virtual override void tester() {
			xs.SObjectTest('Contact',new Map<String,Object>{null=>null
			  ,'LastName' 			=> 'test'  
			  ,'AccountId' 			=> ((Account)xs.SObjectTest('Account')).Id 
			});
			
		}
	}

	
	public virtual class entity_Account extends entity {
		public virtual void ContactsOwnerToAccountOwner() {
		// Set for all child-contacts Contact.Owner to Account.Owner 
			if(!trigger.isExecuting || trigger.new==null) return;
			// if((trigger.isInsert || trigger.isUpdate) && trigger.isBefore ) { // 2019-06-21, heim: does not make sense to update, since new accounts have no contacts. This is causing a BUG: private contacts (without account) will get wrongly updated. therfore disabled.
			if((trigger.isUpdate) && trigger.isBefore ) {						 // 2019-06-21, heim: only for update	
				Account[] 		newAccounts 			= (Account[])trigger.new;
				Account[] 		oldAccounts 			= (Account[])trigger.old;
				Map<Id,Account> accs = new Map<Id,Account>();
				for(Integer i=0; i < newAccounts.size(); i++) {
					Account accOld = oldAccounts!=null ? oldAccounts.get(i) : null;
					Account accNew = newAccounts.get(i);
					if( accOld==null || accOld.OwnerId!=accNew.OwnerId ) { // no trigger.old or owner has been changed
						accs.put( accNew.Id, accNew );					
					}
				}
				// as standard behaviour salforce skips contacts which are owner by others
				List<Contact> cons = [ select OwnerId, AccountId from Contact where AccountId in :accs.keyset() ];
				for(Contact con : cons) {
					con.OwnerId = accs.get(con.AccountId).OwnerId;
				}
				if(cons.size()>0) entityAccount_SetContactsOwnerToAccountOwnerExecuted = true;
				update cons;
			}
		}
		public virtual override void tester() {
			xs.SObjectTest('Account');
		}
	}
	
	
	public virtual class entity_User extends entity {
		
		public virtual override void init() {
			super.init();
			this.UIDStart 		= 201;
		}
		
		
		public virtual override void tester() {
			// if the following fails, you might have to adjust xs.SObjectTest() in order not to make an upsert but use insert and update instead, because User behaves shitty!! 
			xs.SObjectTest('User',new Map<String,Object>{null=>null
			  ,'Email' 												=> 'test123412341234@elastify.eu'
			  ,'IsActive'											=> false
			  ,'Alias'												=> 'TT'
			  ,'CommunityNickname'									=> 'test'
			  ,'UserName'											=> 'test123412341234@elastify.eu'
			  ,'LastName'											=> 'test'
			  ,'profileId'											=> elfProcessFrameworkLib.getAdminProfileId()
			  ,'EmailEncodingKey'									=> 'ISO-8859-1'
			  ,'EmailPreferencesAutoBcc'							=> true
			  ,'EmailPreferencesAutoBccStayInTouch'					=> false
			  ,'EmailPreferencesStayInTouchReminder'				=> false
			  ,'LanguageLocaleKey'							    	=> 'en_US'
			  ,'LocaleSidKey'										=> 'de_DE_EURO'
			  ,'TimeZoneSidKey'										=> 'Europe/Berlin'
			  ,'UserPermissionsCallCenterAutoLogin'					=> false
			  ,'UserPermissionsMarketingUser'						=> false
			  ,'UserPermissionsMobileUser'							=> false
			  ,'UserPermissionsOfflineUser'							=> false
			  ,'UserPermissionsSFContentUser'						=> false
			  ,'UserPreferencesApexPagesDeveloperMode'				=> false
			  ,'UserPreferencesDisableAllFeedsEmail'				=> false
			  ,'UserPreferencesDisableBookmarkEmail'				=> false
			  ,'UserPreferencesDisableChangeCommentEmail'			=> false
			  ,'UserPreferencesDisableFileShareNotificationsForApi'	=> false
			  ,'UserPreferencesDisableFollowersEmail'				=> false
			  ,'UserPreferencesDisableLaterCommentEmail'			=> false
			  ,'UserPreferencesDisableLikeEmail'					=> false
			  ,'UserPreferencesDisableMentionsPostEmail'			=> false
			  ,'UserPreferencesDisableMessageEmail'					=> false
			  ,'UserPreferencesDisableProfilePostEmail'				=> false
			  ,'UserPreferencesDisableSharePostEmail'				=> false
			  ,'UserPreferencesDisCommentAfterLikeEmail'			=> false
			  ,'UserPreferencesDisMentionsCommentEmail'				=> false
			  ,'UserPreferencesDisProfPostCommentEmail'				=> false
			  ,'UserPreferencesEnableAutoSubForFeeds'				=> false
			  ,'UserPreferencesEventRemindersCheckboxDefault'		=> false
			  ,'UserPreferencesHideCSNDesktopTask'					=> false
			  ,'UserPreferencesHideCSNGetChatterMobileTask'			=> false
			  ,'UserPreferencesOptOutOfTouch'						=> false
			  ,'UserPreferencesReminderSoundOff'					=> false
			  ,'UserPreferencesShowCityToExternalUsers'				=> false
			  ,'UserPreferencesShowCityToGuestUsers'				=> false
			  ,'UserPreferencesShowCountryToExternalUsers'			=> false
			  ,'UserPreferencesShowCountryToGuestUsers'				=> false
			  ,'UserPreferencesShowEmailToExternalUsers'			=> false
			  ,'UserPreferencesShowFaxToExternalUsers'				=> false
			  ,'UserPreferencesShowManagerToExternalUsers'			=> false
			  ,'UserPreferencesShowMobilePhoneToExternalUsers'		=> false
			  ,'UserPreferencesShowPostalCodeToExternalUsers'		=> false
			  ,'UserPreferencesShowPostalCodeToGuestUsers'			=> false
			  ,'UserPreferencesShowProfilePicToGuestUsers'			=> false
			  ,'UserPreferencesShowStateToExternalUsers'			=> false
			  ,'UserPreferencesShowStateToGuestUsers'				=> false
			  ,'UserPreferencesShowStreetAddressToExternalUsers'	=> false
			  ,'UserPreferencesShowTitleToExternalUsers'			=> false
			  ,'UserPreferencesShowTitleToGuestUsers'				=> false
			  ,'UserPreferencesShowWorkPhoneToExternalUsers'		=> false
			  ,'UserPreferencesTaskRemindersCheckboxDefault'		=> false
			  ,'UserPreferencesActivityRemindersPopup'				=> false
			  ,'UserPermissionsAvantgoUser'							=> false
			  ,''													=> false
			});			
		}		
	}
	
	
	public virtual class entity_Lead extends entity {
		public virtual override void tester() {
			xs.SObjectTest('Lead',new Map<String,Object>{null=>null
			  ,'LastName' 			=> 'test'  
			  ,'Company' 			=> 'test'  
			});
		}
	}
	
	
	public virtual class entity_Opportunity extends entity {

		public virtual override void dispatcher() {   
			elfProcess.triggerContext tc = this.triggerContext;
			if(!tc.isExecuting) return; 						
			super.dispatcher();
			NameToNamingConventionSet(		this.triggerContext );
		}

		public virtual override void tester() {
			xs.SObjectTest('Opportunity',new Map<String,Object>{null=>null
			  ,'StageName' 			=> 'test'  
			  ,'CloseDate' 			=> Date.today()  
			});
		}
		
		public virtual void NameToNamingConventionSet( elfProcess.triggerContext tc ) {
			if( (tc.isInsert || tc.isUpdate) && tc.isBefore) {
				Map<Id,SObject> 	accounts 	= this.getRelatedObjects('AccountId'); 
				for(SObject item : (SObject[]) tc.newObjects) {
					Account 		account  	= item.get('AccountId')!=null ? (Account) accounts.get( (Id)item.get('AccountId') ) : null;
					String			nameExtract	= NameToNamingConventionSet_NameExtract( (String)item.get('Name') );	
					item.put('Name'				, ''
						+ item.get('UID__c')
							+ ' ● '
						+(account!=null && account.get('Name') != null ? ''
							+ ((String)account.get('Name')).abbreviate(25) 
						:'???')
						+(nameExtract!=null ? ''
							+' ▶ '+nameExtract
						:'')	
					);	
				}
			}
		}
	
		public virtual String NameToNamingConventionSet_NameExtract(String name) {
			String result = null;
			if(name==null) return result;
			if(name.contains('▶')){
				name = name.substringAfter('▶');
			}
			result = name.trim().left(40);
			return result;
		}
	}

	public static void classTest() {
		entity[] es = new entity[]{
			 new entity_Account()
			,new entity_Contact()
			,new entity_User()
			// ,new entity_elfOpportunity()
			// ,new entity_elfLead()
		};
		for(entity e : es) {
			e.dispatcher();
			e.tester();
		}
	}
	

}




















////////////////////////////// old code collection




/*		
		public virtual void UpdateAccountContactRelation_OLD() { 
		// if Contact.Account is changed, we want to deactivate the previous AccountContactRelation and set its EndDate as today. 	
			elfProcess.triggerContext 				tc 					= this.triggerContext;
			if((tc.isUpdate||tc.isInsert) && tc.isAfter ) {
			// PREPARATION
				String 								TaskStatusClosedName		= (String)(xs.query('select * from TaskStatus where IsClosed=true order by SortOrder')[0].get('ApiName'));
				Task[]								insertTasks					= new Task[]{};
				Set<Id> 							ContactIds 					= new Set<Id>( tc.ids );
				Map<Id,SObject>						relatedNewAccounts			= this.getRelatedObjects('AccountId');
				Map<Id,SObject>						relatedOldAccounts			= tc.isUpdate ? this.getRelatedObjects('AccountId',false) : relatedNewAccounts;
				Map<Id,AccountContactRelation[]>	acrsByContactIds			= new Map<Id,AccountContactRelation[]>{};
				AccountContactRelation[]			acrs						= (AccountContactRelation[])Database.query(xs.soql(''
					+' select * from AccountContactRelation where ContactId in : ContactIds '
				)); 
				for(AccountContactRelation acr : acrs ){
					if( ! acrsByContactIds.keyset().contains( acr.ContactId ) ) acrsByContactIds.put( acr.ContactId , new AccountContactRelation[]{} );
					acrsByContactIds.get( acr.ContactId ).add( acr );
				}
// xt.logMail('debug',acrsByContactIds);				
			// 1. NEW CONTACTS
				if( tc.isInsert ) {
					for(Id ContactId : tc.newMap.keyset() ) {
						if(acrsByContactIds.get(ContactId)!=null) for( AccountContactRelation acr : acrsByContactIds.get(ContactId) ) {
							if( acr.AccountId == ((Contact)tc.newMap.get(ContactId)).AccountId ) {
								acr.StartDate				= Date.today();
								acr 						= UpdateAccountContactRelation_SetAcrRole( acr , (Contact)tc.newMap.get(ContactId) );
							}
						}						
					}
				}
			// 2. CONTACTS WITH CHANGED ACCOUNT (can only happen on update)
				if( tc.isUpdate ) {
					Set<Id>								AccountChangedContactIds 	= new Set<Id>( tc.ids );
					for(Id ContactId : tc.newMap.keyset() ) { // we reduce the list to contact where the Account really has been changed
						if( ((Contact)tc.oldMap.get(ContactId)).AccountId == ((Contact)tc.newMap.get(ContactId)).AccountId ) {
							AccountChangedContactIds.remove( ContactId );
						}
					}
					for(Id ContactId : AccountChangedContactIds ) {
						Contact 						newContact 					= ((Contact)tc.newMap.get(ContactId));
						Contact 						oldContact 					= ((Contact)tc.oldMap.get(ContactId));
						AccountContactRelation[] 		acrsByContactId				= acrsByContactIds.get(ContactId);
						if(acrsByContactId != null){
							for( AccountContactRelation acr : acrsByContactIds.get(ContactId) ) {
								if( acr.AccountId == oldContact.AccountId ) {
									acr.IsActive 				= false;
									acr.EndDate					= Date.today();
									Task t = new Task(
										Subject					= ('▟➜'
											+' '+newContact.FirstName
											+' '+newContact.LastName+' has left "'+((Account)(relatedOldAccounts.get( oldContact.AccountId ))).Name+'"'
										).abbreviate(250)
									  , Status					= TaskStatusClosedName
									  , ActivityDate			= Date.today()
									  , WhoId					= newContact.Id
									  , WhatId					= oldContact.AccountId
									);
									insertTasks.add(t);
								}
								if( acr.AccountId == newContact.AccountId ) {
									acr.IsActive				= true;
									acr.StartDate				= Date.today();
									acr.EndDate					= null;
									acr 						= UpdateAccountContactRelation_SetAcrRole( acr , newContact );
									Task t = new Task(
										Subject					= ('➜▟'
											+' '+newContact.FirstName+
											+' '+newContact.LastName+' has joined "'+((Account)(relatedNewAccounts.get( newContact.AccountId ))).Name+'"'
										).abbreviate(250)	
									  , Status					= TaskStatusClosedName
									  , ActivityDate			= Date.today()
									  , WhoId					= newContact.Id
									  , WhatId					= newContact.AccountId
									);
									insertTasks.add(t);
								}
							}
						}
					}
				}
			// 3. CHANGED ROLE 
				if( tc.isUpdate ) {
					for(Id ContactId : tc.newMap.keyset() ) {
						Contact 					newContact 					= ((Contact)tc.newMap.get(ContactId));
						Contact 					oldContact 					= ((Contact)tc.oldMap.get(ContactId));
						AccountContactRelation[]	acrsByContactId				= acrsByContactIds.get(ContactId);
						if(acrsByContactId != null){
							for( AccountContactRelation acr : acrsByContactId ) {
								try { // CAUTiON: field must be accessed via SObject and code must not fail, even if fields are missing
									if( true 
										&& acr.AccountId 				== newContact.AccountId
										&& newContact.get('elfRole__c')	!= oldContact.get('elfRole__c')
									) {
										acr 						= UpdateAccountContactRelation_SetAcrRole( acr , (Contact)tc.newMap.get(ContactId) );
									}
								} catch(Exception e) {}
							}
						}
					}
				}
			// FINALLY UPDATE acrs;	
				update acrs;
				insert insertTasks;
			}
		}
	
		public virtual AccountContactRelation UpdateAccountContactRelation_SetAcrRole_OLD( AccountContactRelation acr, Contact c ) {
			try { 
			 // try to get the contacts role and use it for the new acr. 
			 // CAUTiON: field must be accessed via SObject and code must not fail, even if fields are missing 
			 //			 or Picklistvalues might not match								
				if( xs.fieldExists('Contact','elfRole__c') && xs.fieldExists('AccountContactRelation','elfRole__c') ) {
					acr.put( 'elfRole__c'	, c.get('elfRole__c') );
				}
			} catch(Exception e) {}	
			return acr;
		}
*/





		// public virtual Integer 				UIDNextGet( elfProcess.triggerContext tc ) {
		// 	Integer StartUID 			= this.UIDStart;
		// 	// Integer NextUID = Integer.valueOf( database.query('select max(UIN__c) maxu from '+ this.name )[0].get('maxu') ); 2018-01-24, heim: bug: Too many query rows: 50001
		// 	Integer NextUID = Integer.valueOf( database.query('select UIN__c from '+ this.name + ' order by UIN__c DESC LIMIT 1 ' )[0].get('UIN__c') );
		// 	try{ NextUID++; } catch(Exception e){ xt.logMail('ERROR UID'); }
		// 	if(NextUID==null || NextUID < StartUID) NextUID = StartUID;
		// 	return NextUID;		
		// }

	// public virtual class entity_elfLead extends entity {
	// 	public virtual override void tester() {
	// 		xs.SObjectTest('elfLead__c');
	// 	}
	// }
	
	
	// public virtual class entity_elfOpportunity extends entity {
	// 	public virtual override void tester() {
	// 		xs.SObjectTest('elfOpportunity__c',new Map<String,Object>{null=>null
 // 			  ,'Account__c' 			=> ((Account)xs.SObjectTest('Account')).Id
	// 		});
	// 	}
	// }

	// public virtual class entity_elfProject extends entity {
	// 	public virtual override void tester() {
	// 		xs.SObjectTest('elfProject__c',new Map<String,Object>{null=>null
 // 			  ,'elfAccount__c' 			=> ((Account)xs.SObjectTest('Account')).Id
	// 		});
	// 	}
	// }