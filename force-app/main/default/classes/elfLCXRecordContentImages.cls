/*_____________________________________________________________________________________________________________________________________

(c)2012-2018 elastify GmbH & Co. KG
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
        <v n="0.2.0"> added availability for Community and fixed Community bugs/irregularities.				(2019-07-05, heim) </v>
        <v n="0.1.7"> added ParentObjectReference and Title													(2019-05-13, heim) </v>
        <v n="0.1.1"> added several params																	(2018-09-04, heim) </v>
        <v n="0.1.0"> created																				(2018-08-09, douici) </v>
	</changelog>
</class>

_____________________________________________________________________________________________________________________________________*/
public class elfLCXRecordContentImages { 
	
	@AuraEnabled public static Map<String, Object> loadImages(Map<String, Object> params) { params = xt.initParams( params );
		
		try {
			Id			recordId 					= (Id)(xt.initFrom(params, 						'recordId'					, null)); 
			String 		recordObjectName			= xs.getSObjectType( recordId ); 

			
			String		ParentObjectReference 		= (String)(xt.initFrom(params, 					'ParentObjectReference'		, null)); 
			String		FilterName 					= (String)(xt.initFrom(params, 					'FilterName'				, null)); 
			String		FilterNameNot 				= (String)(xt.initFrom(params, 					'FilterNameNot'				, null)); 
			String		SearchFilterName 			= (String)(xt.initFrom(params, 					'SearchFilterName'			, null)); 
			String		FilterBaseSoql 				= (String)(xt.initFrom(params, 					'FilterBaseSoql'			, null)); 
			String		OrderBy						= (String)(xt.initFrom(params, 					'OrderBy'					, 'Title ASC')); 
			// String		orderMode 					= (String)(xt.initFrom(params, 					'orderMode'					, null)); 
			
			
			Id[] 		parentIds					= new Id[]{ recordId }; 					
			// if( ParentObjectReference != null ) {
			if( ! xt.isBlank( ParentObjectReference ) ) {
				parentIds							= new Id[]{}; // we start empty
				try {
					String[] 	parentRefs 			= xt.explode(',',ParentObjectReference);
					for(Integer i=0; i<parentRefs.size(); i++ ) { // we want to get rid of whitespace 
						parentRefs.set( i			, parentRefs.get(i).trim() );
					}
					SObject 	parentRecord 		= Database.query(' SELECT '+ParentObjectReference+ ' FROM '+recordObjectName+ ' WHERE Id = :recordId ' );
					for( String parentRef : parentRefs ) {
						parentIds.add(				(Id)xs.getFieldValue( parentRecord, parentRef ));
					}
				} catch(Exception e) { xt.logMail('elfLCXRecordContentImages :: parent ',e); }				
			}

			ContentDocumentLink[] cdls = [ 
				SELECT 
					Id, LinkedEntityId, ContentDocumentId, ContentDocument.LatestPublishedVersionId, ContentDocument.Title 
				FROM ContentDocumentLink 
				WHERE LinkedEntityId IN :parentIds
				ORDER BY ContentDocument.LatestPublishedVersion.CreatedDate DESC
			];
			
			Set<Id>		CVIds 						= new Set<Id>(); 
			for(ContentDocumentLink cdl : cdls){
				CVIds.add( cdl.ContentDocument.LatestPublishedVersionId );
			}
			Map<Id,ContentVersion> CVsByIds = new Map<Id,ContentVersion>( (ContentVersion[])Database.query(xs.soql(''
				+' select *.not(VersionData) from ContentVersion '
				+' where Id!=null '
					+' and Id in : CVIds '
					+' and ( FileType=\'PNG\' or FileType=\'JPG\' or FileType=\'GIF\' ) '
					// +( FilterName != null ? ''
					+( ! xt.isBlank( FilterName ) ? ''
						+ ' and Title like \''+FilterName.replace('*','%')+'\' '
					:'')
					// +( FilterNameNot != null ? ''
					+( ! xt.isBlank( FilterNameNot ) ? ''
						+ ' and ( not Title like \''+FilterNameNot.replace('*','%')+'\' ) '
					:'')
					// +( SearchFilterName != null ? ''
					+(  ! xt.isBlank( SearchFilterName ) ? ''
						+ ' and Title like \'%'+SearchFilterName.replace('*','%').replace(' ','%')+'%\' '
					:'')
					+ ( ! xt.isBlank(FilterBaseSoql) ? ''
						+ ' and ' + FilterBaseSoql + ' '
					:'')
				// +(OrderBy != null ? ''
				+( ! xt.isBlank( OrderBy ) ? ''
					+' order by '+OrderBy
				:'')	
			)));
			
			return xt.denull(new Map<String, Object>{null => null
				, 'Images' 							=> CVsByIds
				, 'ImageCount'						=> CVsByIds.values().size()
			});
			
		} catch(Exception e) {
			xt.logMail(e);
		}
		
		return null;
	}	
	
}