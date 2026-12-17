/*
_________________________________________________________________________________________________________________________________

(c)2012-2018 elastify 
All rights reserved.

<resource name="" longname="">
    <description>

        elfVLXMicroFramework_js 
        
		Wrapper Framework to ease access to native Salesforce Lightning JS APIs
		Goal is to make code better readable, shorter, easier to maintain and less error-prone
		It was originally started inside elfTools about 2017-01 and factored out into 
		this file on 2017-08-21 and on 2017-09-04 renamed to elfLCXMicroFramework_js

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
        <v n="0.2.9"> added env().namespace																	(2019-07-11, heim) </v>
        <v n="0.2.8"> fixed community.path() not to crash outside of communities							(2019-07-03, heim) </v>
        <v n="0.2.7"> renamed componentInfo() to env()														(2019-07-02, heim) </v>
        <v n="0.2.6"> added componentInfo()																	(2019-06-14, awad) </v>
        <v n="0.2.5"> added added guid()																	(2018-09-04, heim) </v>
        <v n="0.2.4"> added µ.deprox() for getting rid of LockerService Proxy								(2018-06-06, heim) </v>
        <v n="0.2.3"> added community namespace for community context detection								(2018-03-16, douici) </v>
        <v n="0.2.2"> fixed µ.string.substringBefore() and substringBeforeLast() to return str if dismatch	(2017-10-11, heim) </v>
        <v n="0.2.1"> fixes for µ.string 																	(2017-10-10, heim) </v>
        <v n="0.2.0"> separated examples from description-section											(2017-10-10, heim) </v>
        <v n="0.1.9"> improved error-logging at apex()														(2017-10-05, heim) </v>
        <v n="0.1.8"> added µ.string BETA (as LC<40 alternative to elfPolyfill_js)							(2017-09-29, heim) </v>
        <v n="0.1.7"> added execution wrapper µµ(cmp,function(µ){ ... })}									(2017-09-28, heim) </v>
        <v n="0.1.6"> added profiler and globals															(2017-09-20, heim) </v>
        <v n="0.1.5"> fixed the use of Promises with $A.getCallback()										(2017-09-07, heim) </v>
        <v n="0.1.4"> added apexJsonParams because of https://salesforce.stackexchange.com/questions/191321	(2017-09-06, heim) </v>
        <v n="0.1.3"> renamed from elfLC_MicroFramework_js to elfVLXMicroFramework_js						(2017-09-05, heim) </v>
        <v n="0.1.2"> added experimental root()	and $root()													(2017-08-22, heim) </v>
        <v n="0.1.1"> added query()																			(2017-08-21, heim) </v>
        <v n="0.1.0"> create																				(2017-08-20, heim) </v>
    </changelog>
    <examples>

		U S A G E :
		==============================================================================================

		Example 0 - New wrapping style (other examples needs rewrite)
		
			init : function(cmp, evt, hlp) {  µµ(cmp,function(µ){
				µ.profiler.enable();
			})},



		Example 1 - Calling Apex and setting attributes: 
			
			// Use case: Call a serverside APEX method, retrieve data, chain execution with promises
			// work in LC controllers and helpers
		
			var µ 							= µµ(cmp);													// use µµ() to initialize the component
			µ.apex('apexControllerAuraEnabledMethod',{													// Notice: works without the "c."
				sampleParamerter			: µ.val("sampleAuraAttributeName"),							// Notice: works without the "v."
		    })																							// using jquery deferred promises
		        .fail(function( result ){																// error handling
		        	console.log(':: CATCHING FAILED APEX ::',result[0].message);
		        })
		    	.then(function( result ) {																// chaining
		            console.log(':: LOAD :: ',result );
					return µ.apex('loadAssets',{});														// returning a new promise to extend the chain
		        })
		    	.then(function( result ) {																// chaining
		            console.log(':: LOAD 2nd :: ',result );
		        })
		    ;

		Example 2 - Using Profiler
		
			helperOrControllerFunction_1(cmp, evt, hlp) : function(){
				var µ = µµ(cmp); 																		// do this always first!
				µ.profiler.enable();																	// enable logging
				µ.profiler.reset();																		// reset the clock
				µ.profiler.add('Milestone 1');															// log Milestone 1 with duration				
			}	
			// ... other code / other functions ...
			helperOrControllerFunction_2(cmp, evt, hlp) : function(){
				var µ = µµ(cmp); 																		// do this always first!
				µ.profiler.add('Milestone 2');															// log Milestone 2 with duration, can be in different method / context !				
			}
			
    </examples>
</resource>
___________________________________________________________________________________________________________________________________

*/

window.__µGlobals = {
	profiler : {
		enabled				: false,
		timestamps 			: null,
	},
}	

window.µµ = function(cmp,f) {
	try {
	
		var µ =  {
			cmp 			: function() { 
				return cmp; 
			},
			
			apex 			: $A.getCallback( function( apexAction, params ) {
		    	var d = new $.Deferred();
		    	var action 							= null;
		    	action 								= cmp.get("c."+apexAction+"");
		        action.setParams( params );
		        action.setCallback( null, function(callbackResult) {
		        	if(callbackResult.getState()=='SUCCESS') {
		        		d.resolve( callbackResult.getReturnValue() );
		        	}
		        	if(callbackResult.getState()=='ERROR') {
		        		try {
		        			console.error('µµ.apex :: ERROR', callbackResult.getError()[0].message ); 
		        		} catch(e) {
		        			console.error('µµ.apex :: ERROR', callbackResult.getError() ); 
		        		}
		        		d.reject( callbackResult.getError() );
		        	}
		        });
		        $A.enqueueAction( action );
		        return d.promise();
			}),
			
			apex_es6 		: function( apexAction, params ) {
		    	var p = new Promise( $A.getCallback(   function( resolve , reject ) { 
			    	var action 							= cmp.get("c."+apexAction+"");
			        action.setParams( params );
			        action.setCallback( this , function(callbackResult) {
			        	if(callbackResult.getState()=='SUCCESS') {
			        		resolve( callbackResult.getReturnValue() );
			        	}
			        	if(callbackResult.getState()=='ERROR') {
			        		console.log('µµ.apex :: ERROR', callbackResult.getError() ); 
			        		reject( callbackResult.getError() );
			        	}
			        });
			        $A.enqueueAction( action );
		    	}));	        
		        return p;
			},
			
			apexJsonParams		: $A.getCallback( function( apexAction, jsonParams ) {
		    	var d = new $.Deferred();
		    	var action 							= null;
		    	action 								= cmp.get("c."+apexAction+"");
		        action.setParams( { jsonParams : JSON.stringify( jsonParams ) } );
		        action.setCallback( null, function(callbackResult) {
		        	if(callbackResult.getState()=='SUCCESS') {
		        		d.resolve( callbackResult.getReturnValue() );
		        	}
		        	if(callbackResult.getState()=='ERROR') {
		        		console.log('µµ.apex :: ERROR', callbackResult.getError() ); 
		        		d.reject( callbackResult.getError() );
		        	}
		        });
		        $A.enqueueAction( action );
		        return d.promise();
			}),
			
			query 			: $A.getCallback( function( soql ) {
		    	var d = new $.Deferred();
		    	var action 							= null;
		    	action 								= cmp.get("c.query");
		        action.setParams( { "soql" : soql } );
		        action.setCallback( null, function(callbackResult) {
		        	if(callbackResult.getState()=='SUCCESS') {
		        		d.resolve( callbackResult.getReturnValue() );
		        	}
		        	if(callbackResult.getState()=='ERROR') {
		        		console.log('µµ.query :: ERROR', callbackResult.getError() ); 
		        		d.reject( callbackResult.getError() );
		        	}
		        });
		        $A.enqueueAction( action );
		        return d.promise();
			}),
			
			val 			: function( name, setValue ) { 
				if(typeof(setValue)=='undefined') {
					return cmp.get("v."+name);
				} else {
					cmp.set("v."+name,setValue);
				}
			},
			
			namespace 		: function(){
				return cmp.getConcreteComponent().getDef().getDescriptor().getNamespace();
			},
			
			env				: function(){
				let pageUrl 			= $(location).attr("href");
				// let pageUrl 			= window.location.href;
				// console.log('pageUrl' , pageUrl);
					//record page URL : lightning/r/tryLCXListview_Base__c/a0b1i000000M0C0AAK/view
				let recordPageUrlRegex 	= /lightning\/r\/[A-Za-z0-9_-]+\/[A-Za-z0-9]+\/view/;
				return {
					// namespace 			: cmp.getConcreteComponent().getDef().getDescriptor().getNamespace(),
					pageUrl 			: pageUrl,
					pageType			: recordPageUrlRegex.test(pageUrl) ? 'record-page' : (pageUrl.includes('lightning/page/home') ? 'home-page' : 'app-page'),
					communityPath		: µµ().community.path(),
					isMobile			: !($('body.desktop:visible') != null && $('.desktop:visible').length > 0) && !(pageUrl.includes('/flexipageEditor/surface.app?')),
					isConsole			: $('.oneConsoleLayoutContainer2:visible') != null && $('.oneConsoleLayoutContainer2:visible').length > 0,
					isDesigner			: pageUrl.includes('/flexipageEditor/surface.app?'),
					isCommunity			: µµ().community.is(),
				};
			},
			
			deprox : function( object ) { // BETA
				return JSON.parse( JSON.stringify(  object ) );
			}, 
			
			guid : function() {
				return 'elf_guid_'+Math.random().toString(36).substr(2, 8)+'_'+Math.random().toString(36).substr(2, 8)+'_'+Math.random().toString(36).substr(2, 8);
			},

			root			: function(){ // CAUTiON: experimental !!! This will possibly fail on Locker Service ==> https://salesforce.stackexchange.com/questions/189513/lightning-components-what-is-the-easiest-way-to-get-the-components-dom-root-ele
				return $('[data-aura-rendered-by="'+ cmp.getGlobalId()+'"]').get(0);
			},
			
			// $root			: function(){
			// 	return $('[data-aura-rendered-by="'+ cmp.getGlobalId()+'"]');
			// },
			profiler : {
				reset 		: function(){ 		var GP = window.__µGlobals.profiler;
					GP.timestamps = [];
					GP.timestamps.push( (+ new Date()) );
					this.__log('RESET');
				}, 
				enable		: function(){		var GP = window.__µGlobals.profiler;
					GP.enabled = true;
				},
				disable		: function(){		var GP = window.__µGlobals.profiler;
					GP.enabled = false;
				},
				add 		: function(text){ 	var GP = window.__µGlobals.profiler;
		        	if(!GP.timestamps) this.reset();
		        	GP.timestamps.push( (+ new Date()) );
		        	this.__log(text);
				},
				__log		: function(text){ 	var GP = window.__µGlobals.profiler;
					if(GP.enabled) {
						var tTotal		= GP.timestamps[GP.timestamps.length-1] - GP.timestamps[0];
						var tLast		= GP.timestamps.length>2 ? GP.timestamps[GP.timestamps.length-1] - GP.timestamps[GP.timestamps.length-2] : 0; 
						console.log('(',tTotal,')', ' PROFILING :: ', text , tLast>0?' duration: ':'', tLast>0?tLast:''  ); 
					}
				},
			},

			community : {
				context: (new RegExp('.*?\/s\/','g')).exec(window.location.href) != null,
				is : function() {
					return this.context;
				}, 
				path : function() {
					try {
						let path = (new RegExp(':\/\/(.*\.com)\/([A-Za-z0-9]*\/)?s\/','g')).exec(window.location.href); 
						return this.context != null ? path[2] == undefined ? '' : path[2] : null;
					} catch(e) {
						return '';
					}	
				}
			},

	
		}
		if(typeof(f)=="function"){ f( µ ); }
		return µ;
	
 	} catch(e){ console.error('elfVLXMicroFramework::DEBUG', e );  }
	
	
};



/*
			string : { // DEPRECIATED
				contains 						: function(str, suffix) {
        			var args = (arguments.length === 1 ? [arguments[0]] : Array.apply(null, arguments));
        			args.shift();
        			return String.prototype.indexOf.apply(str, args) !== -1;
    			},
				countMatches 					: function(str, needle) {
					return (str.match(   new RegExp(needle, 'g'),''   )  || []).length;
        			return ;
    			},
				endsWith 						: function(str, suffix) {
        			return str.indexOf(suffix, str.length - suffix.length) !== -1;
    			},
				startsWith 						: function (str, searchString, position) {
					position = position || 0;
					return str.indexOf(searchString, position) === position;
				},
				substringAfterLast 				: function (str, searchString) {
					if(str.indexOf(searchString) != -1) {
					    return str.substring(str.lastIndexOf(searchString)+searchString.length);
					} else { return ''; }
				},
				substringAfter 					: function (str, searchString) {
					if(str.indexOf(searchString) != -1) {
					    return str.substring(str.indexOf(searchString)+searchString.length);
					} else { return ''; }
				},
				substringBeforeLast 			: function (str, searchString) {
					if(str.indexOf(searchString) != -1) {
					    return str.substring(0,str.lastIndexOf(searchString));
					} else { return str; }
				},
				substringBefore 				: function (str, searchString) {
					if(str.indexOf(searchString) != -1) {
					    return str.substring(0,str.indexOf(searchString));
					} else { return str; }
				},
    			toBoolean 						: function(str) {                                                  
			        result = null;
			        try { result = JSON.parse( str ); } catch(e) { }
			        return result;
			    },
    			left 							: function(str,n) {
				    return str.substring(0, n);	
			    },
    			leftPad 						: function(str,length, padString) {
				    while (str.length < length) str = padString + str;
				    return str;	
			    },
    			right 							: function(str,n) {
			       	return String(str).substring( String(str).length , String(str).length - n);
			    },
    			rightPad 						: function(str,length, padString) {
    	 			return str + Array(length-str.length+1).join(padString||" ");
				},
    			lpad 							: function(str,padString, length) { // legacy
				    while (str.length < length) str = padString + str;
				    return str;
				},
				reverse 						: function(str){
					return str.split("").reverse().join("");
				},
				replaceAll 						: function(str,find, replace) {
					return str.replace(new RegExp(find, 'g'), replace);
				},	
				convertUtf8ToBase64 			: function(str) {
					return window.btoa(unescape(encodeURIComponent( str )));
				},	
				convertBase64ToUtf8 			: function(str) {
					return decodeURIComponent(escape(window.atob(str)));
				},	
				
			},			
*/			


