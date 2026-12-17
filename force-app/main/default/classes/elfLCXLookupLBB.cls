//_______________________________________________________________________________________________________________
/*
* (c)2012-2018 elastify GmbH & Co. KG
* All rights reserved.

<class name="" longname="">
	<description>
	</description>
	<require>
	</require>
	<changelog>
        <v n="0.1.5"> added soqlFilter on getSearchedArray													(2018-09-10, heim) </v>
        <v n="0.1.4"> made the match to treat spaces as jokers												(2018-07-04, heim) </v>
        <v n="0.1.3"> fixed getSearchedArray() to return IconDetails, too									(2018-06-28, heim) </v>
        <v n="0.1.2"> added this header, cleanup															(2018-06-28, heim) </v>
        <v n="0.1.1"> undocumented updated and changes														(2018-??-??, douici) </v>
        <v n="0.1.0"> created 																				(2017-??-??, douici) </v>
	</changelog>
</class>
*/
//_______________________________________________________________________________________________________________


public class elfLCXLookupLBB {
    /**  
        @MethodName : getIconDetails
        @Param      : Object Name 
        @Description: Fetch ICON details using describeTabs via LightningUtility helper class.
    **/
	@AuraEnabled    public static elfLCXLookupLBBUtility.TabIconDetails getIconDetails(String objectName) {
        elfLCXLookupLBBUtility.TabIconDetails result = elfLCXLookupLBBUtility.fetchTabIconDetails(objectName); 
        // xt.logMail(  '###', result  );
        return result;
        // return elfLCXLookupLBBUtility.fetchTabIconDetails(objectName); 
    }
    
    /**  
        @MethodName : getSearchedArray
        @Param      : Object Name, Search Term
        @Description: Fetch Records based on search term
    **/
    @AuraEnabled public static  Map<String,Object> getSearchedArray(String objName, String searchTerm, String soqlFilter) { 
        List<LookupWrapper> lstArr = new List<LookupWrapper>();
        String query = ''
        	+' SELECT Id, Name FROM '+ objName + ' '
        	+' where Id!=null '
        	+(String.isNotBlank(searchTerm) ? ''
            	+ ' and Name like \'%' + String.escapeSingleQuotes(searchTerm).replace(' ','%') + '%\'' + ' '
            :'')
            +(String.isNotBlank(soqlFilter) ? ''
            	+ ' and (' + soqlFilter + ') '
            :'')
        	+' ORDER BY Name ASC LIMIT 100 '
        ;
        
        //get records based the search-term
        for(sObject objsObject : Database.query(query)) {
            lstArr.add(new LookupWrapper(String.valueOf(objsObject.get('Name')), String.valueOf(objsObject.get('Id'))));
        }  
        // return JSON.serialize(lstArr);
		return xt.denull( new Map<String,Object>{null=>null
			,'Items' 					=> JSON.serialize(lstArr)
			,'IconDetails' 				=> getIconDetails(objName)
		});
        
    }
    
    @AuraEnabled    public static String getSelectedLabel(String objName, Id selectedId) {
    	SObject record = Database.query('select Id, Name from '+objName+' where Id = \''+selectedId+'\'');
    	return objName == 'Contact' || objName == 'Lead' ? (String)record.get('FirstName')+' '+(String)record.get('LastName') : (String)record.get('Name');
    }
    
    public class LookupWrapper {
        @AuraEnabled public String label {get;set;}
        @AuraEnabled public String id {get;set;}
        
        public LookupWrapper(String label, String id) {
            this.label = label;
            this.id = id;
        }
    }
}