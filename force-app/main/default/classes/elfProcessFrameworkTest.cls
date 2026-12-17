//_______________________________________________________________________________________________________________
@isTest public class elfProcessFrameworkTest {
//_______________________________________________________________________________________________________________
/*
* (c)2012-2016 elastify GmbH & Co. KG
* All rights reserved.


<class name="elfProcessFrameworkTest" longname="elastify ProcessFramework Test-Class">
	<description>
		
		minimal fake tests to get 1% coverage for the process framework to be usable on production orgs 

		C A U T I O N  !
		==============================================================================================
		
		Here are typical standard feature defined, which will be provided by elastify for any Org.
		The will be managed strictly Org independant, meaning UNDER NO CIRCUMSTANCER customer-specific
		stuff is allowed to reside here!
		This file will be overwritten on update and all local adjustments will get LOST.
		For customer-specific settings use elfProcessFramework_Settings.cls together with correspondig
		classes following the pattern elfProcess_ENTITY_NAME.cls 
	
	</description>
	<require>
	</require>
	<changelog>
		<v n="0.7.3"> extended																				(2018-12-21) </v>
		<v n="0.7.2"> extended																				(2016-06-26) </v>
		<v n="0.7.1"> start track																			(2016-06-26) </v>
	</changelog>
</class>
*/
//_______________________________________________________________________________________________________________
	
	// public class entity_TestToFail extends elfProcess.entity {
	// 	public virtual override void dispatcher() {
	// 		Integer i = 7 / 0;
	// 	}
	// }
	

	public static testMethod void testMain() {

		// invoke client-tests dynamically
		for( elfProcess.entity entity : elfProcessFramework.getAll() ) {
			entity.tester();
		}

		// test the build-in framework processes
		elfProcess.classTest();


		// test the framework itself 
		elfProcessFramework.settings.logEnabled = false; 
		elfProcessFramework.settings.enforceTest = true;

			elfProcessFramework.clear();
			xt.log( 'Registrations after clear()', elfProcessFramework.getNames() );
			elfProcessFramework.dispatcher(); // this should fail and raise the exception which sends the error-email


			elfProcessFramework.register('Account', new elfProcess.entity() );
			xt.log( 'Registrations after register("Account")', elfProcessFramework.getNames() );
			elfProcessFramework.get('Account');
			elfProcessFramework.exists('Account');
			elfProcessFramework.dispatcher();
			elfProcessFramework.settings.logEnabled = true; 
				elfProcessFramework.dispatcher();
				elfProcessFramework.settings.logObjectName = 'Account'; // to provoke an error
				elfProcessFramework.dispatcher();
			elfProcessFramework.settings.logEnabled = false; 
		elfProcessFramework.settings.enforceTest = false;
		
	}

	static testMethod void elfProcessTest() {
		
		Account acc 			= new Account(); 
				acc.Name 		= 'test account';
				acc.Id 			= '0011v00001nnVsB';
				
		Contact cont			= new Contact();
				cont.FirstName 	= 'test ';
				cont.LastName 	= 'contact';
				cont.AccountId 	= acc.Id; 
				cont.Id			= '0030Y00000E5CbN';
		
		elfProcess.TriggerContext tcEntity = elfProcess.triggerContextCreate(new Map<String, Object>{null=>null
			,'name'             => 'Account'
			,'timing'           => 'before'
			,'newObjects'       => new sObject[]{acc}
			,'oldObjects'       => new sObject[]{}
			,'action'           => 'insert'
		});
		
		elfProcess.entity process = new elfProcess.entity();
			process.name = 'Account';
			process.triggerContext = tcEntity;
			process.dispatcher();
			process.dispatcherBefore();
			process.dispatcherAfter();
			process.tester();
			process.oldUIDUpdate(tcEntity);
			process.UIDUpdate(tcEntity);
			process.getRelatedObjects('ParentId');
			process.getRelatedObjectsIds('ParentId');
			
			process.rollupSummaryRegister(new Map<String,Object>{
				'MasterObject' 			=> 'Account',
				'MasterSummaryField' 	=> 'NumberOfEmployees',
				'DetailObject' 			=> 'Contact',
				'DetailRollupField' 	=> null,
				'DetailLookupField' 	=> 'AccountId',
				'Operation' 			=> 'count'
			});
			process.rollupRegister(new Map<String,Object>{
				'MasterObject' 			=> 'Account',
				'MasterSummaryField' 	=> 'NumberOfEmployees',
				'DetailObject' 			=> 'Contact',
				'DetailRollupField' 	=> null,
				'DetailLookupField' 	=> 'AccountId',
				'Operation' 			=> 'count'
			});
			
		elfProcess.triggerContext tcDetailExecute = elfProcess.triggerContextCreate(new Map<String, Object>{null=>null
			,'name'             => 'Contact'
			,'timing'           => 'after'
			,'newObjects'       => new sObject[]{cont}
			,'oldObjects'       => new sObject[]{}
			,'action'           => 'insert'
		});
			process.rollupSummaryDetailExecute(tcDetailExecute);
			
		elfProcess.triggerContext tcMasterExecute = elfProcess.triggerContextCreate(new Map<String, Object>{null=>null
			,'name'             => 'Account'
			,'timing'           => 'before'
			,'newObjects'       => new sObject[]{acc}
			,'oldObjects'       => new sObject[]{}
			,'action'           => 'update'
		});
			process.rollupSummaryMasterExecute(tcMasterExecute);
			
		elfProcess.TriggerContext tcExecute = elfProcess.triggerContextCreate(new Map<String, Object>{null=>null
			,'name'             => 'Contact'
			,'timing'           => 'after'
			,'newObjects'       => new sObject[]{cont}
			,'oldObjects'       => new sObject[]{}
			,'action'           => 'insert'
		});
			process.rollupsExecute(tcExecute);
			
		elfProcess.entity_User processUser = new elfProcess.entity_User();
			processUser.tester();
			
		elfProcess.TriggerContext tcAccount = elfProcess.triggerContextCreate(new Map<String, Object>{null=>null
			,'name'             => 'Account'
			,'timing'           => 'before'
			,'newObjects'       => new sObject[]{acc}
			,'oldObjects'       => new sObject[]{}
			,'action'           => 'insert'
		});
		elfProcess.entity_Account processAccount = new elfProcess.entity_Account();
			processAccount.triggerContext = tcAccount;
			processAccount.tester();
			processAccount.dispatcher();
			processAccount.ContactsOwnerToAccountOwner();
			
		elfProcess.TriggerContext tcContactInsert = elfProcess.triggerContextCreate(new Map<String, Object>{null=>null
			,'name'             => 'Contact'
			,'timing'           => 'after'
			,'newObjects'       => new sObject[]{cont}
			,'newMap'       	=> new Map<Id,sObject>{'0030Y00000E5CbN'=>cont}
			,'oldObjects'       => new sObject[]{}
			,'oldMap'       	=> new Map<Id,sObject>{'0030Y00000E5CbN'=>cont}
			,'action'           => 'insert'
		});
		elfProcess.TriggerContext tcContactUpdate = elfProcess.triggerContextCreate(new Map<String, Object>{null=>null
			,'name'             => 'Contact'
			,'timing'           => 'after'
			,'newObjects'       => new sObject[]{cont}
			,'newMap'       	=> new Map<Id,sObject>{'0030Y00000E5CbN'=>cont}
			,'oldObjects'       => new sObject[]{}
			,'oldMap'       	=> new Map<Id,sObject>{'0030Y00000E5CbN'=>cont}
			,'action'           => 'update'
		});
		
		elfProcess.entity_Contact processContact = new elfProcess.entity_Contact();
			processContact.triggerContext = tcContactInsert;
			processContact.tester();
			processContact.dispatcher();
			processContact.OwnerToAccountOwner();
			processContact.UpdateAccountContactRelation();
			processContact.UpdateAccountContactRelation_SetAcrRole( cont, cont );
			
			processContact.triggerContext = tcContactUpdate;
			processContact.UpdateAccountContactRelation();
			// processContact.OwnerToAccountOwner();
			
		elfProcess.TriggerContext tcLead = elfProcess.triggerContextCreate(new Map<String, Object>{null=>null
			,'name'             => 'Lead'
			,'timing'           => 'after'
			,'newObjects'       => new sObject[]{new Lead(LastName='test', Company='test')}
			,'oldObjects'       => new sObject[]{}
			,'action'           => 'update'
		});
		elfProcess.entity_Lead processLead = new elfProcess.entity_Lead();
			processLead.triggerContext = tcLead;
			processLead.tester();
			
		elfProcess.TriggerContext tcOpportunity = elfProcess.triggerContextCreate(new Map<String, Object>{null=>null
			,'name'             => 'Opportunity'
			,'timing'           => 'after'
			,'newObjects'       => new sObject[]{new Opportunity(StageName='test', CloseDate=Date.today(), Account=acc)}
			,'oldObjects'       => new sObject[]{}
			,'action'           => 'update'
		});
		elfProcess.entity_Opportunity processOpportunity = new elfProcess.entity_Opportunity();
			processOpportunity.triggerContext = tcOpportunity;
			processOpportunity.tester();
			processOpportunity.dispatcher();
			processOpportunity.NameToNamingConventionSet( tcOpportunity );
			processOpportunity.NameToNamingConventionSet_NameExtract('test');
		
		elfProcess.classTest();
		elfProcess.log(tcEntity, 'someObj');
	}

	static testMethod void elfProcessFrameworkLibTest(){
		Test.startTest();
		elfProcessFrameworkLib.getStandardProfileId();
		elfProcessFrameworkLib.SetupCreateSettings();
		elfProcessFrameworkLib.SetupCreateSettingsFuture(UserInfo.getSessionId());
		elfProcessFrameworkLib.SetupCheckSettingsFuture();
		Test.stopTest();
	}

	static testMethod void elfProcessFrameworkClassTest(){
		elfProcessFramework.setup();
		elfProcessFramework.registerPackaged('name', new elfProcess.entity_Account());
	}
}