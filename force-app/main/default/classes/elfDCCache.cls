/*_____________________________________________________________________________________________________________________________________

(c)2012-2017 elastify GmbH & Co. KG
All rights reserved.


<class name="elfDCCache" longname="elastify DC-Framework Cache Setup Controller">
	<description>

		Controller for Setup-Page to manage the field-id-cache used by the DC-Framework 		

	</description>
	<require>
	</require>
	<changelog>
        <v n="0.1.1"> added error message if remote site missing											(2017-02-20, heim) </v>
        <v n="0.1.0"> created																				(2017-01-23, pozar) </v>
	</changelog>
</class>

_____________________________________________________________________________________________________________________________________*/

public with sharing class elfDCCache {

	public Map<String, String> 						cacheResult 											{ get; set; }
	public Boolean									remoteSiteMissing										{ get; set; }

	public PageReference init(){
		remoteSiteMissing							= false;
		loadCache();
		return null;
	}

	public PageReference clearCacheItems(){
		clearCache();
		cacheResult = new Map<String, String>();
		return null;
	}

	public PageReference refreshCacheItems(){
		createCache();
		return null;
	}

	private void loadCache(){
		Map<String, elfDCCache__c> cacheItemsMap = elfDCCache__c.getAll();
		cacheResult = new Map<String, String>();
		for(elfDCCache__c singleCache : cacheItemsMap.values()){
			cacheResult.put(singleCache.Name, singleCache.elfDCValue__c);
		}
	}


	private void clearCache(){
		Map<String, elfDCCache__c> cacheItemsMap = elfDCCache__c.getAll();
		if(cacheItemsMap.isEmpty())
			return;
		List<elfDCCache__c> cacheItems = cacheItemsMap.values();
		delete cacheItems;
	}

	private void createCache(){
		Map<String, String> 	mapIdToNames 			= null;
		try {
			mapIdToNames 								= xmda.getCustomFieldIdAndNames();
		} catch(Exception e) {
			xt.msg('In order to procees, you need to add a Remote Site Loopback first. Please create it manually in the Salesforce-Setup, or use the button below.','error');
			remoteSiteMissing 							= true;
			return;
		}
		remoteSiteMissing 								= false;
		List<elfDCCache__c> newCacheList = new List<elfDCCache__c>();
		for(string key : mapIdToNames.keySet()){
			newCacheList.add(
					new elfDCCache__c(
							name = (key.length() > 15 ? key.left(15) : key)
							,elfDCValue__c = mapIdToNames.get(key) + '__c'
					)
			);
		}
		clearCache();
		insert newCacheList;
		loadCache();
	}

	public PageReference messageRemoteSiteCreated() {
		xt.msg('Remote Site Loopback created.');
		remoteSiteMissing 								= false;
		return null;
	}

}