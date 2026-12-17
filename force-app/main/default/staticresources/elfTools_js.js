/*
* elfTools.js (multi-purpose JS library)
*
* (c)2005-2016 elastify GmbH & Co. KG
* All rights reserved.
* Redistribution and use in source and binary forms, with or without modification,
* are permitted provided that the following conditions are met:
*
* Redistributions of source code must retain the above copyright notice,
* this list of conditions and the following disclaimer.
* Redistributions in binary form must reproduce the above copyright notice,
* this list of conditions and the following disclaimer in the documentation
* and/or other materials provided with the distribution.
* 
* Neither the name of elastify GmbH & Co. KG nor the names of its contributors
* may be used to endorse or promote products derived from this software without
* specific prior written permission.
*
* THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS" AND
* ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES
* OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE DISCLAIMED. IN NO EVENT SHALL
* THE COPYRIGHT HOLDER OR CONTRIBUTORS BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL,
* EXEMPLARY, OR CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS
* OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY
* OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE)
* ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
*
*
<resource name="elfTools_js" type="js" >
	<description>

		multi-purpose JS library

		C A U T I O N  !
		==============================================================================================
		
		██████╗  ██████╗ ███╗   ██╗██╗████████╗    ███████╗██████╗ ██╗████████╗    ████████╗██╗  ██╗██╗███████╗    ███████╗██╗██╗     ███████╗    ██╗
		██╔══██╗██╔═══██╗████╗  ██║██║╚══██╔══╝    ██╔════╝██╔══██╗██║╚══██╔══╝    ╚══██╔══╝██║  ██║██║██╔════╝    ██╔════╝██║██║     ██╔════╝    ██║
		██║  ██║██║   ██║██╔██╗ ██║╚═╝   ██║       █████╗  ██║  ██║██║   ██║          ██║   ███████║██║███████╗    █████╗  ██║██║     █████╗      ██║
		██║  ██║██║   ██║██║╚██╗██║      ██║       ██╔══╝  ██║  ██║██║   ██║          ██║   ██╔══██║██║╚════██║    ██╔══╝  ██║██║     ██╔══╝      ╚═╝
		██████╔╝╚██████╔╝██║ ╚████║      ██║       ███████╗██████╔╝██║   ██║          ██║   ██║  ██║██║███████║    ██║     ██║███████╗███████╗    ██╗
		╚═════╝  ╚═════╝ ╚═╝  ╚═══╝      ╚═╝       ╚══════╝╚═════╝ ╚═╝   ╚═╝          ╚═╝   ╚═╝  ╚═╝╚═╝╚══════╝    ╚═╝     ╚═╝╚══════╝╚══════╝    ╚═╝

		(IF YOU ARE NO FRAMEWORK AUTHOR)

	<description>
	<require>
		<metadata="/staticresources/elfLodash_js"						min="4.17.11" />
	</require>
	<changelog>
		<v n="0.2.7"> added randFrom, randBetween															(2019-10-21, douici) </v>
		<v n="0.2.6"> added mobile support																	(2019-10-21, heim) </v>
		<v n="0.2.5"> added i18n.decimalSeparator and thousandSeparator and used it in other i18n-methods	(2018-06-14) </v>
		<v n="0.2.4"> DESTRUCTIVE CHANGES: removed µ-framework, factored out into elfLC_Microframework_js	(2017-08-21) </v>
		<v n="0.2.3"> µ-framework: added reject() in apex()													(2017-08-20) </v>
		<v n="0.2.2"> added i18n.currencySymbol()															(2017-07-07) </v>
		<v n="0.2.1"> introduced first alpha of µ-framework	for Lightning									(2017-01-13) </v>
		<v n="0.2.0"> added elf.log() for Chrome															(2017-01-13) </v>
		<v n="0.1.9"> added xt.getTimestamp()																(2017-01-11) </v>
		<v n="0.1.8"> added escapeHtml()																	(2017-01-06) </v>
		<v n="0.1.7"> brought back some dump() methods														(2016-12-22) </v>
		<v n="0.1.6"> added xt.isLightningUI																(2016-12-02) </v>
		<v n="0.1.5"> added xt.isAlohaUI																	(2016-11-11) </v>
		<v n="0.1.4"> added xt.extend																		(2016-07-05) </v>
		<v n="0.1.3"> added arrayBuffer																		(2016-04-12) </v>
		<v n="0.1.2"> fixes 																				(2015-08-17) </v>
		<v n="0.1.1"> start track 																			(2015-01-01) </v>
	</changelog>
</resurce>
*
*/



window.elf = $.extend(typeof( window.elf )!=="undefined"?window.elf:{},{

	ts: function() {
		return (+ new Date());
	},


	log : function( o ) {
		console.log(JSON.parse(JSON.stringify( o )));
	},

	xt : {

		extend: function( baseObject , extensionObject ) {
			return $.extend(typeof( baseObject )!=="undefined"?baseObject:{},extensionObject);
		},

		inIframe: function() {
		    try {
		        return window.self !== window.top;
		    } catch (e) {
		        return true;
		    }
		},
		
		isAlohaUI: function() {
			// console.log('count body div',$('div.bodyDiv').size());
			// console.log('has sforce',typeof(sforce)!='undefined');
			return !(typeof(sforce)!='undefined');
		},

		isLightningUI: function() {
			console.log('    elf.xt.isLightningUI() : count(body div)=',$('div.bodyDiv').size() , ' | hasSforce=',typeof(sforce)!='undefined'  );
			console.log();
			return (typeof(sforce)!='undefined');
		},

		getUriParams: function(paramName) {
			var params = decodeURIComponent(window.location.search.slice(1))
			      .split('&')
			      .reduce(function _reduce (/*Object*/ a, /*String*/ b) {
			            b = b.split('=');
			            a[b[0]] = b[1];
			            return a;
			      }, {})
			;
			if(paramName) return params[paramName]; else return params;
		},

		// dynamically return deeply nested values out ouf objects like val = µxt.getObject( o, 'property.deepProperty.deepestPropery' );
		getObject: function(obj, path) {
			var paths = path.split('.') , current = obj	, i;
			for (i = 0; i < paths.length; ++i) {
				if (current[paths[i]] == undefined) {
					return undefined;
				} else {
					current = current[paths[i]];
				}
			}
			return current;
		},
			
		// inits array from comma-separated strings trimmed like values = µxt.getArrayFromText( 'Apple , Banana,Pear,   Peach,Strawberry' ) ==> ['Apple','Banana','Pear','Pear','Strawberry'] 	
		getArrayFromText: function(text) {
			if(text) {
				texts = text.split(',');
				for(var i in texts) if( typeof(texts[i])!='function') texts[i]=texts[i].trim();
			}
			return texts;
		},

		escapeHtml: function( html ){
			return $('<div/>').text( html ).html();
		},

		getTimestamp: function() {
			return (+ new Date());
		},
	
		escapeHtmlTags: function( html ){
			var entityMap = {
			  "<": "&lt;",
			  ">": "&gt;",
			};
			return String( html ).replace(/[<>]/g, function (s) {
			    return entityMap[s];
			});
		},
	
		loadCss: function(url) {
	    	var link = document.createElement("link");
	    	link.type = "text/css";
	    	link.rel = "stylesheet";
	    	link.href = url;
	    	document.getElementsByTagName("head")[0].appendChild(link);
		},
	
		resource: function(fullName) {								// this one a fullName with propper namespacePrefix
			var ts = Math.round((new Date()).getTime() );
			return "/resource/" + ts + "/" + fullName;
		},
	
	
	
		isAlien:		function(o) {return this.isObject(o) && !this.isFunction(o.constructor);},		// True, if the object is not part of a function.
		isArray: 		function(o) {return this.isObject(o) && o.constructor == Array;},				// True, if the object is constructed of the native Array Object
		isBoolean:		function(o) {return "boolean" == typeof o;},									// True, if the object is of the meta-type "boolean"
		isDate:			function(o) {return this.isObject(o) && o.getMonth;} ,							// True, if the object is an Object with the getMonth method
		isDomElement:	function(o) {return o && ("undefined" !== typeof o.childNodes || o.nodeType);}, // True, if the object is set and has children nodes or a node type
		isEvent:		function(o) {return o && "undefined" != typeof Event && o.eventPhase;}, 		// True, if the object is set, the native Event Object is defined, and the object has an event phase
		isFunction:		function(o) {return "function" == typeof o;},									// True, if the object is of the meta-type 'function'
		isNull:			function(o) {return null === o;} ,												// True, if the object is null
		isNumber:		function(o) {return "number" == typeof o && isFinite(o);},						// True, if the object is of the meta-type "number" and is finite as determined by the native function
		isObject: 		function(o) {return (o && "object" == typeof o) || this.isFunction(o);},		// True, if the object is of the meta-type "object" or "function"
		isSet:			function(o) {return ((o || false === o || 0 === o) && ! this.isNull(o) && "" !== o && ! this.isUndefined(o));}, // True, if the object has any value, including 0 and false, both of which are normally falsy
		isString:		function(o) {return "string" == typeof o;} ,									// True, if the object is of the meta-type 'string'
		isUndefined:	function(o) {return "undefined" == typeof o;},									// True, if the object is of the meta-type 'undefined'
	
		isType:			function(o, type) { return type == this.$type(o); },							// Returns true if the Object has the same type as supplied.
		$defined: 		function(o) {return (o != undefined && o != null); },							// Returns true if the passed in value/Object is defined, that means it is not null or undefined.
		$type:			function(o) { // Returns:
			//    "element" - if o is a DOM element node
			//    "textnode" - if o is a DOM text node
			//    "whitespace" - if o is a DOM whitespace node
			//    "arguments" - if o is an arguments object
			//    "array" - if o is an object
			//    "object" - if o is an object
			//    "string" - if o is a string
			//    "number" - if o is a number
			//    "boolean" - if o is a boolean
			//    "function" - if o is a function
			//    "regexp" - if o is a regular expression
			//    "date" - if o is a Date
			//    "class" - if o is a Class. (created with new Class, or the extend of another class).
			//    "collection" - if o is a native htmlelements collection, such as childNodes, getElementsByTagName .. etc.
			//    null - if the object is not defined or none of the above.
		    if (! this.$defined(o)) {return null;}
		    if (o.htmlElement) {return "element";}
		    var type = typeof o;
		    if (type == "object" && o.nodeName) {
		        switch (o.nodeType) {
		            case 1: return "element";
		            case 3: return (/S/).test(o.nodeValue) ? "textnode" : "whitespace";
		        }
		    }
		    if (type == "object" || type == "function") {
		        switch (o.constructor) {
		            case Array: return "array";
		            case RegExp: return "regexp";
		            case Class: return "class";
		            case Date: return "date";
		            // add additional Object types that you care about here
		        }
		        if (typeof o.length == "number") {
		            if (o.item) {return "collection";}
		            if (o.callee) {return "arguments";}
		        }
		    }
		    return type;
		},

		dumpReturn: function(object,lineSeparator,linePadding) {
			// simple and doing good!
			var result = JSON.stringify(object,null, '    ')
			if(lineSeparator) {	result = (result+'').replace(/\n/g, lineSeparator);	}
			if(linePadding)   {	result = (result+'').replace(/\s\s/g, linePadding);	}
			return result;
		},
		
		dumpAlert: function(object) { alert( 					this.dumpReturn(object) 	); },
		dumpLog:   function(object) { console.log( 			this.dumpReturn(object) 		); },
		dump:		function(object) { return this.dumpReturn(	object						); },
		dumpHtml:	function(object) { return this.dumpReturn(	object,'<br/>','&nbsp;'		); },

		log: function(object) {
			return console.log(object);	
		},
	
	    setCookie: function ( sName, sValue, nDays ) {
	        var expires = "";
	        if ( nDays ) {
	            var d = new Date();
	            d.setTime( d.getTime() + nDays * 24 * 60 * 60 * 1000 );
	            expires = "; expires=" + d.toGMTString();
	        }
	        document.cookie = sName + "=" + sValue + expires + "; path=/";
	    },
	
	    getCookie: function (sName) {
	        var re = new RegExp( "(\;|^)[^;]*(" + (sName) + ")\=([^;]*)(;|$)" );
	        var res = re.exec( document.cookie );
	        return res != null ? res[3] : null;
	    },
	
	    removeCookie: function ( name ) {
	        setCookie( name, "", -1 );
	    },

		arrayBuffer : {
			toString : function(buf) {
			  	return String.fromCharCode.apply(null, new Uint16Array(buf));
			},
			fromString : function(str) {
			  	var buf = new ArrayBuffer(str.length*2); // 2 bytes for each char
			  	var bufView = new Uint16Array(buf);
			  	for (var i=0, strLen=str.length; i<strLen; i++) {
			    	bufView[i] = str.charCodeAt(i);
			  	}
			  	return buf;
			},
			fromStringBase64 : function(base64) {
			    var binary_string =  window.atob(base64);
			    var len = binary_string.length;
			    var bytes = new Uint8Array( len );
			    for (var i = 0; i < len; i++)        {
			        bytes[i] = binary_string.charCodeAt(i);
			    }
			    return bytes.buffer;
			},
		},	
	
		browser: { 
			name				: null,
			version				: null,
			os					: null,
			mobile 				: null,
			init: function () {
				this.name 		= this.searchString(this.dataBrowser) || "unknown";
				this.version 	= this.searchVersion(navigator.userAgent)
					|| this.searchVersion(navigator.appVersion)
					|| "an unknown version";
				this.os 		= !(this.mobileOs()) ? this.searchString(this.dataOS) || "unknown" : this.mobileOs();
				this.mobile 	= this.mobileOs() ? true : false ;
			},
			searchString: function (data) {
				for (var i=0;i<data.length;i++)	{
					var dataString = data[i].string;
					var dataProp = data[i].prop;
					this.versionSearchString = data[i].versionSearch || data[i].identity;
					if (dataString) {
						if (dataString.indexOf(data[i].subString) != -1)
							return data[i].identity;
					}
					else if (dataProp)
						return data[i].identity;
				}
			},
			searchVersion: function (dataString) {
				var index = dataString.indexOf(this.versionSearchString);
				if (index == -1) return;
				return parseFloat(dataString.substring(index+this.versionSearchString.length+1));
			},
			dataBrowser: [
				{ string: navigator.userAgent, 	subString: "Chrome",										identity: "chrome"		},
				{ string: navigator.userAgent, 	subString: "OmniWeb", 	versionSearch: "OmniWeb/",			identity: "omniweb" 	},
				{ string: navigator.vendor,		subString: "Apple", 	versionSearch: "Version",			identity: "safari"		},
				{ prop: window.opera,									versionSearch: "Version", 			identity: "opera"		},
				{ string: navigator.vendor,		subString: "iCab",											identity: "icab"		},
				{ string: navigator.vendor,		subString: "KDE",											identity: "konqueror"	},
				{ string: navigator.userAgent,	subString: "Firefox",										identity: "firefox"		},
				{ string: navigator.vendor,		subString: "Camino",										identity: "camino"		},
				{ string: navigator.userAgent,	subString: "Netscape",										identity: "netscape"	}, // for newer Netscapes (6+)
				{ string: navigator.userAgent,	subString: "MSIE",		versionSearch: "MSIE",				identity: "ie"			},
				{ string: navigator.userAgent,	subString: "Trident",	versionSearch: "rv",				identity: "ie"			},
				{ string: navigator.userAgent,	subString: "Gecko",		versionSearch: "rv",				identity: "mozilla"		},
				{ string: navigator.userAgent,  subString: "Mozilla",	versionSearch: "Mozilla", 			identity: "netscape"    }  // for older Netscapes (4-)
			],
			dataOS : [
				{ string: navigator.platform,	subString: "Win",											identity: "win"			},
				{ string: navigator.platform,	subString: "Mac",											identity: "mac"			},
				{ string: navigator.userAgent,  subString: "iPhone",										identity: "ios"		    },
				{ string: navigator.userAgent,  subString: "iPad",											identity: "ios"		    },
				{ string: navigator.platform,	subString: "Linux",											identity: "lin"			}
			],
			mobileOs : function(){ 
				// console.log('bbb', 1 ); 
				let result ;
				switch(true) {
			    	case( !!(navigator.userAgent.match(/Android/i) )) 												: { result = 'and'; 		break; }
			    	case( !!(navigator.userAgent.match(/BlackBerry/i) )) 											: { result = 'bla'; 		break; }
			    	case( !!(navigator.userAgent.match(/iPhone|iPad|iPod/i) )) 										: { result = 'ios'; 		break; }
			    	// case( !!(navigator.userAgent.match(/Opera Mini/i) )) 										: { result = 'opera'; 			break; }
			    	case( !!(navigator.userAgent.match(/IEMobile/i) || navigator.userAgent.match(/WPDesktop/i))) 	: { result = 'wim'; 		break; }
			    	default 																						: { result = false; 		break; }
			    }
			    return result;
			},
			// mobile : function() {  },

		},
		
		randFrom: function (array) {
        	return array[_.random(0, array.length-1)];
    	},
		
		randBetween: function (min, max) {
        	return Math.round(Math.random() * (max - min) + min);
    	},
	},	

	xs : { 
	
		org: { objects: null },															// this is a chace to prevent multiple unnecessary API call
	
		loadAndInit: function( callbackOnReady ) {
			require(["/soap/ajax/29.0/connection.js"], function() {
				sforce.sessionId 				= getCookie('sid');
				sforce.connection.sessionId 	= sforce.sessionId;
				callbackOnReady();
			});
	
		},
	
		// PATTERN objectName.replace('__c','').indexOf("__") is used to see, if there is a "__" but not the trailing "__c"
	
	    getNamespacePrefix: function(objectName) {										// query can be prefixed or unprefixed
	    	if(objectName==null) return null;
	        var objects = null;
	        if(this.org.objects == null) {
	        	var gds = sforce.connection.describeGlobal();
				//µxt.dumpLog(gds);
				//µxt.log('SCHEMA');
	        	objects = gds.getArray("sobjects");
	        	this.org.objects = objects;
	        } else {
				//µxt.log('CACHE');
	        	objects = this.org.objects;
	        }
	        var result = null;
	        for(i in objects) {															// the name INCLUDING prefix is in objects[i].name
	            if(false) {
	            } else if( (objects[i].name+'').indexOf("__"+objectName) > -1 ) {		// match after __ ==> query was unprefixed
	                result = (objects[i].name+'').replace(objectName,"");
	            } else if( (objects[i].name+'') == objectName)  {
	                if( objectName.replace('__c','').indexOf("__") > -1 ) {				// name was already prefixed
	                	result = objectName.substring(									// result is before first __
	                		0, objectName.replace('__c','').indexOf("__")
	                	)+'__';
	                } else {
	                	result = ("");													// match in unpackaged namespace ==> result is ""
	                }
	            }
	        }
	        return result;
	    },
	
	    getNamespace: function(objectName) {
	        if(objectName == null) return null;
	        return (this.getNamespacePrefix(objectName)).replace("__","");
	    },
	
	    getNamespacePrefixedName: function(objectName) {
	        if(objectName == null) return null;
	        if( objectName.replace('__c','').indexOf("__") > -1 ) return objectName;						// it was already prefixed
	        return (this.getNamespacePrefix(objectName))+objectName;
	    },
	
	    prefix: function(objectName) { return this.getNamespacePrefixedName(objectName); },
	
		resource: function(name,sharesPackageWithObject) {								// this one tries to figure out the namespacePrefix
			var prefix = this.getNamespacePrefix(sharesPackageWithObject);
			var ts = Math.round((new Date()).getTime() );
			return "/resource/" + ts + "/" + prefix + name;
		},
	
	
	},
	


	i18n : {
		
		decimalSeparator 		: ',',
		thousandSeparator		: '.',	
	
		numberFormat: function(number, decimals, dec_point, thousands_sep) {
		    var exponent = '';
		    var numberstr = number.toString ();
		    var eindex = numberstr.indexOf ('e');
		    var i=0;
		    if(eindex > -1) {
		        exponent = numberstr.substring (eindex);
		        number = parseFloat (numberstr.substring (0, eindex));
		    }
		    if (decimals != null) {
		        var temp = Math.pow (10, decimals);
		        number = Math.round (number * temp) / temp;
		    }
		    var sign = number < 0 ? '-' : '';
		    var integer = (number > 0 ?
		        Math.floor (number) : Math.abs (Math.ceil (number))).toString ();
		    var fractional = number.toString ().substring (integer.length + sign.length);
		    dec_point = dec_point != null ? dec_point : '.';
		    fractional = decimals != null && decimals > 0 || fractional.length > 1 ?
		               (dec_point + fractional.substring (1)) : '';
		    if(decimals != null && decimals > 0) {
		    for(i = fractional.length - 1, z = decimals; i < z; ++i)
		        fractional += '0';
		    }
		    thousands_sep = (thousands_sep != dec_point || fractional.length == 0) ?
		                  thousands_sep : null;
		    if(thousands_sep != null && thousands_sep != '') {
		    for(i = integer.length - 3; i > 0; i -= 3)
		        integer = integer.substring (0 , i) + thousands_sep + integer.substring (i);
		    }
		    return sign + integer + fractional + exponent;
		},
	
		localToFloat: function(string) { // convert localized string to number
		    // console.log('localToFloat-before', string ); 
		    string = string.split( elf.i18n.thousandSeparator ).join('');
		    // console.log('localToFloat-after', string ); 
		    var float = 0.0;
		    string = '' + string;
		    if(string.indexOf(',') > string.indexOf('.')) {
		        string = string.replace(/\./g,'');
		        //string[string.lastIndexOf(',')] = '.';
		        // float = 1.0 * string.slice(0,(string.lastIndexOf(',')))+'.'+string.slice((string.lastIndexOf(',')+1)); // does not work with negative number between -1 and 0 , jin 2009-11-11
		        var s_int = string.slice(0,(string.lastIndexOf(',')));
		        if(s_int.substr(0,1)=='-') {
		            s_int = '-' + 1.0 * s_int.substr(1);
		        } else {
		            s_int = 1.0 * s_int;
		        }
		        var s_fraction = string.slice((string.lastIndexOf(',')+1));
		        float = s_int+'.'+s_fraction;
		    } else {
		        float = 1.0 * string;
		    }
		    return 1.0 * float;
	
		},
	
		floatToLocal: function(float,decimals) { // convert number to localized string
		    //if(float === null) return "";
		    if( decimals != null ) float = float.toFixed(decimals);
		    var string = this.numberFormat( float , decimals , elf.i18n.decimalSeparator , elf.i18n.thousandSeparator );
		    return string;
		},
		
		currencySymbol: function(isoCode) {
			var result = isoCode;
			switch(isoCode) {
				case('EUR'): result = '€'; break; 
				case('USD'): result = '$'; break;
				case('GBP'): result = '£'; break;
					
			}
			return result;
		},
	
	},	
	
	ui : { 
		inlineEditApplySingleClickFix: function() { // also for ipad, if this fails, try inlineEditApplySingleClickFixOld
			$(".inlineEditWrite").each(function(){
				$(this).attr("onclick",$(this).attr("onclick")+"; elf.ui.inlineEditActivate(); ");
				if(elf.xt.browser.os == "ios") {
					$(this).attr("onmouseover"," return false;");
					$(this).attr("onmouseout"," return false;");
				} else {
					$(this).attr("onmouseover", $(this).attr("onmouseover")+"; return false;");
					$(this).attr("onmouseout",  $(this).attr("onmouseout")+"; return false;");
				}
		    });
		},
	
		inlineEditApplySingleClickFixOld: function() { // could work more relaible
		    $(".inlineEditWrite").each(function(){
				$(this).attr("onclick",$(this).attr("onclick")+"; elf.ui.inlineEditActivate(); ");
				$(this).attr("onmouseover","return false;");
				$(this).attr("onmouseout","return false;");
		    });
		},
	
		inlineEditActivate: function() {
		    //$(".inlineEditWrite input").css("background-color","red");
			$(".inlineEditWrite input").click( function(){
				return false;
			});
			$(".inlineEditWrite select").click( function(){
				return false;
			});
			$(".inlineEditUndoLink").remove();
	 	},
	
		inlineEditSyncAll: function() {
			$('.inlineEditDiv input').each(function(){
				var c = sfdcPage.getInlineEditData(this.id);
				c.closeCurrentField(null, !1);
			});
		},
	
		inlineEditApplyPencilClick: function() {
	        $(".inlineEditWrite div").each(function(index){
	            var parenOnDblClick = $(this).parent().attr("ondblclick");
				//console.log("pdc: "+parenOnDblClick);
	            $(this).parent().attr("onclick",parenOnDblClick);
	            $(this).attr("onclick","event.stopPropagation(); return false;");
	        });
		},
	
		inlineEditApplySpanClick: function() {
	        $(".inlineEditWrite span").each(function(index){
	            var parenOnDblClick = $(this).parent().attr("ondblclick");
				//console.log("pdc: "+parenOnDblClick);
	            $(this).parent().attr("onclick",parenOnDblClick);
	            //$(this).attr("onclick","event.stopPropagation(); return false;");
	        });
		},
	
	},

	store : function(namespace){ return {
		namespace				: namespace,
		get : function(name){
			var value 			= localStorage.getItem( this.namespace+"_"+name );			
			return value && JSON.parse(value);
			
			
		},
		set : function(name,value){
			localStorage.setItem( this.namespace+"_"+name , JSON.stringify(value) );			
		},
	}},



});

elf.xt.browser.init(); // populate the fields

window.µxt 		= elf.xt;
window.µxs 		= elf.xs;
window.µui 		= elf.ui;
window.µi18n 	= elf.i18n;
	

