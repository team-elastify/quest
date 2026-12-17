/*_____________________________________________________________________________________________________________________________________

(c)2012-2019 elastify GmbH & Co. KG
All rights reserved.

<class name="" longname="">
	<description>

		C A U T I O N  !
		==============================================================================================
		
		██████╗  ██████╗ ███╗   ██╗██╗████████╗    ███████╗██████╗ ██╗████████╗    ████████╗██╗  ██╗██╗███████╗    ███████╗██╗██╗     ███████╗    ██╗
		██╔══██╗██╔═══██╗████╗  ██║██║╚══██╔══╝    ██╔════╝██╔══██╗██║╚══██╔══╝    ╚══██╔══╝██║  ██║██║██╔════╝    ██╔════╝██║██║     ██╔════╝    ██║
		██║  ██║██║   ██║██╔██╗ ██║╚═╝   ██║       █████╗  ██║  ██║██║   ██║          ██║   ███████║██║███████╗    █████╗  ██║██║     █████╗      ██║
		██║  ██║██║   ██║██║╚██╗██║      ██║       ██╔══╝  ██║  ██║██║   ██║          ██║   ██╔══██║██║╚════██║    ██╔══╝  ██║██║     ██╔══╝      ╚═╝
		██████╔╝╚██████╔╝██║ ╚████║      ██║       ███████╗██████╔╝██║   ██║          ██║   ██║  ██║██║███████║    ██║     ██║███████╗███████╗    ██╗
		╚═════╝  ╚═════╝ ╚═╝  ╚═══╝      ╚═╝       ╚══════╝╚═════╝ ╚═╝   ╚═╝          ╚═╝   ╚═╝  ╚═╝╚═╝╚══════╝    ╚═╝     ╚═╝╚══════╝╚══════╝    ╚═╝

		(IF YOU ARE NO FRAMEWORK AUTHOR)

	</description>
	<require>
	</require>
	<changelog>
        <v n="0.1.3"> added linkVisibility, linkShareType													(2019-10-23, heim) </v>
 		<v n="0.1.1"> get defaultValuesByFieldNames using JSON.deserialize to create/update ContentVersion	(2019-10-23, Aji) </v>
 		<v n="0.1.0"> created																				(2019-05-09, awad) </v>
	</changelog>
</class>

_____________________________________________________________________________________________________________________________________*/

public class elfLCXFileUpload {
	
		
	@AuraEnabled public static Boolean UploadFiles(Map<String,Object> params){
		try{
			Id							destinationRecordId					= (Id)				(xt.initFrom(params			,'recordId'							, null));
			String						destinationObjectName				= xs.getSObjectType	(destinationRecordId);
			String						destinationReference				= (String)			(xt.initFrom(params			,'destinationReference'				, null));
			String						linkShareType						= (String)			(xt.initFrom(params			,'linkShareType'					, 'I'));
			String						linkVisibility						= (String)			(xt.initFrom(params			,'linkVisibility'					, 'InternalUsers'));
			List<Map<String,String>>	files								= (List<Map<String,String>>)  JSON.deserialize((String) params.get('droppedContentVersions') 	, List<Map<String , String>>.class);
			List<ContentVersion>		contentVersions						= new List<ContentVersion>();
			Set<Id>						contentVersionsIds					= new Set<Id>();
			List<ContentDocumentLink>	contentDocumentLinks				= new List<ContentDocumentLink>();

			
			
			if(destinationReference != ''){
				SObject destinationRecord 									= Database.query(' SELECT '+destinationReference+ ' FROM '+destinationObjectName+ ' WHERE Id = :recordId ' );
				destinationRecordId											= (Id) destinationRecord.get('id');
			}
			for(Map<String,String> file : files){ //create for each file a contentversion record. (by creating a contentversion , a contentdocument record will be automaticily created ).
				ContentVersion cv 											= (ContentVersion)system.JSON.deserialize( (String)params.get('defaultValuesByFieldNames') ,  Type.forName('ContentVersion') );
				cv.PathOnClient 											= (cv.PathOnClient	==null ?  		file.get('PathOnClient') 	: 		cv.PathOnClient);
				cv.Title													= (cv.Title 		== null?		file.get('Title') 			: 		cv.Title);
				cv.Description  											= (cv.Description	==null? 		file.get('Description')     : 		cv.Description);
				cv.VersionData												= EncodingUtil.base64Decode(		file.get('VersionData'));
				contentVersions.add(cv);
			}
			upsert contentVersions;
			
			for(ContentVersion cv : contentVersions){ //get the ids of the recently created contentVersions.
				contentVersionsIds.add(cv.Id);
			}
			
			
			for(ContentVersion cv : [select ContentDocumentId from ContentVersion where Id IN :contentVersionsIds]){ //link the content versions to destination record.
				ContentDocumentLink cdl 									= new ContentDocumentLink();
				cdl.ContentDocumentId 										= cv.ContentDocumentId;
				cdl.LinkedEntityId 											= destinationRecordId;
				cdl.ShareType												= linkShareType!=null	? linkShareType 	: 'I';
				cdl.Visibility												= linkVisibility!=null  ? linkVisibility	: 'InternalUsers';
				contentDocumentLinks.add(cdl);
			}
			
			upsert contentDocumentLinks;
			
		}catch(Exception e){
			xt.logMail(e);
			return false;
		}
		return true;
	} 
}