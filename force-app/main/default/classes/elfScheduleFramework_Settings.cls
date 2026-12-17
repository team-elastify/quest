public class elfScheduleFramework_Settings { 
//_______________________________________________________________________________________________________________
/*
* (c)2012-2016 elastify GmbH & Co. KG
* All rights reserved.

<class>
	<description> Main Framework Settings (Org-specific settings go here) </description>
	<changelog>
		<v n="1.0.2"> added elfSchedule_qmAccountUpdate()													(2022-05-25, villalta) </v>
		<v n="1.0.1"> updates																				(2017-04-03) </v>
		<v n="1.0.0"> start track																			(2016-06-29) </v>
	</changelog>
</class>
*/
//_______________________________________________________________________________________________________________
	
	public static Boolean			invoked								{ get; set; } // fake value to enforce inclusion
	

//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// Register one elfScheduleFramework.Schedudle per action
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

	static {
		elfScheduleFramework.register( 'qmAccountUpdate', new elfSchedule_qmAccountUpdate() );	
	}
	

//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// Subclass elfScheduleFramework.Schedule to define what actually will happen
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

	public class elfSchedule_qmAccountUpdate extends elfScheduleFramework.Schedule {
		
		public override void dispatcher() {
			List<Task>			tasks					= new List<Task>();
			Integer				numberOfDays			= Date.daysInMonth(Date.today().year(), Date.today().month());
			Date				lastDayOfMonth			= Date.newInstance(Date.today().year(), Date.today().month(), numberOfDays);
			List<Account>		accs					= (List<Account>) xs.query('select * from Account WHERE qmTiering__c = \'1\' OR qmTiering__c = \'2\' ');
			
			for(Account acc : accs){
				if(acc.qmTiering__c == '1' || (acc.qmTiering__c == '2' && (Math.mod(Date.today().month(), 2)) == 0)){
					Task			task				= new Task();
					task.WhatId							= acc.Id;
					task.ActivityDate					= lastDayOfMonth;
					task.Status							= 'Not Started';
					task.Subject						= 'Monthly Meeting';
					task.OwnerId						= acc.OwnerId;
					task.qmTieringPlan__c				= true;
					tasks.add(task);
				}
			}
			// insert tasks;
		}
	}
}