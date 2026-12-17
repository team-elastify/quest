//_______________________________________________________________________________________________________________
/*
* (c)2012-2016 elastify GmbH & Co. KG
* All rights reserved.

<class>
	<description> Main Framework Settings (Org-specific settings go here) </description>
	<changelog>
		<v n="1.0.0"> start track																			(2022-05-25, villalta) </v>
	</changelog>
</class>
*/
//_______________________________________________________________________________________________________________

public class elfSchedule_qmAccountUpdate implements Schedulable {
	
	public void execute(SchedulableContext sc) {
		elfScheduleJob__c	job				= null;
		job									= new elfScheduleJob__c();
		job.elfName__c						= 'qmAccountUpdate';
		insert job;
	}
}