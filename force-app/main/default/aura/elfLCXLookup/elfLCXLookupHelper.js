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
        <v n="0.1.0"> created																				(2019-09-24, Aji) </v>
    </changelog>
</aura:componentHelper>
___________________________________________________________________________________________________________________________________

*/

({
	loadInit : function(cmp, evt, hlp) { µµ(cmp,function(µ){
		µ.apex_es6('LoadInit' ,{ params : {
			'objectName' 									: µ.val('objectName'),
			'columns'										: µ.val('columns'),
		}})
			.then(function(result){
				let 	columns = 							result;
				console.log(">>>>>>>>>>>>>>>>>>>columns" , columns);
				$(µ.val('cssPrefix') + ' .LCXSelect2 .LCXselector').select2({
					multiple							: µ.val('multiSelect'),
					placeholder 						: "Select...",
					allowClear							: true,
					// minimumInputLength: ,
					formatResultCssClass 				: function(resultObject){return 'elfLCXResultRow';},
					query 								: async function(query){
						let res = await µ.apex_es6('LoadData' , { params : {
							'queryInput' 				: query.term,
							'objectName' 				: µ.val('objectName'),
							'columns'					: µ.val('columns'),
							'searchColumns'				: µ.val('searchColumns')
							
						}});
						let data 						= {results: []};
						for(let item of (res.items || [])){
							data.results.push({id:item.Id , value:item});
						}
						query.callback(data);
					},
					formatResult 						: function(response){
						item 							= response.value;
						// let type = response'';
						let layout 						= '';
						console.log("*******************::::::::::::::",response);
						for(let columnName of Object.keys(columns)){
							layout += ''
									+ '<td '
										+' class="'+( 
											['currency','decimal','date','time','datetime','percent'].includes( columns[columnName].type ) ? 'slds-text-align_right' : '' )
									+'">'
										+(item[columnName]? 
											(['currency','decimal','percent'].includes( columns[columnName].type )? 
													elf.i18n.floatToLocal( item[columnName] ,2 ) 
												: 	item[columnName] 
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
					val : function(val){
						console.log(val);
					}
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
							+'<th style="position: sticky; top: 0px; background: #eee; border-bottom: silver solid 1px; box-shadow: 0 1px 4px 0 rgba(0, 0, 0, 0.2);">'
								+ columns[columnName].label
							+ '</th>';
					}
					$('.elfLCXResultTable').prepend('<thead style="position: sticky; top: 0px; background: #eee; border-bottom: silver solid 1px; box-shadow: 0 1px 4px 0 rgba(0, 0, 0, 0.2)"><tr>' + header + '</tr></thead>');
					$('body').trigger('elfLCXLookUp:loaded');
				}).on('change',function (e){
					µ.val('values' , e.val);
				});
				$('.'+µ.val('guid')+' .elfSpinner').hide();
			});
	})},
})

// +' .LCXSelect2 .slds-form-element__control .slds-select_container'