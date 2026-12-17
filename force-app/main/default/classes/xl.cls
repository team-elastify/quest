//_______________________________________________________________________________________________________________
public without sharing class xl {
//_______________________________________________________________________________________________________________
/*
* (c)2012-2017 elastify GmbH & Co. KG
* All rights reserved.
* Redistribution and use in source and binary forms, with or without modification,
* are permitted provided that the following conditions are met:
*
* Redistributions of source code must retain the above copyright notice,
* this list of conditions and the following disclaimer.
* Redistributions in binary form must reproduce the above copyright notice,
* this list of conditions and the following disclaimer in the documentation
* and/or other materials provided with the distribution.
* 
* Neither the name of elastify GmbH & Co. KG nor the names of its contributors
* may be used to endorse or promote products derived from this software without
* specific prior written permission.
*
* THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS" AND
* ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES
* OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE DISCLAIMED. IN NO EVENT SHALL
* THE COPYRIGHT HOLDER OR CONTRIBUTORS BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL,
* EXEMPLARY, OR CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS
* OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY
* OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE)
* ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.

/*
<class name="xl" longname="xlogs">
	<description>

		force.com library to track, log and monitor into a custom object.
		Also function for limit-analysis and resource usage are included.
		
		C A U T I O N  !
		==============================================================================================
		
		██████╗  ██████╗ ███╗   ██╗██╗████████╗    ███████╗██████╗ ██╗████████╗    ████████╗██╗  ██╗██╗███████╗    ███████╗██╗██╗     ███████╗    ██╗
		██╔══██╗██╔═══██╗████╗  ██║██║╚══██╔══╝    ██╔════╝██╔══██╗██║╚══██╔══╝    ╚══██╔══╝██║  ██║██║██╔════╝    ██╔════╝██║██║     ██╔════╝    ██║
		██║  ██║██║   ██║██╔██╗ ██║╚═╝   ██║       █████╗  ██║  ██║██║   ██║          ██║   ███████║██║███████╗    █████╗  ██║██║     █████╗      ██║
		██║  ██║██║   ██║██║╚██╗██║      ██║       ██╔══╝  ██║  ██║██║   ██║          ██║   ██╔══██║██║╚════██║    ██╔══╝  ██║██║     ██╔══╝      ╚═╝
		██████╔╝╚██████╔╝██║ ╚████║      ██║       ███████╗██████╔╝██║   ██║          ██║   ██║  ██║██║███████║    ██║     ██║███████╗███████╗    ██╗
		╚═════╝  ╚═════╝ ╚═╝  ╚═══╝      ╚═╝       ╚══════╝╚═════╝ ╚═╝   ╚═╝          ╚═╝   ╚═╝  ╚═╝╚═╝╚══════╝    ╚═╝     ╚═╝╚══════╝╚══════╝    ╚═╝

		(IF YOU ARE NO FRAMEWORK AUTHOR)
		
	<description>
	<changelog>
		<v n="1.3.0"> removed improvement limit table text output for system logs							(2018-12-21, douici) </v>
		<v n="1.2.9"> imporved limit table text output for system logs										(2018-12-07, heim) </v>
		<v n="1.2.8"> added getAllLimitsTextForEmail(), added Limit "EmailInvocations"						(2018-02-04, heim) </v>
		<v n="1.2.7"> added some try/catch to make tests execute on org without managed package installed	(2017-06-13, heim) </v>
		<v n="1.2.6"> improved header: added warning														(2017-06-13, heim) </v>
		<v n="1.2.5"> added xl.dump()																		(2017-01-06, heim) </v>
		<v n="1.2.4"> updated to API v36.0																	(2016-03-31, heim) </v>
		<v n="1.2.3"> merged back changes due to accidential fork											(2016-01-31, heim) </v>
		<v n="1.2.2"> started log append mode for logWrite()												(2014-09-01, heim) </v>
		<v n="1.2.1"> added result Id for logWrite()														(2014-08-31, heim) </v>
		<v n="1.2.0"> prepare Non-BETA Release																(2014-08-31, heim) </v>
		<v n="1.1.9"> added active switch																	(2014-03-27, heim) </v>
		<v n="1.1.8"> log as HTML, colored output															(2014-03-26, heim) </v>
		<v n="1.1.7"> spikes																				(2014-03-26, heim) </v>
		<v n="1.1.6"> added description for log() and logWrite() (dev28)									(2014-03-25, heim) </v>
		<v n="1.1.5"> prepend new entries instead of append ==> newest topmost! (dev28)						(2014-03-25, heim) </v>
		<v n="1.1.4"> +timestamp (dev28)																	(2014-03-23, heim) </v>
		<v n="1.1.3"> +timestamp (dev28)																	(2014-03-23, heim) </v>
		<v n="1.1.2"> at log() use instanceof to handle strings better  (dev19)								(2014-03-18, heim) </v>
		<v n="1.1.1"> added milliseconds (dev29)															(2014-03-17, heim) </v>
		<v n="1.1.0"> checked out on dev28. Goal: write a limit tracker. Changed to xml-header				(2014-03-17, heim) </v>
		<v n="1.0.1"> renamed to xl (still limits only) 												 				 	   </v>
		<v n="0.9.1"> new functions 																	 				 	   </v>
		<v n="0.1.0"> created first only for limits, called xlimits 										(2013-10-23, heim) </v>
	</changelog>
</class>
*/
//_______________________________________________________________________________________________________________


//_______________________________________________________________________________________________________________
// new log functions
//_______________________________________________________________________________________________________________
	public static 	boolean			active					= true; // indicates, wheter logs will be written or not


	public static   string			namespace				{get; set;}
	public static   string			objectName				{get; set;}

	public static   id				appendTo				{get; set;}

	public static 	string 			logBody 				{get; set;}
	public static 	datetime		logStart				{get; set;}
	public static 	integer			logStartMilliseconds	{get; set;}


    static {
    	if(namespace==null) 	namespace 	= 'elfXLog__';
    	if(objectName==null) 	objectName 	= 'elfXLog__c';
    }

	public static void logClear() { logBody = ''; }

	public static void log(object o) { log(null,o);	}
	public static void log(string description, object o) {
		//logLineBreaks = '<br>';
		if(!active) 						return;
		if(logStart==null) 		{ logStart 	= datetime.now();  logStartMilliseconds = datetime.now().millisecond(); }
		if(logBody==null) 		logBody 	= '';
		if(description == null) description = '';
		if(description!='' ) {
			description = '' + '<b>' + description + '</b> ' +' ▶ ';
		}
		string logEntry = '';
		if(o instanceof string) {
			logEntry = (string) o;
		} else {
			logEntry = xt.dump(o);
		}

		logBody = ''
			+ '<span class="ts">'+getTimestamp() + '</span> '
			+ description  
			+ logEntry + '<br>' 
			+ logBody
		;




	}


	public static string logWrite(string description, object o) { 
		log(description,o); 
		return logWrite();	
	}
	public static string logWrite(object o) { 
		//log(xs.getType(o));
		log(o);	
		return logWrite();	
	}
	public static string logWrite() {
		//return logExecute(new map<string,object>{});
		return logExecute(null);
	}

/*	
	public static void appendTo(Id logId) {
		appendTo = logId;
		//return logExecute(new map<string,object>{'appendTo' => logId});
	}
*/
	
	public static string logExecute(map<string,object> params) {
		if(params==null) params 				= new map<string,object>(); 
		//Id 				appendTo 				= (Id) params.get('appendTo');
		String 			resultId 				= null;
		String 			useNamespace			= null;
		SObject			log						= null;
		String 			outField				= '';
		if(!active)								return null;
		if(logBody==null || logBody=='') 		return null;
		
	 // determine useNamespace and create object		
		useNamespace							= ''; // assume we are logging into the local namespace first
		try {
			log									= (sobject) Type.forName(useNamespace + objectName ).newInstance();
		} catch(exception e) {
			useNamespace 						= namespace; //'elfXLog__';
			try {
				log								= (sobject) Type.forName(useNamespace + objectName ).newInstance();
			} catch(exception e2) { }	
		}
	 // in append-mode, load existing record	
	 	if( appendTo != null ) {
			string soql = 'select * from ' + useNamespace + objectName+' where Id = \''+ appendTo +'\' ';
			try {
				log 							= xs.query(soql)[0];
			} catch(exception e) { }
	 	}
	 // in append mode do not override Strat__c	
	 	if( appendTo == null && log!=null ) {
			log.put(useNamespace + 'Start__c',				logStart);
			log.put(useNamespace + 'StartMilliseconds__c',	logStartMilliseconds);
	 	}
	 // always set End__c	
		if( log!=null ) {
			log.put(useNamespace + 'End__c',				datetime.now() );
			log.put(useNamespace + 'EndMilliseconds__c',	datetime.now().millisecond() );
		}
		
		outField 						= logBody.unescapeHtml4();
		
	 	if( appendTo != null ) {
			outField += '' 
				//+ '<br/>'
				+ xt.notBlank( log.get(useNamespace + 'Body0__c') ) 
				+ xt.notBlank( log.get(useNamespace + 'Body1__c') )
				+ xt.notBlank( log.get(useNamespace + 'Body2__c') )
				+ xt.notBlank( log.get(useNamespace + 'Body3__c') )
				+ xt.notBlank( log.get(useNamespace + 'Body4__c') )
				+ xt.notBlank( log.get(useNamespace + 'Body5__c') )
				+ xt.notBlank( log.get(useNamespace + 'Body6__c') )
				+ xt.notBlank( log.get(useNamespace + 'Body7__c') )
				+ xt.notBlank( log.get(useNamespace + 'Body8__c') )
				+ xt.notBlank( log.get(useNamespace + 'Body9__c') )
				//+ '<br/>'
			;
	 	}
	 	
		try {
			log.put(useNamespace + 'Body0__c', 	 outField.substring(000000, outField.length() < 025000 ? outField.length() : 025000 ));
			log.put(useNamespace + 'Body1__c', 	 outField.substring(025000, outField.length()-1 < 050000 ? outField.length()-1 : 050000 ));
			log.put(useNamespace + 'Body2__c', 	 outField.substring(050000, outField.length()-1 < 075000 ? outField.length()-1 : 075000 ));
			log.put(useNamespace + 'Body3__c',	 outField.substring(075000, outField.length()-1 < 100000 ? outField.length()-1 : 100000 ));
			log.put(useNamespace + 'Body4__c', 	 outField.substring(100000, outField.length()-1 < 125000 ? outField.length()-1 : 125000 ));
			log.put(useNamespace + 'Body5__c', 	 outField.substring(125000, outField.length()-1 < 150000 ? outField.length()-1 : 150000 ));
			log.put(useNamespace + 'Body6__c', 	 outField.substring(150000, outField.length()-1 < 175000 ? outField.length()-1 : 175000 ));
			log.put(useNamespace + 'Body7__c', 	 outField.substring(175000, outField.length()-1 < 200000 ? outField.length()-1 : 200000 ));
			log.put(useNamespace + 'Body8__c', 	 outField.substring(200000, outField.length()-1 < 225000 ? outField.length()-1 : 225000 ));
			log.put(useNamespace + 'Body9__c', 	 outField.substring(225000, outField.length()-1 < 250000 ? outField.length()-1 : 250000 ));
		} catch(exception e) { } 		// do nothing here, we will get out-of-bounds exceptions all the time!

		try {							// we try not to capture errors on insert. So we have a chance to see an error. Better handling would be cool!
			if( appendTo == null ) {
				insert log;
			} else {
				update log;
				appendTo = null;
			}
			resultId = log.Id;
		} catch(exception e) {} 		// unsure what to do, if insert doesn't work
		logBody = '';
		
		return resultId;
	}

	public static string getTimestamp() {
		return '['+Datetime.now().format('yyyy-MM-dd@HH:mm:ss.S').rightPad(23).replace(' ','0')+']';
	}




//_______________________________________________________________________________________________________________
// older limit functions
//_______________________________________________________________________________________________________________

public static org org = new org();

public static void dump() {
	xt.log( 'Limits',( xl.getAllLimitsText() ) );
}

public static String getAllLimitsTable() {
	string out='';
	org.refresh();
	string  style   = ' style="padding: 0px; margin: 0px;" ';

	for(string name : org.limits.keyset()) {
		integer current = org.limits.get(name).current;
		integer max	    = org.limits.get(name).max;
		if(max>0) {
			out += ''
				+'<tr>'
					+'<td '+style+' >'+''+ name + ''+'</td>'
					+'<td '+style+' align="right">'+ xt.roundNumber( current,0 )+'</td>'
					+'<td '+style+' align="right">'+''+ xt.roundNumber( max,0 )+'</td>'
					+'<td '+style+' align="right">'+ ''+   xt.roundNumber( ((decimal) current) / ((decimal) max) * 100 ,2    ) +'%'+'</td>'
				+'</tr>'
			;
		}
	}


	out = ''
		+'<table style="margin-left: 0px;" cellspacing="0" cellpadding="0"  >' //class="elfAllLimitsTable"
			+'<tr>'
				+'<td '+style+' >'				+'Limit Name'+'</td>'
				+'<td '+style+' align="right">'	+'Actual'+'</td>'
				+'<td '+style+' align="right">'	+'Maximal'+'</td>'
				+'<td '+style+' align="right">'	+'Usage'+'</td>'
			+'</tr>'
			+out
		+'</table>'
	;
	return out;
}

public static String getAllLimitsText() {
	string out=''
			+'\n'
				+''+   ('Limit Name '.rightPad(31,'.')) + ' '
				+'┃ '+ ('Actual '.leftPad(10,'.'))
				+'┃ '+ ('Maximal '.leftPad(12,'.'))
				+'┃ '+ ('Usage '.leftPad(10,'.'))
			+''
			+'\n'
				+''+   (''.rightPad(84,'━')) 
			+''
	;
	org.refresh();

	for(string name : org.limits.keyset()) {
		integer current = org.limits.get(name).current;
		integer max	    = org.limits.get(name).max;
		if(max>0 && current>0) {
			out += ''
				+'\n'
					+''+  (name.rightPad(31,'.')) + ' '
					+'┃ '+ (xt.roundNumber( current,0 )+' ').leftPad(10,'.')
					+'┃ '+ (xt.roundNumber( max,0 )+' ').leftPad(12,'.')
					+'┃ '+ (xt.roundNumber( ((decimal) current) / ((decimal) max) * 100 ,2    ) +'%'+' ').leftPad(10,'.')
				+''
			;
		}
	}


	out = ''
		+out
		+'\n'
	;
	return out;
}

public static String getAllLimitsTextForEmail() {
	return getAllLimitsText()
		.replace('━','*')
		.replace('┃','*')
	;	
}


@TestVisible private static String formatResultRow(String name) {
	return ''
		+'<tr>'
			+'<td>'+'<b>'+ name + '</b>'+'</td>'
//			+'<td>'+ xt.roundNumber( current,0 )+'</td>'
//			+'<td>'+' / '+ xt.roundNumber( max,0 )+'</td>'
//			+'<td>'+ ''+   xt.roundNumber( ((decimal) current) / ((decimal) max) * 100 ,2    ) +'%'+'</td>'
		+'</tr>'
	;
}


public static void addLimit(Map<string,orgLimit> limits, String name,integer current, integer max) {
	orgLimit l;
	l 			= new orgLimit();
	l.name		= name;
	l.current   = current;
	l.max		= max;
	limits.put(name,l);
	//return l;
}


public class orgLimit {
	string 		name;
	integer 	current;
	integer 	max;
}

public class org {
	public Map<string,orgLimit> limits = new Map<string,orgLimit>();

	public org() { }

	public void refresh() {

		addLimit( limits, 'HeapSize'
			,system.limits.getHeapSize()
			,system.limits.getLimitHeapSize()
		);

		addLimit( limits, 'CpuTime'
			,system.limits.getCpuTime()
			,system.limits.getLimitCpuTime()
		);

		addLimit( limits, 'DmlStatements'
			,system.limits.getDmlStatements()
			,system.limits.getLimitDmlStatements()
		);

		addLimit( limits, 'DmlRows'
			,system.limits.getDmlRows()
			,system.limits.getLimitDmlRows()
		);

		addLimit( limits, 'Queries'
			,system.limits.getQueries()
			,system.limits.getLimitQueries()
		);

		addLimit( limits, 'QueryRows'
			,system.limits.getQueryRows()
			,system.limits.getLimitQueryRows()
		);

		addLimit( limits, 'SoslQueries'
			,system.limits.getSoslQueries()
			,system.limits.getLimitSoslQueries()
		);

		addLimit( limits, 'Callouts'
			,system.limits.getCallouts()
			,system.limits.getLimitCallouts()
		);

		addLimit( limits, 'FutureCalls'
			,system.limits.getFutureCalls()
			,system.limits.getLimitFutureCalls()
		);

		addLimit( limits, 'FindSimilarCalls'
			,system.limits.getFindSimilarCalls()
			,system.limits.getLimitFindSimilarCalls()
		);

		addLimit( limits, 'EmailInvocations'
			,system.limits.getEmailInvocations()
			,system.limits.getLimitEmailInvocations()
		);

		addLimit( limits, 'FieldsDescribes'
			,-1
			,-1
			// ,system.limits.getFieldsDescribes()
			// ,system.limits.getLimitFieldsDescribes()
		);

		addLimit( limits, 'PicklistDescribes'
			,-1
			,-1
			// ,system.limits.getPicklistDescribes()
			// ,system.limits.getLimitPicklistDescribes()
		);

	}
}


	//111
/*
	public static void appendTo(Id logId) {
		appendTo = logId;
		Integer i = 0;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		i++;
		//return logExecute(new map<string,object>{'appendTo' => logId});
	}
*/
	



// moved to xtest.cls
	// public static testMethod void test() {
	//     String s = '';
	// 	xl.org.refresh();
	// 	s = xl.getAllLimitsTable();
	// }



/*
public static String heap() {
	return formatResult('Heap', system.limits.getHeapSize(), system.limits.getLimitHeapSize() ) ;
}

public static String cpuTime() {
	return formatResult('CPU Time', system.limits.getCpuTime(), system.limits.getLimitCpuTime() ) ;
}

public static String DmlStatements() {
	return formatResult('DML Statements', system.limits.getDmlStatements(), system.limits.getLimitDmlStatements() ) ;
}

public static String soqlQueries() {
	return formatResult('SOQL Qeries', system.limits.getQueries(), system.limits.getLimitQueries() );
}

public static String fieldsDescribes() {
	return formatResult('Fields Describes', system.limits.getFieldsDescribes(), system.limits.getLimitFieldsDescribes() );
}

public static String picklistDescribes() {
	return formatResult('Picklist Describes', system.limits.getPicklistDescribes(), system.limits.getLimitPicklistDescribes() );
}







private static String formatResult(String name, Integer current, Integer max) {
	return ''
		+'<b>'+ name + '</b> : ' + xt.roundNumber( current,0 )  +' / '+ xt.roundNumber( max,0 )
		+ ' ('+   xt.roundNumber( ((decimal) current) / ((decimal) max) * 100 ,2    ) +'%)'
	;
}
*/



}