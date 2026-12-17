public virtual without sharing class qmProcess_Projekt_Rechnung  extends elfProcess.entity implements elfProcess.IEntity { 
	//_______________________________________________________________________________________________________________
/*
* (c)2012-2024 elastify GmbH & Co. KG
* All rights reserved.

<class>
	<description> Customer Process Dispatcher (Org-specific settings go here) </description>
	<changelog>
		<v n="1.0.0"> start track																			(2024-10-31, buerger) </v>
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

	public virtual override void init() {
		super.init();

		// this.rollupRegister( new Map<String,Object>{ null=>null
		// 	,'MasterObject' 				=> 'Opportunity'
		// 	,'MasterSummaryField'			=> 'Summe_Nettobetr_ge_Rechnungen__c'
		// 	,'DetailObject' 				=> 'Projekt_Rechnung__c'
		// 	,'DetailRollupField' 			=> 'Zwischensumme_Ohne_MwSt__c'
		// 	,'DetailLookupField' 			=> 'Opportunity__c'
		// 	,'Operation'					=> 'sum' 
		// });
	}
	
	public virtual override void dispatcher() {
		elfProcess.triggerContext tc = this.triggerContext;
		if(!tc.isExecuting) return; 						
		//... stuff before standard behaviour
		super.dispatcher();
		//... stuff after standard behaviour
		updateOpportunityTotalAmount(tc);
	}
	
	public virtual override void tester() {
		super.tester();	
	}

	public static void updateOpportunityTotalAmount (elfProcess.triggerContext tc) {
		if(!tc.isAfter){return;}
		Set<Id>					oppIds = new Set<Id>();
		Projekt_Rechnung__c[] 	newPRs = (Projekt_Rechnung__c[]) tc.newObjects;
		Projekt_Rechnung__c[] 	oldPRs = (Projekt_Rechnung__c[]) tc.oldObjects;

		if(tc.isUpdate){
			for(Integer i=0; i<newPRs.size(); i++){
				Projekt_Rechnung__c newPR = newPRs[i];
				Projekt_Rechnung__c oldPR = oldPRs[i];
				if( true
					&& newPR.Opportunity__c!=null
					&& newPR.Zwischensumme_Ohne_MwSt__c!=oldPR.Zwischensumme_Ohne_MwSt__c
				){
					oppIds.add(newPR.Opportunity__c);
				}
			}
		}

		if(tc.isDelete){
			for(Projekt_Rechnung__c oldPR : oldPRs){
				if( true
					&& oldPR.Opportunity__c!=null
					&& oldPR.Zwischensumme_Ohne_MwSt__c!=null
					&& oldPR.Zwischensumme_Ohne_MwSt__c>0
				){
					oppIds.add(oldPR.Opportunity__c);
				}
			}
		}

		updateOpportunity(oppIds);
	}

	private static void updateOpportunity(Set<Id> oppIds) {
		if(oppIds.isEmpty()){return;}
			
		AggregateResult[] result = (AggregateResult[]) [SELECT Opportunity__c, Sum(Zwischensumme_Ohne_MwSt__c) sum From Projekt_Rechnung__c where Opportunity__c =: oppIds Group by Opportunity__c];
		Map<Id,Opportunity> oppMap = new Map<Id,Opportunity>([Select Id, Summe_Nettobetr_ge_Rechnungen__c From Opportunity where Id =: oppIds]);
		Set<Opportunity> oppsToUpdate = new Set<Opportunity>();

		for(AggregateResult ar : result){
			Id 			oppId 	= (Id) ar.get('Opportunity__c');
			Double 		oppSum 	= Double.valueOf(ar.get('sum'));
			if(oppSum==null){ oppSum = 0; }
			if(oppId==null){ continue; }

			Opportunity opp 	= oppMap.get(oppId);
			if(opp.Summe_Nettobetr_ge_Rechnungen__c != oppSum){
				opp.Summe_Nettobetr_ge_Rechnungen__c = oppSum;
				oppsToUpdate.add(opp);
			}
		}

		if(oppsToUpdate.isEmpty()!=true){
			update new List<Opportunity>(oppsToUpdate);
		}
	}
}