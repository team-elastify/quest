public without sharing class elfScheduleFramework { 
//_______________________________________________________________________________________________________________
/*
* (c)2012-2017 elastify GmbH & Co. KG
* All rights reserved.

<class name="" longname="">
	<description>

        ...

	</description>
	<require>
	</require>
	<changelog>
		<v n="0.1.1"> added elf prefix for Name__c															(2017-04-03, heim) </v>
		<v n="0.1.0"> created																				(2016-06-15, heim) </v>
	</changelog>
</class>
*/
//_______________________________________________________________________________________________________________


//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// Execute and Dispatch
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

	private static Boolean										settingsInvoked						= elfScheduleFramework_Settings.invoked;

	public 	static Map<String,elfScheduleFramework.Schedule> 	schedules							{ get; set; }
	public 	static Boolean										disabled							{ get; set; }


	public static void register(String name, elfScheduleFramework.Schedule schedule) {
		if(schedules==null) schedules = new Map<String,elfScheduleFramework.Schedule>();
		schedule.name = name; 
		schedules.put( name , schedule );
	}
	
	public static elfScheduleFramework.Schedule get(String name) {
		return schedules.get( name );
	}
	
	public static Boolean exists(String name) {
		return ( schedules.get( name ) != null ) ? true : false ; 
	}

	public static elfScheduleFramework.Schedule[] getAll() {
		return schedules.values();
	}
	
	public static String[] getNames() {
		return new List<String>( schedules.keySet() );
	}

	public static void execute() { 												// general execute - IMPORTANT : designed to run in trigger context (on elfScheduleJob__c)
		if(trigger.isInsert && trigger.isBefore && !Test.isRunningtest()) { 
			// CAUTiON : no sj.Id available here!
		}
		if(trigger.isInsert && trigger.isAfter && !Test.isRunningtest()) { 		// at isBefore, you have not yet an sj.Id - so dispatcher schould operate at isAfter 
			for( elfScheduleJob__c sj : (elfScheduleJob__c[])trigger.new ) {
				dispatcher( sj );
			}	
		}
	}
	
	private static void dispatcher( elfScheduleJob__c sj ) { 					// general internal dispatcher for ANY scheduled jobs
		String 			name = sj.elfName__c;
		Id 				bpid = null; 
		elfScheduleFramework.Schedule s = get( name );
		s.job 							= sj;
		if(s!=null) s.dispatcher();
		// xt.logMail('elfScheduleFramework :: dispatcher', sj );
	}

	
	public abstract class Schedule {
		public String 											name								{ get; set; }	
		public elfScheduleJob__c 								job									{ get; set; }	
		public virtual void dispatcher() { }
	}
	


}