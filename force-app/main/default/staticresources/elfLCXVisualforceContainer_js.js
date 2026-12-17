/*
_________________________________________________________________________________________________________________________________

(c)2012-2019 elastify 
All rights reserved.

<resource name="" longname="">
    <description>

        elfLC_containerVisualForce - Main JS File
        
        CAUTiON: 
        This file will be used in two totally different contexts: inside VF (=client) and inside LC (=host).
        You have to be very careful with: 
        	- property initialization and availability
        	- frameworks availability, such as $A, cmp.get() or elf.xt
        	- Locker Service Limitations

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
		<v n="1.0.2"> improved heightSyncToHost																(2019-05-23, heim) </v>
		<v n="1.0.1"> added global window.elfLCXVisualforceContainer										(2019-05-08, heim) </v>
		<v n="1.0.0"> refactored from elfLC_containerVisualforce											(2019-05-03, heim) </v>
        <v n="0.2.1"> fix to ignore of unparsable messages salesforce is sending in Spring'19 Release		(2019-02-05, heim) </v>
        <v n="0.2.0"> fix of fixed heightSyncToHost for special cases (needs review)						(2018-04-06, heim) </v>
        <v n="0.1.9"> fixed heightSyncToHost for special cases												(2018-04-04, heim) </v>
        <v n="0.1.8"> reduced height in case of heightSyncToHost to avoid v-scrollbars after W18 update		(2017-11-06, heim) </v>
        <v n="0.1.7"> bugfix in host.refresh(), added sender host methods, started cleanup					(2017-09-05, heim) </v>
        <v n="0.1.6"> added check on all host fuctions to prevent Lightning-Error-Popups					(2017-07-28, heim) </v>
        <v n="0.1.5"> delayed initial heightSyncToHost() to fix first rendering								(2017-06-24, heim) </v>
        <v n="0.1.4"> improved handling of client.resize(), added hacks for uiTabItem.click() 				(2017-06-16, heim) </v>
        <v n="0.1.3"> added some testcode ( access DOM outside the component works, even with stricter CSP)	(2017-06-16, heim) </v>
        <v n="0.1.2"> fixes for heightSyncToHost, cleanups													(2017-03-03, heim) </v>
        <v n="0.1.1"> several unlogged changes unitl 2017-03-01												(2017-03-01, heim) </v>
        <v n="0.1.0"> created                                                                               (2016-12-01, heim) </v>
    </changelog>
</resource>
___________________________________________________________________________________________________________________________________

*/

(function() {

	// console.log('### isLightning : ',window.isLightning);
	// console.log('########');

	function hostCheck( sender ) {
		return !(typeof(jQuery)!="function" || !$("."+sender ).get(0));
	}

	var self = window.µcv = window.elfLCXVisualforceContainer = window.elfLC_containerVisualForce = { 
		// LC-context: 
		// the elfLC_containerVisualForce object will be shared accross all Lightning Component instaces. So basically
		// you have to use hashes like hostComponents[] to dereference the actual component. It is a common source for 
		// errors to provide properties here, which are overwritten by the last registered component.
		// VF-context:
		// However the properties my be used inside VF-context. Each components VF-page gets it's own instance of the 
		// elfLC_containerVisualForce object. 
		logEnabled				: true, // used by host (globally for all components) and by client (separated by each component)
		autoResize				: true,	// used only by client
		iframeClass				: null,	// used only by client
		hostComponents			: {},	// used only by host

		host : {
			// this function will be run by the hosting Lightning Component in via afterScriptsLoaded
			// the invocation happens in controller.initScripts()
			// it registeres a listener to receive messages from the client
			init : function( sender , params ){ if(!hostCheck(sender)) return;
				params 										= params 					|| {};
				self.hostComponents[ params.iframeClass ]	= params.hostComponent;
				var µ										= µµ( params.hostComponent );

				console.log('elfLC_containerVisualForce.host.init('+sender+')','start');
				window.addEventListener("message", self.host.dispatcher , false);
				if( µ.val('heightSyncToHost') ) {
					self.host.heightSyncToHostInit( params.iframeClass , params.hostComponent );
				}
				// console.log('HACK-TEST-1', $('.flexipageBaseRecordHomeTemplateDesktop') ); 
				// console.log('HACK-TEST-2', $('.tabs__item.uiTabItem') ); 
				$('.tabs__item.uiTabItem').off("click.elfLC_containerVisualForce");
				$('.tabs__item.uiTabItem').on("click.elfLC_containerVisualForce",function(){
					console.log('uiTabItem.click', this ); 
					$('iframe.elfContainerVisualForce').each(function(){
						// console.log('FRAME', $(this).attr("name"), $(this).hasClass("heightSyncToHost") ); 
						if( $(this).hasClass("heightSyncToHost") ) {
							var sender = $(this).attr("name");
							self.host.heightSyncToHost( sender );
							self.host.resize( sender );
						}
					})
				});
			},
			dispatcher : function( messageRaw ) {
	        	try {
	        		var message = JSON.parse(messageRaw.data);
	        		if(self.logEnabled) console.log('HOST-RECEIVED', message );
	        		self.dispatcher( messageRaw );
	        	} catch(e) {
	        		console.log('elfLC_containerVisualForce :: host.dispatcher() :: can not parse JSON, message ignored : ', messageRaw.data , e ); 
	        	}
			},
			scroll : function(sender, systemEvent, cmp ) {  if(!hostCheck(sender)) return;
				// console.log('elfLC_containerVisualForce.host.scroll(' , sender ,')');
				$("."+sender ).get(0).contentWindow.postMessage( JSON.stringify({
					event						: "clientScroll",
					sender						: self.iframeClass,
					documentScrollTop			: document.body.scrollTop,
					windowHeight				: $(window).height(),
					windowWidth					: $(window).width(),
					documentHeight				: $(document).height(),
					documentWidth				: $(document).width(),
					hostEvent					: systemEvent,
			    }) ,'*' );  
			}, 
			resize : function(sender, systemEvent, cmp ){  if(!hostCheck(sender)) return;
				// console.log('elfLC_containerVisualForce.host.resize(' , sender ,')');
				var µ							= cmp ? µµ( cmp ) : null;
				if( µ && µ.val('heightSyncToHost') ) {
					self.host.heightSyncToHost(sender);
				} 
				$("."+sender ).get(0).contentWindow.postMessage( JSON.stringify({
					event						: "clientResize",
					sender						: sender,
			    }) ,'*' );  
			},
			heightSyncToHostInit : function(sender,cmp) { if(!hostCheck(sender)) return;
				// 2017-02-27, heim: bad workarounds
				window.setTimeout(function(){ self.host.resize(sender,null,cmp); },100);
				var helpSender = sender;	
			},
			heightSyncToHost : function(sender){  if(!hostCheck(sender)) return;
				// $('.'+sender).height( $(window).height() - $('.'+sender).offset().top - 30 );
				var utilityBarHeight 			= $('.utilitybar.slds-utility-bar:visible').height() || 0;
				var extraOffset					= 20;
				console.log('utilitybar height', utilityBarHeight ); 
				// utilitybar slds-utility-bar
				try {
					$('.'+sender).height( $(window).height() - $('.'+sender+':visible').offset().top - extraOffset - utilityBarHeight ); // 2018-04-04,heim: using sforce.one.navigateToURL() sometimes the iframe gets generated multiple times - we are only interested in the visible one.
				} catch(e) {
					$('.'+sender).height( $(window).height() - $('.'+sender).offset().top - extraOffset - utilityBarHeight );			 // 2018-04-06,heim: for still unknown reasons, the fix above fails sometimes (e.g. at elfBCQuote__c:TextTab). In that case, we fall back to the previous behaviour. Further investigation required.	
				}
				// console.log('heightSyncToHost', $(window).height(), $('.'+sender).offset(), sender ); 
			},
			refresh : function(sender, cmp, evt, hlp ) {  if(!hostCheck(sender)) return;
		        var counter 					= parseInt(cmp.get("v.refreshViewCount")) + 1;
		        cmp.set("v.refreshViewCount"	, counter );				
				var lastRefresh 				= cmp.get("v.refreshTimestamp");
				if( hlp.ts()-lastRefresh > 1000 ) { // CAUTiON: this seems to break stuff, e.g. when the navigation starts at one flexipage and routes to others. Needs further investigation
				// if( true ) {
					var count = $('.'+sender).length;
					// console.log('refresh count : ', count );
					// $('.'+sender).each(function(i){
						$('.'+sender).get(count-1).contentWindow.postMessage( JSON.stringify({
						// this.contentWindow.postMessage( JSON.stringify({
							'event'				: "clientRefresh",
							'sender'			: sender,//cmp.get("v.name"),
							'counter'			: counter,
					    }) ,'*' );  
					    cmp.set("v.refreshTimestamp" 	, hlp.ts() );
					    // console.log('  ++ handling: ', sender );
					// });
				} else {
					// console.log('  -- ignoring: ', sender ); 
				}
			}, 
		},
	
		client : {
			// this funtions needs to be ivoked by the child VF page in $(document).ready() one 
			// it registeres a listener to receive messages from the host
			heightSyncToHost					: false,

			init : function( params ) {
				params							= params 					|| {};
				self.iframeClass				= elf.xt.getUriParams('iframeClass');
				self.client.heightSyncToHost	= elf.xt.getUriParams('heightSyncToHost')=='true' ? true : false;
				
				console.log('elfLC_containerVisualForce.client.init('+self.iframeClass+')','start');
				window.addEventListener("message", self.client.dispatcher, false);
				self.client.resize();
		        $(window).resize(function(){
		            self.client.resize();
		        });
				return elf.xt.getUriParams('iframeClass');
			},
			dispatcher : function( messageRaw ) {
				try {
		        	var message = JSON.parse(messageRaw.data);
		        	if(self.logEnabled) console.log('CLIENT-RECEIVED', message );
		        	self.dispatcher( messageRaw );
				} catch(e){ console.log('dispatcher::EXCEPTION', e );  }
			},
			resize : function( params ) {
				params 							= params || {};
				var enforceHeight				= params.enforceHeight 			|| null;
				var autoResizeOff 				= params.autoResizeOff 			|| null;
				var clientHeight				= $("body").get(0).clientHeight;
				if( clientHeight < $(document).height()-6 
					&& self.client.heightSyncToHost
				) { // prevent wrong clientHeight for stuff inside a <div class="form-group col-..." > 
					clientHeight = $(document).height()+0;				
				}
				// console.log('client.resize(',self.iframeClass,')', ' params=',params, ' clientHeight=',clientHeight, ' documentHeight=',$(document).height(), ' heightSyncToHost=',self.client.heightSyncToHost); 				
	    		if(self.autoResize) window.parent.postMessage( JSON.stringify({
	    			event		: "hostResize",
	    			sender		: self.iframeClass,
	    			height		: enforceHeight || clientHeight,
	    			width		: $(document).width(),
	    		}) ,'*' );
	    		if(autoResizeOff) self.autoResize = false;
			},
			refresh : function( params ) {
				params 							= params || {};
	    		window.parent.postMessage( JSON.stringify({
	    			event		: "hostRefresh",
	    			sender		: self.iframeClass,
	    		}) ,'*' );
			},
			showToast: function(params){
				params 							= params || {};
				title 							= params.title 					|| null;
				message 						= params.message 				|| '-';
				iconKey							= params.iconKey				|| null;
				duration						= params.duration				|| 3000;
				type							= params.type					|| 'other';
				mode							= params.mode					|| null;
	    		window.parent.postMessage( JSON.stringify({
	    			event		: "hostShowToast",
	    			sender		: self.iframeClass,
	    			title		: title,
	    			message		: message,
	    			iconKey		: iconKey,
	    			duration	: duration,
	    			type		: type,
	    			mode		: mode,
	    		}) ,'*' );
			},
			
			
		},

		dispatcher : function( messageRaw ){
        	var message = JSON.parse(messageRaw.data);
    		if(self.logEnabled || false) {
    			if(!(message.event=="clientScroll")) {
    				console.log('MASTER-DISPATCHER ('+self.iframeClass+') PROCESSING : ', message );
    			}
    		}
    		try { self.events[ message.event ]( message, messageRaw ); } catch(e) {}
		},
	
		events : { 
			hostResize : function( message , messageRaw ) {
	    		try {
		    		var $iframe 					= $('.'+message.sender);
		    		var µ							= µµ( window.µcv.hostComponents[ message.sender ] ); // init µ-framework out of global registry
		    		// console.log(' -- hostResize(', message.sender , message.height
		    			// , window.µcv.hostComponents
		    			// , µ.val("heightOffset")
		    			// , µ.val("heightSyncToHost")
		    		// ,  ')','start'  );
					if(!µ.val("heightSyncToHost")) {
						$iframe.height( 0 
							+ message.height 
							+ µ.val("heightOffset") 
						);
					}
				} catch(e) {
					console.log('error',e);
				}
	    		// console.log(' -- hostResize(', self.iframeClass,')','end.'  );
			},
			hostRefresh: function(message) {
				try {
					$A.get("e.force:refreshView").fire();	
				}  catch(e) {
					console.log('error',e);
				}
			},
			hostShowToast : function(message) {
			    var toastEvent = $A.get("e.force:showToast");
			    toastEvent.setParams({
			        "title"			: message.title,
			        "message"		: message.message,
			        "key"			: message.iconKey,
			        "duration"		: message.duration,
			        "type"			: message.type,
			        "mode"			: message.mode,
			    });
			    toastEvent.fire();
			},
			clientRefresh : function(message) {
				// console.log(' -- elfLC_containerVisualForce.clientRefresh() : ',message);
				$('body').trigger('elfLC:refresh',message);
			},
			clientScroll : function( message ) {
				// console.log(' -- elfLC_containerVisualForce.clientScroll() : ',message);
				$('body').trigger('elfLC:scroll',message);
			},
			clientResize : function( message ){
				// console.log(' -- elfLC_containerVisualForce.clientResize() : ',message);
				$('body').trigger('elfLC:resize', [ message ] );
			}
		},



	}

})();
