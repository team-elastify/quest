// public class qmProcess_Account extends elfProcess.entity_Account implements elfProcess.IEntity {
public virtual without sharing class qmProcess_Account extends elfProcess.entity implements elfProcess.IEntity {
//_______________________________________________________________________________________________________________
/*
* (c)2012-2024 elastify GmbH & Co. KG
* All rights reserved.

<class>
	<description> Customer Process Dispatcher (Org-specific settings go here) </description>
	<changelog>
		<v n="2.0.0"> modified SetSalesRegion																(2024-10-28, wegener) </v>
		<v n="1.0.2"> modified SetSalesRegion																(2022-06-13, wegener) </v>
		<v n="1.0.1"> added SetSalesRegion																	(2021-04-26, wegener) </v>
		<v n="1.0.0"> start track																			(2021-04-26, wegener) </v>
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
		SetSalesRegion(tc);
		SetInactive(tc);
	}
	
	public virtual override void tester() {
		super.tester();	
	}

	public virtual void SetSalesRegion( elfProcess.triggerContext tc ) {
		if((tc.isInsert || tc.isUpdate) && tc.isBefore) {
			Account[] newAccounts = (Account[])tc.newObjects;
	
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

			Id CurrentUserId 				= UserInfo.getUserId();
			String CurrentUserLastName 		= UserInfo.getLastName();

			String SalesRegion 				= null;
			String SalesRegionOwner 		= null;
			String SalesRegionNotification 	= null;
			String SalesRegionNotification2	= null;

			// xt.logMail('qmProcess_Account SalesRegionByIds',SalesRegionByIds);
			// xt.logMail('qmProcess_Account SalesRegionByCountryCode',SalesRegionByCountryCode);

			for(Account acc : newAccounts) {

				if( true 
				   && SalesRegionByCountryCodes.size() > 0
				   && acc.Leading_Entity__c != 'HYVE'
				   && acc.Leading_Entity__c != 'Qvest Digital'
				   && acc.Leading_Entity__c != 'Qvest Engage'
				   && acc.Leading_Entity__c != 'MACC'
				   ) {
					if( acc.BillingCountryCode != null && SalesRegionByCountryCodes.get(acc.BillingCountryCode) != null ) {
						SalesRegion 			= (SalesRegionByIds.get(SalesRegionByCountryCodes.get(acc.BillingCountryCode))).qmSalesRegion__c;
						SalesRegionOwner 		= (SalesRegionByIds.get(SalesRegionByCountryCodes.get(acc.BillingCountryCode))).OwnerId;
						SalesRegionNotification	= (SalesRegionByIds.get(SalesRegionByCountryCodes.get(acc.BillingCountryCode))).qmSalesRegionNotification__c;
						SalesRegionNotification2= (SalesRegionByIds.get(SalesRegionByCountryCodes.get(acc.BillingCountryCode))).qmSalesRegionNotification2__c;
					}
					else {
						SalesRegion 			= (SalesRegionByIds.get(SalesRegionByCountryCodes.get('##'))).qmSalesRegion__c;
						SalesRegionOwner		= (SalesRegionByIds.get(SalesRegionByCountryCodes.get('##'))).OwnerId;
						SalesRegionNotification	= (SalesRegionByIds.get(SalesRegionByCountryCodes.get('##'))).qmSalesRegionNotification__c;
						SalesRegionNotification2= (SalesRegionByIds.get(SalesRegionByCountryCodes.get('##'))).qmSalesRegionNotification2__c;
					}
				}

				if( SalesRegion != null) {
					acc.qmSalesRegion__c 				= SalesRegion;
					acc.qmSalesRegionNotification__c 	= SalesRegionNotification;
					// acc.qmSalesRegionNotification2__c 	= SalesRegionNotification2;
					// acc.OwnerId							= SalesRegionOwner;
				}


				// if(acc.BillingCountryCode!=null && SalesRegionByCountryCodes.size()>0) {
				// 	SalesRegion = SalesRegionByCountryCodes.get(acc.BillingCountryCode);
				// }
				// if(SalesRegion!=null) {
				// 	acc.qmSalesRegion__c = SalesRegion;
				// }
				// else {
				// 	acc.qmSalesRegion__c = 'not defined';
				// }
			}
		}
	}

	public virtual void SetInactive(elfProcess.triggerContext tc) {
		if((tc.isInsert || tc.isUpdate) && tc.isBefore) {
			Account[] newAccounts = (Account[])tc.newObjects;
			String NameTag = 'inactive';
			for( Account acc : newAccounts ) {
				acc.Name = acc.Name.replaceAll(' \\['+NameTag+'\\]','');
				if(acc.qmInactive__c==true) {
					acc.Name = (acc.Name).abbreviate(161) + ' ['+NameTag+']';
				}
			}
		}
	}
	
}