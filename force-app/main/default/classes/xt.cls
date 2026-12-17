//_______________________________________________________________________________________________________________
public without sharing virtual class xt {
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


<class name="xt" longname="xtools">
	<description>

		force.com multi-purpose tool library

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
	<require>
		// has no dependencies! keep it like that!
	</require>
	<changelog>
		<v n="2.2.2"> added getCurrentUser() as cached mechanism to fetch all user fields 					(2020-12-06, heim) </v>
		<v n="2.2.1"> added so...() methods to safely access SObjects 										(2020-12-05, heim) </v>
		<v n="2.2.0"> added initDefault() as enhancement for initFrom(). Purpose: enforce default value		(2020-12-05, heim) </v>
		<v n="2.1.9"> corrected CurrencyType cache mechanism using a getter method		 					(2020-10-21, douici) </v>
		<v n="2.1.8"> added check whern CurrencyType does not exist on orgs		 							(2020-10-21, douici) </v>
		<v n="2.1.7"> added cacheCurrencyTypes and cacheCorporateCurrencyType		 						(2020-10-14, douici) </v>
		<v n="2.1.6"> added toDecimal()				 														(2020-03-31, heim) </v>
		<v n="2.1.5"> added new overload logMail(title,toEmail,object)				 						(2020-02-24, heim) </v>
		<v n="2.1.4"> added recordsFrom(source,key) to get a list of SObject[] from params  				(2019-12-10, heim) </v>
		<v n="2.1.3"> added recordFrom(source,key) to get SObjects from params  							(2019-12-03, heim) </v>
		<v n="2.1.2"> added isBlank()																		(2018-12-04, heim) </v>
		<v n="2.1.1"> added setMerge()																		(2018-11-28, heim) </v>
		<v n="2.1.0"> fixed getRecordCount()																(2018-08-27, douici) </v>
		<v n="2.0.9"> added currencyGetCorporateIsoCode														(2018-08-14, heim) </v>
		<v n="2.0.8"> added overload for implode(glue, Set<Id> pieces), fixed overloads for null-strings	(2018-07-02, heim) </v>
		<v n="2.0.7"> fixed explode(null) to return an empty list											(2018-06-21, heim) </v>
		<v n="2.0.6"> added userLocaleDecimalSeparator and userLocaleThousandSeparator						(2018-06-14, heim) </v>
		<v n="2.0.5"> added try-catch around send Email at sendStatusEmail()								(2018-06-04, heim) </v>
		<v n="2.0.4"> added currencyExchangeRates()															(2017-07-26, heim) </v>
		<v n="2.0.3"> added jsonSanitize()																	(2017-07-21, heim) </v>
		<v n="2.0.2"> added currencySymbol()																(2017-07-07, heim) </v>
		<v n="2.0.2"> improved header: added warning														(2017-06-13, heim) </v>
		<v n="2.0.1"> adden mapAdd for Id-keys																(2017-06-07, heim) </v>
		<v n="2.0.0"> improved stripHTMLTags()																(2017-03-21, heim) </v>
		<v n="1.9.9"> fixed initFrom() to deal with params=null												(2017-03-08, heim) </v>
		<v n="1.9.8"> added listUnique(Object[]) and listUnique(SObject)									(2017-01-17, heim) </v>
		<v n="1.9.7"> brought back denull for strings, too													(2017-01-09, heim) </v>
		<v n="1.9.6"> added stringEscapeHtmlTags()															(2017-01-06, heim) </v>
		<v n="1.9.5"> changed denull(String[] l) to denull(Object[] l)										(2017-01-05, heim) </v>
		<v n="1.9.4"> changed getPageParam() to work unescaped and added getPageParamEscaped()				(2017-01-04, heim) </v>
		<v n="1.9.3"> added initField()																		(2016-12-20, heim) </v>
		<v n="1.9.2"> added mapAdd()																		(2016-12-19, heim) </v>
		<v n="1.9.1"> improved sendStatusEmail(), added logMail()											(2016-07-06, heim) </v>
		<v n="1.9.0"> added a couple more initDefault() typed overloads to cover most usecases				(2016-07-06, heim) </v>
		<v n="1.8.9"> added added err() to log errors, improved exception-renderer							(2016-07-06, heim) </v>
		<v n="1.8.8"> added status Emails from elfProcessFrameworkLib										(2016-07-05, heim) </v>
		<v n="1.8.7"> added abstract class xt.InitBase to create contructor-free class-derivations			(2016-07-05, heim) </v>
		<v n="1.8.6"> changed xt.log()																		(2016-07-04, heim) </v>
		<v n="1.8.5"> renamed getFrom() to initFrom(), added initDefault()									(2016-07-04, heim) </v>
		<v n="1.8.4"> added listIds(), sorted all list-methods and set-methods								(2016-06-29, heim) </v>
		<v n="1.8.3"> changed initParams(), optimized serializeAny()										(2016-06-28, heim) </v>
		<v n="1.8.2"> added listMerge()																		(2016-06-26, heim) </v>
		<v n="1.8.1"> added initParams()																	(2016-06-25, heim) </v>
		<v n="1.8.0"> added getFrom(), stringFrom()															(2016-06-25, heim) </v>
		<v n="1.7.9"> added randBetween(), replaceUmlauts(), md5() and randMd5()							(2016-06-25, heim) </v>
		<v n="1.7.8"> updated dump-methods to use xt.serializeAny() instead of System.serializePretty()		(2016-06-25, heim) </v>
		<v n="1.7.7"> added getType()																		(2016-04-20, heim) </v>
		<v n="1.7.6"> extended denull for string[]															(2016-04-10, heim) </v>
		<v n="1.7.5"> updated to API v36.0																	(2016-03-31, heim) </v>
		<v n="1.7.4"> added serializeAny()																	(2016-01-25, heim) </v>
		<v n="1.7.3"> improved getType() added "Exception", improved dump() to support Exception			(2016-01-14, heim) </v>
		<v n="1.7.2"> added getTimestamp()																	(2015-07-26, heim) </v>
		<v n="1.7.1"> added stirngUpperCaseFirst()															(2015-02-02, heim) </v>
		<v n="1.7.0"> moved testmethod to xtest.cls, upgraded API version to 32.0							(2014-11-29, heim) </v>
		<v n="1.6.1"> added toInteger(), toDouble(), 														(2014-09-20, heim) </v>
		<v n="1.6.0"> added toInteger(), toDouble(), 														(2014-09-20, heim) </v>
		<v n="1.5.9"> added License Block																	(2014-09-17, heim) </v>
		<v n="1.5.8"> added denull(), setSort()																(2014-09-12, heim) </v>
		<v n="1.5.7"> improved getPageParam()																(2014-09-11, heim) </v>
		<v n="1.5.6"> added notBlank(), removed getComponent() in favour of xc.cls							(2014-09-03, heim) </v>
		<v n="1.5.5"> added redundant version getType() to avoid dependency to xs.cls						(2014-09-03, heim) </v>
		<v n="1.5.4"> added getComponent(), moved getUserProfile to xs.cls to avoid dependency				(2014-08-26, heim) </v>
		<v n="1.5.3"> ROLLED BACK: added getUserProfile()                      								(2014-08-20, heim) </v>
		<v n="1.5.2"> added encodeJs                                      									(2014-06-28, heim) </v>
		<v n="1.5.1"> added getUrlBase()                                      								(2014-06-28, heim) </v>
		<v n="1.5.0"> added getRecordCount() for more than 50k records                                      (2014-04-24, heim) </v>
		<v n="1.4.9"> added getMicroTime(), wait()									 						(2014-03-25, heim) </v>
		<v n="1.4.8"> added in header <require>, added '|' at explode()				 						(2014-03-23, heim) </v>
		<v n="1.4.7"> added dump0										 									(2014-03-15, heim) </v>
		<v n="1.4.6"> added listRemove, listContainsAll, refactored tests 									(2014-03-15, heim) </v>
		<v n="1.4.5"> added msg(), listUnique(), coverage back to 100% :-) 									(2014-03-14, heim) </v>
		<v n="1.4.4"> added listSort(): case insensitive sorting of lists, changed header to xml-format 	(2014-03-14, heim) </v>
		<v n="1.4.3"> ... 																								 	   </v>
		<v n="1.4.1"> getDefaultPricebook fix 																			 	   </v>
		<v n="1.4.0"> renamed to xt  																					 	   </v>
		<v n="1.3.3"> refactoring 																						 	   </v>
		<v n="1.3.2"> refactoring 																						 	   </v>
		<v n="1.3.1"> added the long awaited dump() method!! ;-) 														 	   </v>
		<v n="1.3.0"> Major release, genaral refactoring 																 	   </v>
		<v n="1.2.1"> fixed buggy round function 																		 	   </v>
		<v n="1.2.0"> added triggerRollup 																				 	   </v>
		<v n="1.1.7"> start track 																						 	   </v>
	</changelog>
</class>
*/
//_______________________________________________________________________________________________________________

// get current login User fully loaded 
private static User	currentUser 		= null;	
public  static User getCurrentUser() {
	if(currentUser==null) {
		currentUser 					= (User)xs.query('select * from User where Id = \''+UserInfo.getUserId()+'\'')[0];
	}
	return currentUser;
} 

// SObject Safe Access

public static Object soSet(SObject o, String fieldName, Object value) {
	Object result						= null;
	try {
		o.put( fieldName , value );
		result 							= value;
	} catch(Exception e){}
	return o;
}  

public static Object soInitDefault(SObject o, String fieldName, String defaultValue) { 
	return initField(o, fieldName, defaultValue);
}

public static Object soGet(SObject o, String fieldName) {
	return soGet(o, fieldName, null);
}
public static Object soGet(SObject o, String fieldName, Object substitueValue) {
	Object result 						= null;
	try {
		result							= o.get( fieldName );
	} catch(Exception e){
		result							= substitueValue;
	}
	return result;
}  

// currency stuff

private static SObject[] 	cacheCurrencyTypes 								{ get; set; }
private static SObject 		cacheCorporateCurrencyType 						{ get; set; }

public static SObject[] 	getCacheCurrencyTypes() 	{
	if( xs.org.get('CurrencyType') != null && xt.cacheCurrencyTypes == null ) {
		xt.log('NULL');
		xt.cacheCurrencyTypes = xs.query('select * from CurrencyType');
	}
	
	return xt.cacheCurrencyTypes; 
}

public static SObject		getCacheCorporateCurrencyType() 	{
	if( xs.org.get('CurrencyType') != null && xt.cacheCorporateCurrencyType == null ) {
		xt.log('NULL');
		xt.cacheCorporateCurrencyType = xs.query('select * from CurrencyType where IsCorporate=true ')[0];
	}
	
	return xt.cacheCorporateCurrencyType; 
}

// currency stuff ends

public virtual class InitBase { 
	public InitBase() { 								this.init(); }
	public InitBase(ApexPages.StandardController sc) { 	this.init(); } 
	public virtual void init() { }
}

//__ Emails

public  static String[]	defaultNotifyEmails		= new String[]{ UserInfo.getUserEmail() };	
private static String	sandboxName				= null;

public 	static String getSandboxName() {
	if(sandboxName!=null) return sandboxName;
	sandboxName = '';
	if(xs.org.info.IsSandbox == true) {
		sandboxName = ([ SELECT UserName FROM User WHERE IsActive=true LIMIT 1][0]).UserName.substringAfterLast('.');
	} else {
		sandboxName = '$LIVE$';
	}
	return sandboxName;
}

public static void sendStatusEmail(Map<String,Object> params) { xt.initParams(params);
	String 		name 			= String.valueOf( xt.initFrom(params, 'name'			, 'General Notification' ));
	String 		body			= String.valueOf( xt.initFrom(params, 'body'			, '' ));
	String		status			= String.valueOf( xt.initFrom(params, 'status'			, null ));
	String[] 	toEmails     	= (String[])    ( xt.initFrom(params, 'toEmails'		, null ));

// xt.log('sendStatusEmail',toEmails);
	Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();
		mail.setToAddresses( toEmails!=null && toEmails.size()>0 ? toEmails : defaultNotifyEmails ); 
		mail.setSubject(''
			+ xs.org.info.Name.abbreviate(12)
			+ ' ('+getSandboxName()+ '|' + xs.org.info.InstanceName+')'
			+ ' '  + name
			+ ( status!=null ? ' [' + status+']' : '' )
		);
		mail.setPlainTextBody( body );
	try { 
		Messaging.sendEmail(new Messaging.SingleEmailMessage[] { mail });	
// xt.log('sendStatusEmail.success');
	} catch(Exception e) {
// xt.log('sendStatusEmail.error');
		xt.log(e);
	} 

}	



public static void logMail( String title, String toEmail, Object o ) {
	sendStatusEmail(new Map<String,Object>{null=>null
	    , 'toEmails'		=> new String[]{ xt.initDefault( toEmail, UserInfo.getUserEmail() ) }
	    , 'name'            => title
	    // , 'body'            => xs.getType(o)=='String' ? (String)o : xt.dump0( o )
	    , 'body'            => xt.dump0( o )
	});
}
public static void logMail( String title, Object o ) {
	sendStatusEmail(new Map<String,Object>{null=>null
	    , 'toEmails'		=> new String[]{ UserInfo.getUserEmail() }
	    , 'name'            => title
	    , 'body'            => xt.dump0( o )
	});
}
public static void logMail( Object o ) {
	logMail('DEBUG', o);
}

// public static void logMail( String title, Object o, Map<String,Object> params ) {
// 	params 						= xt.initDefault( xt.denull(params) , new Map<String,Object>() );
// 	params.put('toEmails'	, (String[]) 		xt.initFrom(params, 'toEmails'			, new String[]{ UserInfo.getUserEmail() } ));
// 	params.put('name'		, title );
// 	params.put('body'		, xt.dump0( o ) );
// 	sendStatusEmail(params);
// }
// public static void logMail( Object o, Map<String,Object> params ) {
// 	logMail('DEBUG', o, params);
// }

//__ Emails_end

public static String serializeParams( Map<String,Object> params ) {
	return JSON.serialize( denull(params) );
}

public static Map<String, Object> initParams(String params) {
	return xt.initParams( (Map<String, Object>) JSON.deserializeUntyped(params) );	
}

public static Map<String, Object> initParams(Map<String, Object> params) {
	if(params == null) { 
		params = new Map<String, Object>();
	} else {
		params = new Map<String, Object>( params );
	}
	params = denull(params);
	return params;
}

public static Object initDefault(Object source, Object defaultValue) {
	return source!=null ? source : defaultValue;	
}

public static String initDefault(String source, String defaultValue) {
	return source!=null ? source : defaultValue;	
}

// public static Id initDefault(Id source, Id defaultValue) {
// 	return source!=null ? source : defaultValue;	
// }

public static Boolean initDefault(Boolean source, Boolean defaultValue) {
	return source!=null ? source : defaultValue;	
}

public static Decimal initDefault(Decimal source, Decimal defaultValue) {
	return source!=null ? source : defaultValue;	
}

public static Integer initDefault(Integer source, Integer defaultValue) {
	return source!=null ? source : defaultValue;	
}

public static String[] initDefault(String[] source, String[] defaultValue) {
	return source!=null ? source : defaultValue;	
}

public static Map<String,Object> initDefault(Map<String,Object> source, Map<String,Object> defaultValue) {
	return source!=null ? source : defaultValue;	
}

public static Map<String,String> initDefault(Map<String,String> source, Map<String,String> defaultValue) {
	return source!=null ? source : defaultValue;	
}

public static SObject initField(SObject o, String fieldName, Object defaultValue) {
	try {
		if( o.get( fieldName ) == null ) {
			o.put( fieldName , defaultValue );
		}
	} catch(Exception e){}
	return o;
}  


public static Object initDefault(Map<String,Object> source,String key,Object defaultValue) { // 2020-12-05, heim: this version applies the default if the key is missing OR if the value is null
	if(source!=null && source.containsKey(key) && source.get(key)!=null ) { 								   // might not be compatible with all usages of initFrom()
		return source.get(key);																				   // however this could be more what someone would exprect to happen in general	
	} else {																								   // still initFrom() is used in older code 
		return defaultValue;
	}
}

public static Object initFrom(Map<String,Object> source,String key,Object defaultValue) { 	// 2020-12-05, heim: this version ONLY applies the default if the key is missing. 
	if(source!=null && source.containsKey(key)) { 																// if the value is null, it returns null and NOT defaultValue !
		return source.get(key);
	} else {
		return defaultValue;
	}
}

public static Object initFrom(Map<String,Object> source,String key) {
	return initFrom(source, key, null);
}

public static String stringFrom(Map<String,Object> source,String key,Object defaultValue) {
	return String.valueOf( (initFrom(source, key, String.valueOf(defaultValue) )));
}

public static String stringFrom(Map<String,Object> source,String key) {
	return String.valueOf( (initFrom(source, key, null )));
}

public static SObject recordFrom(Map<String,Object> source,String key) {
	// CAUTiON: this method requires the SObject having valid type definitions prvided by Javascript such as:
	// 		attributes	: {type:'tryLCXListview_Base__c'}
	// Currently the load mechanisms do not provide that automatically! You neet take care of that!	
	SObject result 			= null;
	if(source!=null && source.containsKey(key)) { 
		result 				= (SObject)	JSON.deserialize( JSON.serialize( source.get(key) ) , Type.forName('SObject') );
		// result 				= (SObject)	 source.get(key) ; // does not work, we MUST serialize/deserialize 
	}
	return result;
}

public static SObject[] recordsFrom(Map<String,Object> source,String key) {
	// CAUTiON: this method requires all the SObjects having valid type definitions prvided by Javascript per each Record such as:
	// 		attributes	: {type:'tryLCXListview_Base__c'}
	// Currently the load mechanisms do not provide that automatically! You neet take care of that!	
	SObject[] results 		= null;
	if(source!=null && source.containsKey(key)) { 
		results				= (SObject[]) JSON.deserialize( JSON.serialize( source.get(key) ) , List<SObject>.class );
	}
	return results;
}




public static string 		md5(String input) {
	return EncodingUtil.convertToHex(Crypto.generateDigest('MD5', Blob.valueOf( input )));
}

public static String 		replaceUmlauts(String input) {
	if(input == null) return '';
	return input.replace('ä','ae').replace('ö','oe').replace('ü','ue').replace('Ä','Ae').replace('Ö','Oe').replace('Ü','Ue').replace('ß','ss');
}

public static String		randMd5() {
	return(  xt.md5( xt.getMicroTime() + '-xt-elastify-' + xt.randBetween(10.0,999999999)) );
}

public static Integer 		randBetween(Integer min, Integer max) {
	return math.round( xt.randBetween(Double.valueOf(min),Double.valueOf(max)) );
}

public static Decimal 		randBetween(Decimal min, Decimal max) {
	return ( ( math.random() * ( max - min ) ) + min );
}

public static Double 	toDouble(	object input) { Double 	result = null; try { result = Double.valueOf(input); 	} catch(exception e) {} return result; }
public static Integer 	toInteger(	object input) { Integer result = null; try { result = Integer.valueOf(input); 	} catch(exception e) {} return result; }
public static Decimal 	toDecimal(Object input) {
	Decimal result = null;
	try { 
		result = Decimal.valueOf((String) input); 
	} catch(Exception e) {
		result = (Decimal)input;
	}
	return result;
}

//public static Long 		toLong(		object input) { Long 	result = null; try { result = Long.valueOf(input); 		} catch(exception e) {} return result; }

public static map<string,map<string,string>> 	denull(map<string,map<string,string>> m) 	{ m.remove(null); return m; } 
public static map<string,string> 				denull(map<string,string> m)				{ m.remove(null); return m; } 
public static map<string,object> 				denull(map<string,object> m)				{ m.remove(null); return m; } 

public static Object[]							denull(Object[] l)							{ 
	Object[] result = new Object[]{};
	for(Object o : l) if(o!=null) result.add(o);
	return result;
}

public static String[]							denull(String[] l)							{ 
	String[] result = new String[]{};
	for(String o : l) if(o!=null) result.add(o);
	return result;
}

// public static map<object,object> removeNullKeys(map<object,map<object,object>> m) { m.remove(null); return m; } 
// public static map<object,object> removeNullKeys(map<object,object> m) { m.remove(null); return m; } 

public static string notBlank(	object o) { if(o==null ) 	{ return ''; } else { return String.valueOf(o); } }

public static Boolean isBlank(	object o) { 
	if( o==null ) return true;
	Boolean result = false;
	if( xt.getType(o)=='String' && o=='') return true;
	return result; 
	
}
//public static string notNull(	string s) { if(s==null ) 			{ return '' } else { return s }; } // unnecessary

public static string getType(Object o) {
	if(o==null) return ''; // we can't say much about null
	if(o instanceof SObject) 			return ((SObject)o).getSObjectType().getDescribe().getName()+''; 
	if(o instanceof Boolean) 			return 'Boolean';
	if(o instanceof Id) 				return 'Id';
	if(o instanceof String) 			return 'String';
	if(o instanceof Blob) 				return 'Blob';
	if(o instanceof Date) 				return 'Date';
	if(o instanceof Datetime) 			return 'Datetime';
	if(o instanceof Time) 				return 'Time';
	// if(o instanceof String) 			return 'String';
	if(o instanceof Integer) 			return 'Integer';
	if(o instanceof Long) 				return 'Long';
	if(o instanceof Decimal) 			return 'Decimal';
	if(o instanceof Double) 			return 'Double';
	if(o instanceof List<object>)		return 'List';
	if(o instanceof Exception)			return 'Exception';
	//return getTypeDetect(o);
	return 'Object'; // actually we can't detect maps and sets
}

public static string getClass(Object o) {
	 string result = '';
	 try { if(xt.getType(o)=='Object' ) {
	 	result = String.valueOf(o).split(':')[0];
	 } } catch(Exception e) {}
	 return result;
}

// public static ApexPages.Component getComponent(ApexPages.Component parent,ApexPages.Component[] children) {
// 	for(ApexPages.Component child : children) {
// 		if(child!=null) parent.childComponents.add(child);
// 	}
// 	return parent;
// }

public static string getPageParam(string param) {
	return ApexPages.currentPage().getParameters().get( param );
	// return ApexPages.currentPage().getParameters().keyset().contains(param) ? ApexPages.currentPage().getParameters().get( param ) : null;

}

public static string getPageParamEscaped(string param) {
	return xt.stringEscapeJS( ApexPages.currentPage().getParameters().get( param ) );
}

public static string stringEscapeJS(string input) {
	if(input==null) return null;
	return input.escapeEcmaScript();
}

public static String stringEscapeHtmlTags(String input) {
	return input.replace('<', '&lt;').replace('>', '&gt;');
}

public static string stringUpperCaseFirst(string input) {
	string result = ''; 
	if(input==null) return null;
	if(input.length()>0) result += input.substring(0,1).toUpperCase();
	if(input.length()>1) result += input.substring(1);
	return result;
}

public static string getUrlBase() { // works only if vf context !!
	string result = ApexPages.currentPage().getHeaders().get('X-Salesforce-Forwarded-To'); 
	try { result = result.replace('eu0.','emea.'); } catch(Exception e) {}
	return result;
}


public static integer getRecordCount(string objectName) {
    HttpRequest req = new HttpRequest();
    req.setEndpoint('https://'+URL.getSalesforceBaseUrl().getHost()+'/services/data/v20.0/query/?q=SELECT+Id+from+'+objectName+'');
    req.setMethod('GET');
    string autho = 'Bearer '+ userInfo.getsessionId();
    req.setHeader('Authorization', autho);
    Http http = new Http();
    HTTPResponse res = http.send(req);
    string response = res.getBody();
    string totalCount = null;
    try { totalCount = response.substring(response.indexOf('"totalSize":')+12, response.indexOf(',')); } catch(Exception e) { return 0; } 
    // xt.log('get the total count '+ totalCount);
    return integer.valueOf( totalCount );
    // return 0 ;
}


public static integer getMicroTime() {
	datetime t = system.now();
	return 0
		+ t.minute()*1000*60
		+ t.second()*1000
		+ t.millisecond()
	;
}

public static long getTimestamp() {
	return (long) long.valueOf( String.valueof( DateTime.now().getTime() ) );
}

public static void wait(integer ms) {
	integer start = getMicroTime();
	while( getMicroTime() < start + ms ) { } // just wait
}


public static string textLineIndent(String text) {
	if(text!=null) {
		text = text.replace('\n','\n  ');
	}
	return text;
}

public static string textLinePrefix(String text, String prefix) {
	if(text!=null) {
		text = text.replace('\n','\n'+prefix);
	}
	return text;
}

public static void err( 		   		Object o) 				{ xt.log(o,logginglevel.ERROR); }
public static void log(					Object o) 				{ xt.log(o,logginglevel.WARN); }
public static void log(					Object o, LoggingLevel level)	{
	Boolean hasLinebreaks = false;
	try {
		if(xt.serializeAny(o).contains('\n')) hasLinebreaks = true;
	} catch(Exception e) {}
	System.debug( level , hasLinebreaks ? xt.textLineIndent('\n'+xt.serializeAny(o)) : xt.serializeAny(o) );
}

public static void err(	String message, Object o) 				{ xt.log(message , o , logginglevel.ERROR); }
public static void log(	String message, Object o) 				{ xt.log(message , o , logginglevel.WARN); }
public static void log(	String message, Object o, LoggingLevel level)	{
	System.debug( level , ''
		+'\n┏━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'
		+'\n┃ '+message
		+( o!=null ? ''
			+'\n┣━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'
			+ xt.textLinePrefix( xt.textLineIndent('\n'+xt.serializeAny(o)) , '┃' ) 
		:'')
		+'\n┗━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'
	);
}

public static void log2(object o) {
	System.debug(logginglevel.WARN, (o));
}

public static string dumpExcepionRenderer(Exception e,String delimiterNewLine) {
	return '{'
		+delimiterNewLine		+'  "TypeName" : '			+'"'+e.getTypeName()+'"'
		+delimiterNewLine		+'  "Message" : '			+'"'+e.getMessage()+'"'
		+delimiterNewLine		+'  "Cause" : '				+'"'+e.getCause()+'"'
		+delimiterNewLine		+'  "LineNumber" : '			+e.getLineNumber()
		+delimiterNewLine		+'  "StackTrace" : '		+'"'+e.getStackTraceString()+'"'
		+(e.getTypeName()=='System.DmlException' ? ''
			+delimiterNewLine	+'  "DmlMessage" : '		+'"'+e.getDmlMessage(0)+'"'
		:'')
		+delimiterNewLine+'}'
	;	
}

public static string serializeAny(Object o) {
	{if(false) { return null; // switch
		} else if( o instanceof Exception ) {
			return dumpExcepionRenderer((Exception) o,'\n');
		} else if( o instanceof String ) {
			return (String)o;
		} else {	
			return system.JSON.serializePretty(o);
		}	
	}
}

public static string dump(Object o) {
	// if (o instanceof Exception) {
	// 	return dumpExcepionRenderer((Exception) o,'<br>');
	// } else {	
	// 	return system.JSON.serializePretty(o).replace('\n','<br>').replace('  ','&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;');
	// }
	return xt.serializeAny(o).replace('\n','<br>').replace('  ','&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;');
}

public static string dump0(Object o) {
	return xt.serializeAny(o);
}

public static string dump2(Object o) {
	return xt.serializeAny(o).escapeXml().replace('\n','<br>').replace('  ','&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;');
}

public static string dump3(Object o) {
	return xt.serializeAny(o).replace('\n','<br>');
}

public static void msg(String message) {
	xt.msg(message,'info');
}

public static void msg(object o) {
	xt.msg(xt.dump(o),'info');
}

public static void msg(object o, String severity) {
	xt.msg(xt.dump(o),severity);
}

public static void msg(String message, object o, String severity) {
	xt.msg('<b>'+message+'</b><br>'+xt.dump(o),severity);
}

public static void msg(String message, String severity) {
	ApexPages.Severity aps = ApexPages.Severity.Info;
	if(severity=='confirm') 	aps = ApexPages.Severity.Confirm;
	if(severity=='error') 		aps = ApexPages.Severity.Error;
	if(severity=='fatal') 		aps = ApexPages.Severity.Fatal;
	if(severity=='info') 		aps = ApexPages.Severity.Info;
	if(severity=='warning') 	aps = ApexPages.Severity.Warning;
	ApexPages.addMessage(new ApexPages.Message( aps, ''
			+ ''+ message +''
	));
}

public static void msgp(string message) {
	xt.msgp(message,'info');
}

public static void msgp(string message, string severity) {
	xt.msg(''
		+'<img style="padding-right: 5px; padding-top: 1px; vertical-align: middle;" src="/img/packaging/spinner24.gif">'
		+message
	,severity);
}







public static String currencySymbol(String isoCode) {
     String result = 
       ('USD' == isoCode ? '$' : 
       ('CAD' == isoCode ? '$' : 
       ('EUR' == isoCode ? '€' : 
       ('GBP' == isoCode ? '£' : 
       ('JPY' == isoCode ? '¥' : 
       ('KRW' == isoCode ? '₩' : 
       ('CNY' == isoCode ? '元' : 
       isoCode )))))));
       return result;
}

public static Map<String,Decimal> currencyExchangeRates() {
	Map<String,Decimal> result = new Map<String,Decimal>();
	try {
		SObject[] cts = xt.getCacheCurrencyTypes();
		for(SObject ct : cts) {
			result.put( (String)ct.get('IsoCode') , (Decimal)ct.get('ConversionRate')  );
		}
	} catch(Exception e) {}	
	return result;
}

public static String currencyGetCorporateIsoCode() {
	String result = null;
	try {
		SObject ct = xt.getCacheCorporateCurrencyType();		
		result = (String)ct.get('IsoCode');
		// for(SObject ct : cts) {
		// 	result.put( (String)ct.get('IsoCode') , (Decimal)ct.get('ConversionRate')  );
		// }
	} catch(Exception e) {}	
	return result;
}


public static string stripHTMLTags(String html) {
	//string html = 'your html code';
	string result;
	if(html==null || html =='') return '';
    result = html
    	.replaceAll('<li.*?>', '  * ')
    	.replaceAll('&nbsp;', ' ')
    	.replaceAll('<br/>', '\n')
		.replaceAll('<br />', '\n')
		.replaceAll('</p>', '\n\n')
	;	
	string HTML_TAG_PATTERN = '<.*?>';
	pattern myPattern = pattern.compile(HTML_TAG_PATTERN);
	matcher myMatcher = myPattern.matcher(result);
	result = myMatcher.replaceAll('');
	return result;
}


public static Boolean isObjectModified(SObject obj, SObject obj2) {
	Boolean result = false;
    map<string,object> objmap = (map<string,object>) Json.deserializeuntyped(JSON.serialize(obj));
    map<string,object> obj2map = (map<string,object>) Json.deserializeuntyped(JSON.serialize(obj2));
    objmap.remove('attributes');
    objmap.remove('url');
    obj2map.remove('attributes');
	String changes = '';
    for(string key : objmap.keyset()) {
        if(    objmap.get(key) != obj2map.get(key)
        	&& key != 'Id'					// id is empty in clone
        	&& key != 'LastModifiedDate' 	// in v26, only the dates dismatched
        	&& key != 'CreatedDate'
        	&& key != 'LastModifiedById' 	// in v27, also users dismatch...
        	&& key != 'CreatedById'
        ) {
        	changes += key + ' ';
        	result = true;
        }
    }
/*
 //DO NOT KILL THIS CODE
    //if(result) {
    if(true) {
    	LogObject__c l = new LogObject__c(
    		 Subject__c = objmap.get('Id') + ' : ' + obj2map.get('Name')
    		,Content__c = changes
    		,Detail1__c = (JSON.serialize(obj))
    		,Detail2__c = (JSON.serialize(obj2))

    	);
    	insert l;
    }
*/

    return result;
}

public static String implode(String glue,Set<Id> pieces) {
	if(pieces==null)	return '';
	return xt.implode( glue , (List<String>)JSON.deserialize(JSON.serialize(pieces), List<String>.class));	
}

public static String implode(String glue,Set<String> pieces) {
	if(pieces==null)	return '';
	List<string> l = new List<string>();
	l.addAll(pieces);
	return xt.implode(glue, l);
}

public static String implode(String glue,List<String> pieces) {
	if(glue==null) 		glue 	= '';
	if(pieces==null)	return '';
	String result = '';
	for(String piece : pieces) {
		if(result!='') result += glue;
		result += piece;
	}
	return result;
}

public static List<String> explode(String delimiter,String s) {
	// if(s==null)    s = ''; // (2018-06-21, heim: does not make sense - better return an empty list)
	if(s==null)    return new String[]{};
	if(delimiter==null) { List<String> result = new List<String>(); result.add(s); return result; }
	delimiter = delimiter // this list is NOT complete
		.replace('.','\\.')
		.replace('{','\\{')
		.replace('}','\\}')
		.replace('(','\\(')
		.replace(')','\\)')
		.replace('[','\\[')
		.replace(']','\\]')
		.replace('$','\\$')
		.replace('?','\\?')
		.replace('*','\\*')
		.replace('+','\\+')
		.replace('/','\\/')
		.replace('^','\\^')
		.replace('|','\\|')
	;
	return s.split(delimiter,0);
}

public static List<String> unique(List<String> strings) {
	Set<String> myset 	= new Set<String>();
	List<String> result = new List<String>();
	for(String s : strings) {
  		if (myset.add(s)) {
    		result.add(s);
  		}
  	}
  	return result;
}

public static String replace(String[] matches, String[] replacements, String s) {
	Integer i = 0;
	for(String match: matches) {
		s = s.replace(match,replacements[i]);
		i++;
	}
	return s;
}


// date + time
// public static timeFormat() 


//_______________________________________________________________________________________________________________
// userLocale methods

// userLocaleDecimalSeparator userLocaleThousandSeparator

public static String userLocaleDecimalSeparator   	{ get { return ((Decimal)(9999.99)).format().substring(5,6); } }
public static String userLocaleThousandSeparator	{ get { return ((Decimal)(9999.99)).format().substring(1,2); } }



//_______________________________________________________________________________________________________________
// list methods

public static Id[] listIds( SObject[] o ) { // this will not preserve order and remove duplicates
	return new List<Id>(new Map<Id, SObject>( o ).keySet());		
}


public static string[] listRemove(string[] input, string[] remove) {
	if(input==null || remove==null) return new string[]{};
	string[] 		result 			= new string[]{};
	set<string>		removeSet 		= new set<string>( remove );
	for(string value : input) {
		if(!removeSet.contains( value )) result.add( value );
	}
	return result;
}

public static boolean listContains(string[] input, string search) {
	return xt.inList(input,search);
}

public static boolean listContainsAll(string[] input, string[] search) {
	if(input == null || search == null || search.size() == 0) return false;
	boolean 		result 			= true;
	set<string>		inputSet 		= new set<string>( input );
	for(string value : search) {
		if(!inputSet.contains( value )) result = false;
	}
	return result;
}

public static boolean listContainsAny(string[] input, string[] search) {
	if(input == null || search == null || search.size() == 0) return false;
	boolean 		result 			= false;
	set<string>		inputSet 		= new set<string>( input );
	for(string value : search) {
		if(inputSet.contains( value )) result = true;
	}
	return result;
}

public static string[] listSort(string[] input) {
	if(input==null) return new string[]{};
	for(integer i=0; i < input.size(); i++) input[i] = input[i].toUpperCase() + input[i];
	input.sort();
	for(integer i=0; i < input.size(); i++) input[i] = input[i].substring( input[i].length() / 2 );
	return input;
}

public static Object[] listUnique(Object[] input) {
	return new list<Object>( new set<Object>( input ));
}

public static SObject[] listUnique(SObject[] input) {
	return new list<SObject>( new set<SObject>( input ));
}

public static String[] listUnique(String[] input) {
	return new list<string>( new set<string>( input ));
}

public static String[] listMerge(String[] input1, String[] input2) {
	if(input1==null) input1 = new String[]{};
	if(input2==null) input2 = new String[]{};
	input1.addAll( input2 );
	return input1;
}

public static String[] listMergeUnique(String[] input1, String[] input2) {
	return listUnique( listMerge(input1,input2) );
}


public static boolean inList(list<string> haystack, string needle) {
	set<string> haystackSet = toSet(haystack);
	return haystackSet.contains(needle);
}


public static list<string> toList(set<string> input) {
	list<string> result = new list<string>();
	result.addAll(input);
	return result;
}

public static list<string> toListSorted(set<string> input) {
	list<string> result = toList(input);
	//result.sort();
	result = xt.listSort(result);
	return result;
}

public static list<integer> toList(set<integer> input) {
	list<integer> result = new list<integer>();
	result.addAll(input);
	return result;
}

public static List<string> notInSecondList(list<string> l1, list<string> l2) { // return all which are in l1 but not in l2
	List<string> result = new List<string>();
	set<string> s2 = new set<string>();
	s2.addAll(l2);
	for(string s : l1) {
		if( ! s2.contains(s) ) result.add(s);
	}
	return result;
}






//_______________________________________________________________________________________________________________
// set methods

public static Set<String> setMerge(Set<String> s1, String[] s2) {
	s1.addAll(s2);
	return s1;
}
public static Set<String> setMerge(Set<String> s1, Set<String> s2) {
	s1.addAll(s2);
	return s1;
}

public static set<string> toSet(list<string> input) {
	set<string> result = new set<string>();
	result.addAll(input);
	return result;
}

public static set<integer> toSet(list<integer> input) {
	set<integer> result = new set<integer>();
	result.addAll(input);
	return result;
}

public static list<string> setSort( set<string> input ) {
	list<string> result = new list<string>( input );
	//result.sort();
	xt.listSort(result);
	return result;
}









public static Object getDefaultPricebook() {
    return Database.query(''
       +'select Id, CreatedById, CreatedDate, Description, IsActive, IsDeleted, IsStandard, LastModifiedById, LastModifiedDate, SystemModstamp '
       +'from Pricebook2 '
       +'where isStandard=true '
    ).get(0);
}


public static string roundNumber(decimal d, integer precision) {
	if(d == null) return '';
	string separator = (1.01).format().substring(1,2)  ;
	string pre 			= d.setScale(precision,System.RoundingMode.HALF_UP).format();
	string fraction 	= pre.substringAfter(separator).rightPad(precision).replace(' ','0');
	string nonFraction  = pre.substringBefore(separator);
	if(precision==0) separator = '';
	return ''+nonFraction + separator + fraction;
}

public static string soqlDate(Date d) { // format ISO-date
	if(d == null) return null;
	return ''
	   	+ Datetime.newInstance(
	    		d.year(),
	    		d.month(),
	    		d.day(),
	    0,0,0).format('yyyy-MM-dd')
	;
}

// if key is missing, add a new value and return it. otherwise return the existing value for that key
// good use for Map<String,ObjectType[]> to extend the lists
// example usage: ((ObjectType[])mapAdd( aMap , aKey , new ObjectType[]{} )).add( new ObjectType );
public static Object mapAdd(Map<String,Object> target, String key, Object o) {
	if(!target.keyset().contains( key )) target.put( key , o );
	return target.get( key );
}

public static Object mapAdd(Map<Id,Object> target, Id key, Object o) {
	if(!target.keyset().contains( key )) target.put( key , o );
	return target.get( key );
}


public static map<String,Decimal> mapAddToValue(Map<String,Decimal> m, String key, Decimal value) {
	if(value != null) {
		m.put( key,
			( m.get( key ) == null ?
				0 : m.get( key )
			)
			+ value
		);
	}
	return m;
}

public static map<String,String> mapAddToValue(Map<String,String> m, String key, String value, String delimiter) {
	if(delimiter==null) delimiter = '';
	if(value != null) {
		if(!m.containsKey( key )) delimiter = '';
		m.put( key,
			( m.get( key ) == null ?
				'' : m.get( key )
			)
			+ delimiter + value
		);
	}
	return m;
}

public static map<String,String> mapSwapKeyValue(Map<String,String> m) {
	Map<String,String> result = new Map<String,String>();
	for(string key : m.keySet()) {
		result.put(m.get(key),key);
	}
	return result;
}


public static String jsonSanitize(String json) {
	return xt.jsonSanitize(new Map<String,Object>{ 'json' => json });
}

public static String jsonSanitize(Map<String,Object> params){ xt.initParams(params);
	String 				json							= (String) xt.initFrom(params, 'json');
	
	String result = '';
	if(json==null || json=='') return result;
	json 				= json
							.replaceAll('\\/\\/.*','')
							.replaceAll('/\\*(.|\n)*?\\*/','')
							.replaceAll('[,][\\s]*[}]','}')
							.replaceAll('[,][\\s]*[]]',']')
	;
	xr r = new xr('([{,])(\\s*)([A-Za-z0-9_\\-]+?)(\\s*)(:)',json);
	Integer pos = 0;
	while(r.find()) {
		// xt.log('  - '+r.group(3),new Object[]{ r.start(0), r.end(0) });
		String key = r.group(3);
		result += json.substring(pos,r.start(3));
		result += '"'+key+'"';
		pos = r.end(3);
	}
	result += json.substring(pos,json.length());
	
	
	return result;
}



// test helper methods
	public static void testListHelper() { 								// this can be run outside test-context - see xtest.xt_testList() for wrapper
		string[] haystack     = new string[]{'red','green','blue','white','blue'};
		string[] search       = new string[]{'whit_e','bl_ue'};
		string[] removeResult = xt.listRemove( haystack, search );
		boolean contains	  = xt.listContains( haystack, 'wh_ite' );
		boolean containsAll   = xt.listContainsAll( haystack, search );
		boolean containsAny   = xt.listContainsAny( haystack, search );
	    string[] uniquResult  = xt.listUnique(haystack);
		xt.log( removeResult );
		xt.log( contains );
		xt.log( containsAll );
		xt.log( containsAny );
		xt.log( uniquResult );
	}
	





}