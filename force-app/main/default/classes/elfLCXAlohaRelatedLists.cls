public with sharing class elfLCXAlohaRelatedLists {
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
        <v n="0.2.0"> created from elfLC_alohaRelatedLists													(2019-05-08, heim) </v>
        <v n="0.1.5"> added fieldNamesByIdsJSON																(2018-08-15, heim) </v>
        <v n="0.1.4"> restored objectNamesByPrefixesJSON													(2018-08-15, heim) </v>
        <v n="0.1.3"> added standard quote																	(2017-11-09, heim) </v>
        <v n="0.1.2"> several changes and refactoring														(2017-07-26, heim) </v>
        <v n="0.1.1"> adaptions for Lightning																(2017-01-15, pozar) </v>
        <v n="0.1.0"> created																				(2016-11-15, heim) </v>
	</changelog>
</class>

_____________________________________________________________________________________________________________________________________*/


	public Id									itemId								{ get { return xt.getPageParam('id');  } }
    public SObject		                   		item                                { get; set; }
    public String 								itemType							{ get; set; }
    public Map<String,ContentDocumentLink>		itemCDLsByCVIds						{ get; set; }
    public transient String						itemCDLsByCVIdsJSON					{ get; set; }

	public transient String[]					customIconNames						{ get; set; }
	public transient String[]					standardIconNames					{ get; set; }
	
	// public String								objectNamesByPrefixesJSON			{ get { return '{ }'/*JSON.serialize(xs.org.getPrefixes())*/; } }	
	public String								objectNamesByPrefixesJSON			{ get { return JSON.serialize( xs.org.getPrefixes() ); } }	
	public String								fieldNamesByIdsJSON					{ get { return JSON.serialize( this.getFieldNamesByIds() ); } }	

	public String								urlCurrentEncoded					{ get { return this.urlCurrentEncoded(); } }

	public Integer 								redirectCode						{ get; set; }
	public String 								redirectStatus						{ get; set; }
	


    public elfLCXAlohaRelatedLists(ApexPages.StandardController sc) 	{ } // try not to use the constructor directly. Use init() instead.  
    public elfLCXAlohaRelatedLists() 									{ } // try not to use the constructor directly. Use init() instead.  

    public PageReference init() {
    	this.customIconNames 					= new String[]{};
    	for(Integer i = 1; i <= 100; i++){
    		customIconNames.add('custom'+i);
    	}
    	this.standardIconNames					= new String[]{
    		'task','event','user','contact','account','lead','opportunity','case','contract','campaign','call_history','quotes'
    	};
    	PageReference currentPage 				= ApexPages.currentPage();
		redirectStatus 	= currentPage.getParameters().get('saveSuccessfull');
    	// if(currentPage.getRedirect()) {
    	// 	// redirectCode						= currentPage.getRedirectCode();
    	// } else {
    	// 	// redirectCode 						= 0;
    	// }
        this.itemLoad();
        return null;
    }
    
    public Map<String,String> getFieldNamesByIds() {
		elfDCCache__c[] 			dcs 				= [select Name, elfDCValue__c from elfDCCache__c ];
		Map<String,String>			result     			= new Map<String,String>();
		for( elfDCCache__c dc : dcs ) {
			result.put( dc.Name , dc.elfDCValue__c );
		}
		return result;
    }
    
    
    public PageReference itemLoad() {
    	Id 		itemId = this.itemId;
    	this.itemCDLsByCVIds = new Map<String,ContentDocumentLink>();    	
    	for(ContentDocumentLink CDL : [ 
    		SELECT 
    			Id, LinkedEntityId, ContentDocumentId, ContentDocument.LatestPublishedVersionId, ContentDocument.Title 
    		FROM ContentDocumentLink 
    		WHERE LinkedEntityId = :itemId
    		ORDER BY ContentDocument.LatestPublishedVersion.CreatedDate DESC
    	]){
    		itemCDLsByCVIds.put( String.valueOf(CDL.ContentDocument.LatestPublishedVersionId).substring(0,15) , CDL );
    	}
		this.itemCDLsByCVIdsJSON = xt.dump0( itemCDLsByCVIds );

    	return null;
    }

	public String urlCurrentEncoded() {
		// return EncodingUtil.urlEncode(  '/apex/' , 'UTF-8');
		return EncodingUtil.urlEncode( ApexPages.currentPage().getURL() , 'UTF-8');
	}

    public PageReference rerender() {
        return null;
    }

    public PageReference refresh() {
        return null;
    }

    public PageReference t1() {
        return new PageReference('/apex/elfApp');
    }



}