public virtual without sharing class qmProcess_qmProject extends elfProcess.entity implements elfProcess.IEntity {
//_______________________________________________________________________________________________________________
/*
* (c)2012-2021 elastify GmbH & Co. KG
* All rights reserved.

<class>
	<description> Customer Process Dispatcher (Org-specific settings go here) </description>
	<changelog>
		<v n="1.0.2"> modified setProjectNumber																(2024-01-10, j.buerger) </v>
		<v n="1.0.1"> added recursion flag: isFirstTime														(2021-09-08, villalta) </v>
		<v n="1.0.0"> start track																			(2021-09-07, villalta) </v>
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
	}


	public virtual override void dispatcher() {
		elfProcess.triggerContext tc = this.triggerContext;
		if(!tc.isExecuting) return; 						
		//... stuff before standard behaviour
		super.dispatcher();
		//... stuff after standard behaviour
		setProjectNumber(tc);
	}
	
	public virtual override void tester() {
		super.tester();	
	}
	
	public virtual void setProjectNumber(elfProcess.triggerContext tc) {
		if(!isFirstTime) { return; }
		if( !( tc.isUpdate && tc.isAfter) ) { return; }

		qmProject__c[]			newProjects			= (qmProject__c[])			tc.newObjects;
		qmProject__c[]			oldProjects			= (qmProject__c[])			tc.oldObjects;
		Map<Id,qmProject__c>	newProjectsById		= (Map<Id,qmProject__c>)	tc.newMap;
		Set<Id>					projectIds			= new Set<Id>();
		
		for(Integer i=0;i<newProjects.size();i++){
			if(newProjects[i].qmProjectNumber__c != oldProjects[i].qmProjectNumber__c){
				projectIds.add(newProjects[i].Id);
			}
		}

		if( projectIds.size() == 0 ){ return; }

		List<Opportunity>	projectOpps			= database.query(''
					+'SELECT Id, qmProjectNumber__c, qmProject__c '
					+'FROM Opportunity '
					+'WHERE qmProject__c IN :projectIds ' 
		+'');
		List<Opportunity>	updateOpp			= new List<Opportunity>();

		for(Opportunity opp : projectOpps) {
			if(!newProjectsById.containsKey(opp.qmProject__c)) { continue; }
			qmProject__c targetProject = (qmProject__c) newProjectsById.get(opp.qmProject__c);
			if(targetProject.Id == opp.qmProject__c && (opp.qmProjectNumber__c != targetProject.qmProjectNumber__c) ) {
				opp.qmProjectNumber__c = targetProject.qmProjectNumber__c;
				updateOpp.add(opp);
			}
		}

		qmProcess_Opportunity.isFirstTime=false;
		qmProcess_qmProject.isFirstTime=false;
		if(updateOpp.size()>0){
			update updateOpp;
		}
	}

// 	public virtual void setProjectNumber(elfProcess.triggerContext tc) {
// 		if((tc.isInsert || tc.isUpdate) && tc.isAfter && isFirstTime ) { // Assuming Projects and Opps are upserted bulkified, Opps should already be queryable
// 			qmProject__c[]		newProjects			= (qmProject__c[])tc.newObjects;
// 			Set<Id>				projectIds 			= tc.ids;

// 			List<Opportunity>	projectOpps			= database.query(xs.soql(''
// 					+'SELECT Id, qmProjectNumber__c, qmProject__c '
// 					+'FROM Opportunity '
// 					+'WHERE '
// 					+'		qmProject__c IN :projectIds '
// 				));

// // xt.logmail('setProjectNumber opp', );
// 			for(qmProject__c project : newProjects){
// 				if(   true
// 				   && project.qmProjectNumber__c!=null
// 				   && projectOpps.size()>0
// 				) {
// 					for(Opportunity opp : projectOpps) {
// 						if(opp.qmProject__c == project.Id && (opp.qmProjectNumber__c != project.qmProjectNumber__c) ) {
// 							opp.qmProjectNumber__c = project.qmProjectNumber__c;
// 						}
// 					}
// 				}
// 			}
// 			if( isFirstTime ){
// 				isFirstTime=false;
// 			}
// 			update projectOpps;
// 		}

// 	}

	
	
}