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
		<v n="0.1.0"> created																				(2021-04-07, heim) </v>
	</changelog>
</aura:componentController>
___________________________________________________________________________________________________________________________________

*/
({
	load : function(cmp,evt,hlp){µµ(cmp,function(µ){
		µ.apex_es6('Load' , { params : {
			'recordId'											: µ.val('recordId'),
			'fileName'											: µ.val('fileName'),
		}})
			.then(function (result){
				console.log( " >>> (" + µ.val("componentName")+")" ,  result);
				try {
					let fileBody 								= result.fileBody; //.replace(/\n/g, "<br />")
					console.log('>>>>>>>>>>>>>> RawFileBody: ', fileBody);
					// let fileBodyInner 							= ''
					let fileType 								= result.contentVersion.FileType;
					let fileExtension 							= result.contentVersion.fileExtension;
					let countLines 								= 0;
					let maxLines								= 200;
					
					let pagingDisplay 							= "";

					switch( fileType ) {
						case 'CSV':
							// window.setTimeout(function() {
								// $('.'+µ.val('guid')+' .elfSpinner').show();
								let fileBodyLines 				= fileBody.split(/\n/);
								countLines						= fileBodyLines.length - 2;
								fileBody						= ''
									+ '<table class="elfCSVRenderer"><tr><td>'
									+ (fileBodyLines.slice(0, maxLines).join('"</td></tr><tr><td>')).replace(/;/g, "</td><td>")
									+ '</td></tr></table>'
								;
								pagingDisplay 					= (countLines < maxLines ? countLines : maxLines + ' of ' + countLines ) + " rows" ;
								$(µ.val("cssPrefix")+' .elfBody').html( fileBody );
								$('.'+µ.val('guid')+' .elfSpinner').hide();
							// }, 500);
						break;
					}
					// µ.val("fileBody"							, fileBody );
					µ.val("fileType"							, fileType ); 
					µ.val("fileExtension"						, fileExtension ); 
					µ.val("fileNumberOfLines"					, countLines ); 
					µ.val("fileSize"							, result.contentVersion.ContentSize | 0 ); 
					µ.val("fileSizeDisplay"						, elf.i18n.numberFormat( ( result.contentVersion.ContentSize | 0 ) / 1024 , 2 )+' kB' ); 
					µ.val("pagingDisplay"						, pagingDisplay  ); 
					
					$('.'+µ.val('guid')+' .elfSpinner').hide();
				} catch(e) {
					
				}
			})
		;	
			
	})},
	

})