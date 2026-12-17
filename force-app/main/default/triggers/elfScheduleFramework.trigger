trigger elfScheduleFramework on elfScheduleJob__c (after delete, after insert, after undelete, after update, before delete, before insert, before update) { 
	
	elfScheduleFramework.execute();
	
}