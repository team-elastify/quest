/*
_________________________________________________________________________________________________________________________________

(c)2012-2019 elastify 
All rights reserved.

<aura:componentController name="" longname="">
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
    	<v n="0.2.0"> added initSelection	+ set call back and use onchage aura.Action						(2020-02-28, aji) ></v>
		<v n="0.1.1"> implemented loadInit methode															(2019-09-18, awad) ></v>
		<v n="0.1.0"> created																				(2019-09-12, douici) ></v>
    </changelog>
</aura:componentController>
___________________________________________________________________________________________________________________________________

*/

({
	loadInit : function(cmp, evt, hlp) { µµ(cmp,function(µ){
		µ.apex_es6('LoadInit' ,{ params : {
			'field' 										: µ.val('field'),
			'columns'										: µ.val('columns'),
		}})
			.then(function(result){
				let 	columns = 							result;
				$(µ.val('cssPrefix') + ' .LCXSelect2 .LCXselector').select2({
					// placeholder 						: "",
					allowClear							: true,
					// minimumInputLength: ,
					formatResultCssClass 				: function(resultObject){return 'elfLCXResultRow';},
					query 								: async function(query){
						let res = await µ.apex_es6('LoadData' , { params : {
							'queryInput' 				: query.term,
							'field' 					: µ.val('field'),
							'columns'					: µ.val('columns'),
							'searchColumns'				: µ.val('searchColumns'),
							'filterBaseSoql'			: µ.val('filterBaseSoql'),
						}});
						let data 						= {results: []};
						for(let item of (res.items || [])){
							data.results.push({id:item.Id , value:item});
						}
						query.callback(data);
					},
					// initSelection: async function(element, callback) {
					// 	if(µ.val('value') ) {
					// 		let res = await µ.apex_es6('LoadData' , { params : { 
					// 			'field' 					: µ.val('field'),
					// 			'columns'					: µ.val('columns'),
					// 			'searchColumns'				: µ.val('searchColumns'),
					// 			'filterBaseSoql'			: (µ.val('filterBaseSoql')?  µ.val('filterBaseSoql') + " AND " : " ") + " Id = \'" + $(element).val() + "\'"
					// 		}})
					// 		let data 						= [];
					// 		for(let item of (res.items || [])){
					// 			data.push({id:item.Id , value:item});
					// 		}
					// 		if(data.length > 0){
					// 			callback(data[0]);
					// 		}
					// 	}
					// },
					formatResult 						: function(response){
						item 							= response.value;
						let layout 						= '';
						for(let columnName of Object.keys(columns)){
							var value					= µxt.getObject( item, columnName );
							layout += ''
									+ '<td '
										+' class="'+( 
											['currency','decimal','date','time','datetime','percent'].includes( columns[columnName].type ) ? 'slds-text-align_right' : '' )
										+'"'
										+' style=" font-size: 11px; padding: 2px 4px;  border-bottom: solid #eee 1px; " '
									+'>'
										+(value? 
											(['currency','decimal','percent'].includes( columns[columnName].type )? 
													elf.i18n.floatToLocal( value ,2 ) 
												: 	value
											) 
											: ''
										)
									+ '</td>';
						}
						return layout;
					},
					formatSelection : function(response){
						let result = '';
						for(displayField of µ.val('displayFields').split(",")){
							result 						+= response.value[displayField] + ", ";
						}
						return result.substring(0,result.length - 2);
					},
				}).on('select2-opening' , function(){
					$('.' + µ.val('guid') + ' .select2-results').css('display' ,  'table');
					$('.' + µ.val('guid') + ' .select2-results').css('width'   ,  '100%');
				}).on('select2-loaded' ,function(){
					$('.elfLCXResultRow' ).css('display' , 'table-row')
						.parent().addClass('elfLCXResultTable elfHeaderSticky'  )
						.parent().addClass('elfLCXResultDrop  elfLCXFieldLookUp');
					$('.elfLCXResultRow' ).parent().css('margin' 	, '0px');
					$('.elfLCXResultRow' ).parent().css('padding' 	, '0px');
					$('.elfLCXResultRow' ).parent().css('cursor' 	, 'pointer');
					$(".elfLCXResultTable").wrap('<div class="elfLCXScrollBarDropBox" style="height: 300px;  overflow-y: auto; overflow-x: hidden; "></div>')
					$(".elfLCXResultRow .select2-result-label").children().unwrap('.select2-result-label');
					let header = "";
					for(let columnName of Object.keys(columns)){
						header += ''
							+'<th style=" font-size: 11px; padding: 2px 4px;  border-bottom: solid #eee 1px; position: sticky; top: 0px; background: #eee; border-bottom: silver solid 1px; box-shadow: 0 1px 4px 0 rgba(0, 0, 0, 0.2);">'
								+ columns[columnName].label
							+ '</th>';
					}
					$('.elfLCXResultTable thead').remove();
					$('.elfLCXResultTable').prepend('<thead style="position: sticky; top: 0px; background: #eee; border-bottom: silver solid 1px; box-shadow: 0 1px 4px 0 rgba(0, 0, 0, 0.2)"><tr>' + header + '</tr></thead>');
					$('body').trigger('elfLCXFieldLookup:loaded');
				}).on('change',function (e){
					µ.val('value' , e.val);
				}).select2(
					"val", µ.val('value')
				);
				$('.'+µ.val('guid')+' .elfSpinner').hide();
			});
	})},
	
	onFieldChange : function(cmp,evt,hlp) { µµ(cmp,function(µ){
		$(µ.val('cssPrefix') + ' .LCXSelect2 .LCXselector').empty();
		hlp.loadInit(cmp,evt,hlp);
	})},
	
})