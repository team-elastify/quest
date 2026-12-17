/*
_________________________________________________________________________________________________________________________________

(c)2012-2018 elastify 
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
        <v n="0.1.3"> added for loop to set the lastSelectedOptions											(2019-09-17, awad) </v>
        <v n="0.1.2"> in textInformation using placeholder instead of 'Select an option'					(2019-02-21, awad) </v>
        <v n="0.1.1"> updated																				(2019-01-24, awad) </v>
        <v n="0.1.0"> create																				(2019-01-21, awad) </v>
    </changelog>
</aura:componentHelper>
___________________________________________________________________________________________________________________________________

*/

({
	init : function(cmp,evt,hlp){µµ(cmp,function(µ){
		if(µ.val('initialized')){
			return;
		}
		µ.val('initialized' , true);
		//We need to sort the options list :
		let options = µ.val('options');
		console.log('Options not sorted', options );
		try {
			options.sort(function compare(a , b){
				if(a.value == 'ALL'){
					return -1;
				} else if(a.value < b.value) {
					return -1;
				}
				if(a.value > b.value){
					return 1;
				}
				return 0;
			});
		} catch(e) { 
			console.log('elfLCXMultipicklistRapsacnz::init() :: error', e);
		}
		for(let option of options){
			option.selected = µ.val('lastSelectedOptions').includes(option.value);
		}
		µ.val('sortedOptions' , options);
		hlp.setSelectedOptions(cmp , evt , hlp);
		hlp.setTextInformation(cmp , evt , hlp);
	})},
	
	setTextInformation : function(cmp , evt , hlp){µµ(cmp , function(µ){
		let selectedOptions = µ.val('selectedOptions');
		//console.log('selectedOptions', selectedOptions ); 
		let textInformation = (selectedOptions.length == 0 ? ''
									+ µ.val('placeholder') 
									: (selectedOptions.length == 1 ? ''
										+ selectedOptions[0].label 
										: selectedOptions.length +  ' options selected'));
		µ.val('infoText' , textInformation);
	})},
	
	
	setSelectedOptions : function(cmp , evt , hlp){µµ(cmp , function(µ){
		let options = µ.val('sortedOptions'); 
		let selectedOptions = [];
		options.forEach(function(element){
			if(element.selected){
				selectedOptions.push(element);
			}	
		});
		µ.val('selectedOptions' , selectedOptions);
	})},
	
	
	
	openList : function(cmp , evt , hlp){µµ(cmp , function(µ){
		let index = µ.val('index');
		$('.' + µ.val('guid') + ' .elfMainListBox'+index).addClass('slds-is-open');
	})},
	
	closeList : function(cmp , evt , hlp){µµ(cmp , function(µ){
		µ.val('dropdownOver' , false);
		let index = µ.val('index');
		$('.' + µ.val('guid') + ' .elfMainListBox'+index).removeClass('slds-is-open');
	})},
	
	enterList : function(cmp , evt , hlp){µµ(cmp,function(µ){
		µ.val('dropdownOver' , true);
	})},
	
	selectOptions : function(cmp , evt , hlp){µµ(cmp , function(µ){
		let index = µ.val('index');
		let selectedOption = evt.currentTarget; //selected li. (this event is fired by onclick listener on)
		let value 		= $(selectedOption).attr('data-value');
		let isSelected 	= $(selectedOption).attr('data-selected');
		console.log('value', value ); 
		let options		= µ.val('sortedOptions');
        options.forEach(function(element) {
          if (element.value == value) {
            element.selected = isSelected == "true" ? false : true;
          }
        });
		$('elfMainListBox'+index).removeClass('slds-is-open');
		µ.val('sortedOptions' , options);
		hlp.setSelectedOptions(cmp , evt , hlp);
		hlp.setTextInformation(cmp , evt , hlp);
		//dispatch event
		hlp.despatchSelectChangeEvent(cmp , hlp , evt);
		
	})},
	
	despatchSelectChangeEvent: function(cmp , evt , hlp){µµ(cmp,function(µ){
		let selectedOptions = µ.val('selectedOptions');
		let index			= µ.val('index');
		let values = [];
		selectedOptions.forEach(function(selectedOption){
			values.push(selectedOption.value);	
		});
	    var compEvent = cmp.getEvent("selectChange");
	    console.log('event', compEvent ); 
	    compEvent.setParams({ "values": values ,
	    					  "index" : index
	    });
	    compEvent.fire();
	})},
	
	
})