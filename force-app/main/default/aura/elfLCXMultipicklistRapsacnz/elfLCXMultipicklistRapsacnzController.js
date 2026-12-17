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
        <v n="0.1.1"> updated																				(2019-01-24, awad) </v>
        <v n="0.1.0"> create																				(2019-01-21, awad) </v>
    </changelog>
</aura:componentHelper>
___________________________________________________________________________________________________________________________________

*/

({
  	init: function(cmp, evt, hlp){µµ(cmp , function(µ){
  		µ.val( 'guid'							, µ.guid() );
    	hlp.init(cmp, evt, hlp);
	})},
  	
  	reInit: function(cmp, evt, hlp){µµ(cmp , function(µ){
		µ.val('initialized' , false);
    	hlp.init(cmp, evt, hlp);
	})},
  	
	openList_onClick : function(cmp, evt, hlp) {
		hlp.openList(cmp , evt , hlp);
	},
	
	selectOptions_onSelect : function(cmp , evt , hlp){µµ(cmp,function(µ){
		hlp.selectOptions(cmp , evt , hlp);
	})},
	
	
	openList_onLeave : function(cmp , evt , hlp){µµ(cmp,function(µ){
		hlp.closeList(cmp , evt , hlp);
	})},
	
	openList_onEnter : function(cmp , evt , hlp){µµ(cmp,function(µ){
		hlp.enterList(cmp , evt , hlp);
	})},
	
	handleMouseOutButton: function(cmp, evt, hlp) { //need refactoring
		window.setTimeout(
	      $A.getCallback(function() {
	        if (cmp.isValid()) {
	          //if dropdown over, user has hovered over the dropdown, so don't close.
	          if (cmp.get("v.dropdownOver")) {
	            return;
	          }
	          var mainDiv = cmp.find('main-div');
	          $A.util.removeClass(mainDiv, 'slds-is-open');
	        }
	      }), 200
	    );
  	}
})