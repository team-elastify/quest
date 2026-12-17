//_______________________________________________________________________________________________________________
public without sharing class xs {     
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


<class name="xs" longname="xschema"> 
	<description>

		dynamic access to saleforce schema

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
	<require>
		<c n="xt"></c>
		<c n="xr"></c>
	</require>
	<changelog>
		<v n="2.4.1"> removed ANY use of xsApiLib. Needs to be checked with Med if save to do so 			(2021-09-03, heim) </v>
		<v n="2.4.0"> improved getChildRecordIds() to avoid "SOQL cannot query more than 20 child types" 	(2021-09-03, heim) </v>
		<v n="2.3.9"> added static getChildRecordIds() 														(2021-08-31, heim) </v>
		<v n="2.3.8"> added compatibility exclusions for < v52.0 usages										(2021-08-25, schroeder) </v>
		<v n="2.3.7"> introduced queryCreateSoql, query overloads using API version in params		 		(2021-06-17, douici) </v>
		<v n="2.3.6"> excluded some fields from Account, User and Organization after api version update		(2021-06-08, douici) </v>
		<v n="2.3.5"> fix of "regex too complicated" and extended InstalledPackage with attribute name		(2021-01-11, douici) </v>
		<v n="2.3.4"> fixed getInstalledPackages from error "Regex too complicated"							(2020-10-20, douici) </v>
		<v n="2.3.3"> added xsOrg.jsonObjects and xsObject.jsonFields()										(2020-08-10, heim) </v>
		<v n="2.3.2"> fixed getRecordTypesByFullNames to remove NamespacePrefix on rt.SobjectType			(2019-09-04, douici) </v>
		<v n="2.3.1"> added blocks for "Field Dependency" and "Other"										(2019-07-18, heim) </v>
		<v n="2.3.0"> started new compatibility mode using xs.ApiVersionContext and external classes (BETA)	(2019-06-17, heim) </v>
		<v n="2.2.8"> added compatibility field for Opportunity												(2019-05-27, douici) </v>
		<v n="2.2.7"> added compatibility fields for Product2 but commented out (changed dest-org instead)	(2019-05-06, heim) </v>
		<v n="2.2.6"> added a comment for getSObjectIconDetails												(2019-04-27, heim) </v>
		<v n="2.2.5"> excluded IndividualId for Contact and User (likely orgs with GDPR feature affected)	(2019-04-09, heim) </v>
		<v n="2.2.4"> removed xhelper  																		(2018-12-18, douici) </v>
		<v n="2.2.3"> added Relationship Static Methods 2018  												(2018-12-13, heim) </v>
		<v n="2.2.2"> added xs.getFieldLabelTrail()  														(2018-12-06, heim) </v>
		<v n="2.2.1"> added class xsRelationship and method xsObject.getRelationships()  					(2018-11-28, heim) </v>
		<v n="2.2.0"> fixed xs.getField(fieldReference) and xs.getObjectType(fieldReference) 				(2018-11-27, heim) </v>
		<v n="2.1.9"> changed getSObjectIconDetails() to return always a map								(2018-11-26, heim) </v>
		<v n="2.1.8"> added getObjectType(SObject o,String fieldReference)									(2018-10-25, heim) </v>
		<v n="2.1.7"> added getSObjectIconDetails() and getSObjectIcon()									(2018-09-05, heim) </v>
		<v n="2.1.6"> added cloneSObject() for polymorphic cloning											(2018-08-25, heim) </v>
		<v n="2.1.6"> added getSObjectType(SObject o)														(2018-08-25, heim) </v>
		<v n="2.1.5"> added selectAll(ObjectName, ReferencePrefix)											(2018-06-28, heim) </v>
		<v n="2.1.4"> added property xhelper, will contains the fields to avoid on xsOrg.get()      		(2018-05-08, douici) </v>
		<v n="2.1.5"> increased API Version to v40.0 + added compatibility exclusions for <v40.0 usages		(2018-05-01, heim) </v>
		<v n="2.1.4"> corrected the retrieve of polymorphicReferenceTypes									(2018-04-08, douici) </v>
		<v n="2.1.3"> added to xs.xsField property polymorphicReferenceTypes								(2018-02-22, douici) </v>
		<v n="2.1.2"> added xs.xsField.soResluts (as Map) in addidition to the older soResult				(2018-01-09, heim) </v>
		<v n="2.1.1"> excluded field User.LastPasswordChangeDate after issues on GB and Heliatek			(2017-10-24, heim) </v>
		<v n="2.1.0"> added xsField.getPicklistLabels() for translated PVs									(2017-09-05, heim) </v>
		<v n="2.0.9"> suppressing geolocation fields in xsObject.get() due to bugs in Lightning Components	(2017-08-20, heim) </v>
		<v n="2.0.8"> adden removeOrgNamespacePrefix()														(2017-08-03, heim) </v>
		<v n="2.0.7"> fixed xsOrg and xsObject get()-methods at checking if a name is prefixed already		(2017-08-03, heim) </v>
		<v n="2.0.6"> made xsField name, type and referenceType properties									(2017-08-03, heim) </v>
		<v n="2.0.5"> added addOrgNamespacePrefix(), added code speparators									(2017-08-01, heim) </v>
		<v n="2.0.4"> caching org.getObjectNames to static orgObjectNames to overcome 2.0.2					(2017-07-24, heim) </v>
		<v n="2.0.3"> reverted to 2.0.1, because tests are failing massively								(2017-06-30, heim) </v>
		<v n="2.0.2"> getObjectNames, getObjectLabels, getPrefixes, reduced for tests (sesotec cpu-limit)	(2017-06-30, heim) </v>
		<v n="2.0.1"> improved header: added warning														(2017-06-13, heim) </v>
		<v n="1.9.1"> improved getFieldValue() and getFieldType() to support unlimeted depth				(2017-03-01, heim) </v>
		<v n="1.9.0"> renamed getObjectType(id) to getSObjectType(id), keeping old name for compat			(2017-01-13, heim) </v>
		<v n="1.8.9"> added xsObject.getChildRelationships()												(2017-01-06, heim) </v>
		<v n="1.8.8"> added getRecordTypes() and getRecordTypesByObjectNames()								(2017-01-06, heim) </v>
		<v n="1.8.7"> getObjectType(Id id)																	(2016-12-21, heim) </v>
		<v n="1.8.6"> fixed xsField.getPicklistValues() to work on multi-PLs, too							(2016-12-09, heim) </v>
		<v n="1.8.5"> intermediate version for fixing bugs of getPackageNamespacePrefix() on some orgs		(2016-09-13, heim) </v>
		<v n="1.8.4"> inproved newSObject to support params			 										(2016-08-18, heim) </v>
		<v n="1.8.3"> inproved SObjectTest, log errors at error-level										(2016-07-06, heim) </v>
		<v n="1.8.2"> inproved SObjectTest																	(2016-07-04, heim) </v>
		<v n="1.8.1"> added fieldExists() and pathExists													(2016-06-30, heim) </v>
		<v n="1.8.0"> added selectAll()																		(2016-06-29, heim) </v>
		<v n="1.7.9"> refactored xs.objectTest() to xs.SObjectTest, also SObjects(), SObjectExists			(2016-06-28, heim) </v>
		<v n="1.7.8"> added xs.objectTest()																	(2016-06-28, heim) </v>
		<v n="1.7.7"> added xs.objects() and xs.objectExists												(2016-06-27, heim) </v>
		<v n="1.7.6"> fixed xsObject- and Field.get() to avoid double prefixing of already prefixed stuff	(2016-06-22, heim) </v>
		<v n="1.7.5"> improved xsObject.get() to work with and without NSP									(2016-06-22, heim) </v>
		<v n="1.7.4"> improved xsField.get() to work with and without NSP									(2016-04-22, heim) </v>
		<v n="1.7.3"> added getFieldType(String objectReference)											(2016-04-19, heim) </v>
		<v n="1.7.2"> added more field-exclusions on xsObject												(2016-04-13, heim) </v>
		<v n="1.7.1"> changed queryCreateSoql to ignore subqueries while searching for main entity			(2016-04-10, heim) </v>
		<v n="1.7.0"> restored Auto-Prefix for Managed Packages												(2016-04-01, heim) </v>
		<v n="1.6.9"> changed getOrgNamespacePrefix() to use field Organization. NamespacePrefix of v36.0	(2016-03-31, heim) </v>
		<v n="1.6.8"> updated to API v36.0																	(2016-03-31, heim) </v>
		<v n="1.6.7"> added more field-exclusions on xsObject for SObject User, due to issues on dev19		(2016-03-13, heim) </v>
		<v n="1.6.6"> added more field-exclusions on xsObject 												(2016-02-08, heim) </v>
		<v n="1.6.5"> added logic at xsObject to exclude fields now with object-specific-filter				(2016-01-31, heim) </v>
		<v n="1.6.4"> reverted to old getOrgNamespacePrefix(), new version was wrong!						(2016-01-23, heim) </v>
		<v n="1.6.3"> added getOrgNamespacePrefixDelimited()												(2016-01-20, heim) </v>
		<v n="1.6.2"> added dump()																			(2015-11-23, heim) </v>
		<v n="1.6.1"> improved getOrgNamespacePrefix														(2015-07-13, heim) </v>
		<v n="1.6.0"> moved testmethod to xtest.cls, upgraded API version to 32.0							(2014-11-29, heim) </v>
		<v n="1.5.1"> added License Block																	(2014-09-17, heim) </v>
		<v n="1.5.0"> added xsObject.fieldExists()															(2014-09-10, heim) </v>
		<v n="1.4.9"> added getObjects() and getPrefixes()    (TESTING NEEDED!) 							(2014-09-04, heim) </v>
		<v n="1.4.8"> added more properties for xsField														(2014-09-02, heim) </v>
		<v n="1.4.7"> fixed getObjectType(), getObjectNamespacePrefix(): access m-package failed			(2014-09-02, heim) </v>
		<v n="1.4.6"> added spikes at getType() (show actually only what doesn't work)						(2014-08-29, heim) </v>
		<v n="1.4.5"> improved getType() to work more generally on Object instead of SObject				(2014-08-28, heim) </v>
		<v n="1.4.4"> added getUserProfile() from xt.cls, cleanup, reordered sections						(2014-08-26, heim) </v>
		<v n="1.4.3"> improved test() to increase coverage													(2014-08-23, heim) </v>
		<v n="1.4.2"> added xs.getField(reference)															(2014-08-23, heim) </v>
		<v n="1.4.1"> improved xsObject.referenceType for polymorphic Owner-field at xsOrg.get()			(2014-08-22, heim) </v>
		<v n="1.4.0"> added more properties at xsObject    													(2014-08-22, heim) </v>
		<v n="1.3.9"> added getPicklistValues()            													(2014-08-07, heim) </v>
		<v n="1.3.8"> excludeChatterFields                 													(2014-07-16, heim) </v>
 		<v n="1.3.7"> cleanup	                        													(2014-06-30, heim) </v>
		<v n="1.3.6"> added Workaround for Spring14 Schema bug at xsOrg.get()	                    	  	(2014-05-05, heim) </v>
		<v n="1.3.5"> added getInstalledPackages()			                                        	 	(2014-04-29, heim) </v>
		<v n="1.3.4"> fixed serious bug in getObjectType()	                                    	     	(2014-04-24, heim) </v>
		<v n="1.3.3"> added getOrgNamespacePrefix()			                                        	    (2014-04-14, heim) </v>
		<v n="1.3.2"> added soql(), which build a string for database.query			 						(2014-04-13, heim) </v>
		<v n="1.3.1"> improved query()												 						(2014-03-23, heim) </v>
		<v n="1.3.0"> added query(), added dependency to xr							 						(2014-03-23, heim) </v>
		<v n="1.2.4"> added in header <require>										 						(2014-03-23, heim) </v>
		<v n="1.2.3"> changed header to xml. added getObjectType() 											(2014-03-20, heim) </v>
		<v n="1.2.2"> refactoring 																						 	   </v>
		<v n="1.2.1"> refactoring																						 	   </v>
		<v n="1.2.0"> renamend to xs 																					 	   </v>
		<v n="1.1.6"> refactoring 																					 	 	   </v>
		<v n="1.1.5"> refactoring																					 	 	   </v>
		<v n="1.1.4"> refactoring and new functions																	 	 	   </v>
		<v n="1.1.3"> xsOrg: object and field names are now stored CaseSensitive, but queryable caseinsensiteve either   	   </v>
		<v n="1.1.1"> added comment, moved legacy code down													 		 	 	   </v>
		<v n="1.1.0"> Major Release: genaral refactoring, new functions										   		 	 	   </v>
		<v n="1.0.4"> added isXXX																				 	 	 	   </v>
		<v n="1.0.3"> start track																				 	 	 	   </v>
	</changelog>
</class>
*/
//_______________________________________________________________________________________________________________


//_____________________________________________________________________________________________________________________________________________
//	xsOrg, xsObject and xsField buffers 
//_____________________________________________________________________________________________________________________________________________
//  ███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗
//  ╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝
//  ███████╗████████╗ █████╗ ████████╗██╗ ██████╗
//  ██╔════╝╚══██╔══╝██╔══██╗╚══██╔══╝██║██╔════╝
//  ███████╗   ██║   ███████║   ██║   ██║██║     
//  ╚════██║   ██║   ██╔══██║   ██║   ██║██║     
//  ███████║   ██║   ██║  ██║   ██║   ██║╚██████╗
//  ╚══════╝   ╚═╝   ╚═╝  ╚═╝   ╚═╝   ╚═╝ ╚═════╝
//  ███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗
//  ╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝

private static 	Map<String,Schema.SObjectType> 		gds 						= null; //= Schema.getGlobalDescribe(); // map to hold global describe data
public 	static 	xs.xsOrg 							org 						= null; //new xs.xsOrg();
public  static  String[]							orgObjectNames				= null;
public 	static  xs.xsPackage						pack						= null;
public  static	Integer								checkFieldAccessInVersion 	= null; // 2019-06-17, heim: CAUTiON! you need to create ONE compatibility class PER version you want to verify !!!!!  
public  static  Boolean 							checkFieldAccessWarningSent = false;


// public  static  Integer 							getObjectNameCalls			= 0;						
// private static  Map<String, String[]>				xhelper					= null;

static {
	xs.gds 						= Schema.getGlobalDescribe(); // map to hold global describe data
	xs.pack  					= new xs.xsPackage();
	xs.pack.namespacePrefix 	= xs.getPackageNamespacePrefix();
	xs.org 						= new xs.xsOrg();
	xs.org.info 				= (Organization)(xs.query('select * from Organization limit 1')[0]);
}



//  ███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗
//  ╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝
//   ██████╗██╗      █████╗ ███████╗███████╗    ██████╗  █████╗  ██████╗██╗  ██╗ █████╗  ██████╗ ███████╗
//  ██╔════╝██║     ██╔══██╗██╔════╝██╔════╝    ██╔══██╗██╔══██╗██╔════╝██║ ██╔╝██╔══██╗██╔════╝ ██╔════╝
//  ██║     ██║     ███████║███████╗███████╗    ██████╔╝███████║██║     █████╔╝ ███████║██║  ███╗█████╗  
//  ██║     ██║     ██╔══██║╚════██║╚════██║    ██╔═══╝ ██╔══██║██║     ██╔═██╗ ██╔══██║██║   ██║██╔══╝  
//  ╚██████╗███████╗██║  ██║███████║███████║    ██║     ██║  ██║╚██████╗██║  ██╗██║  ██║╚██████╔╝███████╗
//   ╚═════╝╚══════╝╚═╝  ╚═╝╚══════╝╚══════╝    ╚═╝     ╚═╝  ╚═╝ ╚═════╝╚═╝  ╚═╝╚═╝  ╚═╝ ╚═════╝ ╚══════╝
//  ███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗
//  ╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝
public class xsPackage {
	public String 									namespacePrefix		= null;
}



//  ███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗
//  ╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝
//   ██████╗██╗      █████╗ ███████╗███████╗    ███████╗██╗███████╗██╗     ██████╗ 
//  ██╔════╝██║     ██╔══██╗██╔════╝██╔════╝    ██╔════╝██║██╔════╝██║     ██╔══██╗
//  ██║     ██║     ███████║███████╗███████╗    █████╗  ██║█████╗  ██║     ██║  ██║
//  ██║     ██║     ██╔══██║╚════██║╚════██║    ██╔══╝  ██║██╔══╝  ██║     ██║  ██║
//  ╚██████╗███████╗██║  ██║███████║███████║    ██║     ██║███████╗███████╗██████╔╝
//   ╚═════╝╚══════╝╚═╝  ╚═╝╚══════╝╚══════╝    ╚═╝     ╚═╝╚══════╝╚══════╝╚═════╝ 
//  ███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗
//  ╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝
public class xsField {
	public String 								name						{ get; set; }
	public String								type						{ get; set; }
	public String								referenceType				{ get; set; }
	public String[]								polymorphicReferenceTypes	{ get; set; }
	public Integer								byteLength 					{ get { return this.soResult==null ? null : this.soResult.getByteLength(); }}
	public String								calculatedFormula 			{ get { return this.soResult==null ? null : this.soResult.getCalculatedFormula(); }}
	public Object 								defaultValue 				{ get { return this.soResult==null ? null : this.soResult.getDefaultValue(); }}
	public String 								defaultValueFormula 		{ get { return this.soResult==null ? null : this.soResult.getDefaultValueFormula(); }}
	public Integer								digits						{ get { return this.soResult==null ? null : this.soResult.getDigits(); }}
	public String								inlineHelpText				{ get { return this.soResult==null ? null : this.soResult.getInlineHelpText(); }}
	public String								label						{ get { return this.soResult==null ? null : this.soResult.getLabel(); }}
	public Integer								length						{ get { return this.soResult==null ? null : this.soResult.getLength(); }}
	public String								localName    				{ get { return this.soResult==null ? null : this.soResult.getLocalName(); }}
	public Integer								precision					{ get { return this.soResult==null ? null : this.soResult.getPrecision(); }}
	public String								relationshipName			{ get { return this.soResult==null ? null : this.soResult.getRelationshipName(); }}
	public Integer								relationshipOrder			{ get { return this.soResult==null ? null : this.soResult.getRelationshipOrder(); }}
	public Integer								scale						{ get { return this.soResult==null ? null : this.soResult.getScale(); }}
	public String								SOAPType    				{ get { return this.soResult==null ? null : (this.soResult.getSOAPType()+'').toLowerCase(); }}
	public Boolean								isAccessible				{ get { return this.soResult==null ? null : this.soResult.isAccessible(); }} 
	public Boolean								isAutoNumber				{ get { return this.soResult==null ? null : this.soResult.isAutoNumber(); }} 
	public Boolean								isCalculated				{ get { return this.soResult==null ? null : this.soResult.isCalculated(); }} 
	public Boolean								isCascadeDelete				{ get { return this.soResult==null ? null : this.soResult.isCascadeDelete(); }} 
	public Boolean								isCaseSensitive				{ get { return this.soResult==null ? null : this.soResult.isCaseSensitive(); }} 
	public Boolean								isCreateable				{ get { return this.soResult==null ? null : this.soResult.isCreateable(); }} 
	public Boolean								isCustom					{ get { return this.soResult==null ? null : this.soResult.isCustom(); }} 
	public Boolean								isDefaultedOnCreate			{ get { return this.soResult==null ? null : this.soResult.isDefaultedOnCreate(); }} 
	public Boolean								isDependentPicklist			{ get { return this.soResult==null ? null : this.soResult.isDependentPicklist(); }} 
	public Boolean								isDeprecatedAndHidden		{ get { return this.soResult==null ? null : this.soResult.isDeprecatedAndHidden(); }} 
	public Boolean								isExternalID				{ get { return this.soResult==null ? null : this.soResult.isExternalID(); }} 
	public Boolean								isFilterable				{ get { return this.soResult==null ? null : this.soResult.isFilterable(); }} 
	public Boolean								isGroupable					{ get { return this.soResult==null ? null : this.soResult.isGroupable(); }} 
	public Boolean								isHtmlFormatted				{ get { return this.soResult==null ? null : this.soResult.isHtmlFormatted(); }} 
	public Boolean								isIdLookup					{ get { return this.soResult==null ? null : this.soResult.isIdLookup(); }} 
	public Boolean								isNameField					{ get { return this.soResult==null ? null : this.soResult.isNameField(); }} 
	public Boolean								isNamePointing				{ get { return this.soResult==null ? null : this.soResult.isNamePointing(); }} 
	public Boolean								isNillable					{ get { return this.soResult==null ? null : this.soResult.isNillable(); }} 
	public Boolean								isPermissionable			{ get { return this.soResult==null ? null : this.soResult.isPermissionable(); }} 
	public Boolean								isRestrictedDelete			{ get { return this.soResult==null ? null : this.soResult.isRestrictedDelete(); }} 
	public Boolean								isRestrictedPicklist		{ get { return this.soResult==null ? null : this.soResult.isRestrictedPicklist(); }} 
	public Boolean								isSortable					{ get { return this.soResult==null ? null : this.soResult.isSortable(); }} 
	public Boolean								isUnique					{ get { return this.soResult==null ? null : this.soResult.isUnique(); }} 
	public Boolean								isUpdateable				{ get { return this.soResult==null ? null : this.soResult.isUpdateable(); }} 
	public Boolean								isWriteRequiresMasterRead	{ get { return this.soResult==null ? null : this.soResult.isWriteRequiresMasterRead(); }} 


	public DescribeFieldResult					soResult;
	public Map<String,Object>					soResults					{ get { return this.soResult==null ? null : ((Map<String, Object>) JSON.deserializeUntyped( system.JSON.serializePretty( this.soResult))); }} 
	public Schema.SObjectType					soReferenceTo;
	
	public List<Schema.PicklistEntry>			soPicklistEntries		= null;
	
	public List<String> getPicklistValues(){
	  	List<String> 							results					= new List<String>();
		if(this.soPicklistEntries==null)		this.soPicklistEntries  = soResult.getPickListValues();
		for(Schema.PicklistEntry pe : this.soPicklistEntries) { 
	  		results.add(pe.getValue());
	   	}
	  	return results;	
	}
	
	public Map<String,String> getPicklistLabels() {
	  	Map<String,String> 						results					= new Map<String,String>();
		if(this.soPicklistEntries==null)		this.soPicklistEntries  = soResult.getPickListValues();
		for(Schema.PicklistEntry pe : this.soPicklistEntries) { 
	  		results.put( pe.getValue() , pe.getLabel() );
	   	}
	  	return results;	
	}

	
}

//  ███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗
//  ╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝
//   ██████╗██╗      █████╗ ███████╗███████╗     ██████╗ ██████╗      ██╗███████╗ ██████╗████████╗
//  ██╔════╝██║     ██╔══██╗██╔════╝██╔════╝    ██╔═══██╗██╔══██╗     ██║██╔════╝██╔════╝╚══██╔══╝
//  ██║     ██║     ███████║███████╗███████╗    ██║   ██║██████╔╝     ██║█████╗  ██║        ██║   
//  ██║     ██║     ██╔══██║╚════██║╚════██║    ██║   ██║██╔══██╗██   ██║██╔══╝  ██║        ██║   
//  ╚██████╗███████╗██║  ██║███████║███████║    ╚██████╔╝██████╔╝╚█████╔╝███████╗╚██████╗   ██║   
//   ╚═════╝╚══════╝╚═╝  ╚═╝╚══════╝╚══════╝     ╚═════╝ ╚═════╝  ╚════╝ ╚══════╝ ╚═════╝   ╚═╝   
//  ███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗
//  ╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝


public class xsObject {
	public String								name						{ get; set; }
	public String								label 						{ get { return this.soResult==null ? null : this.soResult.getLabel(); }}
	public String								keyPrefix					{ get { return this.soResult==null ? null : this.soResult.getKeyPrefix(); }} 
	public String								labelPlural					{ get { return this.soResult==null ? null : this.soResult.getLabelPlural(); }} 
	public Boolean								isAccessible				{ get { return this.soResult==null ? null : this.soResult.isAccessible(); }} 
	public Boolean								isCreateable				{ get { return this.soResult==null ? null : this.soResult.isCreateable(); }} 
	public Boolean								isCustom					{ get { return this.soResult==null ? null : this.soResult.isCustom(); }} 
	public Boolean								isDeletable					{ get { return this.soResult==null ? null : this.soResult.isDeletable(); }} 
	public Boolean								isQueryable					{ get { return this.soResult==null ? null : this.soResult.isQueryable(); }} 
	public Boolean								isUpdateable				{ get { return this.soResult==null ? null : this.soResult.isUpdateable(); }} 
	public Boolean								isMergeable					{ get { return this.soResult==null ? null : this.soResult.isMergeable(); }} 
	public Boolean								isSearchable				{ get { return this.soResult==null ? null : this.soResult.isSearchable(); }} 

	public DescribeSObjectResult 				soResult;
	public Map<String, Schema.SObjectField>		soFields;
	public Map<String,xsField>					fields		= new map<string,xsField>();

	public xsField get(String name) {
		//return this.fields.get(name.toLowerCase());
		if(name==null) return null;
		// if( name.endsWith('__c') && !name.startsWith( xs.getOrgNamespacePrefixDelimited() ) ) {  // if its a custom field and NOT already prefixed
		if(name.endsWith('__c')  && name.countMatches('__')==1 ) { // if its a custom object and NOT already prefixed
			name = xs.getOrgNamespacePrefixDelimited() + name;
		}
		if( fields.containsKey(name) ) {
			return this.fields.get(name);
		} else {
			for(string fieldName : fields.keyset() ) {
				if(fieldName.toLowerCase() == name.toLowerCase()) {
					return this.fields.get(fieldName);
				} 
			}
		}
		return null;
	}

	public boolean fieldExists(string fieldName) {
		return ( this.get(fieldName) != null ? true : false );
	}
	
	public list<String> getFieldNames() {
		return xt.toListSorted(fields.keySet());
	}

	public map<String,string> getFieldLabels() {
		map<String,String> result = new map<String,String>();
		for(String fieldName : fields.keySet() ) {
			result.put(fieldName,fields.get(fieldName).label);
		}
		return result;
	}

	public Map<String,Schema.ChildRelationship> getChildRelationships() { // old Schema-version
		Map<String,Schema.ChildRelationship> result = new Map<String,Schema.ChildRelationship>(); 
		for( Schema.ChildRelationship cr : xs.org.get(name).soResult.childRelationships ) {
			if(cr.relationshipName!=null) result.put( cr.relationshipName , cr );
		}
		return result;
	}
	
	public Map<String,xsRelationship> getRelationships() { // new xsRelationship-version (2018-11-28)
		Map<String,xsRelationship> 				result						= new Map<String,xsRelationship>();
		for( Schema.ChildRelationship cr : this.getChildRelationships().values() ) {
			result.put( cr.relationshipName		, new xsRelationship( cr ) );
		}
		return result;
	}
	
	public Map<Id,RecordType> getRecordTypes() {
		return xs.getRecordTypesByObjectNames().get( name );
	}
	
	public Map<String,RecordType> getRecordTypesByNames() {
		Map<String,RecordType> 					result 						= new Map<String,RecordType>();
		RecordType[] 							rts 						= new RecordType[]{};
		if(this.getRecordTypes()!=null)	this.getRecordTypes().values();
		for(RecordType rt : rts) {
			result.put( rt.DeveloperName 									, rt );
		}
		return result;
	}
	
	public String jsonFields() {
		Map<String,Object> 			soResultsByFieldnames 					= new Map<String, Object>{};
		for(xsField field : this.fields.values() ) {
			soResultsByFieldnames.put(field.name							, field.soResult);
		}
		return system.JSON.serializePretty( soResultsByFieldnames );
	}
	

}

//  ███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗
//  ╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝
//   ██████╗██╗      █████╗ ███████╗███████╗    ██████╗ ███████╗██╗      █████╗ ████████╗██╗ ██████╗ ███╗   ██╗███████╗██╗  ██╗██╗██████╗ 
//  ██╔════╝██║     ██╔══██╗██╔════╝██╔════╝    ██╔══██╗██╔════╝██║     ██╔══██╗╚══██╔══╝██║██╔═══██╗████╗  ██║██╔════╝██║  ██║██║██╔══██╗
//  ██║     ██║     ███████║███████╗███████╗    ██████╔╝█████╗  ██║     ███████║   ██║   ██║██║   ██║██╔██╗ ██║███████╗███████║██║██████╔╝
//  ██║     ██║     ██╔══██║╚════██║╚════██║    ██╔══██╗██╔══╝  ██║     ██╔══██║   ██║   ██║██║   ██║██║╚██╗██║╚════██║██╔══██║██║██╔═══╝ 
//  ╚██████╗███████╗██║  ██║███████║███████║    ██║  ██║███████╗███████╗██║  ██║   ██║   ██║╚██████╔╝██║ ╚████║███████║██║  ██║██║██║     
//   ╚═════╝╚══════╝╚═╝  ╚═╝╚══════╝╚══════╝    ╚═╝  ╚═╝╚══════╝╚══════╝╚═╝  ╚═╝   ╚═╝   ╚═╝ ╚═════╝ ╚═╝  ╚═══╝╚══════╝╚═╝  ╚═╝╚═╝╚═╝     
//  ███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗
//  ╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝

public class xsRelationship {
	public xsRelationship( Schema.ChildRelationship soChildRelationship ) {
		this.soChildRelationship				= soChildRelationship;
	}
	private Schema.ChildRelationship			soChildRelationship			{ get; set; }
	public  String								childObjectName 			{ get { return this.soChildRelationship.getChildSObject().getDescribe().getName(); } }
	public  xsObject							childObject 				{ get { return xs.org.get( this.childObjectName ); } }
	public  String								field						{ get { return this.soChildRelationship.getField().getDescribe().getName(); } }
	public  String								relationshipName			{ get { return this.soChildRelationship.getRelationshipName(); } }
	public  Boolean								isCascadeDelete				{ get { return this.soChildRelationship.isCascadeDelete(); } }
	public  Boolean								isDeprecatedAndHidden		{ get { return this.soChildRelationship.isDeprecatedAndHidden(); } }
	public  Boolean								isRestrictedDelete			{ get { return this.soChildRelationship.isRestrictedDelete(); } }
	
}


//  ███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗
//  ╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝
//   ██████╗██╗      █████╗ ███████╗███████╗     ██████╗ ██████╗  ██████╗ 
//  ██╔════╝██║     ██╔══██╗██╔════╝██╔════╝    ██╔═══██╗██╔══██╗██╔════╝ 
//  ██║     ██║     ███████║███████╗███████╗    ██║   ██║██████╔╝██║  ███╗
//  ██║     ██║     ██╔══██║╚════██║╚════██║    ██║   ██║██╔══██╗██║   ██║
//  ╚██████╗███████╗██║  ██║███████║███████║    ╚██████╔╝██║  ██║╚██████╔╝
//   ╚═════╝╚══════╝╚═╝  ╚═╝╚══════╝╚══════╝     ╚═════╝ ╚═╝  ╚═╝ ╚═════╝ 
//  ███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗
//  ╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝

public class xsOrg {
	public Map<String,xsObject> 					objects				= new Map<String,xsObject>();
	public Map<Id,RecordType>						recordTypes			= null; //new Map<Id,RecordType>();
	public Organization								info        		= null;
	
	
	public void getObjects() { // this method caches ALL objects without field describes
		for(String name : this.getObjectNames()) {
			if(!this.objects.containsKey(name)) { 
				xsObject xso 	= new xsObject();
				xso.name 		= name;
				//xso.soResult 	= Schema.getGlobalDescribe().get(name.toLowerCase()).getDescribe();
				xso.soResult 	= gds.get(name.toLowerCase()).getDescribe();
				name 			= xso.soResult.getName(); // 2014-08-22: why this is done? can't remember anymore...
				this.objects.put(name,xso);
			}
		}
	}	

	public String jsonObjects(String objects) {
		Map<String,String>		jsonFieldsByObjects						= new Map<String,String>{};
		String[] 				objectNames								= new String[]{};  
		objectNames 													= xt.explode(',',objects);	
		for(String objectName : objectNames ) {
			if(xs.org.getObjectNames().contains( objectName )) {
				jsonFieldsByObjects.put( objectName						, xs.org.get(objectName).jsonFields() );
			}
		}
		return system.JSON.serializePretty( jsonFieldsByObjects );
	}


	public xsObject get(String name) {
		if(name==null) return null;


		// compatibiity checks 2019-06-17, heim
		xs.ApiVersionContext 	ApiVersionContext	= null;				 
		if( xs.checkFieldAccessInVersion!=null ) try {
			ApiVersionContext 						= (xs.ApiVersionContext) xs.newObject('xs'+checkFieldAccessInVersion);
		} catch(Exception e) {
			if(xs.checkFieldAccessWarningSent==false) {
				xt.logMail('xs.ApiVersionContext v'+xs.checkFieldAccessInVersion + ' compatibiity class not available.',''
					+'Please create a version specific compatibiity class.'
				);
				xs.checkFieldAccessWarningSent		= true;
			}	
		}



		// if(name.endsWith('__c')  && !name.startsWith( xs.getOrgNamespacePrefixDelimited() ) ) { // if its a custom object and NOT already prefixed
		if(name.endsWith('__c')  && name.countMatches('__')==1 ) { // if its a custom object and NOT already prefixed
			name = xs.getOrgNamespacePrefixDelimited() + name;
		}
		
	 // first: search if object exists at all an correct propper case in name by copying the name from dictionary.
		Boolean objectExists = false;
		for(String objectName : this.getObjectNames()) {
			if( objectName.toLowerCase() == name.toLowerCase() ) {
				name = objectName;
				objectExists = true;
			}
		}
		if(!objectExists) return null;
	 // then, query the object for fields
		xsObject result;
		if(!this.objects.containsKey(name) || this.objects.get(name).fields.size()==0 ) { //if we have no chache or if we have something ( by getObjects() ), but didn't cached the fields   //DO NOT://.toLowerCase()
			xsObject xso 	= new xsObject();
			xso.name 		= name;//.toLowerCase();
			// 2014-09-04: the following is a wast of perfomance !!
				// xso.soResult 	= Schema.getGlobalDescribe().get(name.toLowerCase()).getDescribe();
				// xso.soFields 	= Schema.getGlobalDescribe().get(name.toLowerCase()).getDescribe().fields.getMap();
			xso.soResult 	= gds.get(name.toLowerCase()).getDescribe();
			xso.soFields 	= gds.get(name.toLowerCase()).getDescribe().fields.getMap();
			// xt.log(xhelper.get(name) == null);
			// xt.log(gds.get(name.toLowerCase()) == null);
			for(string fieldName : xso.soFields.keySet()) {
				xsField xsf 						= new xsField();
				xsf.name							= fieldName;
				xsf.soResult						= xso.soFields.get(fieldName).getDescribe();
				try {
					xsf.name						= xsf.soResult.getName();
				} catch(Exception e) {}
				try {
					xsf.soReferenceTo 				= xsf.soResult.getReferenceTo().get(0); 						// caution: this will store only one type for polymorphic relations (e.g. owner on custom objects)
					//integer referenceCount			= xsf.soResult.getReferenceTo().size();	
					xsf.referenceType				= string.valueof(xsf.soReferenceTo.getDescribe().getName()); 	// TRY case-sensitive result
					if( (xsf.soResult.getReferenceTo().size() > 1) || fieldName=='OwnerId') {  						// 2014-08-22 : http://salesforce.stackexchange.com/questions/47467/owner-custom-fields-and-some-standard-fields-are-not-accessible-in-relations/47487#47487
						xsf.referenceType 			= 'Name';														// 2014-08-22 : needs verification
						String[] prt 				= new string[]{};
						for(Schema.SObjectType rt :  xsf.soResult.getReferenceTo()) { prt.add(rt.getDescribe().getName()); }
						xsf.polymorphicReferenceTypes = prt;
					}
				} catch(Exception e) {}
				xsf.type							= (xsf.soResult.getType()+'').toLowerCase();
				if( true 
					&& xsf.soResult.getType()+'' 	!= 'LOCATION' 								// lightning components bugs https://salesforce.stackexchange.com/questions/189172/lightning-components-why-geolocation-fields-in-soql-lead-to-an-internal-server
					&& xsf.soResult.getType()+'' 	!= 'ADDRESS' 								// random bugs in Spring14
					&& fieldName 					!= 'lastvieweddate' 						// random bugs in Spring14
					&& fieldName 					!= 'LastReferencedDate'						// random bugs in v35 on Winter'16 - happens on CustomObjects (Noventiz: AccountStatus__c)
					&& fieldName 					!= 'digestfrequency' 						// for orgs with chatter deactivated
					&& fieldName 					!= 'smallphotourl' 							// for orgs with chatter deactivated
					&& fieldName 					!= 'fullphotourl' 							// for orgs with chatter deactivated
					&& fieldName 					!= 'defaultgroupnotificationfrequency' 		// for orgs with chatter deactivated
					&& fieldName 					!= 'aboutme' 								// for orgs with chatter deactivated
					// && !xhelper.get(name).contains(fieldName)
					&& !(xso.name == 'Organization' && ( false					
						|| fieldName				== 'TimeZoneSidKey'							// deprecated on v52
					)) 								
					&& !(xso.name == 'Account' && ( false
						|| fieldName				== 'ChannelProgramLevelName'				// deprecated on v52
						|| fieldName				== 'ChannelProgramName'						// deprecated on v52
						|| fieldName				== 'BillingGeocodeAccuracy'					// sometimes issues in v35 on v36-orgs
						|| fieldName				== 'ShippingGeocodeAccuracy'				// sometimes issues in v35 on v36-orgs
						|| fieldName				== 'PhotoUrl'								// sometimes issues in v35 - happens on Account (Noventiz)
						|| fieldName				== 'OperatingHoursId'						// hotfix (2024-01-04)
					)) 								
					&& !(xso.name == 'Opportunity' && ( false
						|| fieldName				== 'HasOpenActivity'						// sometimes issues in v35 on v36-orgs
						|| fieldName				== 'HasOverdueTask'							// sometimes issues in v35 on v36-orgs
						|| fieldName				== 'IqScore'								// (2018-05-09) Compatibility to v36
						|| fieldName				== 'ContractId'								// (2019-05-27) Compatibility to v46
					)) 								
					&& !(xso.name == 'User' && ( false
						|| fieldName				== 'NumberOfFailedLogins'					// deprecated on v52
						|| fieldName				== 'GeocodeAccuracy'						// sometimes issues in v35 on v36-orgs
						|| fieldName				== 'IsBadged'								// sometimes issues in v35 on v36-orgs
						|| fieldName				== 'BadgeText'								// issues on dev19 (2016-03-13)
						|| fieldName				== 'BannerPhotoUrl'							// issues on dev19 (2016-03-13)
						|| fieldName				== 'IsProfilePhotoActive'					// issues on dev19 (2016-03-13)
						|| fieldName				== 'LastPasswordChangeDate'					// issues on GerhardBraun-LIVE (2017-10-25)
						|| fieldName				== 'IsExtIndicatorVisible'					// (2018-05-01) Compatibility to v36
						|| fieldName				== 'MediumPhotoUrl'							// (2018-05-01) Compatibility to v36
						|| fieldName				== 'SmallBannerPhotoUrl'					// (2018-05-01) Compatibility to v36
						|| fieldName				== 'MediumBannerPhotoUrl'					// (2018-05-01) Compatibility to v36
						|| fieldName				== 'OutOfOfficeMessage'						// (2018-05-09) Compatibility to v36
						|| fieldName				== 'IndividualId'							// v45
						|| fieldName				== 'NumberOfFailedLogins'					// (2021-08-25) Compatibility to v52 - schroeder
					)) 								
					&& !(xso.name == 'Contact' && ( false
						|| fieldName				== 'MailingGeocodeAccuracy'					// issue on elastify-LIVE-org
						|| fieldName				== 'OtherGeocodeAccuracy'					// sometimes issues in v35 on v36-orgs
						|| fieldName				== 'IndividualId'							// new field in v42 causing issues in v40 classes using a v42 xs.cls
					)) 								
					&& !(xso.name == 'ContentVersion' && ( false
						|| fieldName				== 'ContentBodyId'							// (2018-05-01) Compatibility to v36
						|| fieldName				== 'IsAssetEnabled'							// (2018-05-01) Compatibility to v36
						|| fieldName				== 'SharingPrivacy'							// (2018-05-01) Compatibility to v36
					)) 								
					&& !(xso.name == 'Asset' && ( false
						|| fieldName				== 'ProductCode'							// (2018-05-09) Compatibility to v36
						|| fieldName				== 'StockKeepingUnit'						// (2018-05-09) Compatibility to v36
						|| fieldName				== 'IsInternal'								// (2018-05-09) Compatibility to v36
						|| fieldName				== 'AssetServicedById'						// (2018-05-09) Compatibility to v36
						|| fieldName				== 'AssetProvidedById'						// (2018-05-09) Compatibility to v36
					))
					&& !(xso.name == 'Product2' && ( false
						// || fieldName				== 'ExternalDataSourceId'					// (2019-05-06) Compatibility to v36
						// || fieldName				== 'ExternalId'								// (2019-05-06) Compatibility to v36
						// || fieldName				== 'DisplayUrl'								// (2019-05-06) Compatibility to v36
						// || fieldName				== 'QuantityUnitOfMeasure'					// (2019-05-06) Compatibility to v36
						// || fieldName				== 'StockKeepingUnit'						// (2019-05-06) Compatibility to v36
					))
					
					// && ( !(xs.isFieldReadable) || !(isFieldReadable( name , fieldName )) ) 	// 2019-06-17, heim: this can never work, since the check is executed in the same version as xs.soql and NOT in the version of the using class !!!! 
					
					&& ( !(xs.checkFieldAccessInVersion!=null && ApiVersionContext!=null) || ( ApiVersionContext.isFieldReadable( name , fieldName )) ) 	// 2019-06-17, heim
		
				) {
					xso.fields.put(xsf.name,xsf);
				}
			}
			name 			= xso.soResult.getName(); // 2014-08-22: why this is done? can't remember anymore...
			this.objects.put(name,xso);
			result = xso;
		} else {
			result = this.objects.get(name);
		}
		return result;
	}


	public String[] getObjectNames() {
// getObjectNameCalls++;
// xt.log(getObjectNameCalls);
		if(orgObjectNames==null) {
			orgObjectNames = new String[]{};
			for(String objectName : xt.toListSorted(gds.keyset()) ) {
				orgObjectNames.add( gds.get(objectName)+'' );
				// if(Test.isRunningTest()) break;
			}
		}
		return orgObjectNames;
	}

	public Map<String,String> getObjectLabels() {
		Map<String,String> result = new Map<String,String>();
		for(String objectName : this.getObjectNames() ) {
			DescribeSObjectResult soResult = gds.get(objectName.toLowerCase()).getDescribe();
			result.put(objectName,soResult.getLabel());
			// if(Test.isRunningTest()) break;
		}
		return result;
	}
	
	public Map<String,String> getPrefixes() {
		//Schema.SObjectType result;
		Map<String, Schema.SObjectType> gd = Schema.getGlobalDescribe();
		String prefix;
		Map<String, String> prefixMap = new Map<String, String>();
		for(Schema.SObjectType ot : gd.values()) {
			prefix = ot.getDescribe().getKeyPrefix();
			if(prefix != null) { prefixMap.put(prefix, ot.getDescribe().getName()); }
			// if(Test.isRunningTest()) break;
		}
		return prefixMap;
	}
	

	
}




//  ███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗
//  ╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝
//  ██╗   ██╗███████╗███████╗██████╗         ██╗        ██████╗ ██████╗  ██████╗ ███████╗██╗██╗     ███████╗
//  ██║   ██║██╔════╝██╔════╝██╔══██╗        ██║        ██╔══██╗██╔══██╗██╔═══██╗██╔════╝██║██║     ██╔════╝
//  ██║   ██║███████╗█████╗  ██████╔╝    ██████████╗    ██████╔╝██████╔╝██║   ██║█████╗  ██║██║     █████╗  
//  ██║   ██║╚════██║██╔══╝  ██╔══██╗    ╚═══██════╝    ██╔═══╝ ██╔══██╗██║   ██║██╔══╝  ██║██║     ██╔══╝  
//  ╚██████╔╝███████║███████╗██║  ██║        ██║        ██║     ██║  ██║╚██████╔╝██║     ██║███████╗███████╗
//   ╚═════╝ ╚══════╝╚══════╝╚═╝  ╚═╝        ╚═╝        ╚═╝     ╚═╝  ╚═╝ ╚═════╝ ╚═╝     ╚═╝╚══════╝╚══════╝
//  ███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗
//  ╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝
//_____________________________________________________________________________________________________________________________________________
//	user and profile functions 
//_____________________________________________________________________________________________________________________________________________

public static Profile getUserProfile() {
	return ( (List<Profile>) xs.query('select * from Profile where Id=\''+UserInfo.getProfileId()+'\' '))[0];
	//return [select Id, PermissionsModifyAllData, PermissionsApiEnabled from Profile where Id = :UserInfo.getProfileId() ][0];
}





//  ███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗
//  ╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝
//  ██╗      ██████╗  ██████╗         ██╗        ██████╗ ██╗   ██╗███╗   ███╗██████╗ 
//  ██║     ██╔═══██╗██╔════╝         ██║        ██╔══██╗██║   ██║████╗ ████║██╔══██╗
//  ██║     ██║   ██║██║  ███╗    ██████████╗    ██║  ██║██║   ██║██╔████╔██║██████╔╝
//  ██║     ██║   ██║██║   ██║    ╚═══██════╝    ██║  ██║██║   ██║██║╚██╔╝██║██╔═══╝ 
//  ███████╗╚██████╔╝╚██████╔╝        ██║        ██████╔╝╚██████╔╝██║ ╚═╝ ██║██║     
//  ╚══════╝ ╚═════╝  ╚═════╝         ╚═╝        ╚═════╝  ╚═════╝ ╚═╝     ╚═╝╚═╝     
//  ███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗
//  ╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝
//_____________________________________________________________________________________________________________________________________________
//	list functions 
//_____________________________________________________________________________________________________________________________________________
public static void dump() { xs.dump(''); }
public static void dump(String query) {
	// if(query==null || query=='') return;
	String objectName 		= query.substringBefore('.');
	String filter 			= query.substringAfter('.');
	String out				= '';
	
	if(!query.contains('.') && (query==null || query=='' || query.contains('*') ) ) {
		if(query==null || query=='' ) filter = '*'; else filter = query;
		
		String[] allObjects = xs.org.getObjectNames();
		allObjects.sort();
		String[] objects 	= new list<string>();
		filter = filter.replace('*','.*').toLowerCase();
		xt.log('Search objects with filter: '+filter);
		for(String obj : allObjects) {
			if( xr.build( '^'+filter+'$' , obj.toLowerCase() ).find() ) {
				// xsObject o = xs.org.get( obj );
				
				objects.add('' 
					+obj
					// + ((obj+'ß'  ).rightPad(55)+'ß').replace(' ','.').replace('ß',' ') + ''
		// 			// + ((f.type+'ß' ).rightPad(15)+'') .replace(' ','.').replace('ß',' ') + ''
		// 			// + (('ß'+f.length+'').leftPad(8))   .replace(' ','.').replace('ß',' ') + ' ... '
					// + o.label
				);
			}
		}
		out += ( '\n\n'+xt.implode('\n',objects ) +'\n\n');
	} else {
		if(!query.contains('.')) {
			objectName 			= query;
			filter 				= '*';
		}
		list<string> allFields	= null;
		try {
			allFields = xs.org.get( objectName ).getFieldNames();
		} catch(Exception e) {
			objectName = xs.getOrgNamespacePrefix()+'__'+objectName;
			allFields = xs.org.get( objectName ).getFieldNames();
		}
		allFields.sort();
		list<string> fields = new list<string>();
		filter = filter.replace('*','.*').toLowerCase();
		xt.log('Search fields on '+objectName+' with filter: '+filter);
		for(string field : allFields) {
			if( xr.build( '^'+filter+'$' , field.toLowerCase() ).find() ) {
				xsField f = xs.org.get( objectName ).get( field ); 
				fields.add('' 
					+ ((field+'ß'  ).rightPad(55)+'ß').replace(' ','.').replace('ß',' ') + ''
					+ ((f.type+'ß' ).rightPad(15)+'') .replace(' ','.').replace('ß',' ') + ''
					+ (('ß'+f.length+'').leftPad(8))   .replace(' ','.').replace('ß',' ') + ' ... '
					+ f.label
				);
			}
		}
		out +=( '\n\n'+xt.implode('\n',fields ) +'\n\n');
	}
	xt.log( out );
}






//  ███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗
//  ╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝
//   ██████╗ ██╗   ██╗███████╗██████╗ ██╗   ██╗
//  ██╔═══██╗██║   ██║██╔════╝██╔══██╗╚██╗ ██╔╝
//  ██║   ██║██║   ██║█████╗  ██████╔╝ ╚████╔╝ 
//  ██║▄▄ ██║██║   ██║██╔══╝  ██╔══██╗  ╚██╔╝  
//  ╚██████╔╝╚██████╔╝███████╗██║  ██║   ██║   
//   ╚══▀▀═╝  ╚═════╝ ╚══════╝╚═╝  ╚═╝   ╚═╝   
//  ███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗
//  ╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝
public static String selectAll(String ObjectName) { return soqlSelectAsterix(ObjectName); } 
public static String soqlSelectAsterix(String ObjectName) {
    ObjectName = getObjectNamespacePrefixedName(ObjectName); 	// added 2013-10-23 - make it work with and without prefix
    return ' ' + String.join( getFields(ObjectName),', ' ) + ' ';
}

// public static String selectAll(String ObjectName, Integer version) { return soqlSelectAsterix(ObjectName, version); } 
// public static String soqlSelectAsterix(String ObjectName, Integer version) {
//     ObjectName = getObjectNamespacePrefixedName(ObjectName); 	// added 2013-10-23 - make it work with and without prefix
//     // return ' ' + String.join( getFields(ObjectName, version),', ' ) + ' ';
//     return ' ' + String.join( getFields(ObjectName, version),', ' ) + ' ';
// }

public static String selectAll(String ObjectName, String ReferencePrefix) { return soqlSelectAsterix(ObjectName,ReferencePrefix); } 
public static String soqlSelectAsterix(String ObjectName, String ReferencePrefix) {
    ObjectName = getObjectNamespacePrefixedName(ObjectName);  	// added 2013-10-23 - make it work with and without prefix
	List<string> elements = new List<String>();
	for(string field : getFields(ObjectName) ) {
		elements.add( ReferencePrefix+'.'+field );
	}
	return ' ' + String.join( elements, ', ' )+' ';
}

// public static String selectAll(String ObjectName, String ReferencePrefix, Integer version) { return soqlSelectAsterix(ObjectName,ReferencePrefix); } 
// public static String soqlSelectAsterix(String ObjectName, String ReferencePrefix, Integer version) {
//     ObjectName = getObjectNamespacePrefixedName(ObjectName);  	// added 2013-10-23 - make it work with and without prefix
// 	List<string> elements = new List<String>();
// 	for(string field : getFields(ObjectName, version) ) {
// 		elements.add( ReferencePrefix+'.'+field );
// 	}
// 	return ' ' + String.join( elements, ', ' )+' ';
// }

public static String soqlSelectAsterix(String ObjectName, String ReferencePrefix, string[] excludeFields ) {
    string[] lowerCaseExcludeFields = new string[]{}; // force to lowercase
	for(String field : excludeFields) lowerCaseExcludeFields.add(field.toLowerCase());
	excludeFields = lowerCaseExcludeFields;

	ObjectName = getObjectNamespacePrefixedName(ObjectName);
	List<string> elements = new List<String>();
	for(string field : getFields(ObjectName) ) {
		if( ! xt.inList( excludeFields, field.toLowerCase() )) { // compare to lowercase
			elements.add( ReferencePrefix+'.'+field );
		}
	}
	return ' ' + String.join( elements, ', ' )+' ';
}

// public static String soqlSelectAsterix(String ObjectName, String ReferencePrefix, string[] excludeFields, Integer version ) {
//     string[] lowerCaseExcludeFields = new string[]{}; // force to lowercase
// 	for(String field : excludeFields) lowerCaseExcludeFields.add(field.toLowerCase());
// 	excludeFields = lowerCaseExcludeFields;

// 	ObjectName = getObjectNamespacePrefixedName(ObjectName);
// 	List<string> elements = new List<String>();
// 	for(string field : getFields(ObjectName, version) ) {
// 		if( ! xt.inList( excludeFields, field.toLowerCase() )) { // compare to lowercase
// 			elements.add( ReferencePrefix+'.'+field );
// 		}
// 	}
// 	return ' ' + String.join( elements, ', ' )+' ';
// }

// possible different signatures
// public static string queryCreateSoql(string soql) { // USAGE: select *.not(Name|Employees|ACustomField__c) from Account where ....
// 	return queryCreateSoqlInternal( new map<String,Object>{ 'soql' => soql } );
// }
// public static string queryCreateSoqlInternal(map<String,Object> params) { 
// 	string 		soql				= (string) 	params.get('soql');
// 	boolean		metadata			= (boolean)	params.get('metadata');	
public static String queryCreateSoql(string soql) { // USAGE: select *.not(Name|Employees|ACustomField__c) from Account where ....
	String 		objectBase			= null;
	String 		objectAlias			= '';
	String[] 	objectRefs			= new String[]{};
	String[] 	objectMods			= new String[]{};
	String[]	soqlTokens			= new String[]{};
	soql += ' ';
	xr r;
	r = xr.build('(?i)\\sfrom\\s+(\\w+)\\s+(\\w*)' // search for pattern like "from ENTITY ALIAS"
		, soql.replaceAll('\\(.*?\\)',''  )				// post 2016-04-10, ignore subqueries while searching for main entiy
		// , soql										// pre  2016-04-10
	); 
	while(r.find()) {
		objectBase = r.group(1);
		if(r.group(2)!=null) if( ! xt.inList(  new string[]{'where','with','group','having','order','limit','for','offset','update'} ,  r.group(2).toLowerCase()   )) {
			objectAlias = r.group(2);
		}
	}
	r = xr.build('\\s+([\\w\\.]*?)\\.??\\*(.*?)[\\s,]', soql ); // search for   .*
	while(r.find()) {
		String objectRef = r.group(1);
		if(objectRef != '' && objectRef != objectBase ) {
			if(!objectRef.startsWith(objectBase+'.')) objectRef = objectBase + '.' + objectRef;
		}
		if(objectRef == '') {
			objectRef = objectBase;
		}

		if(r.group(2)!='') { xt.log('mods:'+r.group(2)); }
		objectRefs.add( objectRef );
		objectMods.add( r.group(2) );
		soqlTokens.add( r.group(0) );

	}
	integer i = 0;
	for(String 		objectRef : objectRefs) {
//xt.log( objectRef );
		String 		selectSoql 			= '';
		String 		objectType 			= xs.getObjectType(objectRef);
		String 		referencePrefix 	= objectRef;
		String[] 	excludeFields		= new string[]{};
		if(objectAlias!='') {
			if(objectRef!=objectBase) {
				referencePrefix = objectAlias+'.' + objectRef.removeStart(objectBase+'.');
			} else {
				referencePrefix = objectAlias+'' + objectRef.removeStart(objectBase+'');
			}
		}
		r = xr.build('\\.not\\((.*?)\\)', objectMods.get(i) );
		while(r.find()) {
			excludeFields.addAll( xt.explode('|',r.group(1).toLowerCase() ) );
		}
//xt.log( '--- '+objectType + ' - '+referencePrefix + ' - '+excludeFields + ' - ' );
		selectSoql = xs.soqlSelectAsterix( objectType, referencePrefix, excludeFields );
		soql = soql.replace(
				soqlTokens.get(i),
				selectSoql + (soqlTokens.get(i).endsWith(',')?' , ':'')
		);
		i++;
	}
	return soql;
}

public static String queryCreateSoql(string soql, Integer version) { // USAGE: select *.not(Name|Employees|ACustomField__c) from Account where ....
	String 		objectBase			= null;
	String 		objectAlias			= '';
	String[] 	objectRefs			= new String[]{};
	String[] 	objectMods			= new String[]{};
	String[]	soqlTokens			= new String[]{};
	soql += ' ';
	xr r;
	r = xr.build('(?i)\\sfrom\\s+(\\w+)\\s+(\\w*)' // search for pattern like "from ENTITY ALIAS"
		, soql.replaceAll('\\(.*?\\)',''  )				// post 2016-04-10, ignore subqueries while searching for main entiy
		// , soql										// pre  2016-04-10
	); 
	while(r.find()) {
		objectBase = r.group(1);
		if(r.group(2)!=null) if( ! xt.inList(  new string[]{'where','with','group','having','order','limit','for','offset','update'} ,  r.group(2).toLowerCase()   )) {
			objectAlias = r.group(2);
		}
	}
	r = xr.build('\\s+([\\w\\.]*?)\\.??\\*(.*?)[\\s,]', soql ); // search for   .*
	while(r.find()) {
		String objectRef = r.group(1);
		if(objectRef != '' && objectRef != objectBase ) {
			if(!objectRef.startsWith(objectBase+'.')) objectRef = objectBase + '.' + objectRef;
		}
		if(objectRef == '') {
			objectRef = objectBase;
		}

		if(r.group(2)!='') { xt.log('mods:'+r.group(2)); }
		objectRefs.add( objectRef );
		objectMods.add( r.group(2) );
		soqlTokens.add( r.group(0) );

	}
	integer i = 0;
	for(String 		objectRef : objectRefs) {
//xt.log( objectRef );
		String 		selectSoql 			= '';
		String 		objectType 			= xs.getObjectType(objectRef);
		String 		referencePrefix 	= objectRef;
		String[] 	excludeFields		= new string[]{};
		if(objectAlias!='') {
			if(objectRef!=objectBase) {
				referencePrefix = objectAlias+'.' + objectRef.removeStart(objectBase+'.');
			} else {
				referencePrefix = objectAlias+'' + objectRef.removeStart(objectBase+'');
			}
		}
		r = xr.build('\\.not\\((.*?)\\)', objectMods.get(i) );
		while(r.find()) {
			excludeFields.addAll( xt.explode('|',r.group(1).toLowerCase() ) );
		}
//xt.log( '--- '+objectType + ' - '+referencePrefix + ' - '+excludeFields + ' - ' );
		// selectSoql = xs.soqlSelectAsterix( objectType, referencePrefix, excludeFields, version );
		selectSoql = xs.soqlSelectAsterix( objectType, referencePrefix, excludeFields );
		soql = soql.replace(
				soqlTokens.get(i),
				selectSoql + (soqlTokens.get(i).endsWith(',')?' , ':'')
		);
		i++;
	}
	return soql;
}

public static String soql(String soql) { return queryCreateSoql(soql); }

public static String soql(String soql, Integer version) { 
	if( version == null ) return soql(soql); 
	else {
		return queryCreateSoql(soql, version);
	}
}

public static sobject[] query(String soql) {
	soql = queryCreateSoql( soql );
	//try {
		return database.query( soql );
	//} catch(exception e) { return new sobject[]{}; }
}

public static String[] getChildRecordIds_BlackList_RelationshipNames = xt.denull(new String[]{ null 	// here comes a blacklist of stuff we do not want
	,'Histories','ActivityHistories', 'AttachedContentDocuments', 'AttachedContentNotes', 'Attachments', 'CombinedAttachments', 'ContactRequests', 'ContentDocumentLinks', 'DuplicateRecordItems', 'Emails', 'FeedSubscriptionsForEntity', 'Events', 'EventRelations', 'FinanceBalanceSnapshots', 'DestinationFinanceTransactions', 'FinanceTransactions', 'ParentFinanceTransactions', 'SourceFinanceTransactions', 'ParentEntities', 'NetworkUserHistoryRecentToRecord', 'Notes', 'NotesAndAttachments', 'OpenActivities', 'ProcessInstances', 'ProcessSteps', 'RecordActions', 'RecordActionHistories', 'Tasks', 'TaskRelations', 'TopicAssignments' // by custom objects
	,'OpportunityPartnersTo','ChildAccounts', 'AccountBrands', 'AccountContactRelations', 'AccountContactRoles', 'Feeds', 'AccountPartnersFrom', 'AccountPartnersTo', 'Shares', 'AccountTeamMembers', 'AlternativePaymentMethods', 'ProvidedAssets', 'ServicedAssets', 'AssociatedLocations', 'AuthorizationFormConsents', 'RelatedAuthorizationFormConsents', 'CardPaymentMethods', 'ChannelProgramMembers', 'CommSubscriptionConsents', 'ContactPointAddresses', 'ContactPointEmails', 'ContactPointPhones',  'CreditMemos', 'DelegatedAccounts', 'ManagedAccount', 'DigitalWallets', 'Employees', 'PartnersFrom', 'PartnersTo', 'PartnerFundAllocations', 'PartnerFundClaims', 'PartnerFundRequests', 'PartnerMarketingBudgets', 'PaymentAuthAdjustments', 'PaymentAuthorizations', 'PaymentLinesInvoice',  'RefundLinePayments', 'Users', 'RelatedObjects', 'ActionPlans', 'ContentDocumentContext', 'ProductFulfillmentLocations' // by account
	,'AccountPartners', 'OpportunityCompetitors', 'OpportunityContactRoles', 'OpportunityHistories', 'OpportunityPartnersFrom', 'Partners' // by Opportunity 
	,'QuoteDocuments' // by Quote
	,'AcceptedEventRelations', 'CaseContactRoles', 'ContractsSigned', 'ContractContactRoles', 'DeclinedEventRelations', 'EmailMessageRelations', 'EmailStatuses', 'EventWhoRelations', 'ListEmailIndividualRecipients', 'OutgoingEmailRelations', 'SOSSessions', 'TaskWhoRelations', 'UndecidedEventRelations', 'PersonRecord' // Contact
} );

// 2021-09-03, heim: improved version. But unfortunately very unreadable. Immune against:  this version is not stable because of a subquery limit: System.UnexpectedException: SOQL statements cannot query more than 20 different child types. 
public static Id[] getChildRecordIds(Id recordId, String[] ChildRelationshipNames) {	 
	Id[] 			results 					= new Id[]{}; 
	String 			recordObjectName 			= xs.getSObjectType(recordId);
	if(ChildRelationshipNames==null) {														// in case the list is null, we fetch everything except of blacklists. Caution: this only works for custom objects and some(!) standard objects
		ChildRelationshipNames 					= new List<String>( xs.org.get( recordObjectName ).getRelationships().keyset() );	
		ChildRelationshipNames 					= xt.listRemove( ChildRelationshipNames , getChildRecordIds_BlackList_RelationshipNames );
	}
	// xt.log('CRNs',ChildRelationshipNames);
	List<String[]> ChildRelationshipNamesBlocks = new List<String[]>(); 					// we can have a MAX of 20 subqueries. So we will create block of 20 Relationship-Names to be queried separatly as block of 20
	Integer 		count 						= 0;
	String[] ChildRelationshipNamesBlock 		= null;
	for(String ChildRelationshipName : ChildRelationshipNames) {
		if( math.mod( count , 20 ) == 0 ) {													// every 20th ChildRelationshipName we start a new block
			if(ChildRelationshipNamesBlock!=null) {
				ChildRelationshipNamesBlocks.add(ChildRelationshipNamesBlock);
			}
			ChildRelationshipNamesBlock 		= new String[]{};
		}
		ChildRelationshipNamesBlock.add( ChildRelationshipName );
		count++;
	}
	if(ChildRelationshipNamesBlock!=null && ChildRelationshipNamesBlock.size()>0) { 		// here we need to add the remainder of the last and incomplete 20-Block
		ChildRelationshipNamesBlocks.add( ChildRelationshipNamesBlock );
	}
	// xt.log('CRNB-Size',ChildRelationshipNamesBlocks.size());
	// xt.log('CRNBs',ChildRelationshipNamesBlocks);
	for(String[] CRNB : ChildRelationshipNamesBlocks ) { 									// now we execute n queries, each one for a block of 20 ChildRelationshipNames  
		SObject record = (xs.query(''  														// we use subqueries, because we do not know (easily) the lookup-field name pointing back to the parent
			+' select Id ,(select Id from '+ xt.implode('), (select Id from ', CRNB  ) +' ) '
			+' from '+ recordObjectName +' where Id =  \''+ recordId +'\' ' 
		))[0];	
		for(String ChildRelationshipName : CRNB) {
			for(SObject childRecord : record.getSObjects(ChildRelationshipName) ) {
				results.add(childRecord.Id);
			}
		}
	}
	// xl.dump() ;
	return results;	
}

// // 2021-09-03, heim CAUTiON: this version is not stable because of a subquery limit: System.UnexpectedException: SOQL statements cannot query more than 20 different child types. 
// // KEEP THIS!!!! because the better version above is UNREADABLE
// public static Id[] getChildRecordIds_Simpel(Id recordId, String[] ChildRelationshipNames) { 
// 	Id[] 			results 					= new Id[]{}; 
// 	String 			recordObjectName 			= xs.getSObjectType(recordId);
// 	if(ChildRelationshipNames==null) {														// in case the list is null, we fetch everything except of blacklists. Caution: this only works for custom objects and some(!) standard objects
// 		ChildRelationshipNames 					= new List<String>( xs.org.get( recordObjectName ).getRelationships().keyset() );	
// 		ChildRelationshipNames 					= xt.listRemove( ChildRelationshipNames , getChildRecordIds_BlackList_RelationshipNames );
// 	}
// 	SObject record = (xs.query('' 															// we use subqueries, because we do not know (easily) the lookup-field name pointing back to the parent
// 		+' select Id ,(select Id from '+ xt.implode('), (select Id from ',  ChildRelationshipNames) +' ) '
// 		+' from '+ recordObjectName +' where Id =  \''+ recordId +'\' ' 
// 	))[0];	
// 	for(String ChildRelationshipName : ChildRelationshipNames) {
// 		for(SObject childRecord : record.getSObjects(ChildRelationshipName) ) {
// 			results.add(childRecord.Id);
// 		}
// 	}
// 	return results;	
// }



//  ███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗
//  ╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝
//  ███╗   ██╗ █████╗ ███╗   ███╗███████╗███████╗██████╗  █████╗  ██████╗███████╗
//  ████╗  ██║██╔══██╗████╗ ████║██╔════╝██╔════╝██╔══██╗██╔══██╗██╔════╝██╔════╝
//  ██╔██╗ ██║███████║██╔████╔██║█████╗  ███████╗██████╔╝███████║██║     █████╗  
//  ██║╚██╗██║██╔══██║██║╚██╔╝██║██╔══╝  ╚════██║██╔═══╝ ██╔══██║██║     ██╔══╝  
//  ██║ ╚████║██║  ██║██║ ╚═╝ ██║███████╗███████║██║     ██║  ██║╚██████╗███████╗
//  ╚═╝  ╚═══╝╚═╝  ╚═╝╚═╝     ╚═╝╚══════╝╚══════╝╚═╝     ╚═╝  ╚═╝ ╚═════╝╚══════╝
//  ███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗
//  ╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝

//_____________________________________________________________________________________________________________________________________________
// ORG NAMESPACE

	// DOES NOT WORK! Used from within an installed managed package, you get only the Package-Prefix, but not the Org-Prefix
	// public static string getOrgNamespacePrefix_NOT_WORKING() {
	// 	String result = new PageReference('/apex/').getUrl();
	// 	return result.substringBefore('__').substringAfterLast('/');    	
	// }
	
	public static String getOrgNamespacePrefixDelimited() {
		String result = xs.getOrgNamespacePrefix();
		if(result!='') result +='__';
		return result;
	}
	
	public static String getOrgNamespacePrefix() {
		try {
			if( xs.org.info.get('NamespacePrefix') != null ) {
				return (String)xs.org.info.get('NamespacePrefix');
			} else {
				return '';
			}
		} catch(Exception e) {
			return null;
			// return getOrgNamespacePrefixPreV36();
		}	
	}
	
	// pre v36-Version
	// will try to figure out the providing nsp of dev-orgs. Works only for user wich access to setup (/0A2)
	// this should be changed after spring'16 release : http://salesforce.stackexchange.com/questions/83171/how-to-get-the-de-orgs-namespaceprefix-not-the-namespaceprefix-from-the-scope
	// public static string getOrgNamespacePrefixPreV36() {
	// 	string result = '';
	// 	string[] tds = new string[]{}; 
	// 	PageReference p = new PageReference('/0A2');
	//     String html = '';
	//     if(!Test.isRunningTest()) { html = p.getContent().toString(); }
	//     html = html.replace('\r','');html = html.replace('\n','');
	//     xr r = new xr ('<td class="summaryYes">(.*?)</td>',  html  );
	//     // there are 0 to 3 matches, BUT only if there are exactly 3 matches, the third one is the namespace! 
	//     while(r.find()) {
	//         tds.add(r.group(1));
	//     }
	//     if(tds.size()==3) result=tds.get(2);
	//     return result;    
	// }
	
	/*
	// 2016-09-13, heim: this code fails on new production orgs 
	// error is: The name can only contain underscores and alphanumeric characters. It must begin with a letter and be unique, and must not include spaces, end with an underscore, or contain two consecutive underscores.
	public static string getPackageNamespacePrefix() {
		// try {
			String result = new PageReference('/apex/').getUrl();
			return result.substringBefore('__').substringAfterLast('/');    	
		// } catch(Exception e) {
			// return '';
		// }
	}
	*/
	
	public static String addOrgNamespacePrefix(String name) {
		String result 						= name;
		String orgNsp						= xs.getOrgNamespacePrefix();
		if(orgNsp !='') {
			if(name.endsWith('__c') && name.countMatches('__')==1 ) {
				result = orgNsp + '__' + name; 
			}
			if(name.startsWith('__')) {
				result = name.substringAfter('__');
			}
		}
		return result;
	}

	public static String removeOrgNamespacePrefix(string ObjName) {
		if( ObjName.startsWith( xs.getOrgNamespacePrefix()+'__' ) ) { 
			ObjName = ObjName.substringAfter('__');
		}
		return ObjName;
	}



//_____________________________________________________________________________________________________________________________________________
// PACKAGE NAMESPACE

	public static String getPackageNamespacePrefix() { // http://salesforce.stackexchange.com/questions/78742/apex-getting-namespace-prefix
	    String namespacePrefix;
	    String[] classNameParts = String.valueOf(xs.class).split('\\.', 2);
	    if(classNameParts.size() > 1) {
	        Type classType = Type.forName(classNameParts[0], classNameParts[1]);
	        if(classType == xs.class) {
	            namespacePrefix = classNameParts[0];
	        } else {
	            namespacePrefix = '';
	        }
	    } else {
	        //If there is only one part, the class has no namespace
	        namespacePrefix = '';
	    }
	    return namespacePrefix; 
	}
	
	
	public static String addPackageNamespacePrefix(String name) {
		String result = name;
		if(xs.pack.namespacePrefix !='') {
			if(name.endsWith('__c') && name.countMatches('__')==1 ) {
				result = xs.pack.namespacePrefix + '__' + name; 
			}
			if(name.startsWith('__')) {
				result = name.substringAfter('__');
			}
		}
		return result;
	}

	public static String getObjectNamespacePrefix(String ObjName) {												// 2016-04-01, sequence changed: first prefixed, later unprefixed. Reason: in Managed Packages, the package objects will mask (override) the local objects, so the prefixed version will trump the unprefixed.
	 	ObjName = addPackageNamespacePrefix(ObjName);
		try {																									
	    	return gds.get( ObjName ).getDescribe().getName().replace( removeNamespacePrefix(ObjName) ,'').replace('__',''); // first, try it prefixed
	    } catch(exception e) {																					
	    	return gds.get(  removeNamespacePrefix(ObjName) ).getDescribe().getName().replace(  removeNamespacePrefix(ObjName) ,'').replace('__',''); // later, try it unprefixed
	    }
	}
	// public static string getObjectNamespacePrefix(String ObjName) {											// 2014-09-02: old version
	//     ObjName = removeNamespacePrefix(ObjName); // in case its prefixed already, unprefix it!
	//     return gds.get( ObjName ).getDescribe().getName().replace( ObjName ,'').replace('__','');
	// }

	public static String getObjectNamespacePrefixedName(String ObjName) {										// 2016-04-01, sequence changed: first prefixed, later unprefixed. Reason: in Managed Packages, the package objects will mask (override) the local objects, so the prefixed version will trump the unprefixed.
	 	ObjName = addPackageNamespacePrefix(ObjName);
	 	try {
			return gds.get( ObjName ).getDescribe().getName();													// first, try it prefixed
		} catch(exception e) {
			return gds.get( removeNamespacePrefix(ObjName) ).getDescribe().getName();							// later, try it unprefixed
		}
	}
	// public static string getObjectNamespacePrefixedName(String ObjName) {									// 2014-09-02: old version
	//     ObjName = removeNamespacePrefix(ObjName); // in case its prefixed already, unprefix it!
	// 	return gds.get( ObjName ).getDescribe().getName();
	// }

	
//_____________________________________________________________________________________________________________________________________________
// GENERAL NAMESPACE (works with ORG and PACKAGE)
	
	public static String removeNamespacePrefix(string ObjName) {
		if( ObjName.indexOf('__')>=0 && ObjName.indexOf('__') != ObjName.lastIndexOf('__') ) { // out of "prefix__test__c" get only "test__c"
			ObjName = ObjName.substringAfter('__');
		}
		return ObjName;
	}

	
	

//  ███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗
//  ╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝
//  ██████╗  █████╗  ██████╗██╗  ██╗ █████╗  ██████╗ ███████╗
//  ██╔══██╗██╔══██╗██╔════╝██║ ██╔╝██╔══██╗██╔════╝ ██╔════╝
//  ██████╔╝███████║██║     █████╔╝ ███████║██║  ███╗█████╗  
//  ██╔═══╝ ██╔══██║██║     ██╔═██╗ ██╔══██║██║   ██║██╔══╝  
//  ██║     ██║  ██║╚██████╗██║  ██╗██║  ██║╚██████╔╝███████╗
//  ╚═╝     ╚═╝  ╚═╝ ╚═════╝╚═╝  ╚═╝╚═╝  ╚═╝ ╚═════╝ ╚══════╝
//  ███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗
//  ╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝
//_____________________________________________________________________________________________________________________________________________
//	package functions 
//_____________________________________________________________________________________________________________________________________________

public class InstalledPackage {
	public String 					name;
	public String 					namespace;
	public String 					version;
	public String					publisher;
	public String					installDate;
}

public static Map<String,InstalledPackage> getInstalledPackages() {
	Map<String,InstalledPackage> 	results 	= new Map<String,InstalledPackage>();
	String[] 						tables 		= new string[]{}; 
	String[] 						tds 		= new string[]{}; 
	PageReference 					p 			= new PageReference('/0A3');
    String 							html 		= '';
    if(!Test.isRunningTest()) { 
    // if(false) {
    	html = p.getContent().toString(); 
    } else {
    	html = '' // just a fake mokup to satisfy tests...
    		+'<table class="list" style=""> '
    			+'<tr>'
    				+'<th><img src=""></th>'
    				+'<td class="dataCell" style="">1</td>'
    				+'<td class="dataCell" style="">1</td>'
    				+'<td class="dataCell" style="">1</td>'
    				+'<td class="dataCell" style="">1</td>'
    			+'</tr>'
    		+'</table>'
    	;	
    }
    html = html.replace('\r','');html = html.replace('\n','');
    xr r;
    r = new xr (''
    	+'<table class="list".*?>'
    		+'(.*?)'
    	+'</table>'
    ,html);
    while(r.find()) {
    	tables.add(r.group(1));
    }
    
	String table = tables.size()>0 ? tables[0] : null; 

	if(table != null) {
		r = new xr (''
			+'<tr.*?id.*?>'
				+'.*?'
			+'</tr>'
		,table );
		
		
		while(r.find()) {
			if( r.group(0).contains('id="null_description"') ) {
				table = table.replace(r.group(0), '');
			}
			
			if( !r.group(0).contains('Managed') ) {
				table = table.replace(r.group(0), '');
			}
		}
	}

	if(table != null) {
	    r = new xr (''
	    	+'<tr.*?>'
	    		+'<th.*?class=".*?dataCell.*?"><a.*?>(.*?)</a></th>'
	    		+'<td.*?class=".*?dataCell.*?">(.*?)</td>'
	    		+'<td.*?class=".*?dataCell.*?">(.*?)</td>'
	    		+'<td.*?class=".*?dataCell.*?">(.*?)</td>'
	    		+'<td.*?class=".*?dataCell.*?">(.*?)</td>'
	    		+'.*?'
	    	+'</tr>'
	    ,table );
	    while(r.find()) {
			InstalledPackage ip = new InstalledPackage();
			ip.name					= r.group(1);
			ip.publisher			= r.group(2).unescapeHtml4();
			ip.version				= r.group(3);
			ip.namespace			= r.group(4);
			ip.installDate			= r.group(5);
	    	results.put(ip.namespace,ip);
	    }
	}

    return results;    
}


//  ███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗
//  ╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝
//   ██████╗██████╗ ███████╗ █████╗ ████████╗███████╗
//  ██╔════╝██╔══██╗██╔════╝██╔══██╗╚══██╔══╝██╔════╝
//  ██║     ██████╔╝█████╗  ███████║   ██║   █████╗  
//  ██║     ██╔══██╗██╔══╝  ██╔══██║   ██║   ██╔══╝  
//  ╚██████╗██║  ██║███████╗██║  ██║   ██║   ███████╗
//   ╚═════╝╚═╝  ╚═╝╚══════╝╚═╝  ╚═╝   ╚═╝   ╚══════╝
//  ███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗
//  ╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝
//_____________________________________________________________________________________________________________________________________________
//	create objects 
//_____________________________________________________________________________________________________________________________________________

public static Object newObject(String objectName) {
	return Type.forName(objectName).newInstance();
}

public static SObject newSObject(String objectName) {
	return (SObject) Type.forName(objectName).newInstance();
}

public static SObject newSObject(String objectName, Map<String,Object> fields ) {
	SObject o = newSObject(objectName);
	for( String fieldName : fields.keyset() ) {
		try { 
			o.put( fieldName , fields.get(fieldName) );
		} catch(Exception e){ }
	}
	return o;
}


//  ███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗
//  ╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝
//  ████████╗███████╗███████╗████████╗
//  ╚══██╔══╝██╔════╝██╔════╝╚══██╔══╝
//     ██║   █████╗  ███████╗   ██║   
//     ██║   ██╔══╝  ╚════██║   ██║   
//     ██║   ███████╗███████║   ██║   
//     ╚═╝   ╚══════╝╚══════╝   ╚═╝   
//  ███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗
//  ╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝

public static SObject SObjectTest(String name) { return SObjectTest(name, null); }

public static SObject SObjectTest(String name, Map<String,Object> fields) { fields = xt.initParams(fields);
	Map<String,Object> defaultFields = new Map<String,Object>{null=>null
	  ,'Name' => 'test'  
	};
	defaultFields.putAll( fields );
	fields = xt.denull( defaultFields );
	SObject o = null;
	xt.log('xt.SObjectTest : testing \u25B6'+name+'\u25C0',null);
	try { 
		o = xs.newSObject( name );
		String[] fieldLog = new String[]{};
		for( String fieldName : fields.keyset() ) {
			try { 
				o.put( fieldName , fields.get(fieldName) );
				fieldLog.add('set \u25B6'+fieldName+'\u25C0 = '+fields.get(fieldName)); 
			} catch(Exception e){ 
				fieldLog.add('ignored \u25B6'+fieldName+'\u25C0 because ' + xt.textLineIndent( xt.serializeAny(e)) ); 
			}
		}
		xt.log('xt.SObjectTest : fields',xt.implode('\n',fieldLog));
		upsert o; 
		xt.log('xt.SObjectTest : \u25B6'+name +'\u25C0 [CREATED]', o); 
	} catch(Exception e){
		xt.err('xt.SObjectTest : \u25B6'+name +'\u25C0 [FAILED]', e);
	}
	return o;
}



//  ███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗
//  ╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝
//  ███████╗ ██████╗██╗  ██╗███████╗███╗   ███╗ █████╗         ██╗        ████████╗██╗   ██╗██████╗ ███████╗
//  ██╔════╝██╔════╝██║  ██║██╔════╝████╗ ████║██╔══██╗        ██║        ╚══██╔══╝╚██╗ ██╔╝██╔══██╗██╔════╝
//  ███████╗██║     ███████║█████╗  ██╔████╔██║███████║    ██████████╗       ██║    ╚████╔╝ ██████╔╝█████╗  
//  ╚════██║██║     ██╔══██║██╔══╝  ██║╚██╔╝██║██╔══██║    ╚═══██════╝       ██║     ╚██╔╝  ██╔═══╝ ██╔══╝  
//  ███████║╚██████╗██║  ██║███████╗██║ ╚═╝ ██║██║  ██║        ██║           ██║      ██║   ██║     ███████╗
//  ╚══════╝ ╚═════╝╚═╝  ╚═╝╚══════╝╚═╝     ╚═╝╚═╝  ╚═╝        ╚═╝           ╚═╝      ╚═╝   ╚═╝     ╚══════╝
//  ███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗
//  ╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝
//_____________________________________________________________________________________________________________________________________________
//	schema functions 
//_____________________________________________________________________________________________________________________________________________


public static String[] SObjects() { return xs.org.getObjectNames(); }


public static Boolean SObjectExists(String name) {
	if(name==null) return false;
	if(name.endsWith('__c')  && !name.startsWith( xs.getOrgNamespacePrefixDelimited() ) ) { // if its a custom object and NOT already prefixed
		name = xs.getOrgNamespacePrefixDelimited() + name;
	}
 // search if object exists at all and correct propper case in name by copying the name from dictionary.
	Boolean objectExists = false;
	for(string objectName : org.getObjectNames()) {
		if( objectName.toLowerCase() == name.toLowerCase() ) {
			name = objectName;
			objectExists = true;
		}
	}
	return objectExists;
}

public static Boolean ObjectExists(String name) {
	Boolean result = false;
	try {
		xs.newObject( name );
		result = true;
	} catch(Exception e){}
	return result;
}

public static String getObjectKeyPrefix(String ObjName) {
	return gds.get( ObjName ).getDescribe().getKeyPrefix();
}



public interface ApiVersionContext { 
	// 2019-06-17, heim: 
	// created to overcome the limitations of isFieldReadable(String objectName, String fieldName)
	Boolean isFieldReadable(String objectName, String fieldName);
}	

public static Boolean isFieldReadable(String objectName, String fieldName) { 
	// 2019-06-17, heim: 
	// CAUTiON:
	// this can NEVER work to exclude inaccessible field in database.query() outside this class, since the check 
	// is executed in the same version as xs.soql and NOT in the version of the outside class !!!! 
	try {
		SObject 	so 					= xs.newSObject(objectName);
		Object 		o 					= so.get(fieldName);		
		return true;
	} catch(Exception e) {
		return false;
	}
}



public static Map<String, Schema.SObjectField> getFieldMap(String ObjectName) { // new version 2013-10-23
    return org.get(ObjectName).soFields;
}

public static List<String> getFields(String ObjectName) { // new version 2013-10-23
	return  xt.toList( org.get(ObjectName).fields.keyset() );
}

// public static List<String> getFields(String ObjectName, Integer version) { // introduced it to remove fields that are not in the version
// 	set<string> fields =  org.get(ObjectName).fields.keyset(); 
// 	fields.removeAll( xsApiLib.getFieldsByObjectsByVersions().get(version+'.0').get(ObjectName) );
// 	return  xt.toList( fields );
// }


	
	

// public static string getType(SObject obj) { // DEPRECIATED old version (as of 2014-08-28)
// 	if(obj==null) return '';
// 	return obj.getSObjectType().getDescribe().getName()+'';
// }

// public static string getTypeDetect(Decimal 				o) { return 'Decimal'; }
// public static string getTypeDetect(Double 				o) { return 'Double'; }
// public static string getTypeDetect(Set<object> 			o) { return 'Set'; }
// public static string getTypeDetect(Map<object,object> 	o) { return 'Map'; }
public static string getType(Object o) {
	if(o==null) return ''; // we can't say much about null
	if(o instanceof SObject) 			return ((SObject)o).getSObjectType().getDescribe().getName()+''; 
	if(o instanceof Boolean) 			return 'Boolean';
	if(o instanceof Id) 				return 'Id';
	if(o instanceof String) 			return 'String';
	if(o instanceof Blob) 				return 'Blob';
	if(o instanceof Date) 				return 'Date';
	if(o instanceof Datetime) 			return 'Datetime';
	if(o instanceof Time) 				return 'Time';
	if(o instanceof String) 			return 'String';
	if(o instanceof Integer) 			return 'Integer';
	if(o instanceof Long) 				return 'Long';
	if(o instanceof Decimal) 			return 'Decimal';
	if(o instanceof Double) 			return 'Double';
	if(o instanceof List<object>)		return 'List';
	//return getTypeDetect(o);
	return 'Object'; // actually we can't detect maps and sets
}

public static void getType_StaticTest() {
	List<String>		t00 = new List<String>{'test'};				xt.log('List<string> : ' 		+ xs.getType(t00));
	Account 			t01 = new Account(); 						xt.log('Account : ' 			+ xs.getType(t01));
	Boolean 			t02 = true; 								xt.log('Boolean : ' 			+ xs.getType(t02));
	Boolean 			t03 = false; 								xt.log('Boolean : ' 			+ xs.getType(t03));
	String 				t04 = 'sdfsdf'; 							xt.log('String  : ' 			+ xs.getType(t04));
	Id 					t05 = [select id from user limit 1][0].Id; 	xt.log('Id : ' 					+ xs.getType(t05));
	Blob				t06 = Blob.valueOf('testsdf'); 				xt.log('Blob : '				+ xs.getType(t06));
	Datetime			t07 = Datetime.now();						xt.log('Datetime : '			+ xs.getType(t07));
	Time				t08 = Time.newInstance(18, 30, 2, 20);		xt.log('Time : '				+ xs.getType(t08));
	Date				t09 = (Date) Date.today();					xt.log('Date : '				+ xs.getType(t09));
	Integer				t10 = 7;									xt.log('Integer : '				+ xs.getType(t10));
	Decimal				t11 = 18.99;								xt.log('Decimal : '				+ xs.getType(t11));
	Double				t12 = 77.99;								xt.log('Double : '				+ xs.getType(t12));
	Long				t13 = 9;									xt.log('Long : '				+ xs.getType(t13));
    
	List<String>		c01 = new List<string>{'test'};				xt.log('List<String> : ' 		+ xs.getType(c01));
	Set<String>			c02 = new Set<string>{'test345'};			xt.log('Set<String> : ' 		+ xs.getType(c02));
	Map<String,String>	c03 = new Map<string,string>{'a'=>'b'};		xt.log('Map<String,String> : ' 	+ xs.getType(c03));
}

////////////////////////////////////////////////////////////////////////////////////////////
// get value by fieldReference (path to subitems). On Accounts fieldReference could be Parent.AnnualRevenue
//public static Object getValue(SObject aSObject, String fieldReference) { return null; } // DEPRICIATED !!!!!
// public static Object getFieldValue_old(SObject aSObject, String fieldReference) {
// 	Object result = null;
// 	String type   = '';
// 	List<string> 	FieldLevels = fieldReference.split('\\.');
// 	SObject 		InnerObject = aSObject;
// 	String 			FieldName = fieldLevels[FieldLevels.size()-1];
// 	if(false) { // switch
// 		} else if(fieldLevels.size()==2) {
// 			InnerObject = aSobject.getSObject(fieldLevels[0]);
// 		} else if(fieldLevels.size()==3) {
// 			InnerObject = aSobject.getSObject(fieldLevels[0]).getSObject(fieldLevels[1]);
// 	}
// 	//type   = InnerObject.getSObjectType().getDescribe().fields.getMap().get(FieldName).getDescribe().getType()+'';
// 	result = InnerObject.get(FieldName);
// 	return result;
// }


public static Object getFieldValue(SObject baseObject, String fieldReference) {
	Object result = null;
	String type   = '';
	String[] 		segments 		= fieldReference.split('\\.');
	SObject 		currentObject 	= baseObject;
	Integer			depth 			= segments.size();
	String 			fieldName = segments[ depth - 1];
	for(Integer i = 0; i < depth - 1; i++) {
		currentObject = currentObject.getSObject( segments[i] );
		// xt.log( segments[i] );
	}
	result = currentObject.get( fieldName );
	return result;
}

////////////////////////////////////////////////////////////////////////////////////////////
// get type by fieldReference (path to subitems). On Accounts fieldReference could be Parent.AnnualRevenue
//public static Object getType(SObject aSObject, String fieldReference) {
//public static String getType(SObject aSObject, String fieldReference) { return null; } // DEPRICIATED !!!!!
// public static String getFieldType_old(SObject aSObject, String fieldReference) {
// 	//Object result = null;
// 	String result = null;
// 	List<string> 	FieldLevels = fieldReference.split('\\.');
// 	SObject 		InnerObject = aSObject;
// 	String 			FieldName = fieldLevels[FieldLevels.size()-1];
// 	if(false) { // switch
// 		} else if(fieldLevels.size()==2) {
// 			InnerObject = aSobject.getSObject(fieldLevels[0]);
// 		} else if(fieldLevels.size()==3) {
// 			InnerObject = aSobject.getSObject(fieldLevels[0]).getSObject(fieldLevels[1]);
// 	}
// 	//try {
// 		result = xs.getFieldType( (InnerObject.getSObjectType().getDescribe().getName()+'').toLowerCase() , FieldName);
// 	//} catch(Exception e)  {}
// 	return result;
// }

public static String getFieldType(SObject baseObject, String fieldReference) {
	String result = null;
	String type   = '';
	String[] 		segments 		= fieldReference.split('\\.');
	SObject 		currentObject 	= baseObject;
	Integer			depth 			= segments.size();
	String 			fieldName = segments[ depth - 1];
	for(Integer i = 0; i < depth - 1; i++) {
		currentObject = currentObject.getSObject( segments[i] );
		// xt.log( segments[i] );
	}
	result = xs.getFieldType( (currentObject.getSObjectType().getDescribe().getName()+'').toLowerCase() , FieldName);
	return result;
}

public static String getSObjectType(SObject baseObject, String fieldReference) {
	String result = null;
	String type   = '';
	String[] 		segments 		= fieldReference.split('\\.');
	SObject 		currentObject 	= baseObject;
	Integer			depth 			= segments.size();
	String 			fieldName = segments[ depth - 1];
	for(Integer i = 0; i < depth - 1; i++) {
		currentObject = currentObject.getSObject( segments[i] );
	}
	result = (currentObject.getSObjectType().getDescribe().getName()+'').toLowerCase();
	return result;
}


public static String getFieldType(String ObjectName, String FieldName) {
	String result = 'undefined';
	try {
		result = xs.org.get( ObjectName.toLowerCase() ).get( FieldName.toLowerCase() ).type;
	} catch(Exception e) { }
	return result;
}

public static String getFieldType(String objectReference) {
	String result = 'undefined';
	try {
		result = xs.getField(objectReference).type;
	} catch(Exception e) { }
	return result;
}

////////////////////////////////////////////////////////////////////////////////////////
// KEEP THIS : Test Code for xs.getField(fieldReference) and xs.getObjectType(fieldReference) 
// xt.log( xs.getField('elfBCProject__c.elfBCAccount__r.Name').type );
// xt.log( xs.getField('elfBCProject__r.elfBCAccount__r.Name').type );
// xt.log( xs.getField('Opportunity.Account.Owner.Name').type );
// xt.log( xs.getObjectType('Opportunity.CreatedBy') );
// xt.log( xs.getObjectType('elfBCProject__c.elfBCAccount__r') );
// xt.log( xs.getObjectType('elfBCProject__r.elfBCAccount__r') );
////////////////////////////////////////////////////////////////////////////////////////


// Usage:
// param "Opportunity.Account.Owner" ===> xsField for the Owner Field of Account
// namespaceprefixes are added automatically
public static xsField getField(String reference) { 
	String[] 		refs 			= xt.explode('.',reference);
	xsObject 		curObject		= null;
	Integer i = 0;
	for( String ref : refs ) {
		if(i == 0) {
			String prefix 			= '';
			if(ref.endsWith('__r')) { // 2018-11-27, heim: until today, it had to be elfBCProject__c.elfBCAccount__r.Name instead of elfBCProject__r.elfBCAccount__r.Name - need to keep the bad version for backward compat.
				ref 				= ref.removeEnd('__r')+'__c';														
			}
			if(ref.endsWith('__c')) {
				prefix 				= getObjectNamespacePrefix( ref )!='' ? getObjectNamespacePrefix( ref )+'__' : '';	// 2014-09-02: swapped the order of this lines
			    ref 				= removeNamespacePrefix(ref);														// 2014-09-02: swapped the order of this lines	
			}
			// xt.log('START : '+ref);			
			curObject 				= org.get( prefix + ref );
			// xt.log('STRAR-res : '+curObject.name);			
			if(curObject == null) return null;
		}
		if(i>0 && i<refs.size()-1 ) { 
			if(ref.endsWith('__r')) {  							// try for a custom-reference
				try {
					curObject 		= org.get(     org.get( curObject.name ).get( ref.removeEnd('__r')+'__c' ).referenceType   );
					// xt.log('__r : '+curObject.name);			
				} catch(exception e) { return null;	}
			} else /*if(ref.endsWith('Id'))*/ {	 				// try for a standard-reference
				try {
					curObject 		= org.get(     org.get( curObject.name ).get(ref+'Id').referenceType   );
					// xt.log('Id : '+curObject.name);			
				} catch(exception e) { return null;	}
			}
		}
		if(i == refs.size()-1 ) {
			// xt.log('Result : ' + curObject.name + ' ref='+ref);			
			return curObject.get( ref ) ;
		}
		i++;
	}
// xt.log('-----');	
	return null; 												// this should never be reached
}

// Usage:
// param "Opportunity.Account.Owner" ===> User
// namespaceprefixes are added automatically
public static String getObjectType(String objectReference) {
	String[] 		refs 			= xt.explode('.',objectReference);
	xsObject 		curObject		= null;
	Integer i = 0;
	for( String ref : refs ) {
	    
		if(i == 0) {
			string prefix 			= '';
			if(ref.endsWith('__r')) { // 2018-11-27, heim: until today, it had to be elfBCProject__c.elfBCAccount__r.Name instead of elfBCProject__r.elfBCAccount__r.Name - need to keep the bad version for backward compat.
				ref 				= ref.removeEnd('__r')+'__c';														
			}
			if(ref.endsWith('__c')) {
				prefix 				= getObjectNamespacePrefix( ref )!='' ? getObjectNamespacePrefix( ref )+'__' : '';
				ref 				= removeNamespacePrefix(ref);
			}
			curObject 				= org.get( prefix + ref );
			if(curObject == null) return null;
		}
		if(i > 0 ) {
			if(ref.endsWith('__r')) {  							// try for a custom-reference
				try {
					curObject 		= org.get(     org.get( curObject.name ).get( ref.removeEnd('__r')+'__c' ).referenceType   );
				} catch(exception e) { return null;	}
			} else /*if(ref.endsWith('Id'))*/ {	 				// try for a standard-reference
				try {
					curObject 		= org.get(     org.get( curObject.name ).get(ref+'Id').referenceType   );
				} catch(exception e) { return null;	}
			}
		}
		if(i == refs.size()-1 ) {
			return curObject.name ;
		}
		i++;
	}
	return null; 												// this should never be reached
}

public static String getFieldLabelTrail(String objectReference , String delimiter , Boolean includeBaseObjectLabel ) {
	// xt.log('getFieldLabelTrail',objectReference);
	String[] 		refs 			= xt.explode('.',objectReference);
	xsObject 		curObject		= null;
	xsField			curField		= null;
	String			result			= '';
	Integer 		i 				= 0;
	for( String ref : refs ) {
		if(i == 0) {
			string prefix 			= '';
			if(ref.endsWith('__r')) { 
				ref 				= ref.removeEnd('__r')+'__c';														
			}
			if(ref.endsWith('__c')) {
				prefix 				= getObjectNamespacePrefix( ref )!='' ? getObjectNamespacePrefix( ref )+'__' : '';
				ref 				= removeNamespacePrefix(ref);
			}
			curObject 				= org.get( prefix + ref );
			if(curObject == null) return null;
			result					+= (includeBaseObjectLabel ? curObject.label : ''); 
		}
		if(i > 0 ) {
			// xt.log(i+' '+ref, result );
			if(ref.endsWith('__r')) {  	// try for a custom-reference
				try {
					curField		= org.get( 			    curObject.name ).get( ref.removeEnd('__r')+'__c' );
					curObject 		= org.get(     org.get( curObject.name ).get( ref.removeEnd('__r')+'__c' ).referenceType    );
					// xt.log('custom reference found', curField.label);					
				} catch(exception e) { return null;	}
			} else {	 				// try for a standard-reference
				try {
					curField		= org.get( 			    curObject.name ).get( ref+'Id' );
					curObject 		= org.get(     org.get( curObject.name ).get( ref+'Id' ).referenceType   );
				} catch(exception e) { 	
					if(i == refs.size()-1 ) {
						try {
							curField	= org.get(	   curObject.name ).get(ref);
						} catch(exception e1) { return null;	}
					} else { return null; }	
				}
			}
			try {
				result 					+= ( result!='' ? delimiter : '' ) + curField.label;
				if(i < refs.size()-1 && curField.type=='reference' && !curField.isCustom ) {
					result 				= result.removeEnd(' ID');
				}
			} catch(exception e) {
				xt.logMail( 'getFieldLabelTrail '+ objectReference + ' i='+i+' ref='+ref , e ); 
			}	
		}
		i++;
	}
	return result;
}

// get Object-Type by Id
public static String getObjectType(Id id) { //// DEPRECIATED
	return xs.getSObjectType(id) ;
}

public static String getSObjectType(Id id) {
	return id.getSObjectType().getDescribe().getName() ;
}

public static String getSObjectType(SObject o) {
	return o.getSObjectType().getDescribe().getName() ;
}


public static Map<String,Object> getSObjectIconDetails(String objName) {
	// 2019-04-27, heim: CAUTiON! 
	// 		This method might not work as expected in some cases. Note, that it is not sufficient just to create a tab.
	// 		The tab must be also 
	// 			a) visible to all users and you must select default=on for ALL users and 
	// 			b) assigned to an app. you need to make a fake assignment to an unused app at least. for me standard__Chatter worked but standard__Platform did NOT work
	// 		after a) + b) it worked for me again.
	// forther reading + background-infos
	//		https://salesforce.stackexchange.com/questions/190454/visualforce-and-lightning-componets-how-to-get-the-lightning-icon-name-on-a-vf/191455
	//		https://salesforce.stackexchange.com/questions/116688/lightning-get-sobject-tab-icon
	// possible alternatives (via Rest)
	//		https://developer.salesforce.com/docs/atlas.en-us.api_rest.meta/api_rest/resources_themes.htm
    Map<String,Object> 		result 					= xt.denull(new Map<String,Object>{null=>null
    	, 'Name'					=> null
    	, 'IsCustom'				=> null
    	, 'Color'					=> null
    	, 'Success'					=> false
    });
    String 					iconName				= null;
    String					colorCode				= null;
    String					typeOfObj				= objName.contains('__c') ? 'custom':'standard';
    
    for(Schema.DescribeTabSetResult tsr : Schema.describeTabs())  {
        for(Schema.DescribeTabResult tr : tsr.getTabs())  {
            if(tr.getSobjectName() == objName) {
                for(Schema.DescribeIconResult icon : tr.getIcons()) {
                    // System.debug('getUrl: ' + icon.getUrl());
                    if(icon.getUrl().contains('.svg')) {
                        List<string> iconUrlStrList = icon.getUrl().split('.svg')[0].split('/');
                        // System.debug('getColors: ' + tr.getColors());
                        for(Schema.DescribeColorResult clr: tr.getColors()) {
                            // extract color code for the SVG Icon to be displayed in lightning component.
                            if(clr.getTheme() == 'theme4') {
                                colorCode 				= clr.getColor();
                            }
                        }
                        // extract ICON Name
                        iconName 						= iconUrlStrList[iconUrlStrList.size()-1];
                        // objIconDetail =  new TabIconDetails(iconName.toLowerCase(), typeOfObj, colorCode); 
                        result 							= xt.denull(new Map<String,Object>{null=>null
                        	, 'Name'					=> typeOfObj+':'+iconName
                        	, 'IsCustom'				=> typeOfObj=='custom' ? true : false
                        	, 'Color'					=> colorCode
                        	, 'Success'					=> true
                        });
                        return result;
                    }
                }
            }
        }
    }
    return result;
}

public static String getSObjectIcon(String objName) {
    String					result						= null;
    Map<String,Object> 		objectIconDetails 			= getSObjectIconDetails( objName );
    if( objectIconDetails!=null ) { 
    	result 											= (String)objectIconDetails.get('Name');
    }
    return result;
}


public static void cloneSObject( Map<String,Object> params) {
/*
	Usage Example: 
	
		xs.cloneSObject(xt.denull(new Map<String,Object>{null=>null
			,'source' 					=> o
			,'sourcePrefix'				=> 'elfBC'
			,'destination' 				=> p 
			,'destinationPrefix'		=> 'elfBE'
			,'exclude'					=> new Set<String>{'UIN__c'}
			,'mappings'					=> xt.denull(new Map<String,String>{ null=>null
				,'elfBCOrder__c'			=> 'elfBESortOrder__c'
			})
		}));	
*/

	SObject					source 					= (SObject)					(xt.initFrom(params, 'source'					, null)); 
	String					sourcePrefix			= (String)					(xt.initFrom(params, 'sourcePrefix'				, null)); 
	SObject					destination				= (SObject)					(xt.initFrom(params, 'destination'				, null)); 
	String					destinationPrefix		= (String) 					(xt.initFrom(params, 'destinationPrefix'		, null)); 
	Set<String>				exclude					= (Set<String>)				(xt.initFrom(params, 'exclude'					, new Set<String>{} )); 
	Set<String>				include					= (Set<String>)				(xt.initFrom(params, 'include'					, new Set<String>{} )); 
	Map<String,String> 		mappings				= (Map<String,String>)		(xt.initFrom(params, 'mappings'					, new Map<String,String>{} )); 
	
	
	Set<String>				excludeFields			= new Set<String>{'Id','UID__c'};
	excludeFields.removeAll(include);
	excludeFields.addAll(exclude);

	String srcType = xs.getSObjectType(source);
	String dstType = xs.getSObjectType(destination);
	
	// xt.log(srcType,dstType);
	
	String[] sourceFields = xs.org.get( srcType ).getFieldNames();
	
	for(String sourceField : sourceFields ) {
		if( ! excludeFields.contains(sourceField) ) {
			try {
				if(false) {
				} else if(xs.fieldExists(dstType, mappings.get(sourceField) )  ) {
					xt.log('mapping',sourceField+'==>'+mappings.get(sourceField));
					destination.put( mappings.get(sourceField) , source.get(sourceField) );
				} else if(xs.fieldExists(dstType, sourceField )) {
					destination.put( sourceField , source.get(sourceField) );
				} else if(xs.fieldExists(dstType, destinationPrefix + sourceField.removeStart(sourcePrefix)  ) ) {
					destination.put( destinationPrefix + sourceField.removeStart(sourcePrefix) , source.get(sourceField) );
				}
				
			} catch(Exception e) { 
				// xt.log('error with '+sourceField , e); 
				
			}
		}
	}
	
	// xt.log( sourceFields );
	// xt.log( '==============================================================' );
	// xt.log( 'excludeFields' , excludeFields );
	// xt.log( 'mappings' , mappings );
	// xt.log( destination );
	
}




////////////////////////////////////////////////////////////////////////////////////////////
// checks if a fieldReference exists on an object
public static String[] getVerifiedFieldList(SObject aSObject, String[] fiedReferences) {
	String[] result = new String[]{};
	for(String fieldReference : fiedReferences) {
		if( getFieldExists(aSObject, fieldReference ) ) result.add(fieldReference);
	}
	return result;
}

////////////////////////////////////////////////////////////////////////////////////////////
// checks if a fieldReference exists on an object
public static Boolean getFieldExists(SObject aSObject, String fieldReference) {
	Object  		value  	= null;
	String[] 		refs 	= fieldReference.split('\\.');
	SObject 		obj 	= aSObject;
	Integer			level 	= 0;
	Integer			levelCount 	= refs.size();
	
// xt.log(obj);
	for(String ref : refs) {
		Boolean proceed = false;
		level++;
// xt.log(ref+' ('+level+')');
// xt.log(getType(obj));
		try {
			value = obj.get(ref);		// try for a field
			return true;   				// got a field
		} catch(exception e) {
// xt.log(e);
// xt.log('noField:'+ref);
		}								// no field, but could still be a reference
		try {							// try for reference
			if(ref.endsWith('__r')) {  	// try for a custom-reference
				// obj = obj.getSObject(ref);
				obj = (SObject) newObject(  org.get( getType(obj) ).get( ref.removeEnd('__r')+'__c' ).referenceType );
//xt.log('type:'+ xs.getFieldType(obj,ref) );
				proceed = true;
			} else {					// try for a standard-reference
				// String referenceType = getSObjectType( (Id) obj.get(ref+'Id') );
			
// xt.log(obj);
				// obj = obj.getSObject(ref);
				// obj = (SObject) newObject(  referenceType );
				obj = (SObject) newObject(  org.get( getType(obj) ).get(ref+'Id').referenceType );
//xt.log('type:'+ xs.getType(obj,ref+'Id') );//xt.log('NEW-type:'+ getType(obj) );
				proceed = true;
			}
		} catch(exception e) {
// xt.log(e);
		}
// xt.log('ERROR:'+ (ref) );
		if(!proceed) return false;
	}
	return false; 						// nothing matched
}

public static Boolean fieldExists(String objectName, String fieldName) {
	SObject o = null;
	try { o = newSObject( objectName ); } catch(Exception e) {}
	if(o==null || fieldName==null) return false;
	return getFieldExists(o,fieldName);
}

public static Boolean pathExists(String fieldPath) {
	if(fieldPath==null) return false;
	String objectName = fieldPath.substringBefore('.');
	String fieldName  = fieldPath.substringAfter('.');
	return fieldExists( objectName , fieldName );
}




/////////////////////////////////////////////////////////////////////
// NEW Relationship Static Methods 2018

	public static String[] getRelationshipNames(String MasterObjectName) {
		return new List<String>( xs.org.get( MasterObjectName ).getRelationships().keySet() );
	}
	
	public static Map<String,String[]> getRelationshipNamesByChildObjectNames( String MasterObjectName ) {
		Map<String,String[]>			result				= new Map<String,String[]>();
		for(xsRelationship relationship : xs.org.get( MasterObjectName ).getRelationships().values() ){
			if( ! result.keySet().contains( relationship.childObjectName ) ) { 
				result.put(	relationship.childObjectName	, new String[]{} ); 
			}
			result.get( relationship.childObjectName ).add( relationship.relationshipName );
		}
		return result;
	}

	/*
	public static xsRelationship[] getRelationships(String MasterObjectName) {
		return xs.org.get( MasterObjectName ).getRelationships().values();
	}
	
	public static Map<String,xsRelationship[]> getRelationshipsByChildObjectNames( String MasterObjectName ) {
		Map<String,xsRelationship[]>	result				= new Map<String,xsRelationship[]>();
		for(xsRelationship relationship : xs.org.get( MasterObjectName ).getRelationships().values() ){
			if( ! result.keySet().contains( relationship.childObjectName ) ) { 
				result.put(	relationship.childObjectName	, new xsRelationship[]{} ); 
			}
			result.get( relationship.childObjectName ).add( relationship );
		}
		return result;
	}
	*/
	
	public static Map<String,String> getChildObjectNamesByRelationshipNames( String MasterObjectName ) {
		Map<String,String>				result				= new Map<String,String>();
		for(xsRelationship relationship : xs.org.get( MasterObjectName ).getRelationships().values() ){
			result.put(	relationship.relationshipName		, relationship.childObjectName ); 
		}
		return result;
	}

// END of NEW Relationship Static Methods 2018
////////////////////////////////////////////////////////////////////////


////////////////////////////////////////////////////////////////////////
// LEGACY ChildRelationship Static Methods ( DEPRECIATED !!!! )

	// DON'T USE THIS METHOD !!!!
	public static Map<String,String> getChildRelationships(String ObjectName) { //key is "ObjectName.RelationshipName"
		Map<String,String> result = new Map<String,String>();
		List<Schema.ChildRelationship> crs = Schema.getGlobalDescribe().get(ObjectName).getDescribe().getChildRelationships();
		for(Schema.ChildRelationship cr : crs) if(cr.getRelationshipName() != null) {
			String out = cr.getChildSObject().getDescribe().getName()+'.'+cr.getField().getDescribe().getName();
			result.put(cr.getRelationshipName(),out);
		}
		return result;
	}
	
	// DON'T USE THIS METHOD !!!!
	// caution: this method is very bad and should not be used.
	// in case a child-object has two or more lookups on the same parent-object, only ONE will be retrieved.
	// this will cause very serious bugs and a lot of headache. 
	public static Map<String,String> getChildRelationshipsByObjectNames(String ObjectName) { // key is only "ObjectName"
		Map<string,string> result = new Map<string,string>();
		List<Schema.ChildRelationship> crs = Schema.getGlobalDescribe().get(ObjectName).getDescribe().getChildRelationships();
		for(Schema.ChildRelationship cr : crs) if(cr.getRelationshipName() != null) {
			String out = cr.getChildSObject().getDescribe().getName()+'';
			result.put(out,cr.getRelationshipName());
		}
		return result;
	}
	// END: DON'T USE THIS METHOD !!!!

// END: LEGACY
////////////////////////////////////////////////////////////////////////



public static String[] getPicklistValues(String ObjectName,String FieldName){ 
	return org.get(ObjectName).get(FieldName).getPickListValues();
}

public static Boolean isNumber(String ObjectName, String FieldName) {
    String type = null;
    try { type = org.get(ObjectName).get(FieldName).type; } catch(exception e) { return false; }
    return false
    	|| type == 'currency'
        || type == 'integer'
        || type == 'percent'
        || type == 'double'
	;
}

public static Boolean isNumber(SObject o, String fieldReference) {
    String type = null;
    try { type = getFieldType(o,fieldReference); } catch(exception e) { return false; }
    return false
    	|| type == 'currency'
        || type == 'integer'
        || type == 'percent'
        || type == 'double'
	;
}

public static Boolean isDateOrTime(String ObjectName, String FieldName) {
    String type = null;
    try { type = org.get(ObjectName).get(FieldName).type; } catch(exception e) { return false; }
    return false
    	|| type == 'time'
        || type == 'date'
        || type == 'datetime'
	;
}

public static Boolean isText(String ObjectName, String FieldName) {
    String type = null;
    try { type = org.get(ObjectName).get(FieldName).type; } catch(exception e) { return false; }
    return false
    	|| type == 'string'
        || type == 'textarea'
        || type == 'encryptedstring'
	;
}

public static Boolean isText(SObject o, String fieldReference) {
    String type = null;
    try { type = getFieldType(o,fieldReference); } catch(exception e) { return false; }
    return false
    	|| type == 'string'
        || type == 'textarea'
        || type == 'encryptedstring'
	;
}

public static Boolean isPicklist(SObject o, String fieldReference) {
    string type = null;
    try { type = getFieldType(o,fieldReference); } catch(exception e) { return false; }
    return false
    	|| type == 'picklist'
	;
}

public static Map<String,RecordType> getRecordTypesByFullNames() { // fullNames are in form of: SObjectName.RecordTypeDeveloperName
	Map<String,RecordType> result = new Map<String,RecordType>();
	for(RecordType rt : xs.getRecordTypesByIds().values() ) {
		result.put(removeOrgNamespacePrefix(rt.SobjectType)+'.'+rt.DeveloperName , rt);
	}
	return result;
} 

public static Map<String,Map<Id,RecordType>> getRecordTypesByObjectNames() {
	Map<String,Map<Id,RecordType>> result = new Map<String,Map<Id,RecordType>>();
	for(RecordType rt : xs.getRecordTypesByIds().values() ) {
		Map<Id,RecordType> rts = (Map<Id,RecordType>)xt.mapAdd( result, rt.SObjectType , new Map<Id,RecordType>() );
		rts.put(rt.id , rt);
	}
	return result;
} 

public static Map<Id,RecordType> getRecordTypesByIds() {
	if(xs.org.recordTypes == null) {
		xs.org.recordTypes = new Map<Id,RecordType>( (RecordType[]) Database.query(xs.soql(' select * from RecordType ')) );
	}
	return xs.org.recordTypes;
}



//  ███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗
//  ╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝
//  ███████╗██╗███████╗██╗     ██████╗     ██████╗ ███████╗██████╗ ███████╗███╗   ██╗██████╗ ███████╗███╗   ██╗ ██████╗██╗   ██╗
//  ██╔════╝██║██╔════╝██║     ██╔══██╗    ██╔══██╗██╔════╝██╔══██╗██╔════╝████╗  ██║██╔══██╗██╔════╝████╗  ██║██╔════╝╚██╗ ██╔╝
//  █████╗  ██║█████╗  ██║     ██║  ██║    ██║  ██║█████╗  ██████╔╝█████╗  ██╔██╗ ██║██║  ██║█████╗  ██╔██╗ ██║██║      ╚████╔╝ 
//  ██╔══╝  ██║██╔══╝  ██║     ██║  ██║    ██║  ██║██╔══╝  ██╔═══╝ ██╔══╝  ██║╚██╗██║██║  ██║██╔══╝  ██║╚██╗██║██║       ╚██╔╝  
//  ██║     ██║███████╗███████╗██████╔╝    ██████╔╝███████╗██║     ███████╗██║ ╚████║██████╔╝███████╗██║ ╚████║╚██████╗   ██║   
//  ╚═╝     ╚═╝╚══════╝╚══════╝╚═════╝     ╚═════╝ ╚══════╝╚═╝     ╚══════╝╚═╝  ╚═══╝╚═════╝ ╚══════╝╚═╝  ╚═══╝ ╚═════╝   ╚═╝   
//  ███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗
//  ╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝
//_____________________________________________________________________________________________________________________________________________
//	field dependency functions 
//_____________________________________________________________________________________________________________________________________________



	// result < controllingValue , List of dependentValues>
	public static Map<String,String[]> fdGetDependenetValuesByControllingValues( String objectName , String controllingFieldName , String dependentFieldName ){ 
		Map<String,String[]> result 							= new Map<String,String[]>();
		if(!fdHasFieldDependencies(objectName,controllingFieldName,dependentFieldName)){
			return null;
		}
		// ______________________________________________________________
		// INIT	
		Boolean controllingFieldisCheckBox  					= xs.org.get(objectName).get(controllingFieldName).type == 'boolean';
		List<Schema.PicklistEntry> controllingEntries 			= null;
		if(!controllingFieldisCheckBox){
			// controllingEntries									= xs.org.get(objectName).get(controllingFieldName).getPickListEntries();
			controllingEntries									= xs.org.get(objectName).get(controllingFieldName).soResult.getPickListValues();
			List<String> controllingValues   					= xs.org.get(objectName).get(controllingFieldName).getPickListValues();
			for(String value : controllingValues){
				result.put(value,new List<String>());
			}
		}
		if(controllingFieldisCheckBox) {
			result.put('True'									,new List<String>());
			result.put('False'									,new List<String>());
		}
		List<Schema.PicklistEntry> dependentEntries 			= xs.org.get(objectName).get(dependentFieldName).soResult.getPickListValues();
		String base64map = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/';
		for ( Schema.PicklistEntry entry : dependentEntries ){ 
			if ( entry.isActive() ) {
			        List<String> base64chars = String.valueOf(((Map<String,Object>) JSON.deserializeUntyped( JSON.serialize( entry ) )).get( 'validFor' )).split( '' );
			        for ( Integer index = 0; index < (!controllingFieldisCheckBox ? controllingEntries.size() : 2); index++ ){
			        	String controlValue 					= '';
			        	if(controllingFieldisCheckBox){
			        		controlValue 						= (index==1)? 'True' : 'False'; 
			        	} else {
			           		controlValue 						=  (controllingEntries[ index ].isActive() ? controllingEntries[ index ].getValue() :  null);	
			           	}			            
			            Integer bitIndex 						= index / 6;
						Integer bitShift 						= 5 - Math.mod( index, 6 );
						if  (   controlValue == null ||  (base64map.indexOf( base64chars[ bitIndex ] ) & (1 << bitShift)) == 0) 
			            		continue;
			            result.get( controlValue ).add( entry.getValue() );
			        }
			    }
		}	    
		return result;
	}
	
	
	// result Map<dependentFieldName , controllingFieldName>
	public static Map<String,String> fdGetFieldDependencies( String objectName ) { 
		Map<String,String> result = new Map<String,String>();
		for(String field : xs.org.get(objectName).fields.keyset()) {
			if(xs.org.get(objectName).get(field).Type == 'picklist' || xs.org.get(objectName).get(field).Type == 'multipicklist'){
				String controllingFieldName 						= '';
				String dependentFieldName 							= '';
				if(xs.org.get(objectName).get(field).soResults.get('controllerName') != null){
					controllingFieldName 							= (String) xs.org.get(objectName).get(field).soResults.get('controllerName');
					dependentFieldName 								= field;
					result.put(dependentFieldName,controllingFieldName);
				}
			}
		}
		return result;
	}

	// true if controllingFieldName has dependency on dependentFieldName
	public static boolean fdHasFieldDependencies(String objectName ,String controllingFieldName , String dependentFieldName){
		Map<String,String> fieldDependencies 						= fdGetFieldDependencies(objectName);
		if(fieldDependencies.containsKey(dependentFieldName)){
			if(fieldDependencies.get(dependentFieldName) == controllingFieldName)
				return true;
		}
		return false;
	}
	
	// result List<dependentFieldNames>
	public static list<String> fdGetDependentFields(String objectName , String controllingFieldName){
		if(xs.org.get(objectName).get(controllingFieldName).Type != 'boolean' && xs.org.get(objectName).get(controllingFieldName).Type != 'picklist'){
			xt.logMail('the object Name is wrong or the controllingField con\'t have dependency');
			return null;
		}
		List<String> result = new List<String>();
		Map<String,String>  fieldDependencies 						= fdGetFieldDependencies(objectName);
		set<String> 		allDependentfields 						= fieldDependencies.keyset();
		for(String dependency : allDependentfields){
			if(fieldDependencies.get(dependency) == controllingFieldName)
				result.add(dependency);
		}
		return result;
	}




























//  ███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗
//  ╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝
//   ██████╗ ████████╗██╗  ██╗███████╗██████╗ 
//  ██╔═══██╗╚══██╔══╝██║  ██║██╔════╝██╔══██╗
//  ██║   ██║   ██║   ███████║█████╗  ██████╔╝
//  ██║   ██║   ██║   ██╔══██║██╔══╝  ██╔══██╗
//  ╚██████╔╝   ██║   ██║  ██║███████╗██║  ██║
//   ╚═════╝    ╚═╝   ╚═╝  ╚═╝╚══════╝╚═╝  ╚═╝
//  ███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗███████╗
//  ╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝
//_____________________________________________________________________________________________________________________________________________
//	other stuff 
//_____________________________________________________________________________________________________________________________________________








/* this testcode is designed to run on dev13 */
/* 2014:09-02 : updated fixed bugs to access from outside managed package
/* 2014:08-22 : TEST I see no way to write, because we can not have any relaiable CustomField present in every Org...  
// xt.log(xs.getObjectNamespacePrefix('elfXLog__elfXLog__c'));                    
// xt.log(xs.getField('Opportunity.Account.Owner.Name').type);                    
// xt.log(xs.getField('elfXLog__elfXLog__c.Owner.Name').isCustom);                    
// xt.log(xs.getObjectType('Opportunity.Account'));                    
// xt.log(xs.getObjectType('Opportunity.Account'));                    
// xt.log(xs.getField('elfXLog__elfXLog__c.Name'));                    
// xt.log(xs.getField('elfXLog__elfXLog__c.Owner'));                    
// xt.log( xs.org.get('wordFusion__elfDPImport__c').isCustom );                    
// xt.log( xs.org.get('Name').getFieldNames() );                    
// xt.log( xs.org.get('Lead').get('OwnerId').referenceType );                    
// xt.log(xs.queryCreateSoql('select *, CreatedBy.*, Owner.TestB__r from Account limit 1 '));                    
// xt.log(xs.getObjectType('Account.Owner.LastModifiedBy'));                    
// xt.log(xs.getObjectType('Account.Owner.wordFusion__TestB__r'));                    
// xt.log(xs.getObjectType('elfXLog__elfXLog__c'));               
// xt.log(Schema.getGlobalDescribe().get( 'elfXLog__elfXLog__c' ).getDescribe().getName() );
// xt.log(xs.getObjectNamespacePrefix('wordFusion__elfDPImport__c'));                    
// xt.log(xs.getObjectNamespacePrefix('elfDPImport__c'));                    
// xt.log(xs.getObjectNamespacePrefix('elfXLog__elfXLog__c'));                    
// xt.log(xs.queryCreateSoql('select Owner.* from wordFusion__elfDPImport__c limit 1 '));                    
// xt.log(xs.query('select *, CreatedBy.*, Owner.* from wordFusion__elfDPImport__c limit 1 '));                    
// xt.log(xs.query('select *, CreatedBy.*, Owner.wordFusion__TestB__r.* from Account limit 1 '));                    
// xt.log(xs.query('select *, CreatedBy.*, Owner.* from elfXLog__elfXLog__c limit 1 ')); //, CreatedBy.*, Owner.*                    
*/

/*
xs.xhelper					= new Map<String, String[]>{
	'elfGTTask__Feed' => new String[]{ },
	'elfTBTextBlock__Feed' => new String[]{ },
	'elfTBTextBlock__History' => new String[]{ },
	'elfBCTender__Feed' => new String[]{ },
	'elfBCTender__History' => new String[]{ },
	'elfBCQuote__Feed' => new String[]{ },
	'elfBCQuote__History' => new String[]{ },
	'elfBCQuoteLineItem__Feed' => new String[]{ },
	'elfBCQuoteLineItem__History' => new String[]{ },
	'elfBCQuoteLineItemGroup__Feed' => new String[]{ },
	'elfBCQuoteLineItemGroup__History' => new String[]{ },
	'elfBCProject__Feed' => new String[]{ },
	'elfBCProject__History' => new String[]{ },
	'elfBCProjectPhase__Feed' => new String[]{ },
	'elfBCProjectPhase__History' => new String[]{ },
	'elfBCProjectParticipant__Feed' => new String[]{ },
	'elfBCProjectParticipant__History' => new String[]{ },
	'elfBCProduct__Feed' => new String[]{ },
	'elfBCProduct__History' => new String[]{ },
	'elfBCObject__Feed' => new String[]{ },
	'elfBCObject__History' => new String[]{ },
	'elfBCObjectElement__Feed' => new String[]{ },
	'elfBCObjectElement__History' => new String[]{ },
	'elfBCLead__Feed' => new String[]{ },
	'elfBCLead__History' => new String[]{ },
	'elfBCBuildingSite__Feed' => new String[]{ },
	'elfBCBuildingSite__History' => new String[]{ },
	'elfCodeFusionVM__elfVersion__History' => new String[]{ },
	'PlatformCachePartitionType' => new String[]{ },
	'PlatformCachePartition' => new String[]{ },
	'PlatformAction' => new String[]{ 'RelatedListRecordId', 'TargetUrl', 'TargetObject' },
	'TenantSecret' => new String[]{ 'SecretValueHash', 'Type', 'SecretValueCertificate' },
	'BackgroundOperation' => new String[]{ },
	'NamedCredential' => new String[]{ },
	'ExternalDataSource' => new String[]{ },
	'SecureAgentPluginProperty' => new String[]{ },
	'SecureAgentPlugin' => new String[]{ },
	'SecureAgentsCluster' => new String[]{ },
	'SecureAgent' => new String[]{ },
	'MatchingRuleItem' => new String[]{ },
	'MatchingRule' => new String[]{ 'SobjectSubtype' },
	'DuplicateRecordItem' => new String[]{ },
	'DuplicateRecordSet' => new String[]{ },
	'DuplicateRule' => new String[]{ 'SobjectSubtype', 'LastViewedDate' },
	'TodayGoalShare' => new String[]{ },
	'TodayGoal' => new String[]{ },
	'ListViewChartInstance' => new String[]{ },
	'ListViewChart' => new String[]{ },
	'UserListViewCriterion' => new String[]{ },
	'UserListView' => new String[]{ },
	'InstalledMobileApp' => new String[]{ },
	'WorkAccessShare' => new String[]{ },
	'WorkAccess' => new String[]{ },
	'WorkBadge' => new String[]{ },
	'WorkBadgeDefinitionFeed' => new String[]{ },
	'WorkBadgeDefinitionHistory' => new String[]{ },
	'WorkBadgeDefinitionShare' => new String[]{ },
	'WorkBadgeDefinition' => new String[]{ },
	'WorkThanksShare' => new String[]{ },
	'WorkThanks' => new String[]{ },
	'ProfileSkillEndorsementFeed' => new String[]{ },
	'ProfileSkillEndorsementHistory' => new String[]{ },
	'ProfileSkillEndorsement' => new String[]{ },
	'ProfileSkillUserFeed' => new String[]{ },
	'ProfileSkillUserHistory' => new String[]{ },
	'ProfileSkillUser' => new String[]{ },
	'ProfileSkillFeed' => new String[]{ },
	'ProfileSkillHistory' => new String[]{ },
	'ProfileSkillShare' => new String[]{ },
	'ProfileSkill' => new String[]{ },
	'CustomObjectUserLicenseMetrics' => new String[]{ },
	'TwoFactorInfo' => new String[]{ },
	'UserProvAccountStaging' => new String[]{ },
	'UserProvAccount' => new String[]{ },
	'UserProvMockTarget' => new String[]{ },
	'UserProvisioningLog' => new String[]{ },
	'UserProvisioningRequestShare' => new String[]{ },
	'UserProvisioningRequest' => new String[]{ 'RetryCount', 'ParentId' },
	'UserProvisioningConfig' => new String[]{ },
	'ExternalDataUserAuth' => new String[]{ },
	'ThirdPartyAccountLink' => new String[]{ },
	'OauthToken' => new String[]{ },
	'AuthConfigProviders' => new String[]{ },
	'SamlSsoConfig' => new String[]{ 'SingleLogoutUrl', 'SingleLogoutBinding' },
	'AuthConfig' => new String[]{ },
	'UserAppMenuCustomizationShare' => new String[]{ },
	'UserAppMenuCustomization' => new String[]{ },
	'UserAppMenuItem' => new String[]{ },
	'AppMenuItem' => new String[]{ },
	'AuraDefinition' => new String[]{ },
	'AuraDefinitionBundle' => new String[]{ },
	'SOSSessionActivity' => new String[]{ },
	'SOSSessionFeed' => new String[]{ },
	'SOSSessionHistory' => new String[]{ },
	'SOSSessionShare' => new String[]{ },
	'SOSSession' => new String[]{ },
	'SOSDeployment' => new String[]{ },
	'QuickTextHistory' => new String[]{ },
	'QuickTextShare' => new String[]{ },
	'QuickText' => new String[]{ },
	'EmailDomainKey' => new String[]{ },
	'DatacloudAddress' => new String[]{ },
	'DatacloudDandBCompany' => new String[]{ 'StateCode', 'CountryCode', 'MailingStateCode', 'MailingCountryCode', 'FullAddress', 'SicCodeDesc' },
	'DatacloudOwnedEntity' => new String[]{ },
	'DatacloudPurchaseUsage' => new String[]{ },
	'DandBCompany' => new String[]{ },
	'FlowInterviewShare' => new String[]{ },
	'FlowInterview' => new String[]{ },
	'SessionPermSetActivation' => new String[]{ },
	'CustomPermission' => new String[]{ 'IsProtected' },
	'CustomPermissionDependency' => new String[]{ },
	'PermissionSet' => new String[]{ 'LicenseId', 'IsCustom', 'PermissionsContentWorkspaces', 'PermissionsCanVerifyComment', 'PermissionsDelegatedTwoFactor', 'PermissionsChatterComposeUiCodesnippet', 'PermissionsModerateNetworkUsers', 'PermissionsSubscribeToLightningReports', 'PermissionsAllowLightningLogin', 'PermissionsCampaignInfluence2', 'PermissionsViewDataAssessment', 'PermissionsRemoveDirectMessageMembers', 'PermissionsCanApproveFeedPost', 'PermissionsAddDirectMessageMembers', 'PermissionsAllowViewEditConvertedLeads', 'PermissionsShowCompanyNameAsUserBadge', 'PermissionsAccessCMC', 'PermissionsViewHealthCheck', 'PermissionsManageHealthCheck', 'PermissionsPackaging2', 'PermissionsManageCertificates', 'PermissionsCreateReportInLightning', 'PermissionsPreventClassicExperience', 'PermissionsHideReadByList', 'PermissionsListEmailSend', 'PermissionsFeedPinning', 'PermissionsChangeDashboardColors', 'PermissionsIotUser', 'PermissionsUseWebLink', 'PermissionsViewAllActivities', 'PermissionsSubscribeReportToOtherUsers', 'PermissionsLightningConsoleAllowedForUser', 'PermissionsSubscribeReportsRunAsUser', 'PermissionsSubscribeToLightningDashboards', 'PermissionsApexRestServices', 'PermissionsEnableCommunityAppLauncher', 'PermissionsManageSurveys', 'PermissionsViewRoles', 'HasActivationRequired' },
	'TenantUsageEntitlement' => new String[]{ },
	'GrantedByLicense' => new String[]{ },
	'PermissionSetLicenseAssign' => new String[]{ },
	'PermissionSetLicense' => new String[]{ 'MaximumPermissionsContentWorkspaces', 'MaximumPermissionsCanVerifyComment', 'MaximumPermissionsDelegatedTwoFactor', 'MaximumPermissionsChatterComposeUiCodesnippet', 'MaximumPermissionsModerateNetworkUsers', 'MaximumPermissionsSubscribeToLightningReports', 'MaximumPermissionsAllowLightningLogin', 'MaximumPermissionsCampaignInfluence2', 'MaximumPermissionsViewDataAssessment', 'MaximumPermissionsRemoveDirectMessageMembers', 'MaximumPermissionsCanApproveFeedPost', 'MaximumPermissionsAddDirectMessageMembers', 'MaximumPermissionsAllowViewEditConvertedLeads', 'MaximumPermissionsShowCompanyNameAsUserBadge', 'MaximumPermissionsAccessCMC', 'MaximumPermissionsViewHealthCheck', 'MaximumPermissionsManageHealthCheck', 'MaximumPermissionsPackaging2', 'MaximumPermissionsManageCertificates', 'MaximumPermissionsCreateReportInLightning', 'MaximumPermissionsPreventClassicExperience', 'MaximumPermissionsHideReadByList', 'MaximumPermissionsListEmailSend', 'MaximumPermissionsFeedPinning', 'MaximumPermissionsChangeDashboardColors', 'MaximumPermissionsIotUser', 'MaximumPermissionsUseWebLink', 'MaximumPermissionsViewAllActivities', 'MaximumPermissionsSubscribeReportToOtherUsers', 'MaximumPermissionsLightningConsoleAllowedForUser', 'MaximumPermissionsSubscribeReportsRunAsUser', 'MaximumPermissionsSubscribeToLightningDashboards', 'MaximumPermissionsApexRestServices', 'MaximumPermissionsEnableCommunityAppLauncher', 'MaximumPermissionsManageSurveys', 'MaximumPermissionsViewRoles' },
	'TestSuiteMembership' => new String[]{ },
	'ApexTestSuite' => new String[]{ },
	'ApexEmailNotification' => new String[]{ },
	'FlexQueueItem' => new String[]{ },
	'ProcessInstanceNode' => new String[]{ },
	'ActionLinkTemplate' => new String[]{ },
	'ActionLinkGroupTemplate' => new String[]{ },
	'StreamingChannelShare' => new String[]{ },
	'StreamingChannel' => new String[]{ },
	'Announcement' => new String[]{ },
	'ContentFolder' => new String[]{ },
	'MacroInstruction' => new String[]{ },
	'MacroHistory' => new String[]{ },
	'MacroShare' => new String[]{ },
	'Macro' => new String[]{ 'IsAlohaSupported', 'IsLightningSupported', 'StartingContext' },
	'IdeaComment' => new String[]{ },
	'Idea' => new String[]{ },
	'Pricebook2History' => new String[]{ },
	'Pricebook2' => new String[]{ 'IsArchived' },
	'QuoteTemplateRichTextData' => new String[]{ },
	'QuoteLineItem' => new String[]{ 'OpportunityLineItemId' },
	'QuoteFeed' => new String[]{ },
	'QuoteShare' => new String[]{ },
	'Quote' => new String[]{ 'CanCreateQuoteLineItems' },
	'AccountContactRole' => new String[]{ },
	'SearchPromotionRule' => new String[]{ },
	'CorsWhitelistEntry' => new String[]{ },
	'DataStatistics' => new String[]{ },
	'OwnerChangeOptionInfo' => new String[]{ },
	'UserEntityAccess' => new String[]{ },
	'UserFieldAccess' => new String[]{ },
	'DataType' => new String[]{ },
	'Publisher' => new String[]{ },
	'SearchLayout' => new String[]{ },
	'RelationshipDomain' => new String[]{ 'JunctionIdListNames' },
	'RelationshipInfo' => new String[]{ 'JunctionIdListNames' },
	'PicklistValueInfo' => new String[]{ },
	'EntityParticle' => new String[]{ 'IsComponent', 'IsCompound' },
	'FieldDefinition' => new String[]{ 'IsCompound', 'IsSearchPrefilterable', 'IsPolymorphicForeignKey', 'BusinessOwnerId', 'BusinessStatus', 'SecurityClassification', 'Description' },
	'EntityDefinition' => new String[]{ 'IsProcessEnabled', 'IsMruEnabled', 'InternalSharingModel', 'ExternalSharingModel', 'HasSubtypes', 'IsSubtype', 'IsAutoActivityCaptureEnabled', 'DataStewardId' },
	'EventLogFile' => new String[]{ 'Sequence', 'Interval' },
	'VerificationHistory' => new String[]{ },
	'EmailMessage' => new String[]{ 'ValidatedFromAddress', 'MessageIdentifier', 'ThreadIdentifier', 'IsClientManaged', 'RelatedToId' },
	'AttachedContentNote' => new String[]{ },
	'ContentNote' => new String[]{ 'SharingPrivacy' },
	'ListView' => new String[]{ },
	'AuthSession' => new String[]{ 'IsCurrent' },
	'UserPreference' => new String[]{ },
	'UserLogin' => new String[]{ },
	'UserFeed' => new String[]{ },
	'UserShare' => new String[]{ },
	'User' => new String[]{ 'UserPreferencesPreviewLightning', 'UserPreferencesHideEndUserOnboardingAssistantModal', 'UserPreferencesHideLightningMigrationModal', 'UserPreferencesHideSfxWelcomeMat', 'UserPreferencesHideBiggerPhotoCallout', 'UserPreferencesGlobalNavBarWTShown', 'UserPreferencesGlobalNavGridMenuWTShown', 'UserPreferencesCreateLEXAppsWTShown', 'UserPreferencesFavoritesWTShown', 'UserPreferencesRecordHomeSectionCollapseWTShown', 'UserPreferencesRecordHomeReservedWTShown', 'UserPreferencesFavoritesShowTopFavorites', 'UserPreferencesExcludeMailAppAttachments', 'UserPreferencesSuppressTaskSFXReminders', 'UserPreferencesSuppressEventSFXReminders', 'UserPreferencesPreviewCustomTheme', 'UserPreferencesHasCelebrationBadge', 'IsExtIndicatorVisible', 'OutOfOfficeMessage', 'MediumPhotoUrl', 'SmallBannerPhotoUrl', 'MediumBannerPhotoUrl' },
	'TopicAssignment' => new String[]{ },
	'TopicFeed' => new String[]{ },
	'TopicLocalization' => new String[]{ },
	'Topic' => new String[]{ },
	'KnowledgeableUser' => new String[]{ },
	'EmailServicesAddress' => new String[]{ 'DeveloperName' },
	'EmailServicesFunction' => new String[]{ },
	'LoginGeo' => new String[]{ },
	'AuthProvider' => new String[]{ },
	'ConnectedApplication' => new String[]{ 'OptionsIsInternal' },
	'CustomBrandAsset' => new String[]{ 'AssetSourceId' },
	'CustomBrand' => new String[]{ },
	'OrgWideEmailAddress' => new String[]{ },
	'DomainSite' => new String[]{ },
	'Domain' => new String[]{ },
	'SiteFeed' => new String[]{ },
	'SiteHistory' => new String[]{ },
	'Site' => new String[]{ 'OptionsAllowStandardPortalPages', 'OptionsCspUpgradeInsecureRequests', 'OptionsContentSniffingProtection', 'OptionsBrowserXssProtection', 'OptionsReferrerPolicyOriginWhenCrossOrigin' },
	'CategoryData' => new String[]{ },
	'CategoryNodeLocalization' => new String[]{ },
	'CategoryNode' => new String[]{ },
	'ActivityHistory' => new String[]{ 'AlternateDetailId' },
	'OpenActivity' => new String[]{ 'AlternateDetailId' },
	'LookedUpFromActivity' => new String[]{ },
	'DeclinedEventRelation' => new String[]{ },
	'UndecidedEventRelation' => new String[]{ },
	'AcceptedEventRelation' => new String[]{ },
	'EventWhoRelation' => new String[]{ },
	'TaskWhoRelation' => new String[]{ },
	'EventRelation' => new String[]{ },
	'TaskRelation' => new String[]{ },
	'EventFeed' => new String[]{ },
	'Event' => new String[]{ },
	'TaskFeed' => new String[]{ },
	'Task' => new String[]{ },
	'SetupAuditTrail' => new String[]{ 'ResponsibleNamespacePrefix' },
	'SetupEntityAccess' => new String[]{ },
	'FieldPermissions' => new String[]{ },
	'ObjectPermissions' => new String[]{ },
	'PermissionSetAssignment' => new String[]{ },
	'Profile' => new String[]{ 'PermissionsContentWorkspaces', 'PermissionsCanVerifyComment', 'PermissionsDelegatedTwoFactor', 'PermissionsChatterComposeUiCodesnippet', 'PermissionsModerateNetworkUsers', 'PermissionsSubscribeToLightningReports', 'PermissionsAllowLightningLogin', 'PermissionsCampaignInfluence2', 'PermissionsViewDataAssessment', 'PermissionsRemoveDirectMessageMembers', 'PermissionsCanApproveFeedPost', 'PermissionsAddDirectMessageMembers', 'PermissionsAllowViewEditConvertedLeads', 'PermissionsShowCompanyNameAsUserBadge', 'PermissionsAccessCMC', 'PermissionsViewHealthCheck', 'PermissionsManageHealthCheck', 'PermissionsPackaging2', 'PermissionsManageCertificates', 'PermissionsCreateReportInLightning', 'PermissionsPreventClassicExperience', 'PermissionsHideReadByList', 'PermissionsListEmailSend', 'PermissionsFeedPinning', 'PermissionsChangeDashboardColors', 'PermissionsIotUser', 'PermissionsUseWebLink', 'PermissionsViewAllActivities', 'PermissionsSubscribeReportToOtherUsers', 'PermissionsLightningConsoleAllowedForUser', 'PermissionsSubscribeReportsRunAsUser', 'PermissionsSubscribeToLightningDashboards', 'PermissionsApexRestServices', 'PermissionsEnableCommunityAppLauncher', 'PermissionsManageSurveys', 'PermissionsViewRoles' },
	'UserPackageLicense' => new String[]{ },
	'PackageLicense' => new String[]{ },
	'UserLicense' => new String[]{ 'UsedLicensesLastUpdated' },
	'StaticResource' => new String[]{ },
	'ApexComponent' => new String[]{ },
	'ApexPage' => new String[]{ },
	'UserRecordAccess' => new String[]{ },
	'QueueSobject' => new String[]{ },
	'GroupMember' => new String[]{ },
	'Group' => new String[]{ },
	'UserRole' => new String[]{ },
	'ApexTestQueueItem' => new String[]{ 'TestRunResultId' },
	'AsyncApexJob' => new String[]{ },
	'ApexTestResult' => new String[]{ 'ApexTestRunResultId', 'RunTime' },
	'ApexLog' => new String[]{ },
	'ApexTrigger' => new String[]{ },
	'ApexClass' => new String[]{ },
	'ProcessInstanceHistory' => new String[]{ },
	'ProcessInstanceWorkitem' => new String[]{ },
	'ProcessInstanceStep' => new String[]{ },
	'ProcessInstance' => new String[]{ },
	'ProcessNode' => new String[]{ },
	'ProcessDefinition' => new String[]{ },
	'AssignmentRule' => new String[]{ },
	'DashboardComponentFeed' => new String[]{ },
	'DashboardComponent' => new String[]{ },
	'DashboardFeed' => new String[]{ },
	'Dashboard' => new String[]{ 'ColorPalette', 'ChartTheme' },
	'ReportFeed' => new String[]{ },
	'Report' => new String[]{ },
	'SubscriberPackage' => new String[]{ 'NamespacePrefix' },
	'DatedConversionRate' => new String[]{ },
	'CurrencyType' => new String[]{ },
	'PushTopic' => new String[]{ },
	'FeedRevision' => new String[]{ },
	'ChatterConversationMember' => new String[]{ },
	'ChatterConversation' => new String[]{ },
	'ChatterMessage' => new String[]{ },
	'ChatterActivity' => new String[]{ },
	'CollaborationInvitation' => new String[]{ },
	'CollaborationGroupMemberRequest' => new String[]{ },
	'CollaborationGroupMember' => new String[]{ },
	'CollaborationGroupFeed' => new String[]{ },
	'CollaborationGroup' => new String[]{ 'MediumPhotoUrl' },
	'EntitySubscription' => new String[]{ },
	'FeedPollVote' => new String[]{ },
	'FeedPollChoice' => new String[]{ },
	'FeedAttachment' => new String[]{ },
	'FeedLike' => new String[]{ },
	'FeedComment' => new String[]{ 'SystemModstamp', 'IsRichText', 'IsVerified', 'Status' },
	'FeedTrackedChange' => new String[]{ },
	'FeedItem' => new String[]{ 'HasFeedEntity', 'HasVerifiedComment', 'Status' },
	'CronTrigger' => new String[]{ },
	'CronJobDetail' => new String[]{ },
	'NoteAndAttachment' => new String[]{ },
	'Note' => new String[]{ },
	'ContentFolderMember' => new String[]{ },
	'ContentFolderLink' => new String[]{ 'EnableFolderStatus' },
	'OwnedContentDocument' => new String[]{ },
	'CombinedAttachment' => new String[]{ },
	'AttachedContentDocument' => new String[]{ },
	'ContentDistributionView' => new String[]{ },
	'ContentDistribution' => new String[]{ 'ContentDownloadUrl', 'PdfDownloadUrl' },
	'ContentWorkspaceDoc' => new String[]{ },
	'ContentWorkspace' => new String[]{ 'ShouldAddCreatorMembership', 'RootContentFolderId', 'NamespacePrefix', 'DeveloperName' },
	'ContentFolderItem' => new String[]{ },
	'FolderedContentDocument' => new String[]{ },
	'ContentDocumentLink' => new String[]{ },
	'ContentDocumentFeed' => new String[]{ },
	'ContentDocumentHistory' => new String[]{ },
	'ContentDocument' => new String[]{ 'SharingPrivacy', 'ContentAssetId' },
	'ContentVersionHistory' => new String[]{ },
	'ContentVersion' => new String[]{ 'ContentBodyId', 'SharingPrivacy', 'IsAssetEnabled' },
	'CallCenter' => new String[]{ },
	'AdditionalNumber' => new String[]{ },
	'Holiday' => new String[]{ },
	'SolutionFeed' => new String[]{ },
	'SolutionHistory' => new String[]{ },
	'Solution' => new String[]{ },
	'CaseSolution' => new String[]{ },
	'CaseContactRole' => new String[]{ },
	'CaseFeed' => new String[]{ },
	'CaseTeamTemplateRecord' => new String[]{ },
	'CaseTeamRole' => new String[]{ },
	'CaseTeamMember' => new String[]{ },
	'CaseTeamTemplateMember' => new String[]{ },
	'CaseTeamTemplate' => new String[]{ },
	'CaseComment' => new String[]{ },
	'CaseHistory' => new String[]{ },
	'CaseShare' => new String[]{ },
	'Case' => new String[]{ 'ContactPhone', 'ContactMobile', 'ContactEmail', 'ContactFax' },
	'BusinessHours' => new String[]{ 'LastViewedDate' },
	'AssetFeed' => new String[]{ },
	'AssetHistory' => new String[]{ },
	'Asset' => new String[]{ 'ProductCode', 'AssetProvidedById', 'AssetServicedById', 'IsInternal', 'AssetLevel', 'StockKeepingUnit' },
	'Product2Feed' => new String[]{ },
	'Product2History' => new String[]{ },
	'Product2' => new String[]{ 'ExternalDataSourceId', 'ExternalId', 'DisplayUrl', 'QuantityUnitOfMeasure', 'StockKeepingUnit' },
	'PricebookEntry' => new String[]{ },
	'QuoteDocument' => new String[]{ },
	'Period' => new String[]{ 'FullyQualifiedLabel' },
	'FiscalYearSettings' => new String[]{ },
	'Attachment' => new String[]{ },
	'ForecastShare' => new String[]{ },
	'OpportunityPartner' => new String[]{ },
	'AccountPartner' => new String[]{ },
	'Partner' => new String[]{ },
	'AccountTeamMember' => new String[]{ 'PhotoUrl', 'Title', 'OpportunityAccessLevel', 'CaseAccessLevel', 'ContactAccessLevel' },
	'UserAccountTeamMember' => new String[]{ },
	'OpportunityCompetitor' => new String[]{ },
	'OpportunityLineItem' => new String[]{ },
	'OpportunityHistory' => new String[]{ },
	'OpportunityContactRole' => new String[]{ },
	'AccountContactRelation' => new String[]{ },
	'OpportunityFeed' => new String[]{ },
	'OpportunityFieldHistory' => new String[]{ },
	'OpportunityShare' => new String[]{ },
	'Opportunity' => new String[]{ 'IqScore' },
	'LeadFeed' => new String[]{ },
	'LeadHistory' => new String[]{ },
	'LeadShare' => new String[]{ },
	'Lead' => new String[]{ },
	'ContactFeed' => new String[]{ },
	'ContactHistory' => new String[]{ },
	'ContactShare' => new String[]{ },
	'Contact' => new String[]{ },
	'AccountFeed' => new String[]{ },
	'AccountHistory' => new String[]{ },
	'AccountShare' => new String[]{ },
	'Account' => new String[]{ },
	'CampaignMember' => new String[]{ },
	'CampaignMemberStatus' => new String[]{ },
	'CampaignFeed' => new String[]{ },
	'CampaignHistory' => new String[]{ },
	'CampaignShare' => new String[]{ },
	'Campaign' => new String[]{ },
	'AggregateResult' => new String[]{ },
	'ClientBrowser' => new String[]{ },
	'LoginIp' => new String[]{ },
	'BrandTemplate' => new String[]{ },
	'DocumentAttachmentMap' => new String[]{ },
	'WebLinkLocalization' => new String[]{ },
	'WebLink' => new String[]{ },
	'Folder' => new String[]{ },
	'Document' => new String[]{ },
	'ScontrolLocalization' => new String[]{ },
	'Scontrol' => new String[]{ 'IsDeleted' },
	'MailmergeTemplate' => new String[]{ },
	'BusinessProcess' => new String[]{ },
	'RecordTypeLocalization' => new String[]{ },
	'RecordType' => new String[]{ },
	'ContractStatus' => new String[]{ },
	'TaskStatus' => new String[]{ },
	'TaskPriority' => new String[]{ },
	'PartnerRole' => new String[]{ },
	'SolutionStatus' => new String[]{ },
	'CaseStatus' => new String[]{ },
	'LeadStatus' => new String[]{ },
	'OpportunityStage' => new String[]{ },
	'ContractContactRole' => new String[]{ },
	'OrderItemFeed' => new String[]{ },
	'OrderItemHistory' => new String[]{ },
	'OrderFeed' => new String[]{ },
	'OrderHistory' => new String[]{ },
	'OrderShare' => new String[]{ },
	'Order' => new String[]{ },
	'ContractFeed' => new String[]{ },
	'ContractHistory' => new String[]{ },
	'Contract' => new String[]{ }
};
*/


}