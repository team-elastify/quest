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
		<v n="0.1.1"> sending logMail only in debug-mode, returning success=true/false						(2019-12-11, heim) </v>
		<v n="0.1.0"> created																				(2019-06-24, heim) </v>
	</changelog>
</class>

_____________________________________________________________________________________________________________________________________*/



public class elfLCXUtilitybarContinuum { 
	
	@AuraEnabled public static Map<String,Object> Load(Map<String,Object> params) {params = xt.initParams(params);
		String						soql								= '';
		// ______________________________________________________________
		// PARAMS
		Boolean						debug 				= (Boolean)		  (xt.initFrom( params, 'debug'	 			   				, false));
		try{
			String					recordId 			= (String)		  (xt.initFrom( params, 'recordId' 			   				, null));
		// ______________________________________________________________
		// PROCESS	
			SObject 				record				= null; 
			String 					recordObjectName	= null;
			if(! xt.isBlank( recordId ) ) {
				recordObjectName						= xs.getSObjectType( recordId ); 
				soql = ''
						+ ' select ' 
							+ ' * '	
						+ ' from ' + recordObjectName + ' '
						+ ' where Id '  +' = :recordId '
						+ ' limit 1 ' 
				;
				record 									= Database.query( xs.soql(soql) )[0];
			}
			return xt.denull(new Map<String,Object>{null=>null
				, 'success' 							=> true			
				, 'recordId'							=> recordId 				
				, 'recordObjectName'					=> recordObjectName
				, 'record'								=> record
			});
		} catch(Exception e) {
			if(debug) { xt.logMail('elfLCXUtilitybarContinuum :: ERROR' , ''
				+ soql
				+ '\n\n__________________________________________\n\n'
				+ xt.dump0( e )
			);}
			return xt.denull(new Map<String,Object>{null=>null
				, 'success' 							=> false
				, 'exception'							=> xt.dump0(e) 									
			});
		}
		//return null;
	}	

}