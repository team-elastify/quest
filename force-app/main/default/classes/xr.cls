//_______________________________________________________________________________________________________________
public without sharing class xr {
//_______________________________________________________________________________________________________________
/*
* (c)2012-2017 elastify GmbH & Co. KG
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

/*
/*
<class name="xr" longname="xregex">
	<description>

		force.com wrapper for matcher and pattern
		
		C A U T I O N  !
		==============================================================================================
		
		██████╗  ██████╗ ███╗   ██╗██╗████████╗    ███████╗██████╗ ██╗████████╗    ████████╗██╗  ██╗██╗███████╗    ███████╗██╗██╗     ███████╗    ██╗
		██╔══██╗██╔═══██╗████╗  ██║██║╚══██╔══╝    ██╔════╝██╔══██╗██║╚══██╔══╝    ╚══██╔══╝██║  ██║██║██╔════╝    ██╔════╝██║██║     ██╔════╝    ██║
		██║  ██║██║   ██║██╔██╗ ██║╚═╝   ██║       █████╗  ██║  ██║██║   ██║          ██║   ███████║██║███████╗    █████╗  ██║██║     █████╗      ██║
		██║  ██║██║   ██║██║╚██╗██║      ██║       ██╔══╝  ██║  ██║██║   ██║          ██║   ██╔══██║██║╚════██║    ██╔══╝  ██║██║     ██╔══╝      ╚═╝
		██████╔╝╚██████╔╝██║ ╚████║      ██║       ███████╗██████╔╝██║   ██║          ██║   ██║  ██║██║███████║    ██║     ██║███████╗███████╗    ██╗
		╚═════╝  ╚═════╝ ╚═╝  ╚═══╝      ╚═╝       ╚══════╝╚═════╝ ╚═╝   ╚═╝          ╚═╝   ╚═╝  ╚═╝╚═╝╚══════╝    ╚═╝     ╚═╝╚══════╝╚══════╝    ╚═╝

		(IF YOU ARE NO FRAMEWORK AUTHOR)
		
		How to use:
			xr r = new xr('abc(.*?)def','abc123def');                  
			while(r.find()) { xt.log( r.group(1) ); }
		
		Regex Engine Backgrounds:
			http://docs.oracle.com/javase/1.5.0/docs/api/index.html?java/util/regex/Pattern.html

	<description>
	<require>
	</require>
	<changelog>
		<v n="1.1.4"> condensed try/catch notation															(2017-09-27, heim) </v>
		<v n="1.1.3"> added group(), end(), start() overload without param									(2017-09-15, douici) </v>
		<v n="1.1.2"> added howto use																		(2017-08-30, heim) </v>
		<v n="1.1.1"> improved header: added warning														(2017-06-13, heim) </v>
		<v n="1.0.2"> updated to API v36.0																	(2016-03-31, heim) </v>
		<v n="1.0.1"> added copyright header																(2016-01-31, heim) </v>
		<v n="1.0.0"> changed header to xml																	(2014-03-23, heim) </v>
		<v n="0.9.3"> HEAD		 																						 	   </v>
		<v n="0.9.2"> HEAD 																								 	   </v>
		<v n="0.9.1"> renamed to xr 																					 	   </v>
		<v n="0.9.0"> start track as xregex-class																	 	 	   </v>
	</changelog>
</class>
*/
//_______________________________________________________________________________________________________________

	public static xr build(string regex, string haystack) {
		return new xr(regex,haystack);
	}

	public pattern p;
	public matcher m;

	public xr(string regex, string haystack) {
		p = pattern.compile( regex );
		m = p.matcher(haystack);
	}


	public boolean find() {
		return m.find();
	}


	public string group(integer i) { try {
		return m.group(i);
	} catch(exception e) { return null;	} }

	public string group() {	try {
			return m.group();
	} catch(exception e) { return null;	} }

	

	public integer end(integer i) { try {
			return m.end(i);
	} catch(exception e) { return null;	} }

	public integer end() { try {
			return m.end();
	} catch(exception e) { return null;	} }



	public integer start(integer i) { try {
			return m.start(i);
	} catch(exception e) { return null;	} }

	public integer start() { try {
			return m.start();
	} catch(exception e) { return null;	} }


	public string pick(integer i) {
		//if(m.find()) return m.group(1); else return '';
		if(m.find()) return m.group(i); else return '';
	}




}