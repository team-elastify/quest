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
		<v n="0.1.1"> added header																			(2021-02-02, heim)></v>
		<v n="0.1.0"> created																				(2021-01-27, villalta)></v>
	</changelog>
</class>
*/
//_______________________________________________________________________________________________________________

public class elfLCXFieldViewer {
	@AuraEnabled public static Map<String,Object> Load(Map<String,Object> params) {params = xt.initParams(params);
		Id							recordId 				= (Id) 		xt.initFrom(params, 'recordId');
		String						fieldName 				= (String) 	xt.initFrom(params, 'fieldName');
		
		String						objectName 				= xs.getSObjectType( recordId ); 
		String						fieldLabel 				= '';
		SObject						record					= null;		
		try{
			record											= Database.query(xs.soql(''
				+' SELECT * '
				+' FROM ' +objectName + ' '
				+' WHERE Id= :recordId '
			))[0];
			fieldLabel										= xs.org.get( objectName ).get( fieldName ).label;
			return xt.denull(new Map<String,Object>{null=>null
				,'objectName'								=> objectName
				,'fieldLabel'								=> fieldLabel
				,'record'									=> record
			});
		} catch(Exception e) {
			xt.logMail(e);
			return xt.denull(new Map<String,Object>{null=>null
				,'objectName'								=> objectName
				,'fieldLabel'								=> fieldLabel
				,'record'									=> record
				,'exception'								=> xt.dump0(e) 
			});
		}
		//return null;
	}
	
}