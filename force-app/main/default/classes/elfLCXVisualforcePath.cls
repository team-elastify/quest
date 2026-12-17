/*_____________________________________________________________________________________________________________________________________

(c)2012-2017 elastify GmbH & Co. KG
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

		(IF YOU ARE NO FRAMEWORK AUTHOR)

	</description>
	<require>
	</require>
	<changelog>
        <v n="0.1.1"> added handling of related records														(2019-05-15, heim) </v>
        <v n="0.1.0"> created																				(2017-01-08, heim) </v>
	</changelog>
</class>

_____________________________________________________________________________________________________________________________________*/



public with sharing class elfLCXVisualforcePath {

    // public String                               statusField										{ get; set; }
    public String                               statusFieldName									{ get; set; }
    public Id                                   itemId											{ get; set; }
    public Boolean								readonly										{ get; set; }
    public String			                   	itemType       	                				{ get; set; }
    public SObject			                   	item        	                				{ get; set; }
    public Boolean								statusChanged									{ get; set; }

    public PageReference init() {
        this.itemId                	= xt.getPageParam('id'); 
        this.itemType				= xs.getObjectType( this.itemId );
        this.statusFieldName      	= xt.getPageParam('statusFieldName'); 
        this.readonly				= xt.getPageParam('readonly')=='true' ? true : false; 
        this.statusChanged			= false;
	    this.itemLoad();
        return null;
    }
	
    public PageReference itemLoad() {
        Id itemId                    = this.itemId;
        this.item = database.query( xs.soql( ''
            +' select '+statusFieldName+' from '+ this.itemType +' '
            +' where id!=null '
                	+' and id = :itemId '
            +' limit 1 '    
        ))[0]; 
        return null;
    }

	public PageReference save() {
		if(statusFieldName.contains('.')) {
			String relatedItemFieldName 		= statusFieldName.substringBefore('.');
			SObject relatedItem 				= item.getSObject( relatedItemFieldName ); 
			update relatedItem;
		} else {
			update item;
		}
		this.itemLoad();
		this.statusChanged 			= true;
		return null;
	}

	public PageReference refresh() {
		this.itemLoad();
		return null;
	}

}