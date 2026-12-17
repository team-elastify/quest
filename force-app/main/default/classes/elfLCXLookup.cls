//_______________________________________________________________________________________________________________
/*
* (c)2012-2019 elastify GmbH & Co. KG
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
		<v n="0.1.0"> created																				(2019-09-24, Aji>
	</changelog>
</class>
*/
//_______________________________________________________________________________________________________________

public class elfLCXLookup { 
	
	@AuraEnabled public static Map<String,Object> LoadInit(Map<String, object> params) { params = xt.initParams( params );
		String 				recordObjectName 			= (String)		xt.initFrom(params, 'objectName'		, null );
		String 				columns		 				= (String)		xt.initFrom(params, 'columns'			, null );
		Map<String,Object>	results						= new Map<String,Object>();
		for(String column : columns.split(',')) {
			column 										= column.trim();
			Map<String,Object> result = xt.denull(new Map<String,Object>{ null => null
				,'type'									=> xs.getField(recordObjectName+'.'+column).type
				,'label'								=> xs.getField(recordObjectName+'.'+column).label
			});
			results.put(column,result);
		}
		return results;
	}
	
	
	@AuraEnabled public static Map<String,Object> LoadData(Map<String,Object> params){ params = xt.initParams( params );
		String					objectName				= (String)(xt.initFrom(params , 'objectName' 	, null));
		String 					idsText	 				= (String)(xt.initFrom(params, 'id'				, null ));
		String[]				ids						= (idsText!=null ? xt.explode(',',idsText) : null );
		String					columnsText				= (String)(xt.initFrom(params , 'columns'		, null));
		String[]				columns					= new String[]{};
		String					displayFieldsText		= (String)xt.initFrom(params, 'displayFields'	, '' );
		String 					search					= (String)(xt.initFrom(params , 'queryInput' 	, ''));
		String					searchColumnsText		= (String)(xt.initFrom(params , 'searchColumns' , ''));
		String[]				searchColumns			= new String[]{};
		String 					filter					= (String)(xt.initFrom(params, 'filter'			, '' ));
		String 					order					= (String)(xt.initFrom(params , 'order'			, ''));
		String					soql					= '';
		SObject[] 				items					= null;
		Map<String,Object>		result					= null;
		
		try {
			search 										= (search!=null ? search.replace(' ','%') : null );
			if(searchColumnsText!='') { 
				for(String searchColumn : searchColumnsText.split(',')) { 
					searchColumns.add( searchColumn.trim() +' like \'%'+search+'%\' ' );
				}
			} 
			if(columnsText!='') {
				String 		soqlColumnsText 			= columnsText + ( displayFieldsText!='' ? ','+displayFieldsText : '' );
				Set<String> soqlColumns 				= new Set<String>( soqlColumnsText.split(',') ); 
				for(String column : soqlColumns ) { 
					column 								= column.trim();
					if( xs.getField(objectName+'.'+column).type == 'picklist' ) {
						columns.add( ' toLabel(' + column + ') ' );	
					} else {
						columns.add( ' ' 		 + column + ' ' );	
					}
				}
			}
			soql = xs.soql(''
				+' SELECT ' + xt.implode(', ' , columns) + ' FROM ' + objectName + ' '
				+' WHERE Id !=null '
					+( search	!=null ? ' AND ( '+xt.implode(' OR ',searchColumns)+' ) ' : '' )
					+( filter   !='' ? ' AND ( ' + filter + ' ) ': '' )
				+(order != '' ? ''
					+' ORDER BY ' + order + ' ' : '')
				+ ' LIMIT 1000 '
			);
			items				= Database.query( soql );
			result = xt.denull( new Map<String,Object>{null=>null
				,'items' 								=> items
				, 'soql'								=> soql
			});
		} catch( Exception e) { xt.logMail('error',e); }
		return result;
	}
	
}