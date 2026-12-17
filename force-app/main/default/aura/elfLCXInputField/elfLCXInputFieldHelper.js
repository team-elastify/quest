/*
_________________________________________________________________________________________________________________________________

(c)2012-2018 elastify 
All rights reserved.

<aura:componentHelper name="" longname="">
    <description>
    </description>
    <require>
    </require>
    <changelog>
        <v n="0.1.0"> created																				(2018-07-05, heim) </v>
    </changelog>
</aura:componentHelper>
___________________________________________________________________________________________________________________________________
*/

({

	init : function(cmp, evt, hlp) { µµ(cmp,function(µ){
		try {
			µ.apex_es6('Init', { params : {} })
			.then(function( result ) {
				console.log( ' :: elfLCXInputField.init() :: ' , result );
				// µ.val('followupUserId' 			, result.currentUserId);
			})
		} catch(e) {
			console.log(e);
		}
	})},

	
})