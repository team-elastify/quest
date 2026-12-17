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
		<v n="0.1.0"> created																				(2019-06-23, heim) </v>
	</changelog>
</class>

_____________________________________________________________________________________________________________________________________*/



public class elfLCXFlexipageTitleUpdate { 
	
	@AuraEnabled public static Map<String,Object> Load(Map<String,Object> params) {params = xt.initParams(params);

		String						soql								= '';

		try{

		// ______________________________________________________________
		// PARAMS
			String					recordId 							= (String)		  (xt.initFrom(params		, 'recordId' 			   				, null));



		// ______________________________________________________________
		// IMPLEMENTATION	
			SObject 				record								= null; 
			String 					recordObjectName					= null;
			if(! xt.isBlank( recordId ) ) {
				recordObjectName										= xs.getSObjectType( recordId ); 
				soql = ''
						+ ' select ' 
							+ ' * '	
						+ ' from ' + recordObjectName + ' '
						+ ' where Id '  +' = :recordId '
						+ ' limit 1 ' 
				;
				record 													= Database.query( xs.soql(soql) )[0];
			}

			
			
		// ______________________________________________________________
		// RETURN STATEMENT	
			return xt.denull(new Map<String,Object>{null=>null
				, 'recordId'							=> recordId 									// the Id of the parent record holding the list view
				// , 'recordName'							=> recordName 									// the Id of the parent record holding the list view
				, 'recordObjectName'					=> recordObjectName
				, 'record'								=> record
			});
			
		} catch(Exception e) {
			xt.logMail('elfLCXFlexipageTitleUpdate :: ERROR' , ''
				+ soql
				+ '\n\n__________________________________________\n\n'
				+ xt.dump0( e )
			);
			return xt.denull(new Map<String,Object>{null=>null
				, 'exception'							=> e 									// the Id of the parent record holding the list view
			});

		}

		//return null;

	}	
	
	
}