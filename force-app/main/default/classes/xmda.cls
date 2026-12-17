//_______________________________________________________________________________________________________________
public without sharing class xmda { 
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


<class name="xmda" longname="xMetadataAPI-Tools">
	<description>

		wrapper lib for MetadataSercice.cls multi-purpose tool library
		also some ToolingAPI calls are included
		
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
		
	</require>
	<changelog>
		<v n="0.1.1"> added MetadataListByIds(), MetadataListByNames(), cleanups							(2017-08-06, heim) </v>
		<v n="0.1.0"> improved header: added warning														(2017-06-13, heim) </v>
		<v n="0.0.6"> added getCustomField() 																(2017-01-08, heim) </v>
		<v n="0.0.5"> added getCustomFields() (unfinished for Orgs with > 100 fields due to Limit)			(2016-12-30, heim) </v>
		<v n="0.0.4"> more fixes																			(2016-07-08, heim) </v>
		<v n="0.0.3"> added CustomSetting, several fixes													(2016-07-08, heim) </v>
		<v n="0.0.2"> updated to API v36.0																	(2016-03-31, heim) </v>
		<v n="0.0.1"> start track, created first function		 											(2016-01-22, heim) </v>
	</changelog>
</class>

Basic Usage:

xmda.CustomObject(new Map<String,Object> {
	 'name' => 'Test123__c'
});
xmda.CustomField(new Map<String,Object>{
	 'name' => 'Test123__c.TestField__c'
	,'type' => 'Text'
	,'length' => 35
});

xt.log( xmda.doUpsert() );


*/
//_______________________________________________________________________________________________________________

	public static MetadataService.Metadata[]	upsertBatch 			= new MetadataService.Metadata[]{};
	public static MetadataService.MetadataPort 	service					= new MetadataService.MetadataPort();
	public static MetadataService.Profile[]		profiles				= new MetadataService.Profile[]{};
	public static Map<String,MetadataService.Profile> mapProfiles		= new Map<String,MetadataService.Profile>();
	
	static {
		service.SessionHeader 							= new MetadataService.SessionHeader_element();
		service.SessionHeader.sessionId 				= UserInfo.getSessionId();
		service.timeout_x 								= 40000;
		// xmda.doReadProfiles();
	}

	public class xmdaResult {
		Object[] 			serviceResults   			= null;
		Boolean 			success						= false;
		String				errorMessage				= '';
	}
	

	public static void 								CustomObject(Map<String,Object> params) { params = xt.initParams(params);
		String							name				= (String) 						xt.initFrom(params,'name');
			if(name==null) 				return;
			if(!name.endsWith('__c')) 	name+='__c';
		String							label				= (String) 						xt.initFrom(params,'label'					, name );
			label = label.removeEnd('__c');
		// String							label				= params.get('label')!=null				? (String) params.get('label') 				: (String) params.get('name');
		String							pluralLabel			= params.get('pluralLabel')!=null		? (String) params.get('pluralLabel') 		: label;
		String							nameFieldType		= params.get('nameFieldType')!=null  	? (String) params.get('nameFieldType')		: 'Text';
		String							nameFieldLabel		= params.get('nameFieldLabel')!=null  	? (String) params.get('nameFieldLabel')		: 'Name';
		String							deploymentStatus	= params.get('deploymentStatus')!=null  ? (String) params.get('deploymentStatus')	: 'Deployed';
		String							sharingModel		= params.get('sharingModel')!=null  	? (String) params.get('sharingModel')		: 'ReadWrite';
		MetadataService.CustomObject 	customObject 		= new MetadataService.CustomObject();
			customObject.fullName 								= name;
			customObject.label 									= label;
			customObject.pluralLabel 							= pluralLabel;
			customObject.nameField 								= new MetadataService.CustomField();
			customObject.nameField.type_x 						= 'Text';
			customObject.nameField.label 						= 'Name';
			customObject.deploymentStatus 						= 'Deployed';
			customObject.sharingModel 							= 'ReadWrite';
		xmda.upsertBatch.add( customObject );
	}

	public static void 								CustomSetting(Map<String,Object> params) { params = xt.initParams(params);
		String							name				= (String) 						xt.initFrom(params,'name');
			if(name==null) 				return;
			if(!name.endsWith('__c')) 	name+='__c';
		String							label				= (String) 						xt.initFrom(params,'label'					, name );
			label = label.removeEnd('__c');
		String							csType				= (String) 						xt.initFrom(params,'type'					, 'List' );
		String							visibility			= (String) 						xt.initFrom(params,'visibility'				, 'Public' );
		// String							deploymentStatus	= params.get('deploymentStatus')!=null  ? (String) params.get('deploymentStatus')	: 'Deployed';
		MetadataService.CustomObject 	customObject 		= new MetadataService.CustomObject();
			customObject.fullName 								= name;
			customObject.label 									= label;
			customObject.customSettingsType 					= csType;
			customObject.visibility								= visibility;
			// customObject.deploymentStatus 						= 'Deployed';
			// customObject.sharingModel 							= 'ReadWrite';
		xmda.upsertBatch.add( customObject );
	}

	public static void 								CustomField(Map<String,Object> params) { params = xt.initParams(params);
		String							name				= (String) 						xt.initFrom(params,'name');
			if(name==null) 				{ xt.err('xmda','Param "name" is required.'); return; }
			if(!name.endsWith('__c')) 	{ name+='__c'; }
		String							objectName			= (String)						xt.initFrom(params,'object');
			if(objectName!=null) {		
				if(!xs.SObjectExists(objectName)) { 
					if(!objectName.endsWith('__c')) objectName+='__c';
				}
				// if(!xs.SObjectExists(objectName)) objectName=null; // DON'T DO THIS, reason: if you create object and field in one batch, this will be wrongly null and wrongly cause skipping the field.
			}
			if(objectName==null) {
				if(!name.contains('.')) { xt.err('xmda','If no param "object" is provided, "name" must be in from "objectName.fieldName".'); return; }
			}
		String							label				= (String) 						xt.initFrom(params,'label'					, name );
			label 						= label.removeEnd('__c');
			if(objectName==null) 		{ label = label.substringAfter('.'); }
		String							fieldType			= (String) 						xt.initFrom(params,'type');
		Integer							length				= (Integer) 					xt.initFrom(params,'length'); 
		Integer							visibleLines		= (Integer) 					xt.initFrom(params,'visibleLines');
		String							defaultValue		= (String)						xt.initFrom(params,'defaultValue');
		String							fls 				= (String)						xt.initFrom(params,'fls'					,'EditableCurrent' );
		if(objectName!=null) {
			name = objectName+'.'+name;
		}
        if( (new Set<String>{'TextArea','LongTextArea','RichTextArea'}).contains( fieldType )  && visibleLines == null ) {	
        	visibleLines = 3;
	    }
        if( (new Set<String>{'Checkbox'}).contains( fieldType )  && defaultValue == null ) {	
        	defaultValue = 'false';
	    }
        MetadataService.CustomField 	customField 		= new MetadataService.CustomField();
	        customField.fullName 								= name;
	        customField.label 									= label;
	        customField.type_x 									= fieldType;
	        customField.length 									= length;
	        customField.visibleLines 							= visibleLines;
	        if(defaultValue!=null) {
	        	customField.defaultValue						= defaultValue;
	        }
	 
		xmda.upsertBatch.add( customField );
		if(profiles.size()>0) {
			if(fls=='EditableCurrent') 	xmda.FLSAddToCurrentUsersProfile( name );
			if(fls=='EditableAll')		xmda.FLSAddToAllProfiles( name );
		}
	}

	public static void 								FLSAddToCurrentUsersProfile(String name) {
		MetadataService.ProfileFieldLevelSecurity 		fieldSec 	= new MetadataService.ProfileFieldLevelSecurity();
			fieldSec.field				= name;
			fieldSec.editable			= true;
		MetadataService.Profile							profile 	= xmda.mapProfiles.get( UserInfo.getProfileId() );
			if(profile!=null) {
				profile.tabVisibilities = new MetadataService.ProfileTabVisibility[]{};
				profile.FieldPermissions.add( fieldSec );
				xt.log('xmda > FLSAddToCurrentUsersProfile > ' + profile.fullName);
			}
	}

	public static void 								FLSAddToAllProfiles(String name) {
		MetadataService.ProfileFieldLevelSecurity 		fieldSec 	= new MetadataService.ProfileFieldLevelSecurity();
			fieldSec.field				= name;
			fieldSec.editable			= true;
		for(MetadataService.Profile profile : xmda.profiles ) {
			profile.FieldPermissions.add( fieldSec );
			xt.log('xmda > FLSAddToAllProfiles > ' + profile.fullName);
		}
	}

	public static xmda.FileProperties				FilePropertiesConvert( MetadataService.FileProperties input ){ 
	// helper function to transpose between MetadataService and this class to get rid of the SOAP _info fields. 
	// CAUTION: this changes the capitalization of the first letter, too. It HAS impact on JavaScript !!!
		xmda.FileProperties 							result					= new xmda.FileProperties();
        	result.CreatedById							= input.createdById;					
        	result.CreatedByName						= input.createdByName;						
        	result.CreatedDate							= input.createdDate;					
        	result.FileName								= input.fileName;				
        	result.FullName								= input.fullName;				
        	result.Id									= input.id;			
        	result.LastModifiedById						= input.lastModifiedById;						
        	result.LastModifiedByName					= input.lastModifiedByName;							
        	result.LastModifiedDate						= input.lastModifiedDate;						
        	result.ManageableState						= input.manageableState;						
        	result.NamespacePrefix						= input.namespacePrefix;						
        	result.Type									= input.type_x;				
		return result;
	}					

	public static String								MetadataListFullNameFix(String name, String metadataType) {
    // fix name for org providing a namespace of their own
    	if(metadataType=='CustomField') {
        	name = '' 
        		+ xs.addOrgNamespacePrefix( name.substringBefore('.') )
        		+ '.' 
        		+ xs.addOrgNamespacePrefix( name.substringAfter('.') )
        	;
    	}
      	if(metadataType=='CustomObject') {
        	name = '' 
        		+ xs.addOrgNamespacePrefix( name )
        	;
    	}
    	return name;
	}

	public static Map<Id,xmda.FileProperties>		MetadataListByIds(String metadataType) {
        Map<Id,xmda.fileProperties>						result  				= new Map<Id,xmda.fileProperties>{};
        MetadataService.ListMetadataQuery 		q 		= new MetadataService.ListMetadataQuery();
        	q.type_x 									= metadataType;
        MetadataService.FileProperties[] fileProperties = service.listMetadata( new MetadataService.ListMetadataQuery[]{ q } , 25);
        for(MetadataService.FileProperties fileProperty : fileProperties) { 
        	result.put( fileProperty.Id , xmda.FilePropertiesConvert( fileProperty )  );
        }
        // xt.log( 'RES', fileProperties );
         
        return result;
	}

	public static Map<String,xmda.fileProperties>	MetadataListByNames(String metadataType) {
        Map<String,xmda.fileProperties>					result  				= new Map<String,xmda.fileProperties>{};
        MetadataService.ListMetadataQuery 		q 		= new MetadataService.ListMetadataQuery();
        	q.type_x 									= metadataType;
        MetadataService.FileProperties[] fileProperties = service.listMetadata( new MetadataService.ListMetadataQuery[]{ q } , 25);
        for(MetadataService.FileProperties fileProperty : fileProperties) { 
			fileProperty.fullName						= xmda.MetadataListFullNameFix( fileProperty.fullName , metadataType );
        	result.put( fileProperty.fullName , xmda.FilePropertiesConvert( fileProperty )  );
        }
        // xt.log( 'RES', fileProperties );
         
        return result;
	}




	public static MetadataService.UpsertResult[] 	doUpdateProfileCurrent() {
		List<MetadataService.UpsertResult> upsertResults = new List<MetadataService.UpsertResult>();
		MetadataService.Profile							profile 	= xmda.mapProfiles.get( UserInfo.getProfileId() );
		upsertResults.addAll( service.upsertMetadata( new MetadataService.Metadata[]{ profile } ));		
		return upsertResults;
	}
	
	public static MetadataService.UpsertResult[] 	doUpdateProfilesAll() {
		List<MetadataService.UpsertResult> upsertResults = new List<MetadataService.UpsertResult>();
		MetadataService.Metadata[] batch = new MetadataService.Metadata[]{};
		for(MetadataService.Profile profile : xmda.profiles) { 
			batch.add( profile );
			if(batch.size()>8) {
				upsertResults.addAll( service.upsertMetadata( batch ));		
				batch.clear();
			}
		}
		if(batch.size()>0) {
			upsertResults.addAll( service.upsertMetadata( batch ));		
			batch.clear();
		}
		return upsertResults;
	}
	
	public static void 								doReadProfiles(Map<String,Object> params) { xt.initParams(params);
		String							filterNameContains	= (String) 						xt.initFrom(params,'filterNameContains');
        MetadataService.ListMetadataQuery 		q 		= new MetadataService.ListMetadataQuery();
        	q.type_x 									= 'Profile';
        MetadataService.FileProperties[] fileProperties = service.listMetadata( new MetadataService.ListMetadataQuery[]{ q } , 25);
        for(MetadataService.FileProperties fileProperty : fileProperties) { 
        	if( true
        		&& ( filterNameContains==null 	|| fileProperty.fullName.contains( filterNameContains ) )
        	) {
				MetadataService.Profile							profile 	= new MetadataService.Profile();
					profile.fullName			= fileProperty.fullName;
					profile.FieldPermissions 	= new MetadataService.ProfileFieldLevelSecurity[]{} ;
				xmda.mapProfiles.put( fileProperty.id, profile );
				xmda.profiles.add   ( profile );
        	}
        }
	}

	public static String[] 							doList(String metadataType) {
        String[]								result  = new String[]{};
        MetadataService.ListMetadataQuery 		q 		= new MetadataService.ListMetadataQuery();
        	q.type_x 									= metadataType;
        MetadataService.FileProperties[] fileProperties = service.listMetadata( new MetadataService.ListMetadataQuery[]{ q } , 25);
        for(MetadataService.FileProperties fileProperty : fileProperties) result.add(fileProperty.fullName);
        return result;
	}

	public static MetadataService.UpsertResult[] 	doUpsert() {
		List<MetadataService.UpsertResult> upsertResults = new List<MetadataService.UpsertResult>();
		MetadataService.Metadata[] batch = new MetadataService.Metadata[]{};
		for(MetadataService.Metadata m : xmda.upsertBatch) { 
			batch.add( m );
			if(batch.size()>8) {
				upsertResults.addAll( service.upsertMetadata( batch ));		
				batch.clear();
			}
		}
		if(batch.size()>0) {
			upsertResults.addAll( service.upsertMetadata( batch ));		
			batch.clear();
		}
		return upsertResults;
	}
	


	
	public static String[] 							getCustomFieldIds() {
		String[] result = new String[]{};
		HttpRequest req1 = new HttpRequest();
		req1.setHeader('Authorization', 'Bearer ' + UserInfo.getSessionID());
		req1.setHeader('Content-Type', 'application/json');            
		req1.setEndpoint(URL.getSalesforceBaseUrl().toExternalForm()+''
			+'/services/data/v38.0/tooling/query/?q=select+id,DeveloperName,NamespacePrefix,TableEnumOrId+from+CustomField+'
			// +'where+Id!=NULL+and+NamespacePrefix=NULL'
		);
		req1.setMethod('GET');
		HttpResponse res1 = new Http().send(req1);
		Map<String,Object> res = (Map<String,Object>)(JSON.deserializeUntyped( res1.getBody() ));
		system.debug('Petar response:' + string.valueOf(res));
		for( Object r : (Object[])res.get('records') ) {
			Map<String,Object> record = (Map<String,Object>)r;
			record.remove('attributes');
			result.add(  (String)((Map<String,Object>)record).get('Id')  );
		}
		return result;
	}

	public static Map<String, String> 				getCustomFieldIdAndNames() {
		Map<String, String> result = new Map<String, String>();
		HttpRequest req1 = new HttpRequest();
		req1.setHeader('Authorization', 'Bearer ' + UserInfo.getSessionID());
		req1.setHeader('Content-Type', 'application/json');
		req1.setEndpoint(URL.getSalesforceBaseUrl().toExternalForm()+''
				+'/services/data/v38.0/tooling/query/?q=select+id,DeveloperName,NamespacePrefix,TableEnumOrId+from+CustomField+'
		);
		req1.setMethod('GET');
		HttpResponse res1 = new Http().send(req1);
		Map<String,Object> res = (Map<String,Object>)(JSON.deserializeUntyped( res1.getBody() ));
		system.debug('Petar response:' + string.valueOf(res1.getBody()));
		for( Object r : (Object[])res.get('records') ) {
			Map<String,Object> record = (Map<String,Object>)r;
			record.remove('attributes');
			result.put(  (String)((Map<String,Object>)record).get('Id'),
					(String)((Map<String,Object>)record).get('DeveloperName')
			);
		}
		return result;
	}

/*
// 2018-08-13, UWE testmethod. not sufficient !!!  
	public static Map<String, Map<String,Object>> 				getCustomFieldsByIds() {
		Map<String, Map<String,Object>> result 		= new Map<String, Map<String,Object>>();
		HttpRequest 					req1 		= new HttpRequest();
		req1.setHeader('Authorization', 'Bearer ' + UserInfo.getSessionID());
		req1.setHeader('Content-Type', 'application/json');
		req1.setEndpoint(URL.getSalesforceBaseUrl().toExternalForm()+''
			+'/services/data/v38.0/tooling/query/?q=select+id,DeveloperName,FullName,NamespacePrefix,TableEnumOrId+'
			+'from+CustomField+'
			+'where+Id=\''+'00N0Y00000Afn23'+'\''
		);
		req1.setMethod('GET');
		HttpResponse 					res1 		= new Http().send(req1);
		xt.log('Response:' + res1.getStatus());
// return result;		

		Map<String,Object> 				res 		= (Map<String,Object>)(JSON.deserializeUntyped( res1.getBody() ));
		for( Object r : (Object[])res.get('records') ) {
			Map<String,Object> 			record 		= (Map<String,Object>)r;
			record.remove('attributes');
			result.put(  
				 (String)((Map<String,Object>)record).get('Id')
				,record
			);
		}
		return result;
	}
*/	

	public static Map<String,Object> 				getCustomField(String fieldId) {
		Map<String,Object> result = new Map<String,Object>{};
		HttpRequest req1 = new HttpRequest();
		req1.setHeader('Authorization', 'Bearer ' + UserInfo.getSessionID());
		req1.setHeader('Content-Type', 'application/json');            
		req1.setEndpoint(URL.getSalesforceBaseUrl().toExternalForm()+''
			+'/services/data/v38.0/tooling/query/?q='
			+'select+Id,FullName,DeveloperName,NamespacePrefix,TableEnumOrId,Metadata,ManageableState+'
			+'from+CustomField+'
			+'where+Id=\''+fieldId+'\''
		);
		req1.setMethod('GET');
		HttpResponse res1 = new Http().send(req1);
		try {
			system.debug('res1.getBody()' + res1.getBody());
			Map<String,Object> res = (Map<String,Object>)(JSON.deserializeUntyped( res1.getBody() ));
			for( Object record : (Object[])res.get('records') ) {
				result.put( 'Id'				, ((Map<String,Object>)record).get('Id')  );
				result.put( 'FullName'			, ((Map<String,Object>)record).get('FullName')  );
				result.put( 'DeveloperName'		, ((Map<String,Object>)record).get('DeveloperName')  );
				result.put( 'NamespacePrefix'	, ((Map<String,Object>)record).get('NamespacePrefix')  );
				result.put( 'TableEnumOrId'		, ((Map<String,Object>)record).get('TableEnumOrId')  );
				result.put( 'Metadata'			, ((Map<String,Object>)record).get('Metadata')  );
				result.put( 'ManageableState'	, ((Map<String,Object>)record).get('ManageableState')  );
			}
		} catch(Exception e) {
			return null;
		}
		return result;
	}
	
	public static Map<String,Object> 				getCustomFields() {
		Map<String,Object> result = new Map<String,Object>{};
	
		for( String fieldId : xmda.getCustomFieldIds() ) if(fieldId!=null) {
			xt.log( xmda.getCustomField( fieldId ) );
		}
		return result;
	}

	// public static Map<String,Object> 				getCustomFields2() {
	// 	Map<String,Object> result = new Map<String,Object>();
	// 	HttpRequest req1 = new HttpRequest();
	// 	req1.setHeader('Authorization', 'Bearer ' + UserInfo.getSessionID());
	// 	req1.setHeader('Content-Type', 'application/json');
	// 	req1.setEndpoint(URL.getSalesforceBaseUrl().toExternalForm()+''
	// 			+'/services/data/v38.0/tooling/query/?q=select+id,DeveloperName,NamespacePrefix,TableEnumOrId+from+CustomField+'
	// 	);
	// 	req1.setMethod('GET');
	// 	HttpResponse res1 = new Http().send(req1);

	// 	Map<String,Object> res = (Map<String,Object>)(JSON.deserializeUntyped( res1.getBody() ));
	// 	system.debug('Petar response:' + string.valueOf(res1.getBody()));
	// 	for( Object r : (Object[])res.get('records') ) {
	// 		Map<String,Object> record = (Map<String,Object>)r;
	// 		record.remove('attributes');
	// 		result.put(  
	// 			(String)((Map<String,Object>)record).get('Id'),
	// 			record
	// 		);
	// 	}
	// 	return result;
	// }



    public class FileProperties {
        public String 								CreatedById											{ get; set;	}
        public String 								CreatedByName										{ get; set;	}
        public DateTime 							CreatedDate											{ get; set;	}
        public String 								FileName											{ get; set;	}
        public String 								FullName											{ get; set;	}
        public String 								Id													{ get; set;	}
        public String 								LastModifiedById									{ get; set;	}
        public String 								LastModifiedByName									{ get; set;	}
        public DateTime 							LastModifiedDate									{ get; set;	}
        public String 								ManageableState										{ get; set;	}
        public String 								NamespacePrefix										{ get; set;	}
        public String 								Type												{ get; set;	}
	}




}


	// public static void readProfiles() {
	// 	String[] ps = xmda.doList('Profile');
	// 	for(String p : ps) {
	// 		MetadataService.Profile							profile 	= new MetadataService.Profile();
	// 			profile.fullName			= p;
	// 			profile.FieldPermissions 	= new MetadataService.ProfileFieldLevelSecurity[]{} ;
	// 			// profile.custom				= false;
			
	// 		xmda.profiles.add( profile );
	// 	}
	// 	xt.log( xmda.profiles );
	// }



	// @future(callout=true) public static void doUpsert_future() {
	// 	service.SessionHeader 							= new MetadataService.SessionHeader_element();
	// 	service.SessionHeader.sessionId 				= UserInfo.getSessionId();

	// 	List<MetadataService.UpsertResult> upsertResults = new List<MetadataService.UpsertResult>();
	// 	MetadataService.Metadata[] batch = new MetadataService.Metadata[]{};
	// 	for(MetadataService.Profile profile : xmda.profiles) { 
	// 		batch.add( profile );
	// 		if(batch.size()>8) {
	// 			upsertResults.addAll( service.upsertMetadata( batch ));		
	// 			batch.clear();
	// 		}
	// 	}
	// 	xt.log( upsertResults );
	// }


	// public static void readProfiles() {
	// 	String[] ps = xmda.doList('Profile');
	// 	// Integer i = 0;
	// 	String[] batch = new String[]{}; 
	// 	for(String p : ps) {
	// 		batch.add(p);
	// 		if(batch.size()>8) {
	// 			xmda.profiles.addAll( (MetadataService.Profile[]) service.readMetadata('Profile', batch ).getRecords() );
	// 			batch.clear();
	// 		}
	// 	}
	// 	xt.log( xmda.profiles );
	// }