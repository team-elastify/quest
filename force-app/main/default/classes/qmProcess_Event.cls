//_______________________________________________________________________________________________________________
/*
* (c)2012-2026 elastify GmbH & Co. KG
* All rights reserved.

<class>
	<description> Process Dispatcher for Event (Event-specific logic only, shared logic goes into qmProcess_Activity) </description>
	<changelog>
		<v n="1.0.0"> start track																			(2026-12-17, buerger) </v>
	</changelog>
</class>
*/
//_______________________________________________________________________________________________________________
public virtual without sharing class qmProcess_Event extends qmProcess_Activity {

	public virtual override void init() {
		super.init();
	}

	public virtual override void dispatcher() {
		elfProcess.triggerContext tc = this.triggerContext;
		if(!tc.isExecuting) return; 						
		//... stuff before standard behaviour
		super.dispatcher();
		//... stuff after standard behaviour
	}

	public virtual override void tester() {
		super.tester();	
	}

}
