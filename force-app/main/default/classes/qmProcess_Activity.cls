//_______________________________________________________________________________________________________________
/*
* (c)2012-2026 elastify GmbH & Co. KG
* All rights reserved.

<class>
	<description> Shared process logic for Task and Event (base class of qmProcess_Task and qmProcess_Event) </description>
	<changelog>
		<v n="1.0.0"> start track																			(2026-12-17, buerger) </v>
	</changelog>
</class>
*/
//_______________________________________________________________________________________________________________
public virtual without sharing class qmProcess_Activity extends elfProcess.entity implements elfProcess.IEntity {

	public virtual override void init() {
		super.init();
	}

	public virtual override void dispatcher() {
		elfProcess.triggerContext tc = this.triggerContext;
		if(!tc.isExecuting) return; 						
		//... stuff before standard behaviour
		super.dispatcher();
		//... stuff after standard behaviour
		setContactOrLead(tc);
	}

	public virtual void setContactOrLead( elfProcess.triggerContext tc ){
		if(!((tc.isInsert || tc.isUpdate) && tc.isBefore)){ return; }

		for(SObject obj : tc.newObjects){
			Id 				whoId 	= (Id)obj.get('WhoId');
			SObjectType 	whoType = whoId?.getSobjectType();

			obj.put('qmLead__c'		, whoType == Lead.SObjectType 		? whoId : null);
			obj.put('qmContact__c'	, whoType == Contact.SObjectType 	? whoId : null);
		}
	}

	public virtual override void tester() {
		super.tester();	
	}

}
