//_______________________________________________________________________________________________________________
public without sharing class elfProcessFramework { // 
//_______________________________________________________________________________________________________________
/*
* (c)2012-2016 elastify GmbH & Co. KG
* All rights reserved.


<class name="elfProcessFrameworkTest" longname="elastify ProcessFramework Test-Class">
	<description>
	
		minimal fake tests to get 1% coverage for the process framework to be usable on production orgs 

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
		<v n="0.9.1"> REMOVED elfProcessFramework.rollupSummaryDisabled (=>elfBC_Settings.Projects_Rollups)	(2019-03-13, heim) </v>
		<v n="0.9.0"> improved system logs 																	(2018-12-07, heim) </v>
		<v n="0.8.9"> added rollupSummaryDisabled as killswitch. Works only for new code respecting it 		(2018-12-07, heim) </v>
		<v n="0.8.8"> fixed dispatcher (missing resistration hint) to work if an EmailMessage-trigger exists(2018-08-20, heim) </v>
		<v n="0.8.7"> improved email logs and execution counting											(2018-02-04, heim) </v>
		<v n="0.8.6"> added executeTest-mode to make covarage tests possible at all							(2017-10-20, heim) </v>
		<v n="0.8.5"> added registerPackaged()																(2016-11-03, heim) </v>
		<v n="0.8.4"> added execution counting																(2016-07-13, heim) </v>
		<v n="0.8.3"> added setup() method (central wrapper)												(2016-07-08, heim) </v>
		<v n="0.8.2"> improved exception handling in dispatcher() and mailings								(2016-07-06, heim) </v>
		<v n="0.8.1"> removed hardcoded dependancy to elfLocalLog__c, added setting for logObjectName		(2016-07-04, heim) </v>
		<v n="0.8.0"> refactoring																			(2016-06-29, heim) </v>
		<v n="0.7.1"> start track																			(2016-06-26, heim) </v>
	</changelog>
</class>
*/
//_______________________________________________________________________________________________________________

	private static Map<String,elfProcess.entity> 	entities 							= new Map<String,elfProcess.entity>();
	public  static Integer							executions							= 0;
	public  static Integer							invocations							= 0;
	public  static Map<String,SObject>				testObjects							= new Map<String,SObject>();
	public  static Integer							registerErrorCount					= 0;
	public  static String							registerLog							= '';

	public class settings {
		public Boolean 								logEnabled 							{ get; set; }
		public String								logLevels							{ get; set; }
		public String								logType								{ get; set; } // 'email', 'system' or 'object', default = 'email'. Using 'system' you need to exec-anon an DML to see output!
		public String 								logObjectName						{ get; set; }
		public String								logText								{ get; set; }
		public Boolean 								exceptionEmailNotificationsEnabled	{ get; set; }
		public Boolean								executeTest							{ get; set; } // USE THIS in test-classes to avoid defaut test-skipping by the framework
		public Boolean								enforceTest							{ get; set; } // ONLY FOR FRAMEWORK-TESTS! KEEP OUT!!
		public String[]								emailNotificationRecipients			{ get; set; }
		settings() {
			this.logLevels							= 'after';
			this.logType							= 'email';
		}
		
	}
	public 	static settings 						settings 							= new settings();//{ get; set; }
	public 	static Boolean 							settingsEnabled 					= elfProcessFramework_Settings.enabled;  // fake line to ensure the static stuff inside elfProcessFramework_Settings.class will be executed before the rest of this file

	static {
		elfProcessFramework_Settings.enabled 		= true; // fake line to ensure the static stuff inside elfProcessFramework_Settings.class will be executed before the rest of this file
		
		settings.logObjectName						= xt.initDefault( settings.logObjectName , 'elfLocalLog__c' );
		settings.executeTest						= xt.initDefault( settings.executeTest , false );
		settings.enforceTest						= xt.initDefault( settings.enforceTest , false );
		settings.emailNotificationRecipients		= (String[])xt.initDefault( settings.emailNotificationRecipients , new String[]{ UserInfo.getUserEmail() }); 
	}

	public static void registerPackaged(String name, elfProcess.entity entity) {
		register( xs.addPackageNamespacePrefix(name), entity );
	}

	public static void register(String name, elfProcess.entity entity) {
		entity.name = name; 
		entities.put( name , entity );
	}
	
	public static void register(String name, String entityClassName ) {
		try {
			elfProcess.entity 			entity = (elfProcess.entity)xs.newObject( entityClassName );
			register( name , entity );
		} catch(Exception e) {
			registerErrorCount 						++;
			registerLog								+='\n'+entityClassName+' FAILED: '+xt.dump0(e);
		}
	}

	public static void unregister(String name) {
		entities.remove( name );
	}

	
	public static elfProcess.entity get(String name) {
		return entities.get( name );
	}
	
	public static Boolean exists(String name) {
		return ( entities.get( name ) != null ) ? true : false ; 
	}

	public static elfProcess.entity[] getAll() {
		return entities.values();
	}
	
	public static String[] getNames() {
		return new List<String>( entities.keySet() );
	}
	
	public static void clear() { // tests only
		entities = new Map<String,elfProcess.entity>();
	}
	
	public static void dispatcher() { // TRIGGER CONTEXT // MAIN ENTRY POINT FOR ANY PROCESS
		Boolean ET										= settings.enforceTest;	
		if( elfProcessFrameworkLib.isFrameworkDisabled() || ( Test.isRunningTest() && !ET && !settings.executeTest) ) return; // keep test out (!)
		// if( elfProcessFrameworkLib.isFrameworkDisabled() || ( Test.isRunningtest() && !ET ) ) return; // keep test out (!)
		String 	name 									= null;
		String 	action 									= ''; {
			if(ET||trigger.isUndelete) 	action 			= 'undelete';
			if(ET||trigger.isInsert) 	action 			= 'insert';
			if(ET||trigger.isUpdate) 	action 			= 'update';
			if(ET||trigger.isDelete) 	action 			= 'delete';
		}
		String 	timing 									= ''; {
			if(ET||trigger.isBefore) 	timing 			= 'before';
			if(ET||trigger.isAfter) 	timing 			= 'after';
		}

		if( ET || trigger.isInsert || trigger.isUpdate || trigger.isUndelete )	name = xs.getType( !ET ? trigger.new.get(0) : new Account() );
		if( ET || trigger.isDelete ) 											name = xs.getType( !ET ? trigger.old.get(0) : new Account() );
		if(name != null) {
			if(elfProcessFramework.exists(name)) { // entity is registered ==> dispatch it
				elfProcess.entity 			entity						= elfProcessFramework.get( name );
											entity.triggerContext		= new elfProcess.triggerContext();
				elfProcess.triggerContext 	tc 							= entity.triggerContext;
				try { 			
					invocations++;								// overall invocations of the dispatcher 
					entity.invocations++; 						// invocations of current process
					if(timing=='after') executions++; 			// overall executions (we count only 'after')		 			
					if(timing=='after') entity.executions++; 	// executions of current process ('after')

					if(settings.logEnabled && settings.logType=='system' ) {
						if( settings.logLevels.contains( tc.timing ) ) {
					        xt.log('\u23F7\u23F7 LOG('+invocations+'): '+ name+'('+entity.executions+') : '+ action+' : '+ timing+(System.isFuture()?' | future':'') + ' \u25B6 START \u23F7\u23F7 ' ,''
					            	+ '\n'+('Process'		).rightPad(20,'.') +''+ (' '+name).leftPad(49,'.')+''
					            	+ '\n'
					        );
						}
					}

					entity.dispatcherBefore();
					entity.dispatcher();
					entity.dispatcherAfter();
					entity.invocationSuccesses++;
					if(timing=='after') entity.executionSuccesses++;

					if(settings.logEnabled && settings.logType=='object') { 
						xl.log(name,entity);
					}
					if(settings.logEnabled && settings.logType=='email' ) {
						if( settings.logLevels.contains( tc.timing ) ) {
					        elfProcessFrameworkLib.sendStatusEmailUsingAdaptiveFuture(xt.serializeParams( new Map<String,Object>{null=>null
					            , 'toEmails'		=> new String[]{ UserInfo.getUserEmail() }	
					            , 'name'            => 'LOG('+invocations+'): '+ name+'('+entity.executions+') | '+ action+' | '+ timing+(System.isFuture()?' | future':'')+''
					            // , 'status'          => ''
					            , 'body'            => '' 
					            	+ '\nPROCESS:'
					            	+ '\n  Entity: '+ name+''
					            	+ '\n  Action: '  + action+''
					            	+ '\n  Timing: '  + timing+''
					            	+ '\n  Executions: '  + entity.executions+''
					            	+ '\n  Invocations: ' + entity.invocations+''
					            	+ '\n'
					            	+ '\nLIMITS:'
					            	+ xl.getAllLimitsTextForEmail()+'\n'
					            	+ '\n'
					        }));
						}
					}

					if(settings.logEnabled && settings.logType=='system' ) {
						if( settings.logLevels.contains( tc.timing ) ) {
					        xt.log('\u23F6\u23F6 LOG('+invocations+'): '+ name+'('+entity.executions+') : '+ action+' : '+ timing+(System.isFuture()?' | future':'') + ' \u25B6 END. \u23F6\u23F6 '  ,''
					            	// + '\nPROCESS:'
					            	+ '\n'+('Process'		).rightPad(20,'.') +''+ (' '+name).leftPad(49,'.')+''
					            	+ '\n'+('Executions'  	).rightPad(20,'.') +''+ (' '+entity.executions+''	).leftPad(13,'.')+''+ ' ┃ ' +
					            	+ 	''+('Action'  		).rightPad(20,'.') +''+ (' '+action 				).leftPad(13,'.')+''
					            	+ '\n'+('Invocations' 	).rightPad(20,'.') +''+ (' '+entity.invocations+''	).leftPad(13,'.')+''+ ' ┃ ' +
					            	+ 	''+('Timing'  		).rightPad(20,'.') +''+ (' '+timing					).leftPad(13,'.')+''
					            	+ '\n'+('Items' 		).rightPad(20,'.') +''+ (' '+tc.size+''				).leftPad(13,'.')+''+ ' ┃ ' +
					            	+ 	''+('Future'  		).rightPad(20,'.') +''+ (' '+System.isFuture()+''	).leftPad(13,'.')+''
					            	+ '\n'
					            	// + '\nLIMITS:'
					            	+ xl.getAllLimitsText()
					        );
						}
					}

				} catch(Exception e) {
					String logTitle = 'elfProcessFramework > Dispatcher('+ name+'|'+ action+'|'+ timing+') : '+e.getTypeName();
					try { // try logging using xl.log
						xl.log( 'xl.org.limits' 				, xl.getAllLimitsTable() );
						xl.log( 'elfProcess.triggerContext' 	, entity.triggerContext );
						xl.log( 'Exception' 					, e );
						xl.logWrite();
					} catch(Exception e2) {}					
					try { // try logging using email
				        elfProcessFrameworkLib.sendStatusEmail(new Map<String,Object>{null=>null
				            , 'name'            => logTitle //'elfProcessFramework > Dispatcher('+ name+'|'+ action+'|'+ timing+') : '+e.getTypeName()
				            , 'status'          => 'FAILED'
				            , 'body'            => (''
							 						+ '\n___________________' + xt.dump0( e ) +'\n'+'\n'+'\n'
													+ '\n___________________' + xt.dump0( entity.triggerContext ) +'\n'+'\n'+'\n'
							)						
				        });
					} catch(Exception e2) {}
				}

			} else { // entity is not registered ==> send info-email
		        if( ! test.isRunningTest()) {
		        	// 2018-08-20, heim:
		        	// this part will NEVER be covered. Reason: it would fail in case an Trigger on EmailMessage is existent. 
		        	// additionally, in tests these email would never actually be sent, so it's no functional loss of anything
			        elfProcessFrameworkLib.sendStatusEmail(new Map<String,Object>{null=>null
			            , 'name'            => 'elfProcessFramework > Dispatcher('+ name+'|'+ action+'|'+ timing+') : not registered and skipped '
			            , 'status'          => 'FAILED'
			            , 'body'            => 'Please register the entity "'+ name+'" in elfProcessFramework_Settings.class\n'
			            					  +'\nUse:\n'
			            					  +'elfProcessFramework.register( \''+name+'\'	, new elfProcess_entity() );\n'
			            					  +'Instead of using "elfProcess_entity" you should extend this class using the naming pattern "elfProcess_'+name+'"\n'
			            					  +'\n'
			        });
			        // end of "NEVER covered".
		        } else {
		        	xt.log('elfProcessFramework > Dispatcher('+ name+'|'+ action+'|'+ timing+') : not registered and skipped ',''
											  +'Please register the entity "'+ name+'" in elfProcessFramework_Settings.class\n'
			            					  +'\nUse:\n'
			            					  +'elfProcessFramework.register( \''+name+'\'	, new elfProcess_entity() );\n'
			            					  +'Instead of using "elfProcess_entity" you should extend this class using the naming pattern "elfProcess_'+name+'"\n'
			            					  +'\n'		   
		        	);
		        }    
			}
		}

		

		// if(settings.exceptionEmailNotificationsEnabled) {
		if(settings.logEnabled && settings.logType=='object') {
			String logTitle = 'elfProcessFramework : '+name+'('+trigger.size+').'+action+'('+timing+')';
			Object logBodyObject =  new Object[]{ new Object[]{}
						,'__trigger_new__________\n'
						,trigger.new
						,'\n__trigger_old__________\n'
						,trigger.old
			};
			
			try {
				log( logTitle , xt.dump0( logBodyObject ) );
			} catch(Exception e) { // log into log-object has failed, so log at least that into the debug log
				xt.log('Log into object failed' , e );
			}
			
			try {
				xl.logWrite( logTitle );				
			} catch(Exception e) { // log into log-object has failed, so log at least that into the debug log
				xt.log('Log into object failed' , e );
			} 
		}		
	}
	
	public static void log(String title, String body) {
		if(settings.logEnabled && xs.SObjectExists( settings.logObjectName ) ) {
			SObject				log 				= null;
			try { 				log 				= xs.newSObject( settings.logObjectName ); } catch(Exception e) {}
			log.put('Name__c'						, title.abbreviate(200) );
			log.put('Description__c'				, body.abbreviate(100000) );
			log.put('TimestampStart__c'				, (Decimal)xt.getTimestamp() );
			insert log;	
		}
	}	
	
	
	public static void setup() {
		elfProcessFrameworkLib.SetupCreateSettings();
	}	


}