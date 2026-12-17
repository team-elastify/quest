//_______________________________________________________________________________________________________________
/*
* (c)2012-2021 elastify GmbH & Co. KG
* All rights reserved.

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
		<v n="0.1.0"> created																				(2021-04-07, heim)></v>
	</changelog>
</class>
*/
//_______________________________________________________________________________________________________________

public class elfLCXFileViewer {
	@AuraEnabled public static Map<String,Object> Load(Map<String,Object> params) {params = xt.initParams(params);
		Id							recordId 				= (Id) 		xt.initFrom(params, 'recordId');
		String						fileName 				= (String) 	xt.initFrom(params, 'fileName');
		
		String						fileBody				= '';
		
		// String						objectName 				= xs.getSObjectType( recordId ); 
		// String						fieldLabel 				= '';
		SObject						record					= null;		
		try{
			ContentDocumentLink[] cdls = xs.query(''
				+' select *, ContentDocument.*, ContentDocument.LatestPublishedVersion.* from ContentDocumentLink '
				+' where Id!=null '
					+' and LinkedEntityId=\''+ recordId +'\' '
					+' and ContentDocument.LatestPublishedVersion.Title = \''+fileName+'\' '
			);			
			if(cdls.size()>0) {
				fileBody 									= cdls[0].ContentDocument.LatestPublishedVersion.VersionData.toString();
			}	
			return xt.denull(new Map<String,Object>{null=>null
				,'fileBody'									=> fileBody
				,'contentVersion'							=> cdls[0].ContentDocument.LatestPublishedVersion
			});
		} catch(Exception e) {
			xt.logMail(e);
			return xt.denull(new Map<String,Object>{null=>null
				,'fileName'									=> fileName
				,'recordId'									=> recordId
				,'exception'								=> xt.dump0(e) 
			});
		}
		//return null;
	}
	
}