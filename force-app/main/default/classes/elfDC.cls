public class elfDC {
/*_____________________________________________________________________________________________________________________________________

(c)2012-2018 elastify GmbH & Co. KG
All rights reserved.


<class name="" longname="">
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
        <v n="0.1.0"> created																					(2017-01-27, kreiner) </v>
	</changelog>
</class>

_____________________________________________________________________________________________________________________________________*/
	
	public virtual class base extends elfDCBase {}
	

	public virtual class layout extends elfDC.base { public layout(){} public layout(Map<String,Object> params) { this.init(params); }		
		public String 			type									{get; set;} 		// SObjectType e.g. Account 
		public String 			icon									{get; set;}
		public String 			title									{get; set;}

		public virtual override void init(Map<String,Object> params) { xt.initParams(params);
			super.init(params);
			this.type 			= String.valueOf( 	xt.initFrom(params, 'name'				, 'Object Name' ));
			this.icon			= String.valueOf( 	xt.initFrom(params, 'icon'				, null ));
			this.title			= String.valueOf( 	xt.initFrom(params, 'title'				, 'Title' ));
		}
	}


	public virtual class section extends elfDC.base { public section(){} public section(Map<String,Object> params) { this.init(params); }
	}


	public virtual class row extends elfDC.base { public row(){} public row(Map<String,Object> params) { this.init(params); }
	}
	

	public virtual class field extends elfDC.base { public field(){} public field(Map<String,Object> params) { this.init(params); }		
		public Boolean			readonly								{get; set;}
		public Boolean			required								{get; set;}
		public String			style									{get; set;}
		public String			styleClass								{get; set;}
		public String			lookupColumns							{get; set;}

		public virtual override void init(Map<String,Object> params) { xt.initParams(params); // we dont really need initParams, since super.init() does
			super.init(params);
			this.name 			= String.valueOf( 	xt.initFrom(params, 'name'				, 'Default Name' ));
			this.readonly 		= Boolean.valueOf( 	xt.initFrom(params, 'readonly'			, false ));
			this.required 		= Boolean.valueOf( 	xt.initFrom(params, 'required'			, false ));
			this.style 			= String.valueOf( 	xt.initFrom(params, 'style'				, '' ));
			this.styleClass 	= String.valueOf( 	xt.initFrom(params, 'class'				, '' ));
			this.lookupColumns 	= String.valueOf( 	xt.initFrom(params, 'lookupColumns'		, '' ));
		}
	}	



}