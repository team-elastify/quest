/*
* (c)2012-2016 elastify GmbH & Co. KG
* All rights reserved.
*
* THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS" AND
* ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES
* OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE DISCLAIMED. IN NO EVENT SHALL
* THE COPYRIGHT HOLDER OR CONTRIBUTORS BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL,
* EXEMPLARY, OR CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS
* OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY
* OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE)
* ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.


<resource name="elfVCX_js" >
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
		<v n="0.4.6"> added small features like font size change, CTRL+S mode and no auto-wrap				(2020-10-06) </v>
		<v n="0.4.5"> added ACE as plugin to replace the source button editor								(2020-07-14) </v>
		<v n="0.4.4"> general fix of scroll-issue with ckeditor												(2019-02-25) </v>
		<v n="0.4.4"> general fix of scroll-issue with ckeditor												(2019-02-25) </v>
		<v n="0.4.3"> added broser and os to body-tag														(2017-07-30) </v>
		<v n="0.4.2"> fixed caputuring backspace for FCKEditior												(2017-02-24) </v>
		<v n="0.4.1"> added elfVCXIcon code, added tooltipser, refactoring									(2017-02-23) </v>
		<v n="0.4.0"> forked from elfVFX_js 																(2017-01-05) </v>
		<v n="0.1.3"> Prevention of issues in lightning containiers. CAUTiON: breaks backward compatibility!(2016-08-05) </v>
		<v n="0.1.2"> added elfBody for aloha, added onResize, improved theme tagging						(2016-08-05) </v>
		<v n="0.1.1"> cleanup	 																			(2016-08-02) </v>
		<v n="0.1.0"> start track 																			(2015-07-31) </v>
	</changelog>
</resource>
*/
/*_______________________________________________________________________________________________________________*/


$(document).ready(function(){

	// 2017-02-23, heim: this does not work here. Actually the only place where it works is inside elfVCXIcon.component
	// SVG processing (copys all svg images plainly to the DOM)
		// $('img.svg').svgInject(function() { 
		// 	$('svg > g'		).removeAttr('fill');
		// 	$('svg > path'	).removeAttr('fill');
		// });

	var onResize = function(){
        var name    = 'xs'; 
        var w       = $(window).width();
        if( w >=  544)	{name    = 'sm';} 
        if( w >=  720) 	{name    = 'md';} 
        if( w >=  974) 	{name    = 'lg';} 
        if( w >= 1200)	{name    = 'xl';}
        // console.log(w,name);
        // $('body').removeClass('xs sm md lg xl').addClass( name );
	}
	
	$(window).resize(function(){
		// onResize();
	});
	
	// onResize();
	
	setTimeout(function(){ // this tries to kill any focus
		$('input').blur();	
		// console.log('elfVFX_js : remove focus'); 
	},500);
    
	
});


window.elfVCX = $.extend({},window.elfVCX,{
	debug							: false,
    components                      : {},
    extensions						: {},
 // field functions
	val : function( selector , setValue ){
		if(typeof(setValue)=='undefined') {
			return $(selector+' .elfFieldControl').val();
		} else {
			$(selector+' .elfFieldControl').val( setValue );
		}
	},
	// show: function(params){
	// },
	// hide: function(params){
	// },
 // initialization	
	bootstrap : {
		apply: function(){
			if(elfVCX.debug) console.log('elfVCX.boostrap.apply ',(new Date()).toISOString() ); 
			// return; // global killswitch	
			// repairs some Salesforce markup, which is incompatible with bootstrap and can't be fixed by pure CSS, e.g. Lookups and Datepickers.
			// CAUTION : this method must be repeatable. It has to be invoked everytime again after parts of the UI are rerenderd be Salesforce AJAX call.
			// So the logic needs to assume a mixed scenario where elements are fixed for bootstrap while other are unfixed. 
			// Therefore it needs to detect which one is already processed and which other one needs processing. 
			// Double-processing needs to be preventet, because it could create useless structures. Use elfBootstrap-class to mark processed elements.

		// console.log('BROWSER', elf. ); 
		
		$('body').addClass(' '+elf.xt.browser.name+' '+elf.xt.browser.os+' ');
		
		// prevent bad default behavior
			$(document).on("keypress", ":input:not(textarea)", function(event) {
			    if (event.keyCode == 13) {
			        event.preventDefault();
			    }
			});	
			$(document).keydown(function(e){
			    // console.log('BACKSPACE', e ); 
			    if ( e.keyCode == 8 && e.target.tagName != 'INPUT' && e.target.tagName != 'TEXTAREA' && !e.target.className.contains('cke_editable') ) {
			        e.preventDefault();
			    }
			});		
			
		 // undo alohaRedirect double href rewrite
		 	// console.log('rewriteCheck' ); 
		 	// $('a[href^="/one/one.app#/"]').contextmenu(function(){
		 	$('a').contextmenu(function(){
		 		if($(this).attr('href')) $(this).attr('href' , $(this).attr('href').replace('/one/one.app#/alohaRedirect/one/one.app#/','/one/one.app#/')  );
		 		// console.log('alohaRedirect-rewrite', $(this) ); 
		 	})
		 	$('a').click(function(){
		 		if($(this).attr('href')) $(this).attr('href' , $(this).attr('href').replace('/one/one.app#/alohaRedirect/one/one.app#/','/one/one.app#/')  );
		 		// console.log('alohaRedirect-rewrite', $(this) ); 
		 	})

		 // handle elfVCXFieldWrapper // invoke this early!
		 	$('.elfFieldWrapper').each(function(){
		 		var controlClass = $(this).attr('elfcontrolclass');
		 		// $(this).find('input[type=text]').each(function(){
		 		$(this).find('input').not('.elfFieldWrapperExclude').each(function(){
		 			// $(this).css('border','red solid 1px');	
		 			$(this).addClass('elfFieldControl form-control '+controlClass);
		 		});
		 	});


		// required fields (soft-required)
			$('.elfField.form-group.requiredInput').find('input').attr('required',true);

		// body // if users "switched to lightning instead of starting /one/one.app directly, the body-tag is ignored and elf-classes has to be reattached
			$('body').not('.elfBody').addClass('elfBody elfVCXBody elfVFXBody');
		// buttons
			$('input[class*=slds]').addClass('slds-button slds-button--neutral uiButton').removeClass('btn'); // make them all lightning
		// lookups		
			$("img.lookupIcon").parent().addClass('salesforceLookup').removeClass('form-control');
			try {
			$(".lookupIcon").not('.elfBootstrap').addClass('elfBootstrap')
				.parent().html( $(".lookupIcon").parent().html().replace('<img','<span')+'<i class="fa fa-search"></i></span>' );
			} catch(e) { 
				// console.log('VFX :: catched lookup fix ', e );  
			}
		// lookups for onwners	
			$("select[onchange*='LookupAutoCompleteInputElement.handleLookupTypeChange']")
				.css('border','none').css('background','none')
				.parent().addClass('salesforceLookupOwner')
				.css('padding','0 0 0 1px')
				.find('input[type="text"]')
				.css('border','0px transparent dotted').css('padding','5px')
			;
		// lookups for readonly parents (like in non-reparentable master-details)
			$('.elfField > span > span').parent().css('padding','0');
			// LookupAutoCompleteInputElement.handleLookupTypeChange
		 //	combobox e.g. at task Subject		
			$("img.comboboxIcon").parent().addClass('salesforceLookup').removeClass('form-control');
			try {
			$(".comboboxIcon").not('.elfBootstrap').addClass('elfBootstrap')
				.parent().html( $(".comboboxIcon").parent().html().replace('<img','<span')+'<i class="fa fa-sign-in"></i></span>' );
			} catch(e) { 
				// console.log('VFX :: catched lookup fix ', e ); 
			}
         // datepickers
			$(".dateFormat a").not('.elfBootstrap').addClass('elfBootstrap')
				.html('<i class="fa fa-calendar-check-o"></i>');
			$(".dateFormat").not('.elfBootstrap').addClass('elfBootstrap')
				.contents().filter(function(){ return (this.nodeType == 3); }).remove();
			
			$(".dateInput input").not('.elfBootstrap').addClass('elfBootstrap')
				.click(function(){ 
					console.log('datepicker' ); 
					setTimeout( function(){  elfVCX.bootstrap.datepickerMoveIntoView(); } , 10); 
				});
		// multiselect-picklists
			window.setTimeout(function(){ 
				$("body .multiSelectPicklistTable > * > tr > td select")
					.attr('size','1000')
					.css('width','100%')
				;
				$("body .multiSelectPicklistTable > * > tr > td.multiSelectPicklistCell").each(function(){
					$(this).find("a")
						.first()
						.html('<i class="fa fa-arrow-right"></i>')
						.addClass('btn b_tn-success')
						.click(function(){ window.setTimeout(function(){ $("body .multiSelectPicklistTable > * > tr > td select").css("width","100%") }, 200);  })
					;
					$(this).find("a")
						.last()
						.html('<i class="fa fa-arrow-left"></i>')
						.addClass('btn b_tn-warning')
						.click(function(){ window.setTimeout(function(){ $("body .multiSelectPicklistTable > * > tr > td select").css("width","100%") }, 200);  })
					;
				});


				// $("body .multiSelectPicklistTable > * > tr > td.multiSelectPicklistCell a")
				// 	.first()
				// 	.html('<i class="fa fa-arrow-right"></i>')
				// 	.addClass('btn b_tn-success')
				// 	.click(function(){ window.setTimeout(function(){ $("body .multiSelectPicklistTable > * > tr > td select").css("width","100%") }, 200);  })
				// ;
				// $("body .multiSelectPicklistTable > * > tr > td.multiSelectPicklistCell a")
				// 	.last()
				// 	.html('<i class="fa fa-arrow-left"></i>')
				// 	.addClass('btn b_tn-warning')
				// 	.click(function(){ window.setTimeout(function(){ $("body .multiSelectPicklistTable > * > tr > td select").css("width","100%") }, 200);  })
				// ;



			},200);
		// dependent-picklists
			elfVCX.bootstrap.dependentPicklistApply();
		// checkboxes
			$('.elfEnableBoostrapSwitch .form-control.input-xs[type="checkbox"]').bootstrapSwitch({size:'mini',});
			$('.elfEnableBoostrapSwitch .form-control.input-sm[type="checkbox"]').bootstrapSwitch({size:'small',});
			$('.elfEnableBoostrapSwitch .form-control.input-lg[type="checkbox"]').bootstrapSwitch({size:'large',});
			$('.elfEnableBoostrapSwitch [type="checkbox"]').bootstrapSwitch({});
		 // read-only inputs (display spans with correct allignment)
			$(".form-group").not('.readonly').find('label').not('.elfBootstrap').addClass('elfBootstrap').each(function(element){
				if( $(this).next('span').find('*').length ==1 && $(this).next('span').find('span').length ==1 ) {
					// this happen for readonly fields used as inputField (e.g. Id)
					// console.log('RO Only');
				} else {
					// $(this).next("span[id*=j_]").css("display","block").css("padding","6px 6px");
					// $(this).next().next("span[id*=j_]").css("display","block").css("padding","6px 6px"); // strange SF issue
					var plainSpan 	= $(this).next("span[id*=j_]");
					var size		= $(this).closest('.form-group').attr('elfcontrolclass');
					plainSpan.wrap('<div class="elfFieldControl readonly form-control '+size+' " />')
				}
			});
		 // make inputs readonly		
			$(".readonly").attr("readonly",true);	
			$("select.readonly").attr("disabled",true);	
			
		 // remove any focus // does bad for search-fields
 			// $('input').blur();	

		 // elfVCXHeader
		 	$('.elfVCXHeader .elfVCXHeaderIconTd[elficon=""]').hide();

		 // spinner	
		    $('.spin').click(function(){
			   	console.log('elfVCX_js : .spin : invoked');
			   	var isValid = true;
			   	$(':invalid').each(function(){
		    		console.log('elfVCX_js : .spin : invalid input detected : ', this );
		    		isValid = false;
			   	});
			   	if(isValid)	elfVCX.spinner.show();
		    });
			
		 // invoke tooltipser 	
			window.setTimeout( function(){  // 2017-02-23, heim: not sure why, but on some pages tooltipster doesn't work unless setTimeout is used...
				$('.tooltipster').tooltipster({
					theme				: [ 'tooltipster-default' , 'sf-blue' ],
					debug				: false, 
				    // theme: 'tooltipster-noir'
				});
				$('.tooltipster-base').addClass('bootstrap');
			},0);			
			
		 // fix inlineEdits 	
			elfVCX.inlineEdit.applyFix();
		 // CKEditor auto engage
		 	if(typeof(CKEDITOR)!='undefined') {
		 		// elfVCX.ckeditor.reset();
		 		elfVCX.ckeditor.init();
			 	$('.elfVCXFieldRichtextTextarea').not('.processed').each(function(){
			    	console.log('ID', $(this) );
			    	// return;
			    	// try{ 
			    	var textarea 	= this;
			    	var editorType  = $(textarea).attr('editortype');
			    	var config 		= elfVCX.ckeditor.config;
			    	var editor		= editorType=='inline' ? CKEDITOR.inline( $(this).attr('id') , config ) : CKEDITOR.replace( $(this).attr('id') , config );
			
					CKEDITOR.plugins.add( 'ace', {
						requires : [ 'sourcearea' ],
					
						// Initialize the plugin
						init : function( editor ) {
							console.log('ACE PLUGIN!', editor);	
							
							editor.on( 'mode', function() {
								
								let sourceAreaElement = $('textarea','.' + editor.id);
								let holderElement = sourceAreaElement.parent();
								let editorID = editor.id;
								let editorName = editor.name;
								
								if( editor.mode == 'source') {
									console.log('ON SOURCE!');
									
									// hide the textarea
									sourceAreaElement.hide();
						
									$('.' + editorID).after('<div id="aceEditor_container_' + editorID + '" class="aceEditor_container" style=" background-color:white; position:absolute;">\
									<div id="aceEditor_' + editorID + '" style="width:100%; height:100%;"></div></div>');
									
									// make the editor container fill the space.
									$('#aceEditor_container_' + editorID).css( holderElement.position() ).width( holderElement.width() ).height( holderElement.height() );
										
									// launch the editor and set the theme
									var aceEditor = ace.edit("aceEditor_" + editorID);
									aceEditor.setTheme("ace/theme/dreamweaver");
									aceEditor.setFontSize(14);
									aceEditor.getSession().setMode("ace/mode/html");
									aceEditor.setShowPrintMargin( 0 );
									aceEditor.getSession().setValue( editor.getData() );
									aceEditor.getSession().setUseWrapMode(false);
									
									// set the z-index for ACEEditor really high
									$('#aceEditor_container_' + editorID).css('z-index','9997');

									aceEditor.getSession().on('change', () => {
										editor.setData( aceEditor.getSession().getValue(), function() {
											console.log('change saved');
										});
									});

									editor.on('resize', () => {
										$('#aceEditor_container_' + editorID).css( holderElement.position() ).width( holderElement.width() ).height( holderElement.height() );
											
										aceEditor.resize();
									});
									
									aceEditor.commands.addCommand({                                                                    // ctrl-d: duplicate selection
									    name: 'saveRecord',
									    bindKey: {win: 'Ctrl-S',  mac: 'Command-S'},
									    exec: function(edtr) {
					                    	$('.elfButtonSave').click();
									    },
									    readOnly: false // false if this command should not apply in readOnly mode
									});
									
									aceEditor.commands.addCommand({                                                                    // ctrl-d: duplicate selection
									    name: 'duplicateSelection',
									    bindKey: {win: 'Ctrl-D',  mac: 'Command-D'},
									    exec: function(edtr) {
					                    	var lineMode 	= false;
											var cursor 		= edtr.getCursorPosition();
											if(edtr.selection.isEmpty()) { 
												lineMode	= true;
												edtr.selection.selectLine(); 
											}
											edtr.duplicateSelection();
											if(lineMode) {
												edtr.selection.moveCursorTo(cursor.row,cursor.column,false);
												edtr.selection.clearSelection(); 
											}
									    },
									    readOnly: false // false if this command should not apply in readOnly mode
									});
									aceEditor.commands.addCommand({
									    name: 'toggleComment',
									    bindKey: {win: 'Ctrl-7',  mac: 'Command-7'},
									    exec: function(edtr) {
									        edtr.toggleCommentLines();
									    },
									    readOnly: false // false if this command should not apply in readOnly mode
									});
									aceEditor.commands.addCommand({
									    name: 'findNext',
									    bindKey: {win: 'F3',  mac: 'F3'},
									    exec: function(edtr) {
									        edtr.findNext();
									    },
									    readOnly: false // false if this command should not apply in readOnly mode
									});
									aceEditor.commands.addCommand({ // strg+r solution found http://stackoverflow.com/questions/17633324/ace-editor-change-ctrlh-keybinding
									    name: "replace",
									    bindKey: {win: "Ctrl-R", mac: "Command-Option-F"},
									    exec: function(edtr) {
									        ace.config.loadModule("ace/ext/searchbox", function(e) {
									             e.Search(edtr, true);  
									             var kb = edtr.searchBox.$searchBarKb // take care of keybinding inside searchbox // this is too hacky :( 
									             command = kb.commands["Ctrl-f|Command-f|Ctrl-H|Command-Option-F"]
									             if (command.bindKey.indexOf("Ctrl-R") == -1) {
									                 command.bindKey += "|Ctrl-R"
									                 kb.addCommand(command) 
									             }
									         });
									    }
									});   
								} else 
								if ( editor.mode == 'wysiwyg' ) {
									console.log('ON WYSIWYG!');
									
									sourceAreaElement.show();
									
									$('#aceEditor_container_' + editorID).hide();
									
									console.log($('#aceEditor_container_' + editorID));
							
								}
								
							});
							
							
							editor.on( 'instanceReady', function(e) {
							
								console.log('instance ready');
							});
						}
					});

			    	editor.on( 'change', function( evt ) {
					    // console.log( 'Total bytes: ' + evt.editor.getData().length +' - ' + $(textarea).val() );
					    $(textarea).val( evt.editor.getData() );
					});
					window.setTimeout(function(){ // 2019-02-25,heim: implemented as a general solution. It needs to happen LATE, because immediately editor.document is undefined
						console.log('elfVCX::CKEDITOR::', 'fixing wheel-scroll' ); 
						editor.document.on( 'wheel', function(event) { 
							// 2019-02-13, heim: today I've noticed, that wheelscroll was not working anymore in the template editor. The only thing necessary was to stop the wheel-event-propagation.
								// additionally, we could have a look at this to prevent scroll bubbling for long content on the outer flexipage: https://codepen.io/LelandKwong/pen/edAmn
							// all this seems not necessary
								// let domEvent 	= event.data.$;
								// let deltaY		= event.data.$.deltaY;
								// let scrollByY 	= deltaY>0?10 : (deltaY<0?-10:0);  
								// console.log('wheel', domEvent , event ); 
								// CKE.window.$.scrollBy(0,scrollByY);
							event.data.$.stopPropagation(); //this seems enough !!
						});
						
					},1000);	

					if(editorType!='inline') {
						// CKEDITOR.config.extraPlugins = 'autogrow';
						// CKEDITOR.config.extraPlugins = 'ace';
		 				// $('.elfVCXFieldRichtextTextarea').parent().find('.cke_button__sourcedialog').remove(); // kill the popup source-code-button
					}
					$(textarea).addClass('processed');
					elfVCX.ckeditor.instances[  $(this).attr('id') ]		= editor;
					elfVCX.ckeditor.references[ $(this).attr('reference') ]	= editor;
			    	// } catch(e) {}
			 	});
			 	// setTimeout( function(){  $('.elfVCXFieldRichtextTextarea').parent().find('.cke_button__sourcedialog').remove(); console.log('FIX', 1 );  } , 2000); 
		 	}
		 	// console.log('CKED', $('.elfVCXFieldRichtextTextarea')); 
		 
		 // extensions ANY
		 	for(i in elfVCX.extensions) {
		 		var extension			= elfVCX.extensions[i];
		 		extension.afterRerender();
		 	}
		 
		 // fire event 
		 	$('body').trigger('elfVCX:bootstrap.apply.after');
		},
		datepickerMoveIntoView: function() {
			if( $('#datePicker').position().left + $('#datePicker').width() > $('body').width() ) {
				$('#datePicker').css('left', $('body').width() - $('#datePicker').width() - 20 );	
			};
		},
		dependentPicklistApply: function(){
			window.setTimeout( function(){ 
				$('.elfField.form-group select').not('.form-control').each(function(){
					var controlClass = $(this).parent().parent().attr('elfControlClass');
					$(this).addClass( ' form-control ' + controlClass )
					console.log('found',controlClass);
				});
			},300);
			window.setTimeout( function(){ 
				$('.elfField.form-group select').not('.form-control').each(function(){
					var controlClass = $(this).parent().parent().attr('elfControlClass');
					$(this).addClass( ' form-control ' + controlClass )
					console.log('found',controlClass);
				});
			},1000);
		},
	},
	inlineEdit: {
		applyFix: function() { var self = this;
		    $(".elfItemsTable .inlineEditWrite, .elfForm .inlineEditWrite").each(function(){
				if($(this).find('.elfCellcheckImg').size()==0) {
					$(this).attr("onclick",$(this).attr("onclick")+"; elfVCX.inlineEdit.activate(event,this); ");
					$(this).attr("onmouseover","return false;");
					$(this).attr("onmouseout","return false;");
				}
		    });
		},
		syncAllElements: function() { var self = this;
			console.log("[elfPage] syncing inlineEdit fields...");
			$('.inlineEditDiv input, .inlineEditDiv select').each(function(){
				console.log(this.id+" : "+$(this).val());
				var c = sfdcPage.getInlineEditData(this.id);
				c.closeCurrentField(null, !1);
			});
		},
		activate: function(event,element) { var self = this;
			// var simulateClick = function(element, x, y) { // 2017-02-22, heim: on inline edit activate, all text is selected. this tries to fire the click-event twice ot overcome the preselection - but actually still does not work
			// 	var ev = new MouseEvent('click', {
			// 		'view': window,
			// 		'bubbles': true,
			// 		'cancelable': true,
			// 		'screenX': x,
			// 		'screenY': y
			// 		});
			// 	element.dispatchEvent(ev);
			// };	
			// var edit = $("input[type='text']",element);
			// window.setTimeout(function(){
			// 	console.dir(event);
			// 	console.dir(edit.val());
			// 	console.dir(edit.get(0));
			// 	simulateClick(edit.get(0), event.screenX, event.screenY );	
			// 	edit.click();
			// },800);
			$(".inlineEditWrite input, .inlineEditWrite select").click( function(){ return false; });
			$(".inlineEditWrite input, .inlineEditWrite select").attr("onchange"," elfVCX.inlineEdit.syncAllElements(); console.log('add sync'); "); 
			$(".inlineEditWrite select").click( function(){ return false; });
			$(".inlineEditUndoLink").remove();
	 	},
	    setWrap: function() { var self = this;
	    	$(".inlineEditWrite").css("white-space","normal");
	    	$(".elfNowrap .inlineEditWrite").css("white-space","nowrap");
	    },
	},
	ckeditor: { 
		init : function(){
			elfVCX.ckeditor.reset();
			// elfVCX.ckeditor.config();
		},
		reset: function(){
			// if(CKEDITOR && CKEDITOR.instances) for(name in CKEDITOR.instances) {
			//     try {
			//     	CKEDITOR.instances[name].destroy(true);
			//     } catch(e){}
			// }			
			CKEDITOR.instances 						= {}; // make sure to get a clean start with no instances existing
		},
		instances: {},
		references: {},
		// inline: function( selector ){
		//     $(selector).each(function(){
		//     	var textarea 	= this;
		//     	var editor		= CKEDITOR.inline( $(this).attr('id') );
		//     	editor.on( 'change', function( evt ) {
		// 		    $(textarea).val( evt.editor.getData() );
		// 		});
		//     })
		// },
		
		
		config : {
			// uiColor 								: '#AADC6E',
			allowedContent 							: true,
			toolbarGroups 							: [
				// { name: 'document', groups: [ , 'document',] },
				{ name: 'clipboard', groups: [ 'doctools' , 'clipboard', 'undo' ] },
				{ name: 'basicstyles', groups: [ 'basicstyles', 'cleanup' ] },
				{ name: 'paragraph', groups: [ 'list', 'indent'
					// , 'blocks'
					, 'align', 'paragraph' ] },
				// { name: 'forms', groups: [ 'forms' ] },
				'/',
				{ name: 'styles', groups: [ 'styles' ] },
				{ name: 'colors', groups: [ 'colors' ] },
				{ name: 'tools', groups: [ 'tools' ] },
				{ name: 'editing', groups: [ 'find', 'spellchecker', 'editing' ] },

				{ name: 'links', groups: [ 'links' ] },
				{ name: 'insert', groups: [ 'insert' ] },				
				{ name: 'others', groups: [ 'mode' ] },
				// { name: 'about', groups: [ 'about' ] }
			],
			removeButtons 							: 'Form,Checkbox,Flash,Smiley,Iframe,Anchor,Styles,Font',
			extraPlugins							: 'ace',
			// enterMode 								: 2,
			// shiftEnterMode 							: 3,
		},
	},
	// formatters : {
	// 	table : {
	// 		td
	// 	}
	// }
	
});




/*
    svgInject - v1.0.0
    jQuery plugin for replacing img-tags with SVG content
    by Robert Bue (@robert_bue)
    Dual licensed under MIT and GPL.
    Modified by 2016-2017, heim.
*/
(function($, window, document, undefined) {
    var pluginName = 'svgInject';
    /**
     * Cache that helps to reduce requests
     */
    function Cache(){
        this._entries = {};
    }
    /**
     * Cache prototype extension for inheritance
     * @type {Object}
     */
    Cache.prototype = {
        /**
         * Checks if there is already an entry with that URL
         * @param  {String}  url 
         * @return {Boolean}     
         */
        isFileInCache : function( url ){
            return (typeof this._entries[url] !== 'undefined');
        },
        /**
         * Returns the entry of the given url if it exists. If not, false is returned;
         * @param  {String} url 
         * @return {Object||Boolean}     Entry or false if there is no entry with that url
         */
        getEntry : function( url ){
            return this._entries[url] || false;
        },
        /**
         * Adds an entry to the cache
         * @param {String}   url      
         * @param {Function} callback 
         */
        addEntry : function( url, callback ){
            // check if the given callback is a function
            var isCallbackFunction = (typeof callback === 'function');
            // check if the entry is already in the cache
            if(this._entries[url]){

                // if the callback is a function and the data is loaded, we execute it instantly with the cached data
                if(isCallbackFunction && !this._entries[url].isLoading){
                    callback(this._entries[url].data);
                }else if(isCallbackFunction){ // if the callback is a function and the data is still loading, we push in into the callback array
                    this._entries[url].callbacks.push(callback);
                }
                return this._entries[url];
            }else{
                var callbacks = [];
                if(isCallbackFunction){
                    callbacks.push(callback);
                }
                // put the entry into the cache 
                this._entries[url] = {
                    isLoading : true,
                    callbacks : callbacks
                };
            }
        },
        /**
         * Updates the entry after the data is loaded and executes all the callbacks for that entry
         * @param {String} url  
         * @param {*} data 
         */
        addEntryData : function( url, data ){
            var entry = this._entries[url];
            if(typeof entry !== 'undefined'){
                entry.data = data;
                entry.isLoading = false;
                this.executeEntryCallbacks(url);
            }
        },
        /**
         * Executes all callback for the entry with the given url
         * @param  {String} url 
         */
        executeEntryCallbacks : function( url ){
            var entry = this._entries[url];
            if(typeof entry !== 'undefined'){
                for(var i = 0, j = entry.callbacks.length; i < j; i++){
                    entry.callbacks.shift()(entry.data);
                    i--;
                    j--;
                }
            }
        }
    };
    function Plugin(element, options) {
        this.element = element;
        this.$element = $(element);
        this.callback = options;
        this._name = pluginName;
        this._cache = Plugin._cache;
        this.init();
    }
    Plugin._cache = new Cache();
    Plugin.prototype = {
        init: function() {
            // this.$element.css('visibility', 'hidden');
            this.injectSVG(this.$element, this.callback);
        },
        injectSVG: function( $el, callback) {
            var imgURL = $el.attr('src');
            var imgID = $el.attr('id');
            var imgClass = $el.attr('class');
            var imgData = $el.clone(true).data();
            var dimensions = {
                w: $el.attr('width'),
                h: $el.attr('height')
            };
            var _this = this;
            // If the file is not in the cache, we request it 
            if(!this._cache.isFileInCache(imgURL)){
                $.get(imgURL, function(data) {
                    var svg = $(data).find('svg');
                    // File is put into the cache
                    _this._cache.addEntryData( imgURL, svg );
                });  
            }
            // We add an entry to the cache with the given image url
            this._cache.addEntry(imgURL , function( svg ){
                // When the entry is loaded, the image gets replaces by the clone of the loaded svg
                _this.replaceIMGWithSVG($el, svg.clone(), imgID, imgClass, imgURL, imgData, dimensions, callback);
            });
        },
        replaceIMGWithSVG : function( $el, svg, imgID, imgClass, imgURL, imgData, dimensions, callback ){
            if (typeof imgID !== undefined) {
                svg = svg.attr('id', imgID);
            }
            svg.attr('style', $el.attr('style') );
            if (typeof imgClass !== undefined) {
                var cls = (svg.attr('class') !== undefined) ? svg.attr('class') : '';
                svg = svg.attr('class', imgClass + ' ' + cls + ' replaced-svg');
            }
            if (typeof imgURL !== undefined) {
                svg = svg.attr('data-url', imgURL);
            }
            $.each(imgData, function(name, value) {
                svg[0].setAttribute('data-' + name, value);
            });
            svg = svg.removeAttr('xmlns:a');
            var ow = parseFloat(svg.attr('width'));
            var oh = parseFloat(svg.attr('height'));
            if (dimensions.w && dimensions.h) {
                $(svg).attr('width', dimensions.w);
                $(svg).attr('height', dimensions.h);
            } else if (dimensions.w) {
                $(svg).attr('width', dimensions.w);
                $(svg).attr('height', (oh / ow) * dimensions.w);
            } else if (dimensions.h) {
                $(svg).attr('height', dimensions.h);
                $(svg).attr('width', (ow / oh) * dimensions.h);
            }
            $el.replaceWith(svg);
            var js = new Function(svg.find('script').text());
            js();
            if ( typeof callback === 'function' ) {
                callback();
            }
        }
    };
    $.fn[pluginName] = function(options) {
        return this.each(function() {
            if (!$.data(this, 'plugin_' + pluginName)) {
                $.data(this, 'plugin_' + pluginName, new Plugin(this, options));
            }
        });
    };
})(jQuery, window, document);           

