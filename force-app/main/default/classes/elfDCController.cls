public with sharing class elfDCController {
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

	public SObject 			aObject									{ get; set; }
	public elfDCBase		aField									{ get; set; }

	public String 			objectType		 						{ get { return string.valueOf(xs.getType(aObject)); } }
	public String 			fieldName 								{ get { return aField.name; } }
	public String 			fieldType 								{ get { return xs.org.get( objectType ).get( aField.name ).type; } }
	public String 			fieldReferenceType 						{ get { return xs.org.get( objectType ).get( aField.name ).referenceType; } }

	public String 			returnUrlString							{ get; set; }
	public PageReference 	returnPage 								{ get { return new PageReference(EncodingUtil.urlDecode(returnUrlString,'UTF-8')); }	}


	public PageReference refresh() {
		return null;
	}

	public PageReference save(){
		try{
			upsert aObject;
			PageReference successReturnPage = returnPage;
			successReturnPage.getParameters().put('saveSuccessfull','true');
			return successReturnPage;
		} catch(Exception ex) {
			ApexPages.addMessage(new ApexPages.Message(ApexPages.Severity.ERROR, ex.getMessage()));
		}
		return null;
	}

	public PageReference cancel(){
		return returnPage;
	}




}