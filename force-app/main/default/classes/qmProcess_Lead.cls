public virtual without sharing class qmProcess_Lead extends elfProcess.entity implements elfProcess.IEntity {
//_______________________________________________________________________________________________________________
/*
* (c)2012-2026 elastify GmbH & Co. KG
* All rights reserved. .

<class>
	<description> Customer Process Dispatcher (Org-specific settings go here) </description>
	<changelog>
		<v n="2.0.2> modified SetSalesRegionAndOwner														(2026-09-30, wegener) </v>
		<v n="2.0.1"> modified SetSalesRegionAndOwner														(2025-01-16, wegener) </v>
		<v n="2.0.0"> modified SetSalesRegionAndOwner														(2024-10-29, wegener) </v>
		<v n="1.0.7"> modified SetSalesRegionAndOwner														(2022-10-13, wegener) </v>
		<v n="1.0.6"> modified SetSalesRegionAndOwner														(2022-03-28, wegener) </v>
		<v n="1.0.5"> modified SetSalesRegionAndOwner														(2022-03-02, wegener) </v>
		<v n="1.0.4"> modified SetIsCreated																	(2021-07-17, wegener) </v>
		<v n="1.0.3"> modified SetSalesRegionAndOwner														(2021-07-16, wegener) </v>
		<v n="1.0.2"> modified SetSalesRegionAndOwner														(2021-07-14, wegener) </v>
		<v n="1.0.1"> added SetSalesRegion																	(2021-05-04, wegener) </v>
		<v n="1.0.0"> start track																			(2021-05-04, wegener) </v>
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
		SetIsCreated(tc);
		SetSalesRegionAndOwner(tc);
		updateContactOnLeadConvertion(tc);
	}
	
	public virtual override void tester() {
		super.tester();	
	}


	public virtual void updateContactOnLeadConvertion( elfProcess.triggerContext tc ) {
		if(tc.isUpdate && tc.isAfter) {
			Lead[] 	newLeads 	= (Lead[])tc.newObjects;
			Set<Id> contactIds 	= new Set<Id>();
			
			for(Lead lead : newLeads) {
				if(lead.IsConverted){
					contactIds.add(lead.ConvertedContactId);
				}
			}
			
			if(contactIds.size()==0){return;}
			
			Contact[] contacts = (Contact[]) Database.query('select Id, HYVE_SDR_Process__c from Contact where id=:contactIds');
			Map<Id, Contact> contactById = new Map<Id,Contact>(contacts);
			
			// xt.log('contactById' ,contactById);
			
			for(Lead lead : newLeads) {
				if(lead.IsConverted){
					if(contactById.containsKey(lead.ConvertedContactId)){
						Contact con  = contactById.get(lead.ConvertedContactId);
						con.HYVE_SDR_Process__c = lead.HYVE_SDR_Process__c;
					}
				}
			}
			update contacts;
		}

	}
	
	public virtual void SetIsCreated( elfProcess.triggerContext tc ) {
		if(tc.isInsert && tc.isBefore) {
			Lead[] newLeads = (Lead[])tc.newObjects;
	
			for(Lead lea : newLeads) {
				lea.qmIsCreated__c = false;
			}
		}

	}


	public virtual void SetSalesRegionAndOwner( elfProcess.triggerContext tc ) {
		if((tc.isInsert || tc.isUpdate) && tc.isBefore) {
			Lead[] newLeads = (Lead[])tc.newObjects;
	
			// get SalesRegions
			Map<Id,qmSalesRegion__c> SalesRegionByIds = new Map<Id,qmSalesRegion__c>( (qmSalesRegion__c[]) database.query(xs.soql(''
				+'SELECT * '
				+'FROM qmSalesRegion__c '
				+'WHERE '
				+'	qmCountryCode__c != null '
			)));
	
			Map<String,Id> SalesRegionByCountryCodes = new Map<String,Id>();
			for(qmSalesRegion__c sr : SalesRegionByIds.values()) {
				if( sr.qmCountryCode__c != null) {
					SalesRegionByCountryCodes.put(sr.qmCountryCode__c,sr.Id);
				}
			}
			// xt.logMail('qmProcess_Lead SalesRegionByIds',SalesRegionByIds);
			// xt.logMail('qmProcess_Lead SalesRegionByCountryCode',SalesRegionByCountryCodes);

			Id 		CurrentUserId 				= UserInfo.getUserId();
			String 	CurrentUserLastName 		= UserInfo.getLastName();

			String 	SalesRegion 				= null;
			String 	SalesRegionOwner	 		= null;
			String 	SalesRegionNotification 	= null;
			String 	SalesRegionNotification2	= null;

			for(Lead lea : newLeads) {
				
				// calculate Sales region
				if( true 
				  	&& SalesRegionByCountryCodes.size() > 0
					&& lea.CountryCode != null 
					&& SalesRegionByCountryCodes.get(lea.CountryCode) != null 
				  ) {
						SalesRegion 			= (SalesRegionByIds.get(SalesRegionByCountryCodes.get(lea.CountryCode))).qmSalesRegion__c;
					}
					else {
						SalesRegion 			= (SalesRegionByIds.get(SalesRegionByCountryCodes.get('##'))).qmSalesRegion__c;
				}
				if( SalesRegion != null) {
					lea.qmSalesRegion__c 		= SalesRegion;
				}


				// calculate Owner
				if( true 
				   && SalesRegionByCountryCodes.size() > 0
				   && lea.qmEntitySystem__c == 'Qvest Core'
				  ) {
					if( true 
						&& lea.CountryCode != null 
						&& SalesRegionByCountryCodes.get(lea.CountryCode) != null 
						) {
						SalesRegionOwner 		= (SalesRegionByIds.get(SalesRegionByCountryCodes.get(lea.CountryCode))).OwnerId;
						SalesRegionNotification	= (SalesRegionByIds.get(SalesRegionByCountryCodes.get(lea.CountryCode))).qmSalesRegionNotification__c;
						SalesRegionNotification2= (SalesRegionByIds.get(SalesRegionByCountryCodes.get(lea.CountryCode))).qmSalesRegionNotification2__c;
					}
					else {
						SalesRegionOwner		= (SalesRegionByIds.get(SalesRegionByCountryCodes.get('##'))).OwnerId;
						SalesRegionNotification	= (SalesRegionByIds.get(SalesRegionByCountryCodes.get('##'))).qmSalesRegionNotification__c;
						SalesRegionNotification2= (SalesRegionByIds.get(SalesRegionByCountryCodes.get('##'))).qmSalesRegionNotification2__c;
					}
				}



				if( true
					&& SalesRegion != null
					&& lea.qmEntitySystem__c == 'Qvest Core'
					) {
					lea.qmSalesRegionNotification__c 	= SalesRegionNotification;
					lea.qmSalesRegionNotification2__c 	= SalesRegionNotification2;
					if(  true
					  && tc.isInsert 										// only insert, no update
					  && lea.qmLeadAssignment__c != 'Campaign Owner'		// with sales regions
					  && (	false
					  		|| CurrentUserId == '0050J000008NHdYQAW'		// User Team elastify
					  		|| CurrentUserId == '0056M00000AvERmQAN'		// User B2BMA Integration
					  		|| CurrentUserId == '005Vl0000025LPFIA2'		// User Integration
					  		)
					  ) { 
						lea.OwnerId		= SalesRegionOwner;
					}
				}
				else {
					lea.qmSalesRegionNotification__c 	= null;
					lea.qmSalesRegionNotification2__c 	= null;
				}
			}
		}

	}

}