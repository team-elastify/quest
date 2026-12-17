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
		<v n="0.1.0"> created																				(2019-05-27, heim) </v>
	</changelog>
</class>

_____________________________________________________________________________________________________________________________________*/



public class elfLCXStatusPath { 
	
	@AuraEnabled public static Map<String,Object> Load(Map<String,Object> params) {params = xt.initParams(params);

		String						soql								= '';

		try{

		// ______________________________________________________________
		// PARAMS
			Id 						recordId 							= (Id)			  (xt.initFrom(params		, 'recordId' 			   				, null));
			String 					FieldReference 						= (String)		  (xt.initFrom(params		, 'FieldReference' 			   			, ''));

		// ______________________________________________________________
		// INTERNALS
			SObject 				record								= null; 
			String 					recordObjectName					= xs.getSObjectType( recordId ); 

		// ______________________________________________________________
		// RESULTS
			String 					PathRecordId						= recordId;				// init stuff for plain fields
			String					PathFieldName						= FieldReference;		// init stuff for plain fields


		// ______________________________________________________________
		// IMPLEMENTATION	

			if( FieldReference.contains('.') ) {

				// String 					FieldReferencePath 					= ''
				// 	+FieldReference.contains('.') ? 
				// 		FieldReference.substringBeforeLast('.')
				// 		 + ( ! column.endsWith('__c')  ?
				// 	:
				// 		FieldReference
				// ;
					
								
					
					// + ( ! column.endsWith('__c')  ?
					
					
					// + ( column.endsWith('Id') 	? column.removeEnd('Id') 				: '' ) 	// for standard lookups, just strip the 'Id'-suffix
					// + ( column.endsWith('__c')  ? column.removeEnd('__c')+'__r' 		: '' ) 	// for custom lookups, swap '__c'-suffix into '__r'-suffix
	
				soql = ''
						+ ' select ' 
							+ ' ' + FieldReference + ' '	
						+ ' from ' + recordObjectName + ' '
						+ ' where Id '  +' = :recordId '
						+ ' limit 1 ' 
				;
	
				record 														= Database.query( xs.soql(soql) )[0];

				PathRecordId = (String)xs.getFieldValue( record , FieldReference.substringBeforeLast('.')+'.Id' );
				PathFieldName = FieldReference.substringAfterLast('.');

			}
			
		// ______________________________________________________________
		// RETURN STATEMENT	
			return xt.denull(new Map<String,Object>{null=>null
				, 'recordId'							=> recordId 									// the Id of the parent record holding the list view
				, 'recordObjectName'					=> recordObjectName
				, 'record'								=> record
				, 'PathRecordId'						=> PathRecordId
				, 'PathFieldName'						=> PathFieldName
			});
			
		} catch(Exception e) {
			xt.logMail('elfLCXStatusPath :: ERROR' , ''
				+ soql
				+ '\n\n__________________________________________\n\n'
				+ e
			);
			return xt.denull(new Map<String,Object>{null=>null
				, 'exception'							=> e 									// the Id of the parent record holding the list view
			});

		}

		//return null;

	}	
	
	
}