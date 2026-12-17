//_______________________________________________________________________________________________________________
@isTest public class xtest { 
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
<class name="xtest" longname="xtest">
	<description>

		test-class for xt, xs, xs, ...
		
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
	<changelog>
		<v n="0.3.0"> removed testing cases for the overloaded soql, selectAll and such methods				(2021-10-05, douici) </v>
		<v n="0.2.9"> added testing cases for the overloaded soql, selectAll and such methods				(2021-06-28, douici) </v>
		<v n="0.2.8"> added xsApiLib.getFieldsByObjectsByVersions()											(2021-06-22, douici) </v>
		<v n="0.2.7"> added xs.isFieldReadable() and removed xs.isAvialableField()							(2019-06-17, heim) </v>
		<v n="0.2.6"> increased coverage for xmda															(2018-12-21, douici) </v>
		<v n="0.2.5"> increased coverage for xs																(2018-12-18, douici) </v>
		<v n="0.2.4"> added try/catches around unsafe xs-calls, added xr-coverage							(2017-10-05, heim) </v>
		<v n="0.2.3"> added currencyExchangeRates()															(2017-07-26, heim) </v>
		<v n="0.2.2"> extended according new xs and xt methods												(2017-07-25, heim) </v>
		<v n="0.2.1"> re-enabled some xl tests after tweaking xl.cls										(2017-06-13, heim) </v>
		<v n="0.2.0"> improved header: added warning														(2017-06-13, heim) </v>
		<v n="0.1.9"> removed dependency to BauCRM in line 390												(2017-02-16, heim) </v>
		<v n="0.1.8"> reverted xl tests due to deployment errors											(2017-01-18, heim) </v>
		<v n="0.1.7"> increased coverage for xmda, xs, xl													(2017-01-18, pozar) </v>
		<v n="0.1.6"> increased coverage																	(2017-01-12, heim) </v>
		<v n="0.1.5"> fixes																					(2016-07-04, heim) </v>
		<v n="0.1.4"> added dynamic tests and mockup tests													(2016-06-28, heim) </v>
		<v n="0.1.3"> added tests																			(2016-06-27, heim) </v>
		<v n="0.1.2"> updated to API v36.0																	(2016-03-31, heim) </v>
		<v n="0.1.1"> added xl-test  																	 			 	 	   </v>
		<v n="0.1.0"> start track									 										(2013-10-23, heim) </v>
	</changelog>
</class>
*/
//_______________________________________________________________________________________________________________


	public interface itest { 
		void executeTests();
	}
	
	public class toUserForTests { }
	// public class applicationException extends Exception {}


	public static testMethod void dynamicTests() {
		
		Test.setMock(HttpCalloutMock.class, new mock(''	, 200));
		
		try { 
			( (itest) xs.newObject('xx')		).executeTests();
		} catch(Exception e) {}
		
	}

   	public class mock implements HttpCalloutMock {
		private String testResponse;
		private Integer testStatusCode;

		public mock(String testResponse, Integer testStatusCode){
			this.testResponse = testResponse;
			this.testStatusCode = testStatusCode;
		}

		public HTTPResponse respond(HTTPRequest req) {
			HttpResponse res = new HttpResponse();
			res.setBody(testResponse);
			res.setStatusCode(testStatusCode);
			return res;
		}
	}




	

	@isTest(seeAllData=true) public static void xt_testPricebook() {
		Object pb = xt.getDefaultPricebook();
	}

	public static testMethod void xt_testList() { xt.testListHelper(); }		// wrapper only

	public static testMethod void xt() {
		xt.log('test');
		xt.log2('test');
		xt.dump('test');
		xt.dump2('test');
		xt.dump3('test');
		xt.msg('test');
		xt.msg('test','confirm');
		xt.msg('test','error');
		xt.msg('test','fatal');
		xt.msg('test','warning');
		xt.msgP('test');
		String s = '';
		s = xt.roundNumber(10.5353,3);
		s = xt.stripHTMLTags('<b>test</b> more <i>stuff</i>');
		s = xt.soqlDate( date.newinstance(1960, 2, 17) );
		s = xt.soqlDate( null );
	
		Map<String,String> testSwapMap = new Map<String,String>();
		testSwapMap.put('123','345');
		testSwapMap = xt.MapSwapKeyValue(testSwapMap);
		testSwapMap.put('666','A');
		testSwapMap = xt.MapAddToValue(testSwapMap,'666','B','ää');
	
		Map<String,Decimal> testMap = new Map<String,Decimal>();
		testMap.put('1',1.77);
		xt.MapAddToValue(testMap, '1', 4.99);
		
		Map<Id,Object> ObjectsByIds = new Map<Id,Object>{};
		xt.mapAdd( ObjectsByIds, 'a050Y000005lcSzQAI' , 1 );
		xt.mapAdd( ObjectsByIds, 'a050Y000005lcSzQAI' , 1 ); // repetition on purpose!

		Account a1 = new Account(Name='Test1');
		Account a2 = new Account(Name='Test2');
		Boolean b = xt.isObjectModified(a1, a2);
	
		set<string> st = new set<string>(); st.add('asdfsdf1');st.add('asdfsdf2');st.add('asdfsdf3');st.add('asdfsdf4');
		s 	= xt.implode(',',st);
	
		list<string> ss = new list<string>(); ss.add('asdfsdf1');ss.add('asdfsdf2');ss.add('asdfsdf3');ss.add('asdfsdf4');
		list<string> s2 = new list<string>(); s2.add('asdfsdf1');s2.add('asdfsdf2');
		ss 	= xt.listSort(ss);
		s 	= xt.implode(',',ss);
		ss 	= xt.explode(',',s);
		ss 	= xt.unique(ss);
	
		s 	= xt.replace(ss, ss, 'f.oorrece.coom.ort');
		ss 	= xt.toList(st);
		ss 	= xt.toListSorted(st);
		b 	= xt.inList(ss,'sdf');
	
		set<integer> intSet =  new set<integer>(); intSet.add(1); intSet.add(4);
		xt.toList( intSet );
	
		list<integer> intList =  new list<integer>(); intList.add(1); intList.add(4);
		xt.toSet( intList );
	
		string[] s3 = xt.notInSecondList(ss,s2);
		// System.assertEquals( true, true );
		
		//Section added 2016-07-04
		xt.initDefault((object)new toUserForTests(),(object)new toUserForTests());
		xt.initDefault(true,false);
		Map<String,Object> params = xt.initParams( new Map<String,Object>{null=>null
		  ,'Name' 		=> 'test'  
		  ,'Id' 		=> 101  
		});
		xt.initFrom( 	params, 'Name' );
		xt.initFrom( 	params, 'Name1', 'Name1' );
		xt.stringFrom( 	params, 'Name' );
		xt.stringFrom( 	params, 'Name1', 'Name1' );
		xt.md5('test');
		xt.randMd5();
		xt.replaceUmlauts(null);
		xt.replaceUmlauts('üälkjloiupöopio');
		xt.randBetween(3,7);
		xt.randBetween(3.33,7.77);
		xt.randBetween(3.33,7.77);
		xt.toDouble( 3.33 );
		xt.toInteger( 1 );
		xt.denull( new Map<String,String>{null=>null,'test'=>'test'} );
		xt.denull( new Map<String,Map<string,string>>{null=>null,'test'=>null} );
		xt.denull( new String[]{'1','2','3'});
		xt.notBlank( null ); xt.notBlank( 1 );
		xt.getType( xs.newSObject('Account') );
		xt.getType( true );
		xt.getType( xs.newSObject('Account').get('Id') );
		xt.getType( 'test' );
		xt.getType( Blob.valueOf('dfdf') );
		xt.getType( Date.today() );
		xt.getType( Datetime.now() );
		// xt.getType( (System.Time.now() ) );
		xt.getType( (Long) Integer.valueOf(8) );
		xt.getType( Decimal.valueOf(8) );
		xt.getType( Double.valueOf(8) );
		try { Decimal f = 7 / 0; } catch(Exception e) { xt.getType(e); xt.log(e); }
		xt.getType( new String[]{'test'} );
		xt.getClass( new toUserForTests() );
		xt.getPageParam('Id');
		xt.getUrlBase();
		xt.stringUpperCaseFirst(null);xt.stringUpperCaseFirst('e');xt.stringUpperCaseFirst('elastify');
		
		Test.setMock(HttpCalloutMock.class, new mock(''	, 200));
test.startTest();
		xt.getRecordCount('Account');
test.stopTest();
		xt.getTimestamp();
		xt.wait(0);
		
		xt.dump0('test');
		xt.msg((object)new toUserForTests());
		xt.msg((object)new toUserForTests(),'warn');
		xt.msg('test',(object)new toUserForTests(),'warn');
		
		xt.listIds( new SObject[]{} );
		xt.listMerge( new String[]{'test1'},new String[]{'test2'} ); 
		xt.setSort(new Set<String>{'a','c','b'});
		
		new xt.InitBase(); 
		new xt.InitBase(new ApexPages.StandardController(a1));
		xt.getSandboxName();
		xt.sendStatusEmail(new Map<String,Object>{null=>null
		    , 'name'            => 'test'
		    , 'status'          => 'test'
		    , 'body'            => 'test'
		});
		xt.logMail(1);
		
		xt.initParams( xt.serializeParams(new Map<String,Object>{null=>null
		    , 'name'            => 'test'
		}) );		
		

		xt.initDefault( Decimal.valueOf( 1 ), Decimal.valueOf( 1 ) );
		
		xt.initDefault( Integer.valueOf( 1 ), Integer.valueOf( 1 ) );
		
		xt.initDefault( new Map<String,Object>(), new Map<String,Object>() );
		xt.initDefault( new Map<String,String>(), new Map<String,String>() );
		xt.initField( xs.newSObject('Account'), 'Name', 'Test' );
		xt.denull( new Object[]{null,1} );
		
		xt.stringEscapeJS('test');
		xt.stringEscapeHtmlTags('test');
		
		xt.listMergeUnique(new String[]{}, new String[]{});
				
		xt.listUnique(new Object[]{});
		xt.listUnique(new SObject[]{});
		xt.err('message', null);
		xt.err(null);
		xt.getPageParamEscaped('params');
		xt.currencySymbol('CNY');
		xt.currencyExchangeRates();
		xt.jsonSanitize(' { foo : "bar" , } ');
	}


	public static testMethod void xs() {
	    Integer 								i 					= 1;
	    String 									s 					= '';
		List<String> 							ls 					= new List<String>();
		Map<String,String> 						ms 					= new Map<String,String>();
		Map<String, Schema.SObjectField> 		mSObjectField		= new Map<String, Schema.SObjectField>();
		Object 									o;
		SObject 								so;
		Boolean 								b;
		Account									a;
		Account									a1;
		Account									a2;
		xs.xsField 								xsf;
		list<SObject>							os;
		xs.InstalledPackage						ip					= new xs.InstalledPackage();
		map<string, xs.InstalledPackage>		mips				= new map<string, xs.InstalledPackage>();
		
		s 					= xs.getObjectKeyPrefix('Account');
		s 					= xs.getObjectNamespacePrefix('Account');
		s 					= xs.getObjectNamespacePrefixedName('Account');
	    s 					= xs.soqlSelectAsterix('Account');
	    // s 					= xs.soqlSelectAsterix('Account', 36);
	    s 					= xs.soqlSelectAsterix('Account','a');
	    // s 					= xs.soqlSelectAsterix('Account','a', 36);
	    s 					= xs.getFieldType('Account','Name');
	    a2 					= new Account(Name='Test2');
     //////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
     //////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
     // 2017-10-05, heim:
     // unsafe sections start
	 // the following code can fail in case of db-level-mandatory fields, validation-rules, trigger-errors, etc
	 // we would need an sobject which is NOT customizable in terms of fields, triggers, validations, ... and use that instead of account. 
	    try {
	    	upsert a2;
	    } catch(Exception e) { }
	    a1 					= new Account(Name='Test1',ParentId=a2.Id);
	    try {
	    	upsert a1;
	    }  catch(Exception e) { }
	    try {
		    a 				= [select Id, Name, Owner.LastName, Parent.Owner.LastName from Account where Id=:a1.Id limit 1];
		    o 				= xs.getFieldValue(a,'Name');
		    o 				= xs.getFieldValue(a,'Owner.LastName');
		    o 				= xs.getFieldValue(a,'Parent.Owner.LastName');
		    o 				= xs.getFieldType(a,'Name');
		    o 				= xs.getFieldType(a,'Owner.LastName');
		    o 				= xs.getFieldType(a,'Parent.Owner.LastName');
		    o 				= xs.getFieldType(a,'987345908 unoirtgj ²³');  
	    }  catch(Exception e) { }
	 // unsafe section end.
     //////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
     //////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	    ms 					= xs.getChildRelationships('Account');
	    ms 					= xs.getChildRelationshipsByObjectNames('Account');
	    b 					= xs.isNumber('Account','Name');
	    b 					= xs.isNumber(new Account(),'Name');
	    b 					= xs.isText('Account','Name');
	    b 					= xs.isText('Account','Description');
	    b 					= xs.isText(new Account(),'Name');
	    b 					= xs.isText(new Account(),'Description');
	    b 					= xs.isDateOrTime('Account','Name');
	    b 					= xs.isPicklist(new Account(),'Name');
	    s 					= xs.org.get('Account').get('Name').type;
	    //s 					= xs.org.get('Account').get('Name').type;
	    s 					= xs.getFieldType('Account','Name');//xs.org.get('Account').get('Namee').type;
	    s 					= xs.getFieldType('Account','Nameeee');//xs.org.get('Account').get('Namee').type;
	    mSObjectField 		= xs.getFieldMap('Account');
	    s 					= xs.removeNamespacePrefix('prefix__test__c');
	    ls 					= xs.org.get('Account').getFieldNames();
	    s 					= xs.getObjectType('Opportunity.Account.Owner');
	    xsf 				= xs.getField('Opportunity.Account.Owner.Name');
	    ls 					= xs.getField('Account.Type').getPickListValues() ;
	    ms 					= xs.org.get('Account').getFieldLabels() ;
	    ms 					= xs.org.getObjectLabels() ;
	    s					= xs.soql('select * from Account limit 1');
	    // s					= xs.soql('select * from Account limit 1', 36);
	    os					= xs.query('select * from Account limit 1');
	    os					= xs.query('select *.not(Name|Employees), Account.Name, Account.CreatedBy.* from Opportunity limit 1');
	    s					= xs.getOrgNamespacePrefix();
	    mips				= xs.getInstalledPackages();
	    so					= xs.newSObject('Account');
	    o					= xs.newObject('Account');
	    s					= xs.getType(so);
	    ls					= xs.getVerifiedFieldList( new Account(Name='testVFL') , new string[]{ 'Name','Id' } );
	    ls					= xs.getPickListValues('Account','Type');
	    ls					= xs.SObjects();
	    b					= xs.SObjectExists('Account'); xs.objectExists('test?');
	    so					= xs.SObjectTest('Account');
	    so					= xs.SObjectTest('Account',new Map<String,Object>{null=>null,'Description' => 'test'});
	    
	    //section added 2016-07-04
	    i 					= xs.org.get('Account').get('Name').byteLength;
	    s 					= xs.org.get('Account').get('Name').calculatedFormula;
	    o 					= xs.org.get('Account').get('Name').defaultValue;
	    s 					= xs.org.get('Account').get('Name').defaultValueFormula;
	    i 					= xs.org.get('Account').get('Name').digits;
	    s 					= xs.org.get('Account').get('Name').inlineHelpText;
	    i 					= xs.org.get('Account').get('Name').length;
	    s 					= xs.org.get('Account').get('Name').localName;
	    i 					= xs.org.get('Account').get('Name').precision;
	    s 					= xs.org.get('Account').get('Name').relationshipName;
	    i 					= xs.org.get('Account').get('Name').relationshipOrder;
	    i 					= xs.org.get('Account').get('Name').scale;
	    s 					= xs.org.get('Account').get('Name').SOAPType;
	    b 					= xs.org.get('Account').get('Name').isAccessible;
	    b 					= xs.org.get('Account').get('Name').isAutoNumber;
	    b 					= xs.org.get('Account').get('Name').isCalculated;
	    b 					= xs.org.get('Account').get('Name').isCascadeDelete;
	    b 					= xs.org.get('Account').get('Name').isCaseSensitive;
	    b 					= xs.org.get('Account').get('Name').isCreateable;
	    b 					= xs.org.get('Account').get('Name').isCustom;
	    b 					= xs.org.get('Account').get('Name').isDefaultedOnCreate;
	    b 					= xs.org.get('Account').get('Name').isDependentPicklist;
	    b 					= xs.org.get('Account').get('Name').isDeprecatedAndHidden;
	    b 					= xs.org.get('Account').get('Name').isExternalID;
	    b 					= xs.org.get('Account').get('Name').isFilterable;
	    b 					= xs.org.get('Account').get('Name').isGroupable;
	    b 					= xs.org.get('Account').get('Name').isHtmlFormatted;
	    b 					= xs.org.get('Account').get('Name').isIdLookup;
	    b 					= xs.org.get('Account').get('Name').isNameField;
	    b 					= xs.org.get('Account').get('Name').isNamePointing;
	    b 					= xs.org.get('Account').get('Name').isNillable;
	    b 					= xs.org.get('Account').get('Name').isPermissionable;
	    b 					= xs.org.get('Account').get('Name').isRestrictedDelete;
	    b 					= xs.org.get('Account').get('Name').isRestrictedPicklist;
	    b 					= xs.org.get('Account').get('Name').isSortable;
	    b 					= xs.org.get('Account').get('Name').isUnique;
	    b 					= xs.org.get('Account').get('Name').isUpdateable;
	    b 					= xs.org.get('Account').get('Name').isWriteRequiresMasterRead;
	    
	    s 					= xs.org.get('Account').label;
	    s 					= xs.org.get('Account').keyPrefix;
	    s 					= xs.org.get('Account').labelPlural;
	    b 					= xs.org.get('Account').isAccessible;
	    b 					= xs.org.get('Account').isCreateable;
	    b 					= xs.org.get('Account').isCustom;
	    b 					= xs.org.get('Account').isDeletable;
	    b 					= xs.org.get('Account').isQueryable;
	    b 					= xs.org.get('Account').isUpdateable;
	    b 					= xs.org.get('Account').isMergeable;
	    b 					= xs.org.get('Account').isSearchable;
	    
	    b 					= xs.org.get('Account').fieldExists('Name');
	    xs.org.getObjects();
	    xs.org.getPrefixes();
	    xs.getUserProfile();
	    xs.dump('Contact');
	    xs.selectAll('Contact');
	    // xs.selectAll('Contact', 36);
	    xs.getOrgNamespacePrefixDelimited();

	    xs.getType_StaticTest();

		xs.isFieldReadable('Account','Name');
		xs.getFieldType('Account.Name');	    
		xs.getFieldExists(new Account(), 'Contacts');	    
		xs.getFieldExists(new Account(), 'test___shit');	    
		
		xs.fieldExists('Account', 'Name');	    
		xs.pathExists('Account.Name');	    

		xs.org.get('Account').getChildRelationships();
		xs.org.get('Account').getRecordTypes();
		xs.org.get('Account').getRecordTypesByNames(); 
		
		xs.xsRelationship
					relationships 	= xs.org.get('Account').getRelationships().get('Contacts');
		String 		con 			= relationships.childObjectName;
		xs.xsObject co 				= relationships.childObject;
		String 		f 				= relationships.field;
		String		rn 				= relationships.relationshipName;
		Boolean 	cd				= relationships.isCascadeDelete;
		Boolean 	dh				= relationships.isDeprecatedAndHidden;
		Boolean		rd				= relationships.isRestrictedDelete;
		
		xs.org.get('Task').get('Status').getPicklistLabels(); 
		
		xs.newSObject('Account',new Map<String,Object>{'name'=>'test'});
		try {
			xs.getObjectType( (Id) xs.SObjectTest( 'Account' , new Map<String,Object>{null=>null
			  ,'Name' 			=> 'test'   
			}).get('Id') );
		} catch(Exception e) { }		
		xs.getRecordTypesByFullNames();
		xs.dump();
		
		xs.getFieldLabelTrail( 'Account.Owner.Name' , '●●●●' , true );
		
		xs.addOrgNamespacePrefix( ' elfCustomObject__c ' );
		xs.removeOrgNamespacePrefix( ' elfCustomObject__c ' );
		
		xs.addPackageNamespacePrefix( ' elfCustomObject__c ' );
		
		xs.getSObjectIconDetails('Account');
		xs.getSObjectIcon('Account');
		
		xs.cloneSObject(new Map<String,Object>{
			'source' 		=> new Account(Name='test'),
			'destination' 	=> new Account(Name='test')
		});
		
		xs.getRelationshipNames('Account');
		xs.getRelationshipNamesByChildObjectNames('Account');
		xs.getChildObjectNamesByRelationshipNames('Account');
		
		xs.getSObjectType(new Contact(FirstName='test',LastName='test', Account=new Account(Name='test')), 'Account');


		// xsApiLib.getFieldsByObjectsByVersions();
	}
		
	public static testMethod void xl() { 
		
		// 2017-06-13, heim: re-enabled some parts of it... 
		// 2017-01-18, heim: 
		// unfortunately, this won't work. It depends on an managed beta packages, which can't be installed on production orgs 
		// so the test will fail and prevent deployment to prod orgs.
		// needs review.
	 	
	 	String s = '';
		xl.org.refresh();
		s = xl.getAllLimitsTable();
		// xl.namespace = 'elfXLog__';
		// xl.objectName = 'elfXLog__c';
		xl.namespace 			= 'dummy__';
		xl.objectName 			= 'dummy__c';
		xl.logClear();
		xl.logWrite(2);
		xl.logWrite('description','string');
		xl.log(2);
		// xl.appendTo(UserInfo.getUserId());
		xl.appendTo 			= null;
		xl.logExecute(null);
		xl.dump();
		xl.getAllLimitsText();
		xl.formatResultRow('Name');
	}

	public static testMethod void xr() {
	    xr r = new xr (''
	    	+'<a>'
	    		+'(.*?)'
	    	+'</a>'
	    ,'<a>test</a>');
	    r.group(4);
	    r.group();
	    r.end(0);
	    r.end(4);
	    r.end();
	    r.start(0);
	    r.start(4);
	    r.start();
	    r.pick(0);
	    r.pick(4);
	}

	public static testMethod void xmda(){
		Map<String, Object> responseMap = xt.denull(new Map<string, object>{
				null => null
				, 'records' => xt.denull(new Object[]{null
						, xt.denull(new Map<string, object>{null => null
						, 'Id' => 'someId'
						})
				}
				)
		}
		);
		mock testResponse = new mock(
				JSON.serialize(responseMap),
				200
		);

		Test.setMock(HttpCalloutMock.class, testResponse);
		xmda.CustomObject(new Map<String, Object>{null=>null
				,'name'          =>      'Name'
				}
		);
		xmda.CustomSetting(new Map<String, Object>{null=>null
				,'name'          =>      'setting_name'
				}
		);
		xmda.CustomField(new Map<String, Object>{null=>null
				,'name'          =>      'Name'
				,'object'        =>      'Account'
				}
		);
test.startTest();
		xmda.getCustomFields();
test.stopTest();

		System.Test.setMock(WebServiceMock.class, new MetadataServiceTest.WebServiceMockImpl());
		//xmda.doReadProfiles(new Map<string, Object>());
		xmda.FLSAddToCurrentUsersProfile('Name');
		//xmda.doUpdateProfileCurrent();
		xmda.FLSAddToAllProfiles('Name');
		//xmda.doUpdateProfilesAll();
		
		xmda.xmdaResult r = new xmda.xmdaResult(); 
		xmda.FileProperties fileProps = new xmda.FileProperties(); 
			fileProps.CreatedById 			= '';
			fileProps.CreatedByName 		= '';
			fileProps.CreatedDate 			= null;
			fileProps.FileName 				= '';
			fileProps.FullName 				= '';
			fileProps.Id 					= '';
			fileProps.LastModifiedById 		= '';
			fileProps.LastModifiedByName 	= '';
			fileProps.LastModifiedDate 		= null;
			fileProps.ManageableState 		= '';
			fileProps.NamespacePrefix 		= '';
			fileProps.Type 					= '';
		
		// xmda.MetadataListByNames('ApexClass');
		// xmda.MetadataListByIds('ApexClass');
		// xmda.MetadataListFullNameFix('elfObject__c', 'CustomObject');
	}
	
}