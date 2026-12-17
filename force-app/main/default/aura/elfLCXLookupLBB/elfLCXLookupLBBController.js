/*
_________________________________________________________________________________________________________________________________

(c)2017-2018 elastify 
All rights reserved.

<aura:cmpController name="" longname="">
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
        <v n="0.1.6"> several fixes																			(2018-07-04, heim) </v>
        <v n="0.1.5"> refactored code for observed selectedId-changes into the helper						(2018-07-04, heim) </v>
        <v n="0.1.4"> added onchange as Aura.Action at onCloseSelectedRecord()								(2018-07-02, heim) </v>
        <v n="0.1.3"> added onchange as Aura.Action at onSelectRecord()										(2018-06-28, heim) </v>
        <v n="0.1.2"> added this header																		(2018-06-28, heim) </v>
        <v n="0.1.1"> undocumented updated and changes														(2018-??-??, douici) </v>
        <v n="0.1.0"> created 																				(2017-??-??, douici) </v>
     </changelog>
</aura:componentController>
___________________________________________________________________________________________________________________________________

*/
({
    afterScriptsLoaded : function(cmp, evt, hlp) { µµ(cmp,function(µ){
        
        console.log('elfLCXLookupLBB.afterScriptsLoaded :: ', 1 ); 
        
		$('.elfLCXLookupLBB').blur(function(){
		// 	hlp.onCloseSelectedRecordHelper(cmp, evt, hlp);
			console.log(':: FOCUS !!! OUT ::');
		});
		
		// $('.slds-lookup__search-input').blur(function(){
		// 	hlp.onCloseSelectedRecordHelper(cmp, evt, hlp);
		// 	console.log(':: FOCUS OUT ::');
		// });
        
        // get icon details
        hlp.fetchIconDetails(cmp);    
        
        console.log("selectedId", cmp.get("v.selectedId"));
        // fill lookup value
        hlp.updateSelectedId(cmp,evt,hlp); // 2018-07-04, heim: moved all the following to the helper
        // if(!$A.util.isEmpty(cmp.get("v.selectedId"))) {            
        	
	       // var retrieveSelectedLabel = cmp.get("c.getSelectedLabel");
	            
	       // retrieveSelectedLabel.setParams({objName : cmp.get("v.objName"), selectedId : cmp.get("v.selectedId")});
	       // retrieveSelectedLabel.setCallback(this,function(response){                          
	       //     var state = response.getState();
	       //     if (cmp.isValid() && state === "SUCCESS") {
	       //         let selectLabelResult = response.getReturnValue();
	       //         cmp.set('v.selectedLabel',selectLabelResult);
	       //         console.log('selectLabelResult',selectLabelResult);
	       //     } 
	       // });
	       // $A.enqueueAction(retrieveSelectedLabel);
	        
        //     var selectedOption = cmp.find('SelectedOption');
        //     $A.util.removeClass(selectedOption, 'slds-hide');
            
        //     var allOptions = cmp.find('availableOptions');
        //     $A.util.addClass(allOptions, 'slds-hide');
            
        //     var search = cmp.find('InputSearch');
        //     $A.util.addClass(search, 'slds-hide');
        // }
    })},
    
    // perform search on change of text in search box
    onChangeSearchText : function(cmp, evt, hlp) { µµ(cmp,function(µ){
        var clearIcon = cmp.find('clearSearchTextIcon');
        $A.util.removeClass(clearIcon, 'slds-hide');
        
        var lookUpIcon = cmp.find('SearchTextIcon');
        $A.util.addClass(lookUpIcon, 'slds-hide');

        hlp.onChangeSearchTextHelper(cmp, evt);
    })},
    
    // perform search on focus in search box
    onFocusSearchText : function(cmp, evt, hlp) { µµ(cmp,function(µ){
        hlp.removeError(cmp);
        
        var clearIcon = cmp.find('clearSearchTextIcon');
        $A.util.removeClass(clearIcon, 'slds-hide');
        
        var lookUpIcon = cmp.find('SearchTextIcon');
        $A.util.addClass(lookUpIcon, 'slds-hide');
        if($A.util.isEmpty(cmp.get('v.selectedLabel'))) hlp.onChangeSearchTextHelper(cmp, evt);
        // hlp.onChangeSearchTextHelper(cmp, evt);
        console.log(':: FOCUS ::');
        
        $( cmp.find("formElem").getElement() ).find('.elfLookupMenu').removeClass('slds-hide');
        $( cmp.find("formElem").getElement() ).find('.elfClearSearchTextIcon').removeClass('slds-hide');
        $( cmp.find("formElem").getElement() ).find('.elfSearchTextIcon').addClass('slds-hide');
        
        
    })},
    
  //  onRootFocusChange : function(cmp, evt, hlp){ µµ(cmp,function(µ){
		// console.log(':: FOCUS !!! OUT ::',evt);
  //  })}, 
    
    onBlurSearchText : function(cmp, evt, hlp){ µµ(cmp,function(µ){
		// console.log(':: BLUR !!! evt ::',evt);
		// console.log(':: BLUR !!! target ::',evt.target);
		console.log(':: BLUR !!! getSource ::',evt.getSource().getElement());
		window.eeee = evt;
        console.log('elfLCXLookupLBB.onBlurSearchText :: ', µ.val('objName'), µ.val('selectedId') );
        window.setTimeout(function(){
        	// hlp.closeDropdown(cmp,evt,hlp);
        	// hlp.removeError(cmp);
        	$(evt.getSource().getElement()).closest('.elfLCXLookupLBB').find('.elfLookupMenu').addClass('slds-hide');
        	$(evt.getSource().getElement()).closest('.elfLCXLookupLBB').find('.elfClearSearchTextIcon').addClass('slds-hide');
        	$(evt.getSource().getElement()).closest('.elfLCXLookupLBB').find('.elfSearchTextIcon').removeClass('slds-hide');
        	// console.log('ao', $('.elfLookupMenu') ); 
        },100);
        // (function(cmp){
	       // window.setTimeout(function(cmp){
		      //  var allOptions = cmp.find('availableOptions');
		      //  $A.util.addClass(allOptions, 'slds-hide'); 
		      //  var clearIcon = cmp.find('clearSearchTextIcon');
		      //  $A.util.addClass(clearIcon, 'slds-hide');
		      //  var lookUpIcon = cmp.find('SearchTextIcon');
		      //  $A.util.removeClass(lookUpIcon, 'slds-hide');
	       // },10);
        // })(cmp);
        
		
    })}, 
    
    onCloseSelectedRecord : function(cmp, evt, hlp){ µµ(cmp,function(µ){
		hlp.onCloseSelectedRecordHelper(cmp, evt, hlp);
    })}, 
    
 //	onResetClick : function(cmp, evt, hlp) { µµ(cmp,function(µ){
	// 	µ.profiler.reset();
	// 	hlp.onResetClick(cmp, evt, hlp);
	// })},

    onSelectedIdChange : function(cmp, evt, hlp) { µµ(cmp,function(µ){
    	// console.log(' ################## üüü ################', evt ); 
    	hlp.updateSelectedId(cmp,evt,hlp); 
    })}, 
    
    onSelectRecord : function(cmp, evt, hlp) { µµ(cmp,function(µ){
        // console.log('=onSelectRecord==');
        var selectedOption = cmp.find('SelectedOption');
        $A.util.removeClass(selectedOption, 'slds-hide');
        var allOptions = cmp.find('availableOptions');
        $A.util.addClass(allOptions, 'slds-hide');
        var search = cmp.find('InputSearch');
        $A.util.addClass(search, 'slds-hide');
        var selectedIndx = evt.currentTarget.dataset.index;
        var listAll = cmp.get('v.searchResult');
        var searchTextIcon = cmp.find('SearchTextIcon');
        var closeIcon = cmp.find('clearSearchTextIcon');
        $A.util.addClass(search, 'slds-hide');
        cmp.set('v.selectedId', listAll[selectedIndx].id);
        cmp.set('v.selectedLabel', listAll[selectedIndx].label);
        hlp.removeError(cmp);
        console.log('elfLCXLookupLBB.onSelectRecord :: ', µ.val('objName'), µ.val('onchange') ); 
        if(µ.val('onchange')) {
        	$A.enqueueAction( µ.val('onchange') );	
        }
    })}, 
    
    clearSearchText : function(cmp, evt, hlp) { µµ(cmp,function(µ){
        hlp.removeError(cmp);
        console.log('elfLCXLookupLBB.clearSearchText :: ', µ.val('objName'), µ.val('selectedId') ); 
		hlp.closeDropdown(cmp,evt,hlp);
        cmp.set('v.selectedId', '');
        cmp.set('v.selectedLabel', '');
    })},

    handlerError : function(cmp, evt, hlp) { µµ(cmp,function(µ){
        // verify lookup Id before adding error
        if(evt.getParam("elfErrorId") == cmp.get("v.lookupId")) {
            var elem = cmp.find("formElem");
            $A.util.addClass(elem, 'slds-has-error'); 
            cmp.set("v.errorMsg", evt.getParam("errorMsg"));
        }
    })},
    
})