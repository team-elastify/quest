public virtual class elfDCBase { public elfDCBase(){}
//_______________________________________________________________________________________________________________
/*
* (c)2012-2017 elastify GmbH & Co. KG
* All rights reserved.

<class name="" longname="">
	<description>

        ...

	</description>
	<require>
	</require>
	<changelog>
		<v n="0.1.0"> created																				(2016-12-15, heim) </v>
	</changelog>
</class>
*/
//_______________________________________________________________________________________________________________

	public elfDCBase(Map<String,Object> params) { this.init(params); }		

	public String 		name							{ get; set; }
	public elfDCBase[]	components						{ get; set { components = denull(value); } }

	public virtual void init(Map<String,Object> params) { xt.initParams(params);
		this.name 			= String.valueOf( 	xt.initFrom(params, 'name'				, 'Default Name' ));
		this.components		= (elfDCBase[])( 	xt.initFrom(params, 'components'		, new elfDCBase[]{} ));
	}
	
	public elfDCBase[] denull(elfDCBase[] cs) {
		elfDCBase[] results = new elfDCBase[]{};
		for(elfDCBase c : cs) if(c!=null) results.add(c);
		return results;
	}

}