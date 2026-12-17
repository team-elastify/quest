/*
_________________________________________________________________________________________________________________________________

(c)2012-2019 elastify 
All rights reserved.

<resource name="" longname="">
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
        <v n="0.2.3"> added try/catches in getPageHeaderBottom(), getElementTop() to old elfLCXStickyfy		(2020-06-15, heim) </v>
        <v n="0.2.2"> added try/catches in getPageHeaderBottom(), getElementTop() to avoid SF popups		(2020-06-03, heim) </v>
        <v n="0.2.1"> fixed shadow-dom bug 																	(2019-11-08, awad) </v>
        <v n="0.2.0"> bugfixes																				(2019-07-12, awad) </v>
        <v n="0.1.9"> wrapped extension with self-executing function										(2019-07-11, heim) </v>
        <v n="0.1.8"> fixed elfLCXMakeSticky() to work with NO page-header (e.g. for community)				(2019-07-04, heim) </v>
        <v n="0.1.6"> added µµ().env().pageType to elfLCXMakeSticky() 										(2019-07-03, heim) </v>
        <v n="0.1.5"> turned OFF the console.log() in elfLCXMakeSticky() onScroll()							(2019-03-04, heim) </v>
        <v n="0.1.4"> bugfixing, removing lodash again														(2019-02-16, heim) </v>
        <v n="0.1.3"> unsing lodash, bugfixing, improving													(2019-02-11, heim) </v>
        <v n="0.1.2"> catching/preventing error for access of "undefined" stuff								(2019-02-11, heim) </v>
        <v n="0.1.1"> update stickyfy Method																(2019-02-05, awad) </v>
        <v n="0.1.0"> create																				(2019-02-01, awad) </v>
    </changelog>
    <examples>
    </examples>
</resource>
___________________________________________________________________________________________________________________________________
*/


// console.log('elfLCX_js', 'loaded' ); 
// elfLCX 

;
(function ($) {
		
	$.fn.elfLCXMakeSticky =  function(stickySelector,additionalStickySelectors) {
		
	
		function getPageHeaderBottom() {
			try {  // we don't want errors bubble up to the end user in nasty popups. BUT in the console, we want errors shown in RED !!
				let isInShadowMode								= $('.oneRecordHomeFlexipage2Wrapper:visible').length > 0;
				let pageHeaderOffset 							= $(µµ().env().pageType == 'record-page' && !µµ().env().isConsole  	? '.slds-page-header:visible' : '.slds-global-header_container:visible').offset()		|| {top:0}; 
				let pageHeaderHeight							= $(µµ().env().pageType == 'record-page' && !µµ().env().isConsole 	? '.slds-page-header:visible' : '.slds-global-header_container:visible').outerHeight()	|| 0;
				if(µµ().env().pageType == 'record-page' && !µµ().env().isConsole && isInShadowMode){
					pageHeaderOffset 							= $('.forceActionsContainer').closest('.slds-page-header:visible').offset() 		|| {top : 0}; 
					pageHeaderHeight							= $('.forceActionsContainer').closest('.slds-page-header:visible').outerHeight()	|| 0;
				}
				let result 										= pageHeaderOffset.top + pageHeaderHeight - $(window).scrollTop();
				if( µµ().env().isCommunity ) {
					result = 0;
				}
				return result;
			} catch(e) {
				console.error('elfLCX_js::elfLCXMakeSticky::getPageHeaderBottom()  === CATCHED ERROR === ',e);
			}
		}
	
	
		function getElementTop() {
			try {  // we don't want errors bubble up to the end user in nasty popups. BUT in the console, we want errors shown in RED !!
				let result 										= $element.offset().top - $(window).scrollTop(); 
				return result;
			} catch(e) {
				console.error('elfLCX_js::elfLCXMakeSticky::getElementTop()  === CATCHED ERROR === ',e);
			}
		}
	
	
		let $componentRoot									= this;
		let $element 										= $componentRoot.find(stickySelector);
		let additionalElements								= [];
		let futureRequested 								= false;
		$element.addClass('elfStickyHeader');	
		if(typeof(additionalStickySelectors)!='undefined' ) for(let additionalStickySelector of additionalStickySelectors) {
			additionalElements.push( $componentRoot.find( additionalStickySelector ) );
		}
		if( typeof(additionalElements)!='undefined' ) for(let $aE of additionalElements) {
			$aE.addClass('elfStickyHeader');
			if($aE.is('th')){
				$aE.addClass('elfStickyTableHeader');
				// $aE.removeClass('elfStickyHeader'); // CAUTiON: this will break community !!!!
				$aE.css('z-index' 					, '50');
			} else {
				$aE.css('z-index' 					, '60');
			}
		}
		
	
		let onScroll = function(params) {
			try {  // we don't want errors bubble up to the end user in nasty popups. BUT in the console, we want errors shown in RED !!
				let pageHeaderBottom						= getPageHeaderBottom();  
				let elementTopPosition	 					= getElementTop();
				let absolutPos      						= $componentRoot.offset().top;
				let isOutOfWindow							= false;
				// if(absolutPos > $(window).height()){ // seems to be not necessary !!!
				// 	isOutOfWindow 							= true;
				// 	absolutPos 								= (absolutPos % $(window).height());
				// }
				if(pageHeaderBottom >= elementTopPosition){
					$element.css('top' 						, pageHeaderBottom + 'px');
				}
				let totalHeightOfAllElements				= $element.outerHeight();
				if( typeof(additionalElements)!='undefined' ) for(let $aE of additionalElements){
					// $aE is a jQuery Object, this means it represents either a single element or MANY elements. For th, its MANY elements 
					let targetTop 							= 0;
					if($aE.is('th')){
						if( pageHeaderBottom >= elementTopPosition ){
							
							if(true 
								// && $aE.closest('div') 										!= null 
								// && $aE.closest('.elfScrollbarSection').css('display') 		== 'block' 
								&& $aE.closest('.elfScrollbarSection').css('overflow-x') 		== 'auto'
							) { 																// with scrollbar we need this logic
								targetTop 					= 0 
															+ $(window).scrollTop() 					// with scrollbar , the parent element will be displayed as a block. so we need to compute the scrollTop of the whole block,
															- absolutPos								// and subtract the absolutPos of the block and add it to the pageHeaderBottom and that will return the position of the th element inside the block after scrolling. 
															+ pageHeaderBottom 
															- 1
								;
							} else {															//without scrollbar we need this logic
								targetTop					= 0 
															+ pageHeaderBottom
															+ totalHeightOfAllElements
															- 1
								;
							}		

							$aE.css('top' 					, ( targetTop ) + 'px'); // this will set the "top" to ALL th-elements. this line will only be executed once for a $aE even if it contains many elements
							totalHeightOfAllElements 		+= $aE.outerHeight() || 0; // 
							// console.log('elfLCX_js::elfLCXStickyfy::onScroll-TH-ACTIVE('+µs($componentRoot.attr('class')).substringAfter('elf_guid_').s+')'
							// 	// , '\n aE=                ',$aE
							// 	, '\n isOutOfWindow=     ',isOutOfWindow
							// 	, '\n elemTop=           ',getElementTop()
							// 	, '\n hPHB=              ',getPageHeaderBottom()
							// 	, '\n absTop=            ',absolutPos
							// 	, '\n totalHAEs=         ',totalHeightOfAllElements
							// 	, '\n ============================================ '
							// 	, '\n scrollTop=         ',$(window).scrollTop()
							// 	, '\n compRootOffsetTop= ',-1*($componentRoot.offset().top)
							// 	, '\n hPHB=              ',pageHeaderBottom
							// 	, '\n ============================================ '
							// 	, '\n targetTop=         ',targetTop
							// );
						} else {
							$aE.css('top' 					, '0px'); // we need to force the position to 0px
							// console.log('elfLCX_js::elfLCXStickyfy::onScroll-TH-ZERO('+µs($componentRoot.attr('class')).substringAfter('elf_guid_').s+')'
							// 	, '\n aE=                ',$aE
							// 	, '\n elemTop=           ',getElementTop()
							// 	, '\n hPHB=              ',getPageHeaderBottom()
							// 	, '\n absTop=            ',absolutPos
							// 	, '\n totalHAEs=         ',totalHeightOfAllElements
							// 	, '\n targetTop=         ',0
							// );
						}
					} else {
						if($aE.css('display') != 'none'){
							targetTop						= totalHeightOfAllElements + pageHeaderBottom
							$aE.css('top' 					, ( targetTop ) +  'px');
							// console.log('elfLCX_js::elfLCXStickyfy::onScroll-OTHER-VISIBLE('+µs($componentRoot.attr('class')).substringAfter('elf_guid_').s+')'
							// 	, '\n aE=                ',$aE
							// 	, '\n elemTop=           ',getElementTop()
							// 	, '\n hPHB=              ',getPageHeaderBottom()
							// 	, '\n absTop=            ',absolutPos
							// 	, '\n totalHAEs=         ',totalHeightOfAllElements
							// 	, '\n targetTop=         ',targetTop
							// );
						}
					}
				}
			} catch(e) {
				console.error('elfLCX_js::elfLCXMakeSticky::onScroll()  === CATCHED ERROR === ',e);
			}
		};
	
	
		function resolveFutureExecution(execTime) {
			futureRequested 								= false;
			onScroll({source:'scroll',time:execTime}); 							// we also call onScroll() delayed
			$componentRoot.find('.elfStickyTableHeader').css('opacity','1');
		}
	
		
		$(window).on('scroll wheel', function(e){
			if($componentRoot.is(":visible")) {
				if( getPageHeaderBottom() >= getElementTop() ) { // ACTION
					if(!futureRequested  ) { 
						futureRequested 			= true;
						$componentRoot.find('.elfStickyTableHeader').css('opacity','0');
						window.setTimeout( function(){  
							resolveFutureExecution('future');
						// },300);	
						},10);	
						window.setTimeout( function(){  
							resolveFutureExecution('super-future');
						// },1100);	
						},100);	
					}
				} else {										 // NO ACTION REQUIRED
					let absolutPos      						= $componentRoot.offset().top;
							console.log('elfLCX_js::elfLCXStickyfy::onScroll-OUT('+µs($componentRoot.attr('class')).substringAfter('elf_guid_').s+')'
				 				, '\n elemTop=           ',getElementTop()
				 				, '\n hPHB=              ',getPageHeaderBottom()
				 				, '\n absTop=            ',absolutPos
							);
					
				}
			}
		});
	
		
	};	
	
	
	
	
	
	
	
	
	
		
		
	
	$.fn.elfLCXStickyfy = function(additionalElements) {
		/*
		this method makes a jquery sticky and acts on the jquery-element on which its applied on
			EXAMPLE: 
				$('.selectorToMakeSticky').elfLCXStickyfy();
			CAUTION:
				you need to make sure, that $(.selectorToMakeSticky) is matching exactly ONE element. Not zero. Not many!
		
		you can use the optional param "additionalElements" as array of jquery-elements or omit it
			EXAMPLE : 
				$('.selectorToMakeSticky').elfLCXStickyfy([$('.additionalTable thead th')]); 
		DEPENDENCY:
			you must ltng:require all of these in the component   
				,$Resource.elfJquery_js
				,$Resource.elfLodash_js
				,$Resource.elfTools_js
				,$Resource.elfStrings_js
				,$Resource.elfLCX_js
				,$Resource.elfLCXMicroFramework_js
		*/
		function getPageHeaderBottom() {
			try {
				let pageHeaderOffset 						= $('.slds-page-header:visible').offset()		|| {top:0}; 
				let pageHeaderHeight						= $('.slds-page-header:visible').outerHeight()	|| 0;
				let result 									= pageHeaderOffset.top + pageHeaderHeight - $(window).scrollTop();
				return result;
			} catch(e) {
				console.error('elfLCX_js::elfLCXStickyfy::getPageHeaderBottom()  === CATCHED ERROR === ',e);
			}
		}
		function getElementTop() {
			try {
				let result 									= $element.offset().top - $(window).scrollTop(); 
				return result;
			} catch(e) {
				console.error('elfLCX_js::elfLCXStickyfy::getElementTop()  === CATCHED ERROR === ',e);
			}
		}
	
		let $element 										= this;
		let futureRequested 								= false;
		$element.addClass('elfStickyHeader');	
	
		if( typeof(additionalElements)!='undefined' ) for(let $aE of additionalElements) {
			$aE.addClass('elfStickyHeader');
			if($aE.is('th')){
				$aE.addClass('elfStickyTableHeader');
				$aE.css('z-index' 							, '50');
			} else {
				$aE.css('z-index' 							, '60');
			}
		}
	
		let onScroll = function(params) {
			try {  // we don't want errors bubble up to the end user in nasty popups. BUT in the console, we want errors shown in RED !!
	 			console.log('elfLCX_js::elfLCXStickyfy::onScroll()', $(window).scrollTop() , params ); 			
				let pageHeaderBottom						= getPageHeaderBottom();  
				let elementTopPosition	 					= getElementTop();
				if(pageHeaderBottom >= elementTopPosition){
					$element.css('top' 						, pageHeaderBottom + 'px');
				}
				let totalHeightOfAllElements				= $element.outerHeight();
				if( typeof(additionalElements)!='undefined' ) for(let $aE of additionalElements){
						if($aE.is('th')){
							if( pageHeaderBottom >= elementTopPosition ){
								$aE.css('top' 				, $element.outerHeight() + 10  + $(window).scrollTop()  - pageHeaderBottom  + 'px');
								totalHeightOfAllElements 	+= $aE.outerHeight();
							} else {
								$aE.css('top' 				, '0px'); // you forgot to force the position to 0px
							}
						} else {
							if($aE.css('display') != 'none'){
								$aE.css('top' 				, totalHeightOfAllElements + pageHeaderBottom +  'px');
								totalHeightOfAllElements 	+= $aE.outerHeight();
							}
						}
				}
			} catch(e) {
				console.error('elfLCX_js::elfLCXStickyfy::onScroll()  === CATCHED ERROR === ',e);
			}
		};
		
		// $(window).scroll( _.throttle( onScroll , 300 ) ); 	// we could use lodash _.throttle() to prevent getting onScroll called multiple times. alternativly _.debounce() could work, too.
		
		function resolveFutureExecution(execTime) {
			futureRequested 		= false;
			onScroll({source:'scroll',time:execTime}); 							// we also call onScroll() delayed
			$('.elfStickyTableHeader').css('opacity','1');
		}
		
		$(window).on('scroll wheel', function(e){
	// console.log('event', e ); 		
			if( getPageHeaderBottom() >= getElementTop() ) {
				if(!futureRequested  ) {
					futureRequested 			= true;
					// onScroll({source:e.type}) 
					$('.elfStickyTableHeader').css('opacity','0');
					window.setTimeout( function(){  
						resolveFutureExecution('future');
					},300);	
					window.setTimeout( function(){  
						resolveFutureExecution('super-future');
					},1100);	
				}
			}
		});
		
	};	
		
		
	
	
})(jQuery);	


	
	
	
	
	
	// $(window).on('wheel', function(e){				 	// scroll is colliding with salesforce top and bottom "scrollbouncing". subscribing the "wheel" event additionaly helps to overcome this issue
	// 	onScroll({source:'wheel'});													// immediate call of onScroll()
	// 	if(!futureRequested) {
	// 		futureRequested 			= true;
	// 		$('.elfStickyTableHeader').css('opacity','0');
	// 		window.setTimeout( function(){  
	// 			futureRequested 		= false;
	// 			onScroll({source:'wheel',time:'future'}); 							// we also call onScroll() delayed
	// 			$('.elfStickyTableHeader').css('opacity','1');
	// 		},1000);	
	// 	}
	// });





// OLD STUFF (will be deleted soon!!!!)
//
//
//



	// $(window).scroll( _.debounce( onScroll , 300 ) );

		 //_.throttle( onScroll , 300 );
		// _.debounce( onScroll , 300 );
		// console.log('mousewheel', 1 ); 

		/*if(typeof(additionalElements) != undefined){
			for(let additionalElement of Object.values(additionalElements)){
				let $aE = $(additionalElement);
				
				if($additionalElement.css('display') != 'none'){ // check if the current element is displayed.
					// $element.css('top', totalAdditionalElementsHeight +'px');
					// $element.addClass('elfStickyHeader');
					// totalAdditionalElementsHeight += $(additionalElement).outerHeight();
					$additionalElement.css('top', totalAdditionalElementsHeight + 'px');
					// $element
					// $element.css('top', $(window).scrollTop() + totalAdditionalElementsHeight +'px');
				}
			}
		}*/	

	// $(window).one('scroll',function() {
	// 	onScroll();
	// 	window.setTimeout( function(){  onScroll(); console.log('delayed onScroll()', 1 );  } , 1000 );
	// });
	
	// $(window).scroll(function(){ 
	// 	onScroll();
	// 	window.setTimeout( function(){  onScroll(); console.log('delayed onScroll()', 1 );  } , 1000 );
	// });
				
