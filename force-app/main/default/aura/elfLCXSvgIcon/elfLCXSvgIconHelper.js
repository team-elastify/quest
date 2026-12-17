/*
_________________________________________________________________________________________________________________________________

(c)2012-2017 elastify 
All rights reserved.

<aura:cmpHelper name="" longname="">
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
        <v n="0.2.0"> added support to run inside of managed packages										(2019-04-26, heim) </v>
        <v n="0.1.3"> improved communityMode (dynamic URL)													(2017-09-28, heim) </v>
        <v n="0.1.2"> added communityMode (hardcoded)														(2017-09-26, heim) </v>
        <v n="0.1.1"> refactoring																			(2017-08-22, heim) </v>
        <v n="0.1.0"> created																				(2016-12-01, heim) </v>
    </changelog>
</aura:componentHelper>
___________________________________________________________________________________________________________________________________

*/
({
	renderIcon: function(cmp) { µµ(cmp,function(µ){
		var prefix 								= "slds-";
		var svgns 								= "http://www.w3.org/2000/svg";
		var xlinkns 							= "http://www.w3.org/1999/xlink";
		var size 								= cmp.get("v.size");
		var name 								= cmp.get("v.name");
		var classname 							= cmp.get("v.class");
		var containerclass 						= cmp.get("v.containerClass");
		var category 							= cmp.get("v.category");
		var svgPath								= cmp.get("v.svgPath");
		var urlPath								= (document.location.pathname+'');
		
		// var communityMode						= true;
		var communityMode						= urlPath.indexOf('/s/') != -1;
		var communityUrlPrefix					= communityMode ? urlPath.substring(0,urlPath.indexOf('/s/')) : '';

// console.log('elfLCXSvgIcon :: ', communityMode, communityUrlPrefix, document.location ); 
		
		if(name.indexOf('/')>0) {
			category 							= name.split('/')[0];
			name								= name.split('/')[1];
		}
		
		if(!svgPath) {
			svgPath = (communityMode ? communityUrlPrefix : '')+'/resource/'+µ.val('namespacePrefix')+'elfLCXSlds/assets/icons/'+  category +'-sprite/svg/symbols.svg#'+ name ;
			// console.log('elfLCXSvgIcon :: svgPath = ', svgPath ); 
		} else {
			svgPath = (communityMode ? communityUrlPrefix : '')+ svgPath;
		}
		
		var containerClassName 					= [
		    prefix+"icon_container",
		    prefix+"icon-"+category+"-"+name,
		    containerclass
		].join(' ');
		cmp.set("v.containerClass"		, containerClassName);
		
		var svgroot 							= document.createElementNS(svgns, "svg");
		var iconClassName 						= prefix+"icon "+prefix+"icon--" + size+" "+classname;
		svgroot.setAttribute("aria-hidden"		, "true");
		svgroot.setAttribute("class"			, iconClassName);
		svgroot.setAttribute("name"				, name);
		svgroot.setAttribute("style"			, cmp.get("v.style"));
		
		// Add an "href" attribute (using the "xlink" namespace)
		var shape 								= document.createElementNS(svgns, "use");
		shape.setAttributeNS(xlinkns, "href"	, svgPath );
		svgroot.appendChild(shape);
		
		var container 							= cmp.find("container").getElement();
		container.insertBefore(svgroot, container.firstChild);
	})},
})