public virtual without sharing class qmProcess_Contact extends elfProcess.entity implements elfProcess.IEntity {
//_______________________________________________________________________________________________________________
/*
* (c)2012-2025 elastify
* All rights reserved.

<class>
	<description> Customer Process Dispatcher (Org-specific settings go here) </description>
	<changelog>
		<v n="1.0.2"> added setLeadingEntityText												(2025-04-10, wegener) </v>
		<v n="1.0.1"> added SetInactive															(2021-05-04, wegener) </v>
		<v n="1.0.0"> start track																(2021-05-04, wegener) </v>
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
		// 	,'MasterObject' 				=> 'elfBCProject__c'
		// 	,'MasterSummaryField'			=> 'pfSBAmountQuoteGrossMargin__c'
		// 	,'DetailObject' 				=> 'pfBCQuote__c'
		// 	,'DetailRollupField' 			=> 'pfSBAmountGrossMarginConverted__c'
		// 	,'DetailLookupField' 			=> 'pfBCProject__c'
		// 	,'Operation'					=> 'sum' 
		// });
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
		SetInactive(tc);
		setLeadingEntityText(tc);

	}

	public virtual void SetInactive( elfProcess.triggerContext tc ) {
		if((tc.isInsert || tc.isUpdate) && tc.isBefore) {
			String NameTag = 'inactive';
			for(Contact con : (Contact[]) tc.newObjects ) {
				// con.Lastname = con.Lastname.replaceAll(' \\[inactiv\\]','');
				con.Lastname = con.Lastname.replaceAll(' \\['+NameTag+'\\]','');
				if(con.qmInactive__c==true) {
					con.HasOptedOutOfEmail = true;
					con.DoNotCall = true;
					con.Lastname = con.Lastname + ' [' + NameTag + ']';
				}
				// xt.logMail('con',con + '#'+con.pfGDPRMedia__c );
			}
		}
	}

	public virtual void setLeadingEntityText( elfProcess.triggerContext tc ) {
		if((tc.isInsert || tc.isUpdate) && tc.isBefore) {

			for(Contact con : (Contact[]) tc.newObjects ) {
				if(con.Leading_Entity__c != null) {
					con.qmLeadingEntityText__c = con.Leading_Entity__c;

				}
				// xt.logMail('con | setLeadingEntityText', qmLeadingEntityText__c);
			}
		}
	}


	
	public virtual override void tester() {
		super.tester();	
	}

}