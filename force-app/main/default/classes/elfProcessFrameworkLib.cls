//_______________________________________________________________________________________________________________
global class elfProcessFrameworkLib {  
//_______________________________________________________________________________________________________________
/*
* (c)2012-2016 elastify GmbH & Co. KG //1
* All rights reserved.


<class name="elfProcessFrameworkLib" longname="elastify ProcessFramework Library">
	<description>

		library functions for the process framework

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
		<v n="1.0.0"> added Registration via Custom Settings												(2019-04-25, heim) </v>
		<v n="0.7.7"> added try-catch around send Email at sendStatusEmail()								(2018-06-04, heim) </v>
		<v n="0.7.6"> added sendStatusEmailFuture()															(2018-02-04, heim) </v>
		<v n="0.7.5"> moved UID Management to elfProcess.cls												(2017-01-01, heim) </v>
		<v n="0.7.4"> globalized SetupCreateSettings() for Managed Packages									(2016-11-03, heim) </v>
		<v n="0.7.3"> decoupled Custom Setting, added setup-fuctions										(2016-07-08, heim) </v>
		<v n="0.7.2"> improved default notify email recipient setting										(2016-07-06, heim) </v>
		<v n="0.7.1"> start track																			(2016-06-26, heim) </v>
	</changelog>
</class>
*/
//_______________________________________________________________________________________________________________
	
	// private static Integer 	DEFAULT_START_UID 		= 10001;
	private static String 	profileName_admin 		= 'System Administrator';
	private static String 	profileName_standard	= 'Standard User';

	private static String	sandboxName				= null;


	static {
		if(UserInfo.getLanguage().startsWith('de')) {
			profileName_admin 						= 'Systemadministrator';
			profileName_standard					= 'Standardbenutzer';
		}
	}

	public static Boolean isFrameworkDisabled() {
		Boolean result = false;
		if( xs.SObjectExists('elfProcessFramework__c') == false ) { 
			// possibly try to create the setting via metadata-api here
			// SetupCreateSettingsFuture( UserInfo.getSessionId() ); // actually this requires a remote-endpoint to be set. Unfortunately the one registered by CodeFusion belongs to the ec2 subdomain and not to the salesforce root-domain which would be required.
			// Workaround: 
				// - call elfProcessFramework.setup() via execute anonymous
				// - from within an installed managed package use NAMESPACE.elfProcessFrameworkLib.SetupCreateSettings() // Use DOT-Delimiter !!
			return result; 								// if no custom-setting is existent, keep the framework ON
		} else {
			try {										// if there is a custom setting record called 'Settings', get it:
				result = (Boolean)xs.query('select * from elfProcessFramework__c where Name=\'Settings\' ')[0].get('DisableFramework__c');
			} catch(Exception e) {						// if there is no such record, create it:
				SObject pfs = xs.newSObject('elfProcessFramework__c');
					pfs.put('Name'						,'Settings');
					pfs.put('DisableFramework__c'		,false);
				insert pfs;	
			}
		}
		return result;
	}

	// @fu ture(callout=true) 
	// public static void SetupCreateSettings() {
	global static void SetupCreateSettings() {
		Boolean silent = System.isFuture();
		if( xs.SObjectExists('elfProcessFramework__c') == false ) { 
			if(!silent) {
				xt.log('elfProcessFramework > Setup','Creating Custom Settings...');
			}
			try {
				string obj = 'elfProcessFramework__c';
				// xmda.service.SessionHeader.sessionId = sid; // suck-in the bypassed sid...
				xmda.CustomSetting(new Map<String,Object> { null=>null
					 ,'name' 	=> obj
				});
				xmda.CustomField(new Map<String,Object>{ null=>null
					,'object'	=> obj
					,'name' 	=> 'DisableFramework__c'
					,'type' 	=> 'Checkbox'
				});
				
				MetadataService.UpsertResult[] results = xmda.doUpsert();
				if(!silent) xt.log( results );					
			}catch(Exception e) {
		        if(!silent) {
		        	xt.err('elfProcessFramework > Setup > Setting create error', e );	
		        }
		        elfProcessFrameworkLib.sendStatusEmail(new Map<String,Object>{null=>null
		            , 'name'            => 'elfProcessFramework > Setup > Setting create error : '+e.getTypeName()
		            , 'status'          => 'FAILED'
		            , 'body'            => ''
		            	+xt.dump0( e )
		            	+'\n\n\n'
		            	+'\n User = '+UserInfo.getUserName()
		            	+'\n User.SID = '		+ UserInfo.getSessionId()
		            	+'\n Service.SID = '	+ xmda.service.SessionHeader.sessionId
		            	+'\n IsFuture = '		+ System.isFuture()
		        });
			}
			if( !(System.isFuture()) ) {
				SetupCheckSettingsFuture();
			}
		}
	}

	@future(callout=true) public static void SetupCreateSettingsFuture(String sid) {
		xmda.service.SessionHeader.sessionId = sid; // suck-in the bypassed sid...
		SetupCreateSettings();
	}

	@future(callout=true) public static void SetupCheckSettingsFuture() {
		if( xs.SObjectExists('elfProcessFramework__c') == false ) { 
        	xt.err('elfProcessFramework > Setup > Failed','Failed to create settings...');	
	        elfProcessFrameworkLib.sendStatusEmail(new Map<String,Object>{null=>null
	            , 'name'            => 'elfProcessFramework > Setup > Setting create error'
	            , 'status'          => 'FAILED'
	            , 'body'            => ''
	            	+'\n\n\n'
	            	+'\n User = '			+ UserInfo.getUserName()
	            	+'\n User.SID = '		+ UserInfo.getSessionId()
	            	+'\n Service.SID = '	+ xmda.service.SessionHeader.sessionId
	            	+'\n IsFuture = '		+ System.isFuture()
	        });
		} else {
			xt.err('elfProcessFramework > Setup > Done','Sucessfully created settings...');	
	        elfProcessFrameworkLib.sendStatusEmail(new Map<String,Object>{null=>null
	            , 'name'            => 'elfProcessFramework > Setup > Sucessfully created settings'
	            , 'status'          => 'SUCCESS'
	            , 'body'            => ''
	            	+'\n\n\n'
	            	+'\n User = '			+ UserInfo.getUserName()
	            	+'\n User.SID = '		+ UserInfo.getSessionId()
	            	+'\n Service.SID = '	+ xmda.service.SessionHeader.sessionId
	            	+'\n IsFuture = '		+ System.isFuture()
	        });
		}
	}
	


	public static Map<String,elfProcess.entity> loadRegistrations() {
		Map<String,elfProcess.entity> 		processRegistrations 					= new Map<String,elfProcess.entity>();
		SObject[] 							dbRegistrations							= new SObject[]{};						
		String[]							overriddenRegistrations					= new String[]{};
		String[]							deletedRegistrations 					= new String[]{};	
		Map<String,String>					failedRegistrations 					= new Map<String,String>{};	
		if( xs.SObjectExists('elfProcessFrameworkRegistration__c') == false ) { 

		} else {
			try {										// if there is a custom setting record called 'Settings', get it:
				dbRegistrations 			= xs.query('select * from elfProcessFrameworkRegistration__c');
				for(SObject dbRegistration : dbRegistrations) {
					Boolean enabled			= (Boolean)	dbRegistration.get('elfIsEnabled__c');
					String 	objectName 		= (String)	dbRegistration.get('Name') ;
					String  className 		= (String)	dbRegistration.get('elfApexClass__c');
					
					if( xs.org.get( objectName ) == null ) {
						failedRegistrations.put( objectName , 'SObject not existent.' );
					} else { // the SObject is existent	
						if( enabled	== true) {
							elfProcessFramework.register( objectName , className );
							if( elfProcessFramework.exists( objectName ) ) { overriddenRegistrations.add( objectName );	}
						} else { // registration is disabled
							if( elfProcessFramework.exists( objectName ) ) { // existing reg from settings will be removed, if disabled dbRegistration is found.
								deletedRegistrations.add( objectName );	
								elfProcessFramework.unregister( objectName );
							}
						}
					}
				}
				// xt.log('db regs'					, dbRegistrations);
				xt.log('overriddenRegistrations'	, overriddenRegistrations);
				xt.log('deletedRegistrations'		, deletedRegistrations);
				xt.log('failedRegistrations'		, failedRegistrations);
			} catch(Exception e) {						
				xt.logMail('elfProcessFrameworkLib.loadRegistrations() :: ERROR',e);
			}
		}
		return processRegistrations;
	}
	


/*
	//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	// UID
	//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	public static Integer getNextUID(String ObjectName) { return getNextUID( ObjectName,DEFAULT_START_UID); }
	public static Integer getNextUID(String ObjectName, Integer StartUID) {
		Integer NextUID = Integer.valueOf( database.query('select max(UIN__c) maxu from '+ObjectName)[0].get('maxu') );
		try{ NextUID++; } catch(Exception e){ }
		if(NextUID==null || NextUID < StartUID) NextUID = StartUID;
		return NextUID;		
	}

	public static void updateUID(List<SObject> triggerNew) {
		if( triggerNew==null || triggerNew.size()==0 ) return; 
		String objectType = xs.getType( triggerNew.get(0) );
		if( xs.fieldExists(objectType,'UID__c') && xs.fieldExists(objectType,'UIN__c') ) { // for object having the required fields, create UID if necessary
			Integer NextUID = getNextUID( objectType );
			for(SObject item : (List<SObject>) triggerNew) { 
				if(item.get('UID__c')==null) { item.put('UID__c', ''+NextUID); NextUID++; } 
			}
		}
	}
*/


	//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	// Profile
	//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	public static Id getAdminProfileId() {
		return [ select Id from Profile where Name = :profileName_admin ][0].Id;
	}
	
	public static Id getStandardProfileId() {
		return [ select Id from Profile where Name = :profileName_standard ][0].Id;
	}

	
	//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	// Email (for notifications)
	//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	public static String getSandboxName() {
		if(sandboxName!=null) return sandboxName;
		sandboxName = '';
		if(xs.org.info.IsSandbox == true) {
			sandboxName = ([ SELECT UserName FROM User WHERE IsActive=true LIMIT 1][0]).UserName.substringAfterLast('.');
		} else {
			sandboxName = '$LIVE$';
		}
		return sandboxName;
	}
	
	public static String[] toStringList(Object[] os) {
		if(os==null) return null;
		String[] results = new String[]{};
		for(Object o : os) results.add( (String) o );
		return results;
	}
	
	public static void sendStatusEmail(Map<String,Object> params) { xt.initParams(params);
		String 		name 			= String.valueOf( xt.initFrom(params, 'name'			, 'General Notification' ));
		String 		body			= String.valueOf( xt.initFrom(params, 'body'			, '' ));
		String		status			= String.valueOf( xt.initFrom(params, 'status'			, null ));
		String[] 	toEmails     	= toStringList( (Object[])    ( xt.initFrom(params, 'toEmails'		, null )));

		// String[] 	toEmails     	= new String[]{};
		
		// for(Object o : 					  (Object[])( xt.initFrom(params, 'toEmails'		, null ))) {
		// 	toEmails.add( (String) o );
		// }



		Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();
			mail.setToAddresses( toEmails!=null && toEmails.size()>0 ? toEmails : elfProcessFramework.settings.emailNotificationRecipients  ); 
			mail.setSubject(''
				+ xs.org.info.Name.abbreviate(12)
				+ ' ('+getSandboxName()+ '|' + xs.org.info.InstanceName+')'
				+ ' '  + name
				+ ( status!=null ? ' [' + status+']' : '' )
			);
			mail.setPlainTextBody( body );
		try {
			Messaging.sendEmail(new Messaging.SingleEmailMessage[] { mail });	
		} catch(Exception e) {
			xt.log('SendEmail FAILED',e);
			xt.log('Email Body', body);
		} 
	}	
	
	@future public static void sendStatusEmailFuture(String jsonParams) { Map<String,Object> params = xt.initParams(jsonParams);
		sendStatusEmail(params);
	}
	
	public static void sendStatusEmailUsingAdaptiveFuture(String jsonParams) { Map<String,Object> params = xt.initParams(jsonParams);
		if( Limits.getEmailInvocations() >= Limits.getLimitEmailInvocations() - 4 ) {
			sendStatusEmailFuture(jsonParams);	
		} else {
			sendStatusEmail(params);
		}
	}
	
	
	
}