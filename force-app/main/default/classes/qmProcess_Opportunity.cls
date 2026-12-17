public virtual without sharing class qmProcess_Opportunity extends elfProcess.entity implements elfProcess.IEntity {
//_______________________________________________________________________________________________________________
/*
* (c)2012-2024 elastify GmbH & Co. KG
* All rights reserved.

<class>
	<description> Customer Process Dispatcher (Org-specific settings go here) </description>
	<changelog>
		<v n="2.0.1"> modified setProjectNumber																(2024-01-10, j.buerger) </v>
		<v n="2.0.0"> modified setSalesRegionNotification													(2024-11-01, wegener) </v>
		<v n="1.0.8"> added rollupRegister qmAmountLost__c													(2024-04-03, wegener) </v>
		<v n="1.0.7"> modified updateNoBid()																(2022-09-30, wegener) </v>
		<v n="1.0.6"> added updateNoBid()																	(2022-08-03, aji) </v>
		<v n="1.0.5"> added setSalesRegionNotification()													(2022-06-13, wegener) </v>
		<v n="1.0.4"> modified setProjectNumber(), added if statement for no projects						(2022-05-19, villalta) </v>
		<v n="1.0.3"> added setProjectNumber()																(2021-09-09, villalta) </v>
		<v n="1.0.2"> modified setStageQualification, added rollupRegister									(2021-09-07, wegener) </v>
		<v n="1.0.1"> added setStageQualification, added rollupRegister										(2021-08-11, villalta) </v>
		<v n="1.0.0"> start track																			(2021-08-09, villalta) </v>
	</changelog>
</class>
*/
//_______________________________________________________________________________________________________________

//_______________________________________________________________________________________________________________
// Dispatching and Member-Methods
//
// Besides dispatching, use this for behaviours which benefits from inheritance and subclassing
// Restict inline-dispatiching to a minimum. Refactor complex stuff into member or static-managers
// Use the tester()-method to provide test for dynamic execution (will be invoked automatically by the framework)
//_______________________________________________________________________________________________________________
	public static Boolean isFirstTime = true;


	public virtual override void init() {
		super.init();

		this.rollupRegister( new Map<String,Object>{ null=>null
			,'MasterObject' 				=> 'qmProject__c'
			,'MasterSummaryField'			=> 'qmAmount__c'
			,'DetailObject' 				=> 'Opportunity'
			,'DetailRollupField' 			=> 'Amount'
			,'DetailLookupField' 			=> 'qmProject__c'
			,'Operation'					=> 'sum' 
		});
		this.rollupRegister( new Map<String,Object>{ null=>null
			,'MasterObject' 				=> 'qmProject__c'
			,'MasterSummaryField'			=> 'qmAmountOpen__c'
			,'DetailObject' 				=> 'Opportunity'
			,'DetailRollupField' 			=> 'qmAmountOpen__c'
			,'DetailLookupField' 			=> 'qmProject__c'
			,'Operation'					=> 'sum' 
		});
		this.rollupRegister( new Map<String,Object>{ null=>null
			,'MasterObject' 				=> 'qmProject__c'
			,'MasterSummaryField'			=> 'qmAmountWon__c'
			,'DetailObject' 				=> 'Opportunity'
			,'DetailRollupField' 			=> 'qmAmountWon__c'
			,'DetailLookupField' 			=> 'qmProject__c'
			,'Operation'					=> 'sum' 
		});
		this.rollupRegister( new Map<String,Object>{ null=>null
			,'MasterObject' 				=> 'qmProject__c'
			,'MasterSummaryField'			=> 'qmAmountLost__c'
			,'DetailObject' 				=> 'Opportunity'
			,'DetailRollupField' 			=> 'qmAmountLost__c'
			,'DetailLookupField' 			=> 'qmProject__c'
			,'Operation'					=> 'sum' 
		});

		this.rollupRegister( new Map<String,Object>{ null=>null
			,'MasterObject' 				=> 'qmProject__c'
			,'MasterSummaryField'			=> 'qmAmountWithoutIntercompany__c'
			,'DetailObject' 				=> 'Opportunity'
			,'DetailRollupField' 			=> 'qmAmountWithoutIntercompany__c'
			,'DetailLookupField' 			=> 'qmProject__c'
			,'Operation'					=> 'sum' 
		});


		// this.rollupRegister( new Map<String,Object>{ null=>null
		// 	,'MasterObject' 				=> 'elfBCProject__c'
		// 	,'MasterSummaryField'			=> 'gbProjectCampaignMemberCount__c'
		// 	,'DetailObject' 				=> 'gbProjectCampaignMember__c'
		// 	,'DetailRollupField' 			=> null
		// 	,'DetailLookupField' 			=> 'gbProject__c'
		// 	,'Operation'					=> 'count' // can be 'sum', 'count'
		// });

	}


	public virtual override void dispatcher() {
		elfProcess.triggerContext tc = this.triggerContext;
		if(!tc.isExecuting) return; 						
		//... stuff before standard behaviour
		super.dispatcher();
		//... stuff after standard behaviour
		updateNoBid(tc);
		setStageQualification(tc);
		setProjectNumber(tc);
		setSalesRegionNotification(tc);
	}
	
	public virtual override void tester() {
		super.tester();	
	}



	public virtual void updateNoBid(elfProcess.triggerContext tc) {
		if((tc.isInsert || tc.isUpdate) && tc.isBefore) {
			Opportunity[] newOpportunities = (Opportunity[])tc.newObjects;
			Opportunity[] oldOpportunities = (Opportunity[])tc.oldObjects;
			if(tc.isInsert) {
				oldOpportunities = new Opportunity[]{};
				for (Integer l=0 ; l<newOpportunities.size() ; l++) {
					oldOpportunities.add(new Opportunity());
				}
			}
			// xt.logMail('updateNoBid oldOpportunities',oldOpportunities);
			Integer i = 0;

			for( Opportunity opp : newOpportunities ) {
				if(  true
				  && opp.StageName == 'Closed - No bid'
				  && opp.StageName != oldOpportunities[i].StageName
				  ) {
				  	opp.Bid_Approval_board__c = 'Decision: No bid';
			  	}
				i++;
			}
		}
	}

	
	// public virtual void updateNoBidOLD(elfProcess.triggerContext tc) {
	// 	if((tc.isInsert || tc.isUpdate) && tc.isBefore) {
	// 		Map<Id,Opportunity> newOpportunities = (Map<Id,Opportunity>) tc.newMap;
	// 		Map<Id,Opportunity> oldOpportunities = (Map<Id,Opportunity>) tc.oldMap;
	// 		if(tc.isInsert) {
	// 			oldOpportunities = new Map<Id,Opportunity>();
	// 			for(Id oppId : newOpportunities.keySet()) {
	// 				oldOpportunities.put(oppId, newOpportunities.get(oppId));
	// 			}
	// 		}
	// 		for(Id oppId : newOpportunities.keySet() ) {
	// 			Opportunity newOpportunity	= newOpportunities.get(oppId); 
	// 			Opportunity oldOpportunity	= oldOpportunities.get(oppId);
	// 			if( true
	// 				&& newOpportunity.StageName == 'Closed - No bid' 
	// 				&& newOpportunity.StageName != oldOpportunity.StageName 
	// 			) {
	// 				newOpportunity.Bid_Approval_board__c = 'Decision: No bid';
	// 			}
	// 		}
	// 	}
	// }


	public virtual void setStageQualification(elfProcess.triggerContext tc) {
		if((tc.isInsert || tc.isUpdate) && tc.isBefore) {
			Opportunity[] newOpportunities = (Opportunity[])tc.newObjects;
			Opportunity[] oldOpportunities = (Opportunity[])tc.oldObjects;
			if(tc.isInsert) {
				oldOpportunities = new Opportunity[]{};
				for (Integer l=0 ; l<newOpportunities.size() ; l++) {
					oldOpportunities.add(new Opportunity());
				}
			}
			// xt.logMail('setStageQualificationNEW oldOpportunities',oldOpportunities);
			Integer i = 0;

			for( Opportunity opp : newOpportunities ) {

				if(  true
				  && opp.StageName == 'Qualification'
				  && opp.StageName != oldOpportunities[i].StageName
				  && opp.qmStageQualificationDate__c == null
				  ) {
				  	// opp.qmStageQualificationDate__c	= DateTime.now();
				  	opp.qmStageQualificationDate__c	= Date.today();
			  	}
				i++;
			}
		}
	}


	public virtual void setSalesRegionNotification (elfProcess.triggerContext tc) {
		if((tc.isInsert || tc.isUpdate) && tc.isBefore ) {
 			Opportunity[]		newOpportunities	= (Opportunity[])tc.newObjects;
			Map<Id,SObject> 	accounts 			= this.getRelatedObjects('AccountId');

 			for(Opportunity opp : newOpportunities) {
 				if( true
					&& opp.qmRecordTypeAPIName__c == 'Qvest_Core'
 					&& opp.AccountId != null
 					) {
 					opp.qmSalesRegionNotification__c = ((Account)accounts.get(opp.AccountId)).qmSalesRegionNotification__c;
 				}
 			}
		}
	}


	public virtual void setProjectNumber (elfProcess.triggerContext tc) {
		if( !isFirstTime ){ return; }
		if( ! ((tc.isInsert || tc.isUpdate) && tc.isBefore) ){ return; }
 			
		Opportunity[]		opportunities		= (Opportunity[])tc.newObjects;
		Map<Id,SObject> 	projects 			= this.getRelatedObjects('qmProject__c');
		Set<qmProject__c>	updateProjects		= new Set<qmProject__c>();
		List<qmProject__c>	updateProjectsList	= new List<qmProject__c>();
		

		for(Opportunity opp : opportunities) {
			if(opp.qmProjectNumber__c == null) { continue; }
			if(projects.size() == 0) { continue; }
				
			qmProject__c	project			= (qmProject__c) projects.get( opp.qmProject__c );
			if(project.qmProjectNumber__c == null) {
				project.qmProjectNumber__c		= opp.qmProjectNumber__c;
				updateProjects.add(project);
			} else {
				opp.qmProjectNumber__c			= project.qmProjectNumber__c;
			}
		}
		

		qmProcess_Opportunity.isFirstTime=false;
		qmProcess_qmProject.isFirstTime=false;
		if(updateProjects.size()>0){
			updateProjectsList.addAll(updateProjects); // Convert to List, as iterations (e.g. in update DML) are not permitted on Sets
			update updateProjectsList;
		}
	}


// xt.log('>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>', updateProjectsList);
// Method

// after trigger
// Map<Id,SObject> projects = this.getRelatedObjects('qmProject__c');
// List / Set projectupdated

// loop Opps
//		aktuell project add zu liste projectupdated
// update projectupdated

	
}