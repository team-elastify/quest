/*
_________________________________________________________________________________________________________________________________

(c)2012-2019 elastify 
All rights reserved.

<aura:componentHelper name="" longname="">
    <description>

		C A U T I O N  !
		==============================================================================================
		
		██████╗  ██████╗ ███╗   ██╗██╗████████╗    ███████╗██████╗ ██╗████████╗    ████████╗██╗  ██╗██╗███████╗    ███████╗██╗██╗     ███████╗    ██╗
		██╔══██╗██╔═══██╗████╗  ██║██║╚══██╔══╝    ██╔════╝██╔══██╗██║╚══██╔══╝    ╚══██╔══╝██║  ██║██║██╔════╝    ██╔════╝██║██║     ██╔════╝    ██║
		██║  ██║██║   ██║██╔██╗ ██║╚═╝   ██║       █████╗  ██║  ██║██║   ██║          ██║   ███████║██║███████╗    █████╗  ██║██║     █████╗      ██║
		██║  ██║██║   ██║██║╚██╗██║      ██║       ██╔══╝  ██║  ██║██║   ██║          ██║   ██╔══██║██║╚════██║    ██╔══╝  ██║██║     ██╔══╝      ╚═╝
		██████╔╝╚██████╔╝██║ ╚████║      ██║       ███████╗██████╔╝██║   ██║          ██║   ██║  ██║██║███████║    ██║     ██║███████╗███████╗    ██╗
		╚═════╝  ╚═════╝ ╚═╝  ╚═══╝      ╚═╝       ╚══════╝╚═════╝ ╚═╝   ╚═╝          ╚═╝   ╚═╝  ╚═╝╚═╝╚══════╝    ╚═╝     ╚═╝╚══════╝╚══════╝    ╚═╝

		(IF YOU ARE NO APP AUTHOR)

    </description>
    <require>
    </require>
    <changelog>
        <v n="0.5.5"> added try catch around "if(µ.namespace() == 'c')"										(2020-02-27, awad) </v>
        <v n="0.5.4"> Files: check if no preview + fix links and thumbs, autoprefixing custom fields to CV	(2019-12-16, heim) </v>
        <v n="0.5.3"> deactivated some console.log() and cleanup											(2019-12-13, heim) </v>
        <v n="0.5.2"> added attrs uploadLinkVisibility, uploadLinkShareType									(2019-10-23, heim) </v>
		<v n="0.5.1"> added feature to reset the selected values of multipicklist							(2019-09-17, awad) </v>
		<v n="0.5.0"> Fix prefixRemove Bug 																	(2019-08-05, awad) </v>
		<v n="0.4.9"> Fix refresh bug after editing a record 												(2019-07-26, awad) </v>
		<v n="0.4.8"> Bugfix																				(2019-07-18, awad) </v>
		<v n="0.4.7"> bugfixes																				(2019-07-12, heim) </v>
		<v n="0.4.6"> added marking in non-MP mode															(2019-07-11, heim) </v>
		<v n="0.4.5"> added refresh after upload															(2019-05-25, heim) </v>
		<v n="0.4.4"> improved ContentDocument																(2019-05-24, awad) </v>
		<v n="0.4.3"> fixed: invalid columns no longer exception. added warings. if error: spinner off.		(2019-05-19, heim) </v>
		<v n="0.4.2"> added the option to hide labelprefixes												(2019-05-13, awad) </v>
		<v n="0.4.1"> fixed sortDefault mechanisn															(2019-05-11, heim) </v>
		<v n="0.4.0"> add the feature of uploading files						   							(2019-04-30, awad) </v>
		<v n="0.3.9"> bug fixing => filterReferenceUpdate resets also the operator and value of the filte	(2019-03-25, awad) </v>
		<v n="0.3.8"> improved recordCreate() to prevent the navigation to the new record   				(2019-03-25, awad) </v>
		<v n="0.3.7"> wrapped filterReferenceUpdate() with if to avoid exception when filter columns empty	(2019-03-11, awad) </v>
		<v n="0.3.6"> fix picklists bug																		(2019-03-01, awad) </v>
		<v n="0.3.5"> using plural label, fixed filter-button border, impproved zero items display			(2019-02-26, heim) </v>
		<v n="0.3.2"> add functions : 	checkInputValidation() , checkAllCheckboxes()						(2019-02-20, heim) </v>
		<v n="0.3.1"> at elfLCXStickyfy() made the selector for additionalElements more specific			(2019-02-11, heim) </v>
		<v n="0.3.0"> code cleanup																			(2019-01-15, heim) </v>
		<v n="0.2.8"> fixed: labels of multipicklist values													(2018-12-13, awad) </v>
		<v n="0.2.7"> new method(removeFilter) + new logic to mark active/inactive filters					(2018-12-10, awad) </v>
		<v n="0.2.6"> improved rendering for dates and numbers. MASSIVE refactoring							(2018-12-06, heim) </v>
		<v n="0.2.4"> added debugMode																		(2018-12-04, heim) </v>
		<v n="0.2.3"> adapted to in APEX changed itemsTotalCount to Integer 								(2018-12-04, heim) </v>
		<v n="0.2.2"> deleted FieldLabels and gathered the information in columnInfos						(2018-12-04, awad) </v>
		<v n="0.2.1"> added sortBaseSoql and filterBaseSoql, refactoring 									(2018-12-03, heim) </v>
		<v n="0.2.0"> code refactoring + fixing count when items is null									(2018-12-03, awad) </v>
		<v n="0.1.9"> code refactoring + fixing link by name + adding count and sum of records				(2018-11-30, awad) </v>
		<v n="0.1.8"> code refactoring - deeply switched to fieldReferences (ongoing)						(2018-11-28, heim) </v>
		<v n="0.1.7"> code refactoring - deeply switched to fieldReferences, likely broke filters			(2018-11-27, heim) </v>
		<v n="0.1.6"> code refactoring																		(2018-11-27, awad) </v>
		<v n="0.1.5"> added error display																	(2018-11-26, heim) </v>
        <v n="0.1.3"> added some logs, imporved coding style, added comments for refactoring				(2018-11-26, heim) </v>
        <v n="0.1.2"> updated																				(2018-11-26, awad) </v>
        <v n="0.1.1"> cleaned																				(2018-11-23, awad) </v>
        <v n="0.1.0"> create																				(2018-10-26, awad) </v>
    </changelog>
<aura:componentHelper>
___________________________________________________________________________________________________________________________________

*/
({
	load : function(cmp,evt,hlp){µµ(cmp,function(µ){
		function objectValueByPath(path, obj=self, separator='.') { // 2018-11-27, heim: auxiliary function to dereference complex objects by strings. See: https://stackoverflow.com/questions/6491463/accessing-nested-javascript-objects-with-string-key
		    var properties 							= Array.isArray(path) ? path : path.split(separator);
		    return properties.reduce((prev, curr) => prev && prev[curr], obj);
		}
	 	function prefixRemove(text){
		 	text = text || '';
		 	//2019-05-13 awad : created a local function just to avoide duplication , because we need do the same steps to both : columnInfos and filterColumnsInfo. 
		 	//2019-05-16 awad : text can be either column label or labelTrail this method works for both. 
	 		let cleanedLabels = [];
	 		for(let label of text.split('●●●●')){
	 			//============== OLD VERSION =================
					// let prefix 		= µstring(label).substring(0,2);
					// label = (prefix.charCodeAt(0) >= 80 || prefix.charCodeAt(0) <= 48) && prefix.charAt(1) == ' ' ? µstring(label).replaceAll(prefix , '').s : label;
					// cleanedLabels.push(label);
				//============== OLD VERSION =================
				
				//NEW VERSION 31.07.19
					let splittedLabel = label.split(" ");
					let prefix = splittedLabel[0];
					if(!(prefix.charCodeAt(0) <= 90 && prefix.charCodeAt(0) >= 65) 
						&& 
					   !(prefix.charCodeAt(0) <= 122 && prefix.charCodeAt(0) >= 97)){
						splittedLabel.shift();
					}
					label = splittedLabel.join(" ");
					cleanedLabels.push(label);
					
				}
			return cleanedLabels.join('●●●●');
	 	}

		// console.log('filter!!!!"§!"§!"§"!', µ.val('filters') ); 
		for(let filter of µ.val('filters')){
			if(filter.type == "multipicklist"){
				// console.log("Filter Value in if" , filter.value);
				filter.value = filter.value == '' ? '' :  filter.value.join(';');
			}
			delete filter.picklistValues;
		}
		let sortReferences 							= [ ...µ.val('sortReferences') ] || [];
		// sortReferences.push('tryLCXListview_BaseItem__c.Name DESC');
		if( µ.val('sortDefault') ){
			// console.log(' ########## USING SORT DEFAULT', µ.val('sortDefault') ); 
			sortReferences.push( 					µ.val('sortDefault') );
			µ.val('sortDefault'						, null);
		}
		// if(µ.val('sortReferences').length == 0 && µ.val('sortDefault') != null){
		// 	µ.val('sortReferences').push(µ.val('sortDefault'));
		// }
		// console.log("sortReferences" , JSON.stringify(sortReferences) , typeof sortReferences);
		µ.apex_es6('Load' , { params : {
			"recordId"								: µ.val("recordId"),
			"columns"								: µ.val("columns"),
			"filterColumns"							: µ.val("filterColumns"),
			"childRelationshipName" 				: µ.val("childRelationshipName"),
			"itemsLimit"							: µ.val("limit"),
			"filterBaseSoql"						: µ.val("filterBaseSoql"),
			"sortBaseSoql"							: µ.val("sortBaseSoql"),
			"searchKeywords"						: µ.val("searchKeywords"),
			"filters"								: Object.keys(µ.val('filters')).length > 0 ? JSON.stringify(µ.val("filters")) : null,
			"filterColumnsInfos"					: µ.val('filterColumnsInfos'),
			"debugMode"								: µ.val("debugMode"),
			"sortReferences"						: JSON.stringify(sortReferences),
			// "sortReferences"						: JSON.stringify(µ.val("sortReferences")),
		}})
			.then(function (result){
				if( result == null ) return;
			//______________________________________________________ 
			// GET RESULT
				if( µ.val('debugMode') ) {
					µ.val('apexResult'				, result );
				}
				if( result && result.error ) {
					µ.val('error'					, result.error);
					µ.val('errorMessage'			, result.errorMessage);
					$('.'+µ.val('guid')+' .elfSpinner').hide();
					return;
				} 
				let fieldReferences 				= Object.keys(		result.FieldLabelsByFieldReferences);
				µ.val('isMobile'					, !($('body.desktop').length > 0));
				µ.val('recordObjectName' 			, result.recordObjectName);
				µ.val('recordLookupField'			, result.recordLookupField);
				µ.val('itemsTotalCount'				, result.itemsTotalCount);
				µ.val('filteredItemsCount'			, result.items != null ? result.items.length : 0);
				µ.val('itemsObjectName'	 			, result.itemsObjectName );
				µ.val('itemsObjectLabel' 			, ( true // we want to loose label prefixes like ▪ or similar
															&& result.itemsObjectLabelPlural
															&& result.itemsObjectLabelPlural.charCodeAt(0)>1000
															&& result.itemsObjectLabelPlural.charCodeAt(1)==32  
														?'' 
															+µs(result.itemsObjectLabelPlural).substringAfter(' ') 
														:''
															+result.itemsObjectLabelPlural
				));
				µ.val('itemsObjectIcon'  			, µstring(result.itemsObjectIcon).replaceAll(':' , '/'));
				µ.val('sortReferences'				, result.sortReferences);
				µ.val('waringMessages'				, result.waringMessages);
				let rows	 						= []; 
				let ColumnInfosByFieldReferences 	= {};
				let FieldInfosByFieldReferences		= JSON.parse( result.FieldInfosByFieldReferences ); // 2018-12-06, heim: NEW: this comes as serialized dictionary to get EVERYTHING from xsField.soResult to JS
				result.items 						= result.items || [];
				// window.$items 						= result.items; // DEBUG only. Using window.whatever will let you access the object in the browser console				
				// window.$rows 						= rows; // DEBUG only. Using window.whatever will let you access the object in the browser console				
			//______________________________________________________ 
			// INIT ROWS
			 	// console.log('record.result', result ); 
				let rowCount 						= 0;
				for(let record of result.items) {
					let row = { // firstly, we create a row-object. It will get all the information we need to render the rows and their cells unsing iterators in the markup
						Id							: record.Id,
						CurrencyIsoCode				: record.CurrencyIsoCode || '',
						selected					: false,
						columns						: [],
						contentVersionId			: result.itemsObjectName == 'ContentDocumentLink' ? record.ContentDocument.LatestPublishedVersion.Id 	: '',
						contentDocumentId			: result.itemsObjectName == 'ContentDocumentLink' ? record.ContentDocumentId 							: '',
					};  
					for(let fieldReference of fieldReferences) { // now we will add all the columns for each row
						let column = {
							field					: fieldReference, 
							name					: µstring(fieldReference).substringAfterLast('.').s,
							label					: result.FieldLabelsByFieldReferences[ fieldReference ],
							value					: objectValueByPath( µstring(fieldReference).substringAfter('.')+'' , record ), // CAUTiON: this is using a local function to grab into a complex and nested object structure of record. NOTE: record is not matching to the flat fieldReferences, we are using but it is a deeply nested beast. 
							type					: (result.FieldTypesByFieldReferences[fieldReference] == 'double' ? 'decimal' : result.FieldTypesByFieldReferences[fieldReference]) || '',
							renderType				: 'plain',
						};
					// postporcess values for certain column.types:	
 				     // reference 
					 	if( column.type == 'reference' ) { $.extend( column, {  // for special case "reference", we need to add some more properties on the column object:
					 		referenceId				: column.value ,
					 		referenceValue			: objectValueByPath( result.LookupNameColumnsByFieldReferences[ fieldReference ] , record ), // CAUTiON: again the local objectValueByPath is used, but now on the Name column, instead of the Id-field
							renderType 				: 'link',
					 	})}
					 	if( column.type == 'currency' && result.isMultiCurrencyOrganization && record.CurrencyIsoCode != result.orgDefaultCurrency){
					 		column.convertedValue 	= record['converted' + column.name];
					 	}
					 // name field
					 	if(column.name == 'Name') { $.extend( column, { 
					 		nameId 					: ( µstring(column.field).count('.') != 1 ? 
															objectValueByPath( µstring(fieldReference).substringAfter('.').substringBeforeLast('.').s + '.Id' , record )
													  : row.Id ),
							renderType 				: 'link',
					 	})}
					 // ContentDocument
					 	if(µ.val('itemsObjectName') == 'ContentDocumentLink' && fieldReference == 'ContentDocumentLink.ContentDocument.Title') { 
					 		$.extend( column, { 
								renderType 				: 'link',
					 		});
					 	}
					 	if(column.type == 'string' && FieldInfosByFieldReferences[fieldReference].calculated){
					 		column.renderType 		= 'formula_Text'
					 	}
					 // picklists									// for "picklists", we need to handle translations
						if( column.type.includes('picklist')) {
							let values = column.value != null ? column.value.split(';') : [];
							for(let value of values){
								let translatedValue = result.PicklistsValuesByFieldReferences[fieldReference][value];
								values[values.indexOf(value)] = translatedValue;
							}
							column.value 			= values.length > 0 ? values.join('; ') : '';
						}
						if(column.type == 'boolean') {
							column.renderType 		= 'checkbox';
						}
					 // numbers 										// number-types needs formatting: localized k-delimiter + decimal-delimiter + schema-decimals
						if( (['decimal','percent','currency','integer']).includes( column.type ) ) { 
							column.value 			= ( column.type=='percent'  ?  Number(column.value)/100  :  Number(column.value) );
							column.decimals			= FieldInfosByFieldReferences[ fieldReference ].scale ;	// new attr to let the rendere know how many digits we have in the schema
							column.renderType		= 'number';
						}
					 // dates and times								// l10n formatting of dates.
						if( (['date','datetime','time']).includes( column.type ) ) { 
							column.renderType 		= 'date';
						}
					// FINALLY, add the column to the row 
						if(µ.val('itemsObjectName') == 'ContentDocumentLink') {
							row.__fileType 			= record.ContentDocument.LatestPublishedVersion.FileType;
						}

						row.columns.push(column);
						if(rowCount==0) {
							let columnInfo 			= {}; // we create a new columnInfo as a copy of column
							$.extend( columnInfo 	, column ); 
							ColumnInfosByFieldReferences[ fieldReference ] = columnInfo;
						}
					 }
					 rows.push(row); // in the .cmp-file, this is defined as SObject[] but must be Object[]
					 rowCount++;
				}
				// console.log("rows" , rows);
				// console.log('PicklistsValuesByFieldReferences', result.PicklistsValuesByFieldReferences ); 
			//______________________________________________________ 
			// INIT columnInfos
				let columnInfos				 		= []; // 2018-12-06, heim: we can re-use lot of work we have done above
				for(let fieldReference of fieldReferences){ 
					let columnInfo 					= {}; // we create a new object to hold meta-info about columns by extending what we have done already during the row-init
					$.extend( columnInfo 			, ColumnInfosByFieldReferences[ fieldReference ] );
					$.extend( columnInfo , {    
						sortable					: FieldInfosByFieldReferences[ fieldReference ].sortable,
						labelTrail					: result.FieldLabelTrailsByFieldReferences[	fieldReference ],
						total						: ( result.AggregateValueByFieldReferences!=null ? 
														Number(result.AggregateValueByFieldReferences[µstring(fieldReference).replaceAll('.','___')]) 
						:0),
					});
					delete columnInfo.value; // we unset the value we have inherited from the first row, because it does not make sense here
					if(µ.val('columnPrefixesRemove')){ //remove prefixes. 13.05.2019 awad , the part will be executed only when columnPrefixesRemove disigner-attr is true.
						columnInfo.labelTrail = prefixRemove(columnInfo.labelTrail);
						columnInfo.label = prefixRemove(columnInfo.label);
					}
					columnInfo.labelEllipsis		= µstring(columnInfo.labelTrail).replaceAll('●●●●',' ▶ ').s;
					columnInfo.labelTrail			= '' // from APEX, we get the LabelTrail delimited by '●●●●' - here we are using the delimiter to decorate the segments.
						+( µstring(columnInfo.labelTrail).contains('●●●●') ? 
							µstring('' 
								+ '<span style="color:#aaa;" >'
								+ µstring(columnInfo.labelTrail).substringBeforeLast('●●●●').replaceAll('●●●●','&nbsp;▶ ')
								+ '&nbsp;▶ </span>●●●●'
								+ µstring(columnInfo.labelTrail).substringAfterLast('●●●●')
								+ ''
							) 
						: 
							µstring(columnInfo.labelTrail) 
						)
						.replaceAll('●●●●','<br>')
					;	
					if(columnInfo.type == 'percent') { 
						columnInfo.total 			= ( result.AggregateValueByFieldReferences != null ? 
														(Number(result.AggregateValueByFieldReferences[µstring(fieldReference).replaceAll('.' , '___')]) / 100) 
						:0);
					}
					columnInfos.push( columnInfo );
				}
			//______________________________________________________ 
			// SORTING
				// sets the sorting priority and direction of each columnInfo.
				result.sortReferences = result.sortReferences || [];  
				for(let columnInfo of columnInfos){
					columnInfo.sortDirection 	= '';
					columnInfo.sortPriority 	= '';
					let sortReferencePosition 	= 0;
					for(let sortReference of result.sortReferences){
						let ref = sortReference.split(' ')[0];
						let dir = sortReference.split(' ')[1];
						sortReferencePosition += 1;
						if(ref == columnInfo.field){
							columnInfo.sortDirection 	= dir;
							columnInfo.sortPriority		= sortReferencePosition;
						}
					}
					sortReferencePosition = 0;
				}
			//______________________________________________________ 
			// FILTERS
				let filterInfosByFieldReferences 	= JSON.parse(result.filterInfosByFieldReferences) || {};
				let filterColumnsInfos 				= [];
				let filterColumnsInfosByReferences 	= {};
				for(let reference in filterInfosByFieldReferences) { 
			 		let filterColumnsInfo = {
			 			'reference'					: reference,
			 			'label'						: filterInfosByFieldReferences[reference].label,
			 			'type'						: filterInfosByFieldReferences[reference].type,
			 			'renderType'				: 'plain',
			 			'name'						: filterInfosByFieldReferences[reference].name,
			 			'labelTrail'				: result.FieldLabelTrailsByFieldReferences[	reference ],
			 		}
			 		if( (['date','datetime','picklist','multipicklist']).includes( filterColumnsInfo.type ) ) {
			 			filterColumnsInfo.renderType = '-'; // 2019-01-28, uwe: I did this BAD, just to make it not-plain....
			 		}
			 		if( (['currency','double','percent']).includes( filterColumnsInfo.type ) ) {
			 			filterColumnsInfo.renderType = 'number';
			 		}
			 		if(filterColumnsInfo.type == 'boolean') {
							filterColumnsInfo.renderType 	= 'checkbox';
					}
			 		if(µ.val('columnPrefixesRemove')){ //remove prefixes. 13.05.2019 awad , the part will be executed only when columnPrefixesRemove disigner-attr is true.
						filterColumnsInfo.labelTrail = prefixRemove(filterColumnsInfo.labelTrail);
					}
			 		filterColumnsInfo.labelTrail		= '' // from APEX, we get the LabelTrail delimited by '●●●●' - here we are using the delimiter to decorate the segments.
						+( µstring(filterColumnsInfo.labelTrail).contains('●●●●') ? 
							µstring('' 
								+ µstring(filterColumnsInfo.labelTrail).substringBeforeLast('●●●●').replaceAll('●●●●',' ▶ ')
								+ ' ▶ '
								+ µstring(filterColumnsInfo.labelTrail).substringAfterLast('●●●●')
								+ ''
							) 
						: 
							µstring(filterColumnsInfo.labelTrail) 
						)
					;	
			 		if(filterColumnsInfo.type.includes('picklist')){
			 			filterColumnsInfo.picklistValues = filterInfosByFieldReferences[reference].picklistValues;
			 			// $.extend( filterColumnsInfo.picklistValues 			, filterInfosByFieldReferences[reference].picklistValues );
			 		}
			 		filterColumnsInfos.push(filterColumnsInfo);
			 		filterColumnsInfosByReferences[ reference ] = filterColumnsInfo;
			 	}
			 	µ.val('filterColumnsInfosByReferences' , filterColumnsInfosByReferences );
			 	µ.val('filterColumnsInfos'			, filterColumnsInfos)
				µ.val('columnInfos' 				, columnInfos);
				µ.val('rows'			 			, rows);
			 
				
				//BUG FIXED 01.03.2019 awad
				
				result.filters = result.filters || [];
				if(result.filters.length > 0){
					for(let index = 0 ; index < result.filters.length ; index++){
						let filter = result.filters[index];
						filter.value = filter.type == 'multipicklist' ? filter.value.split(';') : filter.value;
						hlp.filterReferenceUpdate(µ , index);	
					}
				} else {
					µ.val('filters' 					, result.filters);
				}
				// console.log('FIltersAfterLoad', µ.val('filters') ); 
				// hlp.filterReferenceUpdate(cmp , evt , hlp);
			 	// µ.val('isFiltered'					, (µ.val('activeFiltersCount') != 0));
			//______________________________________________________ 
			// DEBUG LOGS
				if(µ.val('debugMode')) {
					console.log(' ●●● ('+µ.val('componentName')+'|'+µ.val('itemsObjectName')+')  load() : result = ', result );
					// console.log(' ●●● ('+µ.val('componentName')+'|'+µ.val('itemsObjectName')+') load() : items = ', result.items );
					// console.log(' ●●● ('+µ.val('componentName')+'|'+µ.val('itemsObjectName')+') load() : soql = ', result.soql );
					// console.log(' ●●● ('+µ.val('componentName')+'|'+µ.val('itemsObjectName')+') load() : FieldInfosByFieldReferences = ', FieldInfosByFieldReferences );
					// console.log(' ●●● ('+µ.val('componentName')+'|'+µ.val('itemsObjectName')+') load() : searchKeywords = ', µ.val('searchKeywords') );
					console.log(' ●●● ('+µ.val('componentName')+'|'+µ.val('itemsObjectName')+') load() : rows	 = ', µ.val('rows') );
					// console.log(' ●●● ('+µ.val('componentName')+'|'+µ.val('itemsObjectName')+') load() : references	 = ', fieldReferences );
					// console.log(' ●●● ('+µ.val('componentName')+'|'+µ.val('itemsObjectName')+') load() : filters = ', µ.val('filters') );
					// console.log(' ●●● ('+µ.val('componentName')+'|'+µ.val('itemsObjectName')+') load() : columnInfos	 = ', µ.val('columnInfos') );
					// console.log(' ●●● ('+µ.val('componentName')+'|'+µ.val('itemsObjectName')+') load() : fieldsLabels = ', µ.val('fieldsLabels') );
					// console.log(' ●●● ('+µ.val('componentName')+'|'+µ.val('itemsObjectName')+') load() : AggregateValueByFieldReferences = ', result.AggregateValueByFieldReferences );
				}
			//______________________________________________________ 
			// EVENTS
				// edit	
				$("." + µ.val('guid') + " .elfActionButtonEdit").click(function(){ // Make elfEditRecord clickable
				    µ.val('mode' , 'edit');
				    $A.get("e.force:editRecord").setParams({ // use ALL-IN-ONE-Notation - NO LOCAL VARS - DONT DO IT LIKE IN THE SF-EXAMPLES !!!! DO IT LIKE THIS:
				    	"recordId"					: $(this).attr('data-id'),
				   	}).fire();
				   	
				});
				//download
				$("." + µ.val('guid') + " .elfActionButtonDownload").click(function(){ // Make elfEditRecord clickable
		    		evt.preventDefault();
			        $A.get("e.force:navigateToURL").setParams({
			            "url"				: "/lightning/r/TEMP/" + $(this).attr('data-id') + "/view",
			        }).fire();
				});
				// delete
				$("." + µ.val('guid') + " .elfActionButtonDelete").click(function(){ // Make elfEditRecord clickable
				    if( window.confirm('Delete record: are you sure?') ) {
						// $('.elfSpinner.'+µ.val('guid')+'').show();
						$('.'+µ.val('guid')+' .elfSpinner').show();
						µ.apex_es6('RecordDelete' , { params : {
							"actionRecordId"		: $(this).attr('data-id'),
							"itemsObjectName"		: µ.val('itemsObjectName'),
						}})
							.then(function (result){
								if(µ.val('debugMode')) console.log(' *** ('+µ.val('componentName')+') elfActionButtonDelete() : actionRecordId = ', result.actionRecordId );
								hlp.load(cmp, evt, hlp);
							})	
						;
				    }
				});
				// link
				$("." + µ.val('guid') + " .elfLinkToRecord").click(function(){
					$A.get("e.force:navigateToSObject").setParams({
						"recordId"					: $(this).attr('data-id'),
						"slideDevName"				: "related"
					}).fire();
				});
				
				// modal
				$("." + µ.val('guid') + " .elfLCXLayoutSection_Title > span").click(function(e){ //onclick on Component-Titel opens the Modal
					e.stopPropagation();
					cmp.find('elfModal').show();
				});
				// filter
				$("." + µ.val('guid') + " .elfDeleteFilterInput").click(function(){
					// var activeFiltersCount = µ.val('activeFiltersCount');
			 		if($(this).attr('data-status') == 'inactive'){
			 			hlp.load(cmp,evt,hlp);
			 		} else {
			 			hlp.removeFilter(cmp, evt, hlp, $(this).attr('data-key'));
			 		}
				});
				$("." + µ.val('guid') + " .elfSwitchDateMode").click(function(){
					hlp.switchMode(cmp , evt , hlp , $(this).attr('data-key') , $(this).attr('data-mode'));
				});
				$("." + µ.val('guid') + " .elfColumnHeader.sortable").click(function(){
					let newReference = $(this).attr('data-column-reference');
					let maxSortReferences 						= 1;
					// if(µ.val('debugMode')) console.log('~# elfColumnHeader-click : ', fieldReference ); 
					let sortReferences 							= µ.val('sortReferences');
					if( sortReferences.length==0 ) {																	// initial click when no earlier ordering has been applied
						µ.val('sortReferences'					, [ newReference+' ASC' ] );
					} else {
						let ref 								= µs(sortReferences[0]).substringBefore(' ');
						let dir 								= µs(sortReferences[0]).substringAfter(' ');
						if( ref == newReference ) {															// click on a column, which is already the primary sort-column
							dir 								= ( dir == 'ASC' ? 'DESC' : 'ASC' );
							sortReferences[0]					= ref+' '+dir;
							µ.val('sortReferences'				, sortReferences );
						} else {																						// first click on a column ==> it becomes the primary sort-column
									sortReferences.unshift(newReference+' ASC');											// earlier sort-columns will be shifted backward in the priority: the older, the less prio
									sortReferences 						= sortReferences.slice(0,maxSortReferences); 																// limit sortReferences to max 3 entries ==> older entries get cut-off
									µ.val('sortReferences'				, sortReferences );
						}
					}
					$('.'+µ.val('guid')+' .elfSpinner').show();
					// console.log(sortReferences);
					hlp.load(cmp,evt,hlp);
				});
			//______________________________________________________ 
			// FINISH
				if(µ.val('filtersCount')==0) hlp.filterAdd(cmp,evt,hlp); 	// always add one empty filter
				hlp.filterStatusUpdate(µ);									// always update the counts
				hlp.filterModeCalenderDateAutocompleteDisable(µ);
			 // MAKE header sticky :
				let additionalElementsForStickyHeader = [' .elfFilterSection', ' .elfDebugInfo ' , ];
				if(µ.val('optionHeaderSticky') == 'Extended'){
					additionalElementsForStickyHeader.push('.elfItemsTable .elfHeaderRow > * '); //removes the th and header of the table from the list
				}
				if(µ.val('optionHeaderSticky') != 'Off'){
					window.setTimeout(function(){
						try {
							$('.' + µ.val('guid')).elfLCXMakeSticky('.elfLCXLayoutSection_Table', additionalElementsForStickyHeader);
						} catch(e) { console.log(' *** ('+µ.val('componentName')+') ERROR() : elfLCXMakeSticky ', e ); }
					// } , 3200);
					} , 200);
				}
				// console.log('Horizontal', µ.val('optionScrollbars') ); 
				if(µ.val('optionScrollbars') == 'Horizontal'){
					$('.' + µ.val('guid') + ' .elfScrollbarSection').addClass('enabled');
				}
			 // wrappings				
				$('.elfWrapCommas').each(function(){
					$(this).html( µs($(this).html()).replaceAll(',',', ').s );
				});
			 // mark local version vs. package
			 	try{
				 	if( µ.namespace() == 'c' ) {
				 	// if( $('.'+µ.val('guid')).hasClass('cElfLCXListview') ) {
				 		// console.log(µ.val('guid')+' LOCAL', true ); 
				 		$('.'+µ.val('guid')+' .elfLCXLayoutSection_Table td').css('background','rgb(220,225,230)');
				 		$('.'+µ.val('guid')+' .elfLCXLayoutSection_Title span').html( ''
				 			+ $('.'+µ.val('guid')+' .elfLCXLayoutSection_Title span').html()
				 			// + '<span style="font-size:9px; color:silver;"> '+ µ.namespace() +'</span>'
				 			// + '<span style="font-size:9px; color:silver;"> '+ cmp.getConcreteComponent().getDef().getDescriptor().getNamespace() +'</span>'
				 		);
				 	}
			 	} catch(e){
			 		console.log('Name space not found');
			 	}
			 	µ.val('mode' , 'view');
			 // spinner
			 	//console.log('filterBaseSoql' , µ.val('columnInfos') , µ.val('filterBaseSoql'));
				$('.'+µ.val('guid')+' .elfSpinner').hide();
				
				µ.profiler.add('load() :: data init done for listview with title : ' + µ.val('title'));
			})
		;	
	})},
	

	onImageError : function(cmp,evt,hlp) { µµ(cmp,function(µ){
		let $target 							= $( evt.target );
		let $clickLink 							= $target.closest('.elfContentDocumentThumbnail').find('.elfContentDocumentClickLink');
		// console.log(' ●●● ('+µ.val('componentName')+'|'+µ.val('itemsObjectName')+') onImageError :: ', $target.attr('data-id') , evt , evt.target ); 
		// if($target.attr('data-rendition')=='THUMB720BY480') {
		console.log(' ●●● ('+µ.val('componentName')+'|'+µ.val('itemsObjectName')+') onImageError :: rendition', 'LOW' );
		$target.hide();
		$target.closest('.elfContentDocumentThumbnail').find('.elfFullResolution').show();
		$clickLink.attr('href'					, µs( $clickLink.attr('href') ).replaceAll('THUMB720BY480','ORIGINAL_Jpg') );
			// $target.attr('src' 					, µs( $target.attr('src') ).replaceAll('THUMB720BY480','ORIGINAL_Jpg') );
			// $target.attr('data-rendition' 		,'ORIGINAL_Jpg' );
		// }
	})},

	
	recordCreate : function(cmp,evt,hlp) { µµ(cmp,function(µ){
		if(µ.val('showNewButtonFields') == ''){
			let recordLookupField 						= µ.val('recordLookupField');
			let defaultFieldValues 						= {};
			defaultFieldValues[recordLookupField] 		= µ.val('recordId'); // to set the recordLookupField as object key dynamicly.
			$A.get("e.force:createRecord").setParams({
		        "entityApiName"							: µ.val('itemsObjectName'),
		        "defaultFieldValues"					: defaultFieldValues,
		        "navigationLocation"					: "LOOKUP",
		    }).fire();
		} else {
			µ.val('showNewButtonModal', false);
		}
	})},
	

	filterViewToggle : function(cmp,evt,hlp) { µµ(cmp,function(µ){
		$('.' + µ.val('guid') + ' .elfFilterSection').toggle();
		let filterViewIsOpen 						= µ.val('filterViewIsOpen');
		µ.val('filterViewIsOpen' 					, !filterViewIsOpen);
	})},

	filterAdd : function(cmp,evt,hlp){µµ(cmp,function(µ){
		
		let filters 								= µ.val('filters');
		filters.push({
			'reference' 							: '',
			'label' 								: '',
			'type' 									: '',
			'renderType' 							: '',
			'value' 								: '',
			// 'escapedValue' 							: '',
			'operator'								: '',
			'mode'									: '', // currently used for date-type to distinguish between modes 'calendar' and 'literal'
			'validInput'							: true,
			'enabled'								: true,
			'active'								: false, // as result of valid inputs AND enabled=true
			'picklistValues'						: [], // as result of valid inputs AND enabled=true
		});
		// filter
		µ.val('filters' 							, filters);
		// hlp.filterReferenceUpdate(µ,filters.length-1);
		
			hlp.filterReferenceUpdate(µ,filters.length-1);
			hlp.filterStatusUpdate(µ);
		
	})},
	
	
	filterReferenceChange : function(cmp,evt,hlp){µµ(cmp,function(µ){
		let element 							= evt.getSource().elements[0];
		let filterIndex 						= $(element).closest('.elfFilterRow').attr('data-filter-index'); //index of filter in list filters.
		
		//Bug fixing 25.03.2019		BUG: if the reference was changed , the operator didn't change , even if they weren't compatible.
		let filter 								= µ.val('filters')[filterIndex];
		let filterColumnInfo 					= µ.val('filterColumnsInfosByReferences')[filter.reference]; 
		filter.operator							= filterColumnInfo.renderType == 'number' || filterColumnInfo.type.includes('picklist') ? '=' : 'contains';
		filter.value							= "";
		//Bug fixing 25.03.2019
		
		hlp.filterReferenceUpdate(µ,filterIndex);
		hlp.filterStatusUpdate(µ);
	})},
	
	filterReferenceUpdate : function(µ ,filterIndex){
		if(µ.val('filterColumns') != '' && µ.val('filterColumns') != null){ //Bug FIX : 2019.07.19 		awad.
			let filterColumnsInfosByReferences 		= µ.val('filterColumnsInfosByReferences');
			let filters								= µ.val('filters');
			let filter 								= filters[filterIndex];
			let reference							= ( filter.reference ) || µ.val('filterColumnsInfos')[0].reference;
			filter.reference 						= reference;
			filter.label 							= filterColumnsInfosByReferences[ reference ].label;
			filter.type 							= filterColumnsInfosByReferences[ reference ].type;
			filter.renderType 						= filterColumnsInfosByReferences[ reference ].renderType;
			filter.operator							= filter.operator; //BUG FIXING
			
			if(filter.type == 'date'){
				filter.mode 						= 'calendar';		// sets dates mode as calendar (default);
			}
			
			
			// console.log('filterColumnsInfosByReferences', filterColumnsInfosByReferences ); 
			
			if(filter.type.includes('picklist')){
				filter.picklistValues = filterColumnsInfosByReferences[reference].picklistValues;
			}
			//in case there are more modes , we only need a new if statments.
			if(filter.reference != ''){ //saves the last selected field reference index according to the order of filterColumnsInfos.(we need this feature to be able to keep the filter reference after load is completed)
				filter.lastSelectedReference 		= reference;
			}
			filters[filterIndex] 					= filter;
			
			// console.log('filters', filters ); 
			µ.val("filters" , filters);
		}
	},
	
	filterRemove : function(cmp,evt,hlp){µµ(cmp,function(µ){
		var element 							= evt.getSource().elements[0];
		let filterIndex							= $(element).closest('.elfFilterRow').attr('data-filter-index');
		let filters								= µ.val('filters');
		filters.splice(filterIndex 				, 1); 
		µ.val('filters' 						, filters);
		hlp.filterStatusUpdate(µ);
		window.setTimeout(function() {
			if(µ.val('filtersCount')==0) hlp.filterAdd(cmp,evt,hlp); // always add one empty filter
		},10);
	})},
	
	filterActiveToggle : function(cmp,evt,hlp){µµ(cmp,function(µ){
		var element 							= evt.getSource().elements[0];
		// console.log('filterActiveToggle :: ', element ); 
		let filterIndex							= $(element).closest('.elfFilterRow').attr('data-filter-index');
		let filters								= µ.val('filters');
		filters[filterIndex].enabled 			= !filters[filterIndex].enabled;
		µ.val('filters' , filters);
		hlp.filterStatusUpdate(µ);
	})},
	
	filterDateModeToggle : function(cmp,evt,hlp){µµ(cmp,function(µ){
		let element								= evt.getSource().elements[0];
		let filterIndex							= $(element).closest('.elfFilterRow').attr('data-filter-index');
		let filters								= µ.val('filters');
		filters[filterIndex].mode 				= filters[filterIndex].mode == "calendar" ? "literals" : "calendar";
		µ.val('filters' 						, filters);
	})},

	filterStatusUpdate : function(µ){
		let filters								= µ.val('filters');
		let count 								= 0;
		let activeCount							= 0;
		for(let filter of filters) {
			let filterIndex						= count;
			if(!filter.operator) { 				// init blank operators
				filter.operator 				= $('.'+µ.val('guid')+' .elfFilterRow[data-filter-index="'+filterIndex+'"] .elfFilterOperator select').val();
			}
			filter.enabled = JSON.parse(filter.enabled); //filter.enabled comes back from apex as a string , so we need to find the actuelle boolean value.
			filter.active = !!( true 
				&& filter.enabled
				&& filter.reference
				&& filter.operator		
				&& filter.value
				&& filter.validInput
			);
			// console.log('!!!!!$$$Enabled', filter.enabled ); 
			// console.log('!!!!!$$$reference', filter.reference ); 
			// console.log('!!!!!$$$operator', filter.operator ); 
			// console.log('!!!!!$$$value', filter.value ); 
			// console.log('!!!!!$$$validInput', filter.validInput ); 
			if(filter.active) activeCount++;
			count++;
		}	
		µ.val('filters'							, filters );
		µ.val('filtersCount'					, count );
		µ.val('filtersActiveCount'				, activeCount );
	},
	
	filterModeCalenderDateAutocompleteDisable : function(µ){
		if(µ.val('debugMode')) console.log(' ●●● ('+µ.val('componentName')+'|'+µ.val('itemsObjectName')+') filterModeCalenderDateAutocompleteDisable() : ',  $("." + µ.val('guid') + " .elfDateCalenderModeInput input"));
		$("." + µ.val('guid') + " .elfDateCalenderModeInput input").attr('autocomplete' , 'off');
	},
	
	checkInputValidation : function(cmp , evt , hlp){µµ(cmp , function(µ){
		let element								= evt.getSource().elements[0];
		let filterIndex							= $(element).closest('.elfFilterRow').attr('data-filter-index');
		let filters								= µ.val('filters');
		// let typeOfInput							= filters[filterIndex].type;
		let typeOfInput							= filters[filterIndex].renderType;
		let value								= filters[filterIndex].value;
		
		if(typeOfInput == 'number'){ // that means the current filter has type number ,  next it checks if the value is number.
			filters[filterIndex].validInput 	= !isNaN(Number(value)); 
		}
		
		µ.val('filters' , filters);
		hlp.filterStatusUpdate(µ);
	})},
	
	quotedStringEscape	: function(cmp , evt , hlp){µµ(cmp , function(µ){
		//==================OLD VERSION ==================
		// let element								= evt.getSource().elements[0];
		// let filterIndex							= $(element).closest('.elfFilterRow').attr('data-filter-index');
		let filters								= µ.val('filters');
		let SOQLSpecialChars					= ["'" , "\"" , "%" , "_"];
		for(let filter of filters){
			let value 		=	filter.value;
			let typeOfInput	=	filter.type;
			if(typeOfInput == 'string'){
				for(let SOQLSpecialChar of SOQLSpecialChars){
					let valueAsArray = value.split(SOQLSpecialChar); 
					value = valueAsArray.join("\\" + SOQLSpecialChar);
				}
				filter.value = value;
			}
		}
		
		// console.log('filters after cleaning', filters ); 
		
		µ.val('filters' , filters);
		// console.log('filters after fixing', µ.val('filters') ); 
		// let typeOfInput							= filters[filterIndex].type;
		// let value								= filters[filterIndex].value;
		
		
		// if(typeOfInput == 'string'){
		// 	for(let SOQLSpecialChar of SOQLSpecialChars){
		// 		let valueAsArray = value.split(SOQLSpecialChar); 
		// 		value = valueAsArray.join("\\" + SOQLSpecialChar);
		// 	}
		// 	filters[filterIndex].value = value;
		// 	µ.val('filters' , filters);
		// }
		//==================OLD VERSION ==================
		
		// let filters								= µ.val('filters');
		// let SOQLSpecialChars					= ["'" , "%" , "_"];
		// for(let filter of filters){
		// 	let value 		=	filter.value;
		// 	let typeOfInput	=	filter.type;
		// 	if(typeOfInput == 'string'){
		// 		for(let SOQLSpecialChar of SOQLSpecialChars){
		// 			let valueAsArray = value.split(SOQLSpecialChar); 
		// 			value = valueAsArray.join("\\" + SOQLSpecialChar);
		// 		}
		// 		console.log('cleaning input');
		// 		filter.escapedValue = value;
		// 	}
		// }
		// µ.val('filters' , filters);
	})},
	
	checkAllCheckboxes : function(cmp , evt , hlp){µµ(cmp , function(µ){
		let rows 		= µ.val('rows');
		let isChecked	= µ.val('headChechboxIsChecked');
		for(let row of rows){
			row.selected = isChecked;
		}
		µ.val('rows' , rows);
	})},

})