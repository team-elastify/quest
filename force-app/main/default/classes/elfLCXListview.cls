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
        <v n="0.5.5"> ContentDocument spelling corrected													(2020-12-17, awad) </v>
        <v n="0.5.4"> Files: check if no preview + fix links and thumbs, autoprefixing custom fields to CV	(2019-12-16, heim) </v>
    	<v n="0.4.6"> added escapeSingleQuotes																(2019-08-12, awad) </v>
    	<v n="0.4.5"> added refresh after upload															(2019-05-25, heim) </v>
    	<v n="0.4.4"> improved ContentDocument																(2019-05-24, awad) </v>
    	<v n="0.4.3"> fixed: invalid columns do no longer creat an exception. added waringMessages			(2019-05-19, heim) </v>
    	<v n="0.3.4"> fixed sortDefault mechanism															(2019-05-11, heim) </v>
		<v n="0.3.3"> added UploadFiles																		(2019-04-30, awad) </v>
		<v n="0.3.2"> itemsTotalCount bug-fixing															(2019-03-05, awad) </v>
		<v n="0.3.1"> added plural label																	(2019-02-26, heim) </v>
		<v n="0.3.0"> code cleanup																			(2019-01-15, heim) </v>
		<v n="0.2.7"> updating icon: if childObject doesn't have icon, then it takes entity icon			(2018-12-13, awad) </v>
		<v n="0.2.6"> improved rendering for dates and numbers. MASSIVE refactoring. xs upate to 2.2.2 !!	(2018-12-06, heim) </v>
		<v n="0.2.5"> rewritten the logic of last_week - month - year filter +  fixed searchKeywords filter	(2018-12-04, awad) </v>
		<v n="0.2.4"> added debugMode, switched multiple xt.logMail() to debugMessages.add()				(2018-12-04, heim) </v>
		<v n="0.2.3"> bugfixes (aggregate + sum in case of 0 items). change itemsTotalCount to Integer		(2018-12-04, heim) </v>
		<v n="0.2.2"> bugfixes																				(2018-12-04, heim) </v>
		<v n="0.2.1"> added sortBaseSoql and filterBaseSoql, refactoring 									(2018-12-03, heim) </v>
		<v n="0.2.0"> fixing the aggregator bug in case items is null + added showall without limit feature (2018-12-03, awad) </v>
		<v n="0.1.9"> refactoring + adding aggregators to compute sum and count	+ fixing link by names		(2018-11-30, awad) </v>
		<v n="0.1.8"> refactoring for distant fields, deeply switched to fieldReferences					(2018-11-27, heim) </v>
		<v n="0.1.7"> CAUTiON: requires xs.cls v2.2.0+														(2018-11-27, heim) </v>
		<v n="0.1.6"> renaming field + code refactoring														(2018-11-27, awad) </v>
		<v n="0.1.5"> added error display																	(2018-11-26, heim) </v>
		<v n="0.1.4"> CAUTiON: requires xs.cls v2.1.9+														(2018-11-26, heim) </v>
		<v n="0.1.3"> coding styles fixes																	(2018-11-26, heim) </v>
		<v n="0.1.2"> updated (Load) (takes old filterValuesByfilterName and sets them back in the cmp)		(2018-11-26, awad) </v>
		<v n="0.1.1"> updated (Load)																		(2018-10-29, awad) </v>
		<v n="0.1.0"> created																				(2018-10-26, awad) </v>
	</changelog>
</class>

_____________________________________________________________________________________________________________________________________*/




public class elfLCXListview {

	// public static		Map<String,String>		nameFieldIrregularities				= xt.denull(new Map<String,String>{ null=>null
	// 	,'ContentDocumentLink'									=>	'Title'
	// 	//,s'ContentDocumentLink'									=>	'ContentDocument.Title'
	// 	,'Task'													=>	'Subject'
	// });

	public static String getNameField(String objectName) { // CAUTiON: not ALL standard objects might have a Name-field. We need to add different fields (using more ?-operators here ) for in case we notice that																		 
		Map<String,String>		nameFieldIrregularities				= xt.denull(new Map<String,String>{ null=>null
			// ,'ContentDocumentLink'									=>	'Title'
			,'ContentDocumentLink'									=>	'ContentDocument.Title'
			,'Task'													=>	'Subject'
		});
		return (nameFieldIrregularities.containsKey(objectName) ? 
			nameFieldIrregularities.get(objectName)
				:
			'Name'
		); 	
	}

	@AuraEnabled public static Map<String,Object> Load(Map<String,Object> params) {params = xt.initParams(params);

		String[] 					debugMessages 						= new String[]{}; 				// we collect all debugMessages in here to send it once in the end by email.
		String[]					waringMessages 						= new String[]{};					
		Map<String,Object>			result								= new Map<String,Object>();

		try{

		// ______________________________________________________________
		// PARAMS
			Id 						recordId 							= (Id)			  (xt.initFrom(params		, 'recordId' 			   				, null));
			String 					recordObjectName					= xs.getSObjectType( recordId ); 
			String					childRelationshipName 				= (String)	      (xt.initFrom(params  		, 'childRelationshipName'				, null));
			Set<String>				columns								= ( params.get('columns')!=null ? new Set<String>( 
																		  	xt.explode(',' , xt.stringFrom( params	, 'columns','').replace(' ','')))		: new Set<String>{} 
			);
			Set<String>				filterColumns						= ( params.get('filterColumns')!=null ? new Set<String>( 
																		  	xt.explode(',' , xt.stringFrom( params	, 'filterColumns','').replace(' ',''))) : new Set<String>{} 
			);
			String					sortBaseSoql						= (String)	      (xt.initFrom(params  		, 'sortBaseSoql'						, ''));
			String					filterBaseSoql						= (String)	      (xt.initFrom(params  		, 'filterBaseSoql'						, ''));
			String					searchKeywords						= (String)	      (xt.initFrom(params  		, 'searchKeywords'						, ''));
			Integer 				itemsLimit 							= Integer.valueOf((xt.initFrom(params  		, 'itemsLimit'							, 0)));
			Boolean 				debugMode 							= Boolean.valueOf((xt.initFrom(params  		, 'debugMode'							, false)));
			List<Map<String , String>>	filters							= params.get('filters') != null ? (List<Map<String,String>>)  JSON.deserialize((String) params.get('filters') , List<Map<String , String>>.class) : null;
			List<String>			sortReferences						= (List<String>) JSON.deserialize((String) params.get('sortReferences') , List<String>.class);

		// ______________________________________________________________
		// INIT
			if(childRelationshipName=='Files' || childRelationshipName=='ContentDocuments') {
				childRelationshipName									= 'ContentDocumentLinks'; 
			}
		 	// init auxiliary structures 
			Map<String,String> 		ObjectNamesByChildRelationships 	= new Map<String,String>();
			// Map<String,String> 		ObjectNamesByChildRelationships 	= xt.mapSwapKeyValue( xs.getChildRelationshipsByObjectNames( recordObjectName ) );
			for(String relationshipName : xs.org.get(recordObjectName).getRelationships().keySet()){
				ObjectNamesByChildRelationships.put(relationshipName , xs.org.get(recordObjectName).getRelationships().get(relationshipName).childObjectName);
			}
			String 					textAvailableRelationships 			= ''
				+'<br><br><span class="elfErrorMessageDetails">A System Administrator has to change that for this component. <br><br> Available Relationships: <br><br>'
				+ xt.implode(', ', ( ObjectNamesByChildRelationships.keySet() ) ) + '</span>'
			;
		 	// get items ObjectName accoring to the provieded childRelationshipName
			String					itemsObjectName 					= ObjectNamesByChildRelationships.get( childRelationshipName );
		 	// error handling: abort when illegal Relationship has been provided	
			if( ! (ObjectNamesByChildRelationships.keySet().contains(childRelationshipName)) ){ // 
				if(itemsObjectName == null) return xt.denull(new Map<String, Object>{null => null
					, 'error'				=> true
					, 'errorMessage'		=> ''
						+ ( ObjectNamesByChildRelationships.keySet().size()>0 ? ''
							+ ( childRelationshipName == '' ? ''
								+ 'Relationship Name missing. ' + textAvailableRelationships
							:'' 
								+ 'Relationship <i>'+childRelationshipName+'</i> does not exist on ' + recordObjectName + '.' 
							)
							+ textAvailableRelationships
						:''
							+ 'There are no supported Relationships on ' + recordObjectName + ' and this component can\'t be used. Create a Relationship first. '
						)   
				});
			}
		 	// init label,icon,recordLookupField and other auxiliary variables  	
			String					itemsObjectLabel					= xs.org.get( itemsObjectName ).label;
			String					itemsObjectLabelPlural				= xs.org.get( itemsObjectName ).labelPlural;
			String					itemsObjectIcon						= ( xs.getSObjectIconDetails(itemsObjectName).get('Name')!=null ? 
																			(String)(xs.getSObjectIconDetails(itemsObjectName).get('Name')) 
																		  : 
																		  	// itemsObjectName == 'ContentDocumentLink' ? 'standard:file' : 'standard:entity' 
																		    'standard:entity' 
																		  );
			String 					recordLookupField 					= xs.org.get( recordObjectName ).getRelationships().get( childRelationshipName ).field; // get the lookup-fieldname from the record looking up the items
		 	// init fieldReferences according to the provided columns
			String[]				fieldReferences						= new String[]{}; 				// we need to prefix the columns with the base object to use the xs.-reference-methods
			Map<String,String> 		columnsByFieldReferences 			= new Map<String,String>();		// reverse dictionary to get back the columns by refercence. We need that to query for extra name fields to display for lookups
			Set<String> 			validColumns 						= new Set<String>();
			String[] 				invalidColumns 						= new String[]{};
			
			if(itemsObjectName=='ContentDocumentLink') {
				itemsObjectLabel 										= 'File';
				itemsObjectLabelPlural									= 'Files';
				itemsObjectIcon 										= 'standard:file';
			}
			
			for(String column : columns) { 
				if(itemsObjectName == 'ContentDocumentLink'){
					if(column == 'Name' || column == 'Title') 	column = 'ContentDocument.Title';
					if(column == 'Size') 						column = 'ContentDocument.ContentSize';
					if(column == 'Type') 						column = 'ContentDocument.FileType';
					if(column.endsWith('__c') && !column.startsWith('ContentDocument.LatestPublishedVersion.') ) {
																column = 'ContentDocument.LatestPublishedVersion.' + column;
					}
				}
				String 				fieldReference 						=  itemsObjectName + '.' + column; // we can be lax with __c vs. __r becaus xs. accepts both notations as base object
				if(  xs.getField( fieldReference ) != null ) {											// check, if the requested refercence exists and is so, use it
					validColumns.add(									column );
					fieldReferences.add( 								fieldReference );	
					columnsByFieldReferences.put(itemsObjectName+'.'+column , column ); 				// reverse dictionary !!
					if(UserInfo.isMultiCurrencyOrganization() && xs.getFieldType(itemsObjectName , column) == 'currency') validColumns.add('convertCurrency('+ column +') converted' + column); 
				} else {																				// the requested refercence does NOT exist																				
					invalidColumns.add(									column );						// create a list of invalidColumns
					waringMessages.add(								'Invalid Column: '+ column ); 
				}
			}
			if(itemsObjectName == 'ContentDocumentLink' &&  filterBaseSoql!=null) {
				// we need to do the same magic here as we do above with column. All 4 decorations required. 
				// MUST BE DONE
				
			}
		 	// create some dictionaries to use as return parameters  
			Map<String,Map<String,String>> 	
									PicklistsValuesByFieldReferences	= new Map<String,Map<String,String>>();
			Map<String,String> 		FieldLabelsByFieldReferences 		= new Map<String,String>();
			Map<String,String> 		FieldLabelTrailsByFieldReferences 	= new Map<String,String>();
			Map<String,String> 		FieldTypesByFieldReferences 		= new Map<String,String>();
			Map<String,String> 		ObjectNamesByFieldReferences 		= new Map<String,String>();
			Map<String,String>		LookupFieldsByFieldReferences		= new Map<String,String>(); 	// we need to know all used lookup-fields
			Map<String,String>		LookupObjectNamesByFieldReferences	= new Map<String,String>(); 	// we also need to know to which objects these lookup-fields are pointing to
			Map<String,String>		LookupObjectLabelsByFieldReferences	= new Map<String,String>(); 	//   together with the labels of those... (needed for the column headers...) 
			Map<String,Object> 		FieldInfosByFieldReferences			= new Map<String,Object>(); 	// here we suck in ALL soResults delivered by xsField, so that we have ALL of them in JS
			for(String fieldReference : fieldReferences){
				xs.xsField 			xsf									= xs.getField( fieldReference );
				FieldLabelsByFieldReferences.put( 		 	fieldReference	, xsf.label );
				FieldLabelTrailsByFieldReferences.put(		fieldReference	, xs.getFieldLabelTrail( fieldReference , '●●●●' , false ) );
				FieldTypesByFieldReferences.put(  		 	fieldReference	, xsf.type );
				ObjectNamesByFieldReferences.put( 		 	fieldReference	, xs.getObjectType( fieldReference.substringBeforeLast('.') ) ); // cut of the last segment and get the ObjectName of the field (last segment)
				FieldInfosByFieldReferences.put(      		fieldReference  , xsf.soResult );
				if( xsf.type.contains('picklist') ) {
					PicklistsValuesByFieldReferences.put(	fieldReference	, xs.getField(fieldReference).getPicklistLabels() );
				}
				if( xsf.type == 'reference') {
					LookupFieldsByFieldReferences.put(      fieldReference	, xsf.name );
					LookupObjectNamesByFieldReferences.put( fieldReference	, xsf.referenceType );
					LookupObjectLabelsByFieldReferences.put(fieldReference	, xs.org.get( xsf.referenceType ).label ); 
				}
			}

		// ______________________________________________________________
		// FILTER HANDLING	
			String[]				operationWithoutInput	   			= new String[]{'LAST_WEEK' , 'LAST_YEAR' , 'TODAY' , 'LAST_MONTH' , 'YESTERDAY'}; //there is more operations to come.
			Map<String,String>		filterLabelsByFieldReferences		= new Map<String,String>();
			Map<String,String>		filterTypesByFieldReferences		= new Map<String,String>();
			Map<String,Object>		filterInfosByFieldReferences		= new Map<String,Object>();
			String[]				filterReferences					= new String[]{}; // the same as we done above when we've constructed fieldReferences from columns
			for(String filterColumn : filterColumns) filterReferences.add( itemsObjectName + '.' + filterColumn );
			for(String filterReference : filterReferences){
				xs.xsField			xsf									= xs.getField(filterReference);
				if(xsf != null){
					filterLabelsByFieldReferences.put(	filterReference , FieldLabelsByFieldReferences.get( filterReference ) );
					filterTypesByFieldReferences.put(	filterReference , FieldTypesByFieldReferences.get(	filterReference ) );
					filterInfosByFieldReferences.put(	filterReference	, xsf.soResult);
				}
			}
			String filterSoql 										= '';
			if( filters!=null && filters.size()>0 ){
				for(Map<String,String> filter : filters){
					if( Boolean.valueOf(filter.get('active')) ){
						String operator  								= filter.get('operator');
						String type										= filter.get('type');
						String value									= type =='string' ? String.escapeSingleQuotes(filter.get('value').replaceAll('( *)(\\*+)( *)' , '%')) : filter.get('value');
						filterSoql 									+= ''
							+ ' and ' + filter.get('reference') + ' '
							+ ( type == 'string' || (type.contains('picklist') && (operator != 'includes' && operator != 'excludes')) ? ''
								+ (operator == 'starts_with' ? ''
									+ ' like \'' + value + '%\'' + ' '
								: '')
								+ (operator == 'contains' ? ''
									+ ' like \'%' + value +'%\'' + ' '
								: '')
								+ (operator == 'ends_with' ? ''
									+ ' like \'%' + value +'\'' + ' '
								: '')
								+ (operator == '=' || operator == '!=' ? ''
									+ ' ' + operator + '\'' + value + '\''
								: '')
							: (type == 'multipicklist' 
								&& (operator == 'includes' || operator == 'excludes') ? ''
									+ operator + ' (\'' + value + '\')' + ' '
								: ' ' + operator + ' ' + value)
							);
					}
				}
			}
		// ______________________________________________________________
		// SORT HANDLING	
			String sortSoql											= '';
			// for(String sortReference : xt.denull(sortReferences) ){
				// String[] splittedSortReference 	= xt.explode(' ' , sortReference);
				// String reference 				= splittedSortReference[0] ;
				// String direction 				= splittedSortReference[1] ;
				// String reference 				= sortReference.trim().substringBefore(' ').trim();
				// String direction 				= sortReference.trim().substringAfter(' ').trim(); 
				// sortSoql += (sortSoql != '' ? ', ' : ' ') + reference + ' ' + direction + ' '; 
			// }
			for(Integer i=0; i<sortReferences.size(); i++) { // we want to allow the ommision of the itemsObjectName e.g. for the sortDefault. So we need to scan for ommisions and add the prefix here
				if( ! sortReferences.get(i).trim().startsWith( itemsObjectName+'.' ) ) {
					sortReferences.set( i 			, itemsObjectName+'.' + sortReferences.get(i).trim() );
				}
			}
			sortSoql = xt.implode(' , ' , sortReferences);
			
		// ______________________________________________________________
		// LOOKUP COLUMNS				
			Set<String> 			lookupNameColumns					= new Set<String>{};
			Map<String,String> 		LookupNameColumnsByFieldReferences	= new Map<String,String>();
			for( String fieldReference : fieldReferences ) {
				if( LookupFieldsByFieldReferences.keySet().contains( fieldReference )) {
					String column										= columnsByFieldReferences.get( fieldReference );
					String nameFieldWithoutReference 					= getNameField(itemsObjectName).contains('.') ? getNameField(itemsObjectName).substringAfterLast('.') : getNameField(itemsObjectName);
					String lookupNameColumn 							= ''
						+ ( column.endsWith('Id') 	? column.removeEnd('Id') 				: '' ) 	// for standard lookups, just strip the 'Id'-suffix
						+ ( column.endsWith('__c')  ? column.removeEnd('__c')+'__r' 		: '' ) 	// for custom lookups, swap '__c'-suffix into '__r'-suffix
						// for most objects, we want the 'Name' field instead of the Id to get rendered in the UI
						// + (nameFieldIrregularities.containsKey(itemsObjectName) ? 
						// 		'.' + nameFieldIrregularities.get(itemsObjectName)
						// 	:
						// 		'.Name') 	// CAUTiON: not ALL standard objects might have a Name-field. We need to add different fields (using more ?-operators here ) for in case we notice that																		 
						+ '.'
						// + getNameField(itemsObjectName)
						+ nameFieldWithoutReference
					;
						lookupNameColumns.add( 								  	 lookupNameColumn ); // used to extend the soql-query dynamically 
						LookupNameColumnsByFieldReferences.put( fieldReference , lookupNameColumn ); // used as return parameter to dereference it later in the UI
				}
			}
			
		// ______________________________________________________________
		// SOQL Construction + Execution
			validColumns.add('Id'); // 2018-12-04, heim: not sure, if needed - but probably does not hurt either...
			if(itemsObjectName == 'ContentDocumentLink') { 
				lookupNameColumns.add(	'ContentDocument.LatestPublishedVersion.Id');
				validColumns.add(		'ContentDocument.LatestPublishedVersion.FileType');
				validColumns.add(		'ContentDocument.LatestPublishedVersion.FileExtension');
			}
			String soql = ''
					+ ' select ' 
						+ (xs.fieldExists(itemsObjectName , 'CurrencyIsoCode') ? 'CurrencyIsoCode ,' : '')
						+ xt.implode(',' , xt.setMerge( validColumns , lookupNameColumns ) ) + ' ' // last-verification against duplicates: filter caASe differences away
						// + xt.implode(',' , xt.setMerge( columns , lookupNameColumns ) ) + ' ' // last-verification against duplicates: filter caASe differences away
					+ ' from ' + itemsObjectName + ' '
					+ ' where ' + recordLookupField +' = :recordId '
					+ ( ! xt.isBlank(filterBaseSoql) ? ''
						+ ' and ' + filterBaseSoql + ' '
					:'')
					+ ( ! xt.isBlank(searchKeywords) ? ''
						+ ' and '+getNameField(itemsObjectName)+' like \'%' + xt.replace(new String[]{' ','*'} , new String[]{'%','%'} , searchKeywords) + '%\' ' // we dynamically get the Name field
					:'')
				+ ' ' + filterSoql + ' '
				+ ( !(xt.isBlank( sortBaseSoql )) || !(xt.isBlank( sortSoql )) ?''
					+ ' order by '
			  			+ (!xt.isBlank(sortBaseSoql)? sortBaseSoql : '')
						// + ' ' + sortBaseSoql + ' '
						+ (!xt.isBlank(sortSoql) ? '' 
			  				+ (!xt.isBlank(sortBaseSoql)? ', ' : '')
							+ ' ' + sortSoql	 + ' '
						:'')
				:'')	
				+ ( itemsLimit!=0 ? ''
					+ ' limit ' + itemsLimit + ' ' 
				:'')
			;
			debugMessages.add('soql = \n\n'+soql+'\n');
			SObject[]			items 									= Database.query( xs.soql(soql) );
			debugMessages.add('item = \n\n'+ xt.dump0( items )  +'\n');
			
		// ______________________________________________________________
		 // AGGREGATE + TOTAL-COUNT
			String[] 			aggregateColumns 						= new String[]{};
			SObject 			AggregateValueByFieldReferences			= null;
			Integer 			itemsTotalCount 						= 0;
			//////////////////////////////////////////////////////
			// 2018-05-19, heim: commented out STUFF from aggregate moved DOWN	
			//////////////////////////////////////////////////////
			// aggregate. We aggregate the FILTERED records to the summary-line. NOT ALL records. 	
			for(String fieldReference : fieldReferences){
				xs.xsField 			xsf								= xs.getField( fieldReference );
				if( (new Set<String>{'integer','double','decimal','percent','currency'}).contains( xsf.type ) ) {  
					aggregateColumns.add( '' 
						+ ( xsf.type=='percent' ? 'AVG' : 'SUM' )
						+'(' + fieldReference.substringAfter('.') + ') '
						+ fieldReference.replace('.','___')
					);	
				}
			}
			// for(String fieldReference : fieldReferences){
			// 	xs.xsField 			xsf								= xs.getField( fieldReference );
			// 	if( (new Set<String>{'currency'}).contains( xsf.type ) ) {  
			// 		aggregateColumns.add( '' 
			// 			+ ( xsf.type=='percent' ? 'AVG' : 'SUM' )
			// 			+'(' + 'convertCurrency(currency__c) converted' + ') '
			// 			+ fieldReference.replace('.','___')
			// 		);	
			// 	}
			// }
			// xt.logMail(aggregateColumns);
			// if( items!=null && items.size()>0 ) { // not necessary, because of "items != null && items.size() != 0" below
			if( aggregateColumns.size() > 0 ) {
				String soqlAggregate = ''  
					+ ' select ' + xt.implode(', ' , aggregateColumns)  
					+ ' from ' + itemsObjectName
					+ ' where ' + recordLookupField + ' = :recordId '
					+ ( ! xt.isBlank(filterBaseSoql) ?''
					+ ' and ' + filterBaseSoql + ' '
					:'')
					+ ( ! xt.isBlank(searchKeywords) ?''
					// + ' and Name like \'%' + searchKeywords.replace(' ','%') + '%\' ' // we assume Name is always present
					+ ' and '+getNameField(itemsObjectName)+' like \'%' + xt.replace(new String[]{' ','*'} , new String[]{'%','%'} , searchKeywords) + '%\' ' // we dynamically get the Name field
					:'')
					+ filterSoql // here we need the filtered version !!!
					+ ' group by ' + recordLookupField + ' limit 1' 
				;
				AggregateValueByFieldReferences 					= items != null && items.size() != 0 ? (SObject)Database.query(xs.soql(soqlAggregate)) : null;
				debugMessages.add('soqlAggregate = \n\n'+soqlAggregate+'\n');
			}
			// total sum	of ALL records in Database, regardless of ANY filter.
			String soqlCountRecords = ''
				+ ' select count(Id) numberOfRecords'
				+ ' from ' + itemsObjectName
				+ ' where Id!=null '
						+ ' and ' + recordLookupField +' = :recordId '
					+ ( ! xt.isBlank( filterBaseSoql ) ?''
						+ ' and ' + filterBaseSoql + ' '
					:'')
					+ ( ! xt.isBlank(searchKeywords) ?''
					// + ' and Name like \'%' + searchKeywords.replace(' ','%') + '%\' ' // we assume Name is always present
					+ ' and '+getNameField(itemsObjectName)+' like \'%' + xt.replace(new String[]{' ','*'} , new String[]{'%','%'} , searchKeywords) + '%\' ' // we dynamically get the Name field
					:'')
					// + filterSoql // here we do NOT want the filtered version !!!
				+ 'group by ' + recordLookupField
			;
			SObject[] itemsTotals										= Database.query(xs.soql(soqlCountRecords));
			if(itemsTotals.size() > 0){
				itemsTotalCount 										= (Integer)(itemsTotals.get(0).get( 'numberOfRecords' ));	
			}

		// ______________________________________________________________
		 // DEBUG MESSAGES
		 	if( debugMode && ( debugMessages.size()>0 || debugMessages.size()>0 ) ) {
		 		xt.logMail('elfLCXListview :: DEBUG' , ''
		 			+ '\n###################################################################\n'
		 			+ 'WARNINGS ('+waringMessages.size()+')'
		 			+ '\n###################################################################\n'
		 			+ xt.implode('\n===========================\n',waringMessages)
		 			+ '\n\n'
		 			+ '\n###################################################################\n'
		 			+ 'DEBUG ('+debugMessages.size()+')'
		 			+ '\n###################################################################\n'
		 			+ xt.implode('\n===========================\n',debugMessages)
		 		);
		 	}

		// ______________________________________________________________
		 // RETURN STATEMENT	
			return xt.denull(new Map<String,Object>{null=>null
				, 'recordId'							=> recordId 									// the Id of the parent record holding the list view
				, 'recordObjectName'					=> recordObjectName
				, 'recordLookupField'					=> recordLookupField
				, 'items'								=> items										// all the item-records
				, 'itemsObjectName'						=> itemsObjectName								// items SObject name
				, 'itemsObjectLabel'					=> itemsObjectLabel								// items label (translated)
				, 'itemsObjectLabelPlural'				=> itemsObjectLabelPlural						// items label in plural (translated)
				, 'itemsObjectIcon'						=> itemsObjectIcon 								// items svg-icon
				, 'itemsTotalCount'						=> itemsTotalCount								// total numbers of items without filter
				, 'soql'								=> soql											// master soql query
				, 'FieldLabelsByFieldReferences'		=> FieldLabelsByFieldReferences					// dictionary of field labels (translated)
				, 'FieldLabelTrailsByFieldReferences'	=> FieldLabelTrailsByFieldReferences			// dictionary of field labels-trails (translated)
				, 'FieldTypesByFieldReferences' 		=> FieldTypesByFieldReferences					// dictionary of field types
				, 'ObjectNamesByFieldReferences' 		=> ObjectNamesByFieldReferences					// dictionary of SObject names
				, 'PicklistsValuesByFieldReferences'	=> PicklistsValuesByFieldReferences 			// dictionary of all used picklists, including API-Names and translation labels
				, 'LookupFieldsByFieldReferences'		=> LookupFieldsByFieldReferences 				// dictionary of all used lookup fields (we need plain API-names of them)
				, 'LookupObjectNamesByFieldReferences'	=> LookupObjectNamesByFieldReferences 			// dictionary of all object names to which lookups are pointing to
				, 'LookupObjectLabelsByFieldReferences'	=> LookupObjectLabelsByFieldReferences 			// dictionary of all object labels to which lookups are pointing to
				, 'LookupNameColumnsByFieldReferences'	=> LookupNameColumnsByFieldReferences 			// dictionary to dereference Name-columns later in the UI
				, 'FieldInfosByFieldReferences'			=> xt.dump0(FieldInfosByFieldReferences)		// serialized dictionary to get EVERYTHING from xsField.soResult to JS - we need to serialize, because Salesforce is too stupid and only GACKS and internal server error for this complex structure
				, 'filters'								=> filters
				, 'filterInfosByFieldReferences'		=> xt.dump0(filterInfosByFieldReferences)		// serialized dictionary to get EVERYTHING from xsField.soResult to JS - we need to serialize, because Salesforce is too stupid and only GACKS and internal server error for this complex structure
				, 'filterColumns'						=> filterColumns 								// ....
				, 'filterLabelsByFieldReferences'		=> filterLabelsByFieldReferences
				, 'filterTypesByFieldReferences'		=> filterTypesByFieldReferences
				, 'AggregateValueByFieldReferences'		=> AggregateValueByFieldReferences				// dictionary of total sums of columns of type number or currency to display in the UI
				, 'sortReferences'						=> sortReferences
				// , 'nameFieldIrregularities'				=> nameFieldIrregularities
				, 'isMultiCurrencyOrganization'			=> UserInfo.isMultiCurrencyOrganization()
				, 'orgDefaultCurrency'					=> UserInfo.getDefaultCurrency()
				, 'waringMessages'						=> waringMessages								// a list of Waring Messages to show the user
			});
			
		} catch(Exception e) {
			xt.logMail('elfLCXListview :: ERROR' , e);
	 		xt.logMail('elfLCXListview :: DEBUG' , xt.implode('\n===========================\n',debugMessages) );
			return xt.denull(new Map<String,Object>{null=>null
				, 'exceptionText'						=> xt.dump0( e ) 								
				, 'debugMessages'						=> debugMessages 								 
			});
	 		
		}
		//return null;
	}
	
	
	
	@AuraEnabled public static Map<String,Object> RecordDelete(Map<String,Object> params) {
		String[] 					debugMessages 						= new String[]{}; 				// we collect all debugMessages in here to send it once in the end by email.
		try{

			Id 						actionRecordId 						= (Id)			  (xt.initFrom(params		, 'actionRecordId' 		   				, null));
			String					itemsObjectName 					= (String)	      (xt.initFrom(params  		, 'itemsObjectName'						, null));

			String 					deleteSoql = '' 
				+ ' select Id from ' + itemsObjectName + ' where Id = :actionRecordId limit 1 '
			;
			debugMessages.add('soql = \n\n'+deleteSoql+'\n');
			delete Database.query( deleteSoql );
			return xt.denull(new Map<String,Object>{null=>null
				, 'actionRecordId'						=> actionRecordId 								// the Id of the child record the action has been invoked on
			});
		} catch(Exception e) {
			xt.logMail('elfLCXListview :: ERROR' , e);
	 		xt.logMail('elfLCXListview :: DEBUG' , xt.implode('\n===========================\n',debugMessages) );
		}
		return null;
	}
	
}