public class elfProcessFramework_Settings { 
//_______________________________________________________________________________________________________________
/*
* (c)2012-2016 elastify GmbH & Co. KG
* All rights reserved.

<class>
	<description> Main Framework Settings (Org-specific settings go here) </description>
	<changelog>
		<v n="1.0.8"> added Registration via Custom Settings												(2019-04-25, heim) </v>
		<v n="1.0.7"> started using new string-based registration for projects								(2019-03-13, heim) </v>
		<v n="1.0.6"> added BE-Module objects																(2018-08-23, heim) </v>
		<v n="1.0.5"> added elfETProcess_EmailMessage														(2018-08-20, heim) </v>
		<v n="1.0.4"> added elfCMCampaignMember__c															(2018-06-26, heim) </v>
		<v n="1.0.3"> added elfBCObjectElement__c															(2018-06-21, heim) </v>
		<v n="1.0.2"> added elfTBTextBlock__c 																(2017-02-17, heim) </v>
		<v n="1.0.1"> added User 																			(2017-02-17, heim) </v>
		<v n="1.0.0"> start track																			(2016-06-29, heim) </v>
	</changelog>
</class>
*/
//_______________________________________________________________________________________________________________
	
	public static Boolean enabled											= true; // helper to ensure execution order in elfProcessFramework
	
	static {
		
		elfProcessFramework.settings.logEnabled 							= true;
		elfProcessFramework.settings.logType								= 'system';
		elfProcessFramework.settings.logLevels 								= 'after,before';
		elfProcessFramework.settings.exceptionEmailNotificationsEnabled 	= true;
		elfProcessFramework.settings.emailNotificationRecipients			= new string[]{ 'heim@elastify.eu', UserInfo.getUserEmail() };

		elfProcessFramework.register( 'qmProject__c'						, new qmProcess_qmProject() );

	// Default / Standard Objects
		// elfProcessFramework.register( 'Contact' 							, new elfProcess.entity_Contact() );
		// elfProcessFramework.register( 'User' 								, new elfProcess.entity_User() );
	// BC-Module
		// elfProcessFramework.register( 'Contact' 							, new elfBCProcess_Contact() );
		// elfProcessFramework.register( 'Account' 							, new elfBCProcess_Account() );
		
		// elfProcessFramework.register( 'elfBCProject__c' 					, ' elfBCProcess_elfBCProject' );
		// elfProcessFramework.register( 'elfBCProject__c' 					, (elfProcess.entity)xs.newObject('elfBCProcess_elfBCProject') );
		// elfProcessFramework.register( 'elfBCProject__c' 					, new elfBCProcess_elfBCProject() );


		elfProcessFramework.register( 'Task'	, new qmProcess_Task() );
		elfProcessFramework.register( 'Event'	, new qmProcess_Event() );
		elfProcessFramework.register( 'Projekt_Rechnung__c'			, new qmProcess_Projekt_Rechnung() );
		// elfProcessFramework.register( 'elfBCBuildingSite__c' 				, new elfBCProcess_elfBCBuildingSite() );
		// elfProcessFramework.register( 'elfBCLead__c' 						, new elfBCProcess_elfBCLead() );
		// elfProcessFramework.register( 'elfBCTender__c' 						, new elfBCProcess_elfBCTender() );
		// elfProcessFramework.register( 'elfBCQuote__c' 						, new elfBCProcess_elfBCQuote()  );
		// elfProcessFramework.register( 'elfBCQuoteLineItem__c'				, new elfBCProcess_elfBCQuoteLineItem() );
		// elfProcessFramework.register( 'elfBCProduct__c'						, new elfBCProcess_elfBCProduct() );
		// elfProcessFramework.register( 'elfBCObjectElement__c'				, new elfBCProcess_elfBCObjectElement() );
	// BE-Module
		// elfProcessFramework.register( 'elfBEOrder__c'						, new elfBEProcess_elfBEOrder() );
		// elfProcessFramework.register( 'elfBEPurchaseOrder__c'				, new elfBEProcess_elfBEPurchaseOrder() );
		// elfProcessFramework.register( 'elfBEInvoice__c'						, new elfBEProcess_elfBEInvoice() );
		// elfProcessFramework.register( 'elfBEStock__c'						, new elfBEProcess_elfBEStock() );
		// elfProcessFramework.register( 'elfBEStockMovement__c'				, new elfBEProcess_elfBEStockMovement() );
		// elfProcessFramework.register( 'elfBEItemGroup__c'					, new elfBEProcess_elfBEItemGroup() );
	// CM-Module	
		// elfProcessFramework.register( 'elfCMCampaignMember__c'				, new elfCMProcess_elfCMCampaignMember() );
	// // TB-Module	
		// elfProcessFramework.register( 'elfTBTextBlock__c'					, new elfTBProcess_elfTBTextBlock() );
	// // ET-Module
		// elfProcessFramework.register( 'EmailMessage'						, new elfETProcess_EmailMessage() );
		
	// Load DB-Registrations
		elfProcessFrameworkLib.loadRegistrations();
		
/**/	

		if(elfProcessFramework.registerErrorCount>0 ) {
			xt.log('elfProcessFramework > Registration ERRORS ',elfProcessFramework.registerLog);
			try { // try logging using email
		        elfProcessFrameworkLib.sendStatusEmail(new Map<String,Object>{null=>null
		            , 'name'            => 'elfProcessFramework > Registration ERRORS'
		            , 'status'          => 'FAILED'
		            , 'body'            => elfProcessFramework.registerLog						
		        });
			} catch(Exception e2) {}
		}


		// elfProcessFramework.register( 'Event' 								, new elfProcess_Event() );

		
	}
	
}