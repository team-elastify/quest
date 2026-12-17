/*
_________________________________________________________________________________________________________________________________

(c)2017-2018 elastify 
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

		(IF YOU ARE NO FRAMEWORK AUTHOR)

    </description>
    <require>
    </require>
    <changelog>
        <v n="0.1.6"> added attribute "soqlFilter"															(2018-09-10, heim) </v>
        <v n="0.1.5"> several fixes																			(2018-07-04, heim) </v>
        <v n="0.1.5"> several fixes																			(2018-07-04, heim) </v>
        <v n="0.1.4"> added updateSelectedId() which contains stuff refactored out of the controller		(2018-07-04, heim) </v>
        <v n="0.1.3"> added added to fetch IconDetails in onChangeSearchTextHelper()						(2018-06-28, heim) </v>
        <v n="0.1.2"> added this header																		(2018-06-28, heim) </v>
        <v n="0.1.1"> undocumented updated and changes														(2018-??-??, douici) </v>
        <v n="0.1.0"> created 																				(2017-??-??, douici) </v>
    </changelog>
</aura:componentHelper>
___________________________________________________________________________________________________________________________________

*/

({

    closeDropdown : function(cmp, evt, hlp) { µµ(cmp,function(µ){
        console.log('elfLCXLookupLBB.closeDropdown :: ', µ.val('objName'), µ.val('selectedId') ); 
        var allOptions = cmp.find('availableOptions');
        $A.util.addClass(allOptions, 'slds-hide'); 
        var clearIcon = cmp.find('clearSearchTextIcon');
        $A.util.addClass(clearIcon, 'slds-hide');
        var lookUpIcon = cmp.find('SearchTextIcon');
        $A.util.removeClass(lookUpIcon, 'slds-hide');
    })}, 
    
    updateSelectedId : function(cmp, evt, hlp) { µµ(cmp,function(µ){
        console.log('elfLCXLookupLBB.updateSelectedId :: ', µ.val('objName'), µ.val('selectedId') ); 
        if(!$A.util.isEmpty(cmp.get("v.selectedId"))) {            
	        var retrieveSelectedLabel = cmp.get("c.getSelectedLabel");
	        retrieveSelectedLabel.setParams({objName : cmp.get("v.objName"), selectedId : cmp.get("v.selectedId")});
	        retrieveSelectedLabel.setCallback(this,function(response){                          
	            var state = response.getState();
	            if (cmp.isValid() && state === "SUCCESS") {
	                let selectLabelResult = response.getReturnValue();
	                cmp.set('v.selectedLabel',selectLabelResult);
	                console.log('selectLabelResult',selectLabelResult);
	            } 
	        });
	        $A.enqueueAction(retrieveSelectedLabel);
            var selectedOption = cmp.find('SelectedOption');
            $A.util.removeClass(selectedOption, 'slds-hide');
            var allOptions = cmp.find('availableOptions');
            $A.util.addClass(allOptions, 'slds-hide');
            var search = cmp.find('InputSearch');
            $A.util.addClass(search, 'slds-hide');
        }
    })}, 
    
    onChangeSearchTextHelper : function(cmp, evt, hlp) { µµ(cmp,function(µ){
        console.log('elfLCXLookupLBB.onChangeSearchTextHelper :: ', µ.val('objName'), µ.val('selectedId') ); 
        
        var searchInput 							= cmp.get('v.selectedLabel');
        if($A.util.isUndefinedOrNull(searchInput)) {
            searchInput 							= '';
        }
        var comp 									= cmp.find('typeahead-input');
        var searchResult 							= [];
        var retrieveOptions 						= cmp.get("c.getSearchedArray");
        retrieveOptions.setParams({
        	objName 								: cmp.get("v.objName"), 
        	searchTerm 								: searchInput,
        	soqlFilter								: µ.val('soqlFilter'),
        });
        retrieveOptions.setCallback(this,function(response){                          
            var state 								= response.getState();
            if (cmp.isValid() && state === "SUCCESS") {
                searchResult 						= JSON.parse(response.getReturnValue().Items);
                cmp.set('v.searchResult'		, searchResult);
                cmp.set("v.iconDetails"		, response.getReturnValue().IconDetails);
                console.log(' :::: records ',searchResult);
                console.log(' :::: icon '	,response.getReturnValue().IconDetails);
                // $('.elfLookupMenu').removeClass('slds-hide');
                if(searchResult.length == 0){ 
                	cmp.set("v.showNoResults"	, true);
                } else {
                    cmp.set("v.showNoResults"	, false);
                }
                var allOptions 						= cmp.find('availableOptions');
                console.log('AO-FIND :: ', allOptions ); 
                $A.util.removeClass(allOptions, 'slds-hide'); 
            } 
        });
        $A.enqueueAction(retrieveOptions);
    })}, 
    
    onCloseSelectedRecordHelper: function(cmp, evt, hlp) { µµ(cmp,function(µ){
        // console.log('=onCloseSelectedRecord==');
        hlp.removeError(cmp);
        cmp.set('v.selectedId', '');
        cmp.set('v.selectedLabel', '');
        var selectedOption = cmp.find('SelectedOption');
        $A.util.addClass(selectedOption, 'slds-hide');
        var search = cmp.find('InputSearch');
        $A.util.removeClass(search, 'slds-hide');
        var clearIcon = cmp.find('clearSearchTextIcon');
        $A.util.addClass(clearIcon, 'slds-hide');
        var lookUpIcon = cmp.find('SearchTextIcon');
        $A.util.removeClass(lookUpIcon, 'slds-hide');
        var allOptions = cmp.find('availableOptions'); 
        $A.util.addClass(allOptions, 'slds-hide');
        if(cmp.get('onchange')) {
        	$A.enqueueAction( cmp.get('onchange') );	
        }
        console.log('elfLCXLookupLBB.onCloseSelectedRecord :: ', cmp.get('objName'), cmp.get('onchange') ); 
    })}, 
    
    fetchIconDetails : function(cmp, evt, hlp) { µµ(cmp,function(µ){
        var fetchIconInfo 							= cmp.get("c.getIconDetails");
        var objectName 								= cmp.get("v.objName"); 
        console.log(' :::: fetchIconDetails for ', objectName ); 
        fetchIconInfo.setParams({"objectName" : objectName});
        fetchIconInfo.setCallback(this,function(response){                          
            var state 								= response.getState();
            if (cmp.isValid() && state === "SUCCESS") {
                cmp.set("v.iconDetails"		, response.getReturnValue());
                console.log('==response.getReturnValue()===',response.getReturnValue());
            } else {
                console.log('==Exception===');
            }
        });
        $A.enqueueAction(fetchIconInfo);  
    })}, 
    
    removeError : function(cmp, evt, hlp) { µµ(cmp,function(µ){
        var elem 									= cmp.find("formElem");
        $A.util.removeClass(elem, 'slds-has-error');
        cmp.set("v.errorMsg"					, '');
    })}, 
    
})