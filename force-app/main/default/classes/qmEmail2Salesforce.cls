/*_____________________________________________________________________________________________________________________________________

(c)2012-2024 elastify GmbH & Co. KG
All rights reserved.

<class name="" longname="">
	<description>

	</description>
	<require>
	</require>
	<changelog>
        <v n="0.1.12"> added Leading Entity																	(2024-12-02, wegener) </v>	
        <v n="0.1.11"> added Lead Owner Assignment															(2022-10-13, wegener) </v>	
        <v n="0.1.11"> added Lead Owner Assignment															(2022-10-13, wegener) </v>	
        <v n="0.1.10"> modified case 3 (field length)														(2022-08-04, wegener) </v>
        <v n="0.1.9"> added	SPAM catching & Campaign Lookup													(2022-06-09, villalta) </v>
        <v n="0.1.8"> added	subject != null condition														(2022-05-31, villalta) </v>
        <v n="0.1.7"> added registrationNewLeadHtml() + new Case											(2022-05-13, villalta) </v>
        <v n="0.1.6"> added Campaign Query + Logic															(2022-04-28, villalta) </v>
        <v n="0.1.5"> modified universal case																(2021-10-27, aji) </v>
        <v n="0.1.4"> modified universal case																(2021-10-12, wegener) </v>
        <v n="0.1.3"> modified universal case																(2021-10-08, aji) </v>
        <v n="0.1.2"> create universal case																	(2021-06-29, aji) </v>
        <v n="0.1.2"> modified case 1, case 2																(2021-06-08, wegener) </v>
        <v n="0.1.1"> handle different language																(2021-05-03, aji) </v>
        <v n="0.1.0"> created																				(2021-04-23, aji) </v>
	</changelog>
</class>

_____________________________________________________________________________________________________________________________________*/


global class qmEmail2Salesforce implements Messaging.InboundEmailHandler {
	global Messaging.InboundEmailResult handleInboundEmail(Messaging.InboundEmail email, Messaging.InboundEnvelope envelope) {
		Messaging.InboundEmailResult result 					= new Messaging.InboundEmailresult();
		try {
			// 
			String emailFrom 									= email.replyTo;
			String subject 										= email.subject;
			String plainTextBody 								= email.plainTextBody;
			
			// Case 1: configuration a HP-Workstation
			// if(  subject.contains('HP') 
			//   && subject.contains('Workstation') 
		 // 	) {
			// 	this.configurationHpWorkstation(email);
			// }
			// Case 2: registration to download Whitepaper Simplifying Cloud Management
			// if( subject.contains('CAM-000013')
		 // 	) {
			// 	this.registrationToDownloadWhitepaper(email);
			// }
			
			// Case 3: registration new Lead
			// if( true
			// 	&& !subject.contains('CAM-000013')
			// 	&& !subject.contains('HP') 
			// 	&& !subject.contains('Workstation')
			// ) {
				// this.registrationNewLead(email);
			// }
			if(email.subject == null && email.plainTextBody == null){
				// xt.logMail('SPAM :: qmEmail2Salesforce.handleInboundEmail Exception',e);
				xt.logMail('SPAM :: qmEmail2Salesforce.handleInboundEmail email',email);
			} else if( subject != null && (subject.contains('CAM-000035') || subject.contains('CAM-000039')) ){
				this.registrationNewLeadHtml(email);
			} else {
				this.registrationNewLead(email);
			}
		} catch(Exception e) {
			xt.logMail('ERROR :: qmEmail2Salesforce.handleInboundEmail Exception',e);
			xt.logMail('ERROR :: qmEmail2Salesforce.handleInboundEmail email',email);
		}
		
		return result;
	}
	
	// Case 2: registration to download Whitepaper
	//_____________________________________________________________________________________________________________________________________
	public Map<String, String> configurationHpWorkstation(Messaging.InboundEmail email) {
		
		try {
			// CONST
			Map<String,String> countriesCoding = new Map<String,String>{
				'Deutschland' => 'DE',
				'Germany' => 'DE',
				'Österreich' => 'AT',
				'Austria' => 'AT',
				'Bulgarien' => 'BG',
				'Tschechien' => 'CZ',
				'Dänemark' => 'DK',
				'Estland' => 'EE',
				'Irland' => 'IE',
				'Griechenland' => 'GR',
				'Spanien' => 'ES',
				'Frankreich' => 'FR',
				'Kroatien' => 'HR',
				'Italien' => 'IT',
				'Zypern' => 'CY',
				'Lettland' => 'LV',
				'Litauen' => 'LT',
				'Luxemburg' => 'LU',
				'Ungarn' => 'HU',
				'Malta' => 'MT',
				'Niederlande' => 'NL',
				'Polen' => 'PL',
				'Portugal' => 'PT',
				'Rumänien' => 'RO',
				'Slowakei' => 'SK',
				'Finnland' => 'FI',
				'Schweden' => 'SE',
				'DE' => 'DE',
				'GER' => 'DE',
				'AT' => 'AT',
				'BG' => 'BG',
				'CZ' => 'CZ',
				'DK' => 'DK',
				'EE' => 'EE',
				'IE' => 'IE',
				'GR' => 'GR',
				'ES' => 'ES',
				'FR' => 'FR',
				'HR' => 'HR',
				'IT' => 'IT',
				'CY' => 'CY',
				'LV' => 'LV',
				'LT' => 'LT',
				'LU' => 'LU',
				'HU' => 'HU',
				'MT' => 'MT',
				'NL' => 'NL',
				'PL' => 'PL',
				'PT' => 'PT',
				'RO' => 'RO',
				'SK' => 'SK',
				'FI' => 'FI',
				'SE' => 'SE'			
			};
			String 		campaignNumber  								= 'CAM-000012';
	
			// PROCESS
			String 		plainTextBody 									= email.plainTextBody;
			Lead 		lead 											= new Lead();
			
			if(plainTextBody.contains('First Name:')) {
				lead.FirstName			 							= (plainTextBody.stripHtmlTags().substringAfter('First Name:'			).substringBefore('Last Name'))			.replace('>','').replace('\n','').replace('*','').trim().left(80);
			}
			if(plainTextBody.contains('Title:')) {
				lead.Salutation			 							= (plainTextBody.stripHtmlTags().substringAfter('Title:'				).substringBefore('First Name'))		.replace('>','').replace('\n','').replace('*','');
			}
			if(plainTextBody.contains('Phone:')) {
				lead.Phone			 								= (plainTextBody.stripHtmlTags().substringAfter('Phone:'				).substringBefore('Speed up quotation')).replace('>','').replace('\n','').replace('*','');
			}
			lead.LastName  											= (plainTextBody.stripHtmlTags().substringAfter('Last Name:'			).substringBefore('Company'))			.replace('>','').replace('\n','').replace('*','').trim().left(80);
			lead.Company 											= (plainTextBody.stripHtmlTags().substringAfter('Company:'				).substringBefore('Email'))				.replace('>','').replace('\n','').replace('*','').trim().left(80);
			lead.Email  											= (
																		plainTextBody.stripHtmlTags().substringBefore('Data Privacy Policy'	).substringAfterLast('Email:').substringBefore('Phone').replace('>','').replace('\n','').replace('*','')
																	).substringBefore('<mailto').substringBefore('&lt;mailto').trim().left(40);
			lead.LeadSource											= 'Web';
			lead.Leading_Entity__c									= 'Qvest Germany';
			lead													= handleRequiredFields(lead);
			insert lead;


			Campaign[] 	camps											= (Campaign[]) Database.query( xs.soql(''
				+ ' select Id '
				+ ' from Campaign' 					
				+ ' where qmCampaignNumber__c  = :campaignNumber ' 
			));
			if(camps.size() > 0) {
				CampaignMember cm										= New CampaignMember(
							CampaignId									= camps[0].Id,
							LeadId										= lead.Id, 
							Status										= 'Registered'
				);
				insert cm;
			}
			
			// Attach email as email Messaging
			EmailMessage 					em 							= new EmailMessage();
			em.FromAddress 												= email.fromAddress;
			em.FromName     											= email.fromName.abbreviate(1000);
			em.Subject   												= email.subject.abbreviate(3000);
			em.TextBody    												= email.plainTextBody.abbreviate(32000);
			em.HtmlBody     											= email.htmlBody.abbreviate(32000);
			em.status  													= '0';
			em.ToAddress  												= String.join(email.toAddresses, ',');
			if(email.ccAddresses != null) {
				em.CcAddress  											= String.join(email.ccAddresses, ',');
			}
			insert em;
			EmailMessageRelation 			emr							= new EmailMessageRelation();
			emr.EmailMessageId											= em.Id;
			emr.RelationAddress											= em.FromAddress;
			emr.RelationId												= lead.Id;
			emr.RelationType											= 'OtherAddress';
			insert emr;
			em.toIds 													= new String[]{lead.Id};
			this.createContentVersions(email, em);
			em.status  													= '3';
			update em;
			// END
		} catch(Exception e) {
			xt.logMail('ERROR :: qmEmail2Salesforce.configurationHpWorkstation Exception',e);
			xt.logMail('ERROR :: qmEmail2Salesforce.configurationHpWorkstation email',email);
		}
		return xt.denull(new Map<String,String>{null => null});
	}

	
	

	// Case 2: registration to download Whitepaper
	//_____________________________________________________________________________________________________________________________________
	public Map<String, String> registrationToDownloadWhitepaper(Messaging.InboundEmail email) {
		try {
			// CONST
			Map<String,String> countriesCoding = new Map<String,String>{
				'Deutschland' => 'DE',
				'Germany' => 'DE',
				'Österreich' => 'AT',
				'Austria' => 'AT',
				'Bulgarien' => 'BG',
				'Tschechien' => 'CZ',
				'Dänemark' => 'DK',
				'Estland' => 'EE',
				'Irland' => 'IE',
				'Griechenland' => 'GR',
				'Spanien' => 'ES',
				'Frankreich' => 'FR',
				'Kroatien' => 'HR',
				'Italien' => 'IT',
				'Zypern' => 'CY',
				'Lettland' => 'LV',
				'Litauen' => 'LT',
				'Luxemburg' => 'LU',
				'Ungarn' => 'HU',
				'Malta' => 'MT',
				'Niederlande' => 'NL',
				'Polen' => 'PL',
				'Portugal' => 'PT',
				'Rumänien' => 'RO',
				'Slowakei' => 'SK',
				'Finnland' => 'FI',
				'Schweden' => 'SE',
				'DE' => 'DE',
				'GER' => 'DE',
				'AT' => 'AT',
				'BG' => 'BG',
				'CZ' => 'CZ',
				'DK' => 'DK',
				'EE' => 'EE',
				'IE' => 'IE',
				'GR' => 'GR',
				'ES' => 'ES',
				'FR' => 'FR',
				'HR' => 'HR',
				'IT' => 'IT',
				'CY' => 'CY',
				'LV' => 'LV',
				'LT' => 'LT',
				'LU' => 'LU',
				'HU' => 'HU',
				'MT' => 'MT',
				'NL' => 'NL',
				'PL' => 'PL',
				'PT' => 'PT',
				'RO' => 'RO',
				'SK' => 'SK',
				'FI' => 'FI',
				'SE' => 'SE'			
			};
			String 		campaignNumber  								= 'CAM-000013';
	
			// PROCESS
			String 		plainTextBody 									= email.plainTextBody;
			Lead 		lead 											= new Lead();
			
			if(plainTextBody.contains('First name:')) {
				lead.FirstName			 							= (plainTextBody.substringAfter('First name:'		).substringBefore('\n')).stripHtmlTags().replace('> ','').replace('*','').trim().left(80);
			}
			if(plainTextBody.contains('Salutation:')) {
				lead.Salutation			 							= (plainTextBody.substringAfter('Salutation:'		).substringBefore('\n')).stripHtmlTags().replace('> ','').replace('*','');
			}
			if(plainTextBody.contains('Phone:')) {
				lead.Phone			 								= (plainTextBody.substringAfter('Phone:'			).substringBefore('\n')).stripHtmlTags().replace('> ','').replace('*','');
			}
			
			lead.LastName  											= (plainTextBody.substringAfter('Last name:'		).substringBefore('\n')).stripHtmlTags().replace('> ','').replace('*','').trim().left(80);
			lead.Company 											= (plainTextBody.substringAfter('Company:'			).substringBefore('\n')).stripHtmlTags().replace('> ','').replace('*','').trim().left(80);
			if(plainTextBody.contains('Email:')) {
				lead.Email  										= (
																		plainTextBody.substringBefore('Data Privacy'	).substringAfterLast('Email:').substringBefore('\n')
																	).substringBefore('<mailto').substringBefore('&lt;mailto').stripHtmlTags().replace('> ','').replace('*','').trim().left(40)
				;
			}
			if(plainTextBody.contains('Webform Language:')) {
				lead.qmMailingLanguage__c			 				= (plainTextBody.substringAfter('Webform Language:'	).substringBefore('\n')).stripHtmlTags().replace('> ','').replace('*','').trim();
			}
			if(plainTextBody.contains('Country:')) {
				lead.CountryCode 			 						= countriesCoding.get((plainTextBody.substringAfter('Country:'	).substringBefore('\n')).stripHtmlTags().replace('> ','').replace('*','').trim());
			}
			lead.LeadSource											= 'Web';
			lead.Leading_Entity__c									= 'Qvest Germany';
			lead													= handleRequiredFields(lead);
			insert lead;


			Campaign[] 	camps											= (Campaign[]) Database.query( xs.soql(''
				+ ' select Id '
				+ ' from Campaign' 					
				+ ' where qmCampaignNumber__c  = :campaignNumber ' 
			));
			if(camps.size() > 0) {
				CampaignMember cm										= New CampaignMember(
							CampaignId									= camps[0].Id,
							LeadId										= lead.Id, 
							Status										= 'Registered'
				);
				insert cm;
			}

/*			
			// Attach email as email Messaging
			EmailMessage 					em 							= new EmailMessage();
			em.FromAddress 												= email.fromAddress;
			em.FromName     											= email.fromName.abbreviate(1000);
			em.Subject   												= email.subject.abbreviate(3000);
			em.TextBody    												= email.plainTextBody.abbreviate(32000);
			em.HtmlBody     											= email.htmlBody.abbreviate(32000);
			em.status  													= '0';
			em.ToAddress  												= String.join(email.toAddresses, ',');
			if(email.ccAddresses != null) {
				em.CcAddress  											= String.join(email.ccAddresses, ',');
			}
			insert em;
			EmailMessageRelation 			emr							= new EmailMessageRelation();
			emr.EmailMessageId											= em.Id;
			emr.RelationAddress											= em.FromAddress;
			emr.RelationId												= lead.Id;
			emr.RelationType											= 'OtherAddress';
			insert emr;
			em.toIds 													= new String[]{lead.Id};
			this.createContentVersions(email, em);
			em.status  													= '3';
			update em;
			// END
*/
		} catch(Exception e) {
			xt.logMail('ERROR :: qmEmail2Salesforce.registrationToDownloadWhitepaper Exception',e);
			xt.logMail('ERROR :: qmEmail2Salesforce.registrationToDownloadWhitepaper email',email);
			
		}
		return xt.denull(new Map<String,String>{null => null});
	}
	
	
	// Case 3: registration new Lead (universal case)
	//_____________________________________________________________________________________________________________________________________
	public Map<String, String> registrationNewLead(Messaging.InboundEmail email) {
		try {
		
			String 		subject 										= email.subject;
			String 		htmlBody 										= email.htmlBody;
			String 		campaignNumber  								= null;
			Campaign	camp											= null;
			// String 		plainTextBody 									= email.plainTextBody;
			if(subject != null && Pattern.matches('.*(CAM-\\d\\d\\d\\d\\d\\d).*',subject)) {
				campaignNumber											= 'CAM-' + subject.substringAfterLast('CAM-').substring(0,6);
			}
			if( campaignNumber != null) {
				Campaign[] 	camps										= (Campaign[]) Database.query( xs.soql(''
					+ ' select Id, qmBusinessArea__c'
					+ ', qmTypeOfRequest__c'
					+ ', qmProduct__c '
					+ ' from Campaign' 					
					+ ' where qmCampaignNumber__c  = :campaignNumber ' 
				));
				if(camps.size() > 0){
					camp												= camps[0];
				}
			}
			// PROCESS
			
			Lead 		lead 											= new Lead();
			
			if(htmlBody.contains('First name:')) {
				lead.FirstName			 								=	(htmlBody.substringAfter('First name:')
																			.substringBefore('</div>'))
																			.stripHtmlTags()
																			.replace('> ','')
																			.replace('*','')
																			.trim()
																			.left(40);
			}
			if(htmlBody.contains('Salutation:')) {
				lead.Salutation			 								=	(htmlBody.substringAfter('Salutation:')
																			.substringBefore('</div>'))
																			.stripHtmlTags()
																			.replace('> ','')
																			.replace('*','')
																			.left(40);
			}
			if(htmlBody.contains('Phone:')) {
				lead.Phone			 									=	(htmlBody.substringAfter('Phone:')
																			.substringBefore('</div>'))
																			.stripHtmlTags()
																			.replace('> ','')
																			.replace('*','')
																			.left(40);
			}
			lead.LastName  												=	(htmlBody.substringAfter('Last name:')
																			.substringBefore('</div>'))
																			.stripHtmlTags().replace('> ','')
																			.replace('*','')
																			.trim()
																			.left(80);
			lead.Company 												=	(htmlBody.substringAfter('Company:')
																			.substringBefore('</div>'))
																			.stripHtmlTags()
																			.replace('> ','')
																			.replace('*','')
																			.trim()
																			.left(80);
			if(htmlBody.contains('Email:')) {
				lead.Email  											=	(htmlBody.substringAfter('Email:')
																			.substringBefore('</div>'))
																			.stripHtmlTags()
																			.replace('> ','')
																			.replace('*','')
																			.trim()
																			.left(40);
			}
			if(htmlBody.contains('Webform Language:')) {
				lead.qmMailingLanguage__c			 					=	(htmlBody.substringAfter('Webform Language:')
																			.substringBefore('</div>'))
																			.stripHtmlTags()
																			.replace('> ','')
																			.replace('*','')
																			.trim()
																			.left(2);
			}
			if(htmlBody.contains('Country:')) {
				// lead.CountryCode 			 						= countriesCoding.get((htmlBody.substringAfter('Country:'	).substringBefore('</div>')).stripHtmlTags().replace('> ','').replace('*','').trim());
				lead.CountryCode 			 							=	(htmlBody.substringAfter('Country:')
																			.substringBefore('</div>'))
																			.stripHtmlTags()
																			.replace('> ','')
																			.replace('*','')
																			.trim()
																			.left(2);
			}
			if(htmlBody.contains('Message:')) {
				lead.Description			 							=	(htmlBody.substringAfter('Message:')
																			.substringBefore('</div>'))
																			.stripHtmlTags()
																			.replace('> ','')
																			.replace('*','')
																			.trim()
																			.left(32000);
			}
			if(camp != null){
				lead.qmBusinessArea__c									=	camp.qmBusinessArea__c;
				lead.qmTypeOfRequest__c									=	camp.qmTypeOfRequest__c;
				lead.qmProduct__c										=	camp.qmProduct__c;
			}


			lead.LeadSource												= 'Web';
			lead.Leading_Entity__c										= 'Qvest Germany';
			lead.qmCampaign__c											= camp.Id;
			lead														= handleRequiredFields(lead);
			insert lead;

		
			if(camp != null) {
				CampaignMember cm										= New CampaignMember(
							CampaignId									= camp.Id,
							LeadId										= lead.Id, 
							Status										= 'Registered'
				);
				insert cm;
			}
			

			
			// Attach email as email Messaging
			EmailMessage 					em 							= new EmailMessage();
			em.FromAddress 												= email.fromAddress;
			em.FromName     											= email.fromName.abbreviate(1000);
			em.Subject   												= email.subject.abbreviate(3000);
			em.TextBody    												= (email.plainTextBody != null)? email.plainTextBody.abbreviate(32000) : email.htmlBody.stripHtmlTags().abbreviate(32000);
			em.HtmlBody     											= email.htmlBody.abbreviate(32000);
			em.status  													= '0';
			em.ToAddress  												= String.join(email.toAddresses, ',');
			if(email.ccAddresses != null) {
				em.CcAddress  											= String.join(email.ccAddresses, ',');
			}
			insert em;
			EmailMessageRelation 			emr							= new EmailMessageRelation();
			emr.EmailMessageId											= em.Id;
			emr.RelationAddress											= em.FromAddress;
			emr.RelationId												= lead.Id;
			emr.RelationType											= 'OtherAddress';
			insert emr;
			em.toIds 													= new String[]{lead.Id};
			this.createContentVersions(email, em);
			em.status  													= '3';
			update em;
			// END

		} catch(Exception e) {
			xt.logMail('ERROR :: qmEmail2Salesforce.registrationNewLead Exception',e);
			xt.logMail('ERROR :: qmEmail2Salesforce.registrationNewLead email',email);
		}
		return xt.denull(new Map<String,String>{null => null});
	}
	
	// Case 3.5: registration new Lead (no plainTextBody/ CAM-000035)
	//_____________________________________________________________________________________________________________________________________
	public Map<String, String> registrationNewLeadHtml(Messaging.InboundEmail email) {
		try {
		
			String 		subject 										= email.subject;
			String 		htmlBody 										= email.htmlBody;
			String 		campaignNumber  								= null;
			Campaign	camp											= null;
			// String 		plainTextBody 									= email.plainTextBody;
			// xt.logMail('DEBUG :: qmEmail2Salesforce.registrationNewLeadHtml CHECKPOINT');
			if(subject != null && Pattern.matches('.*(CAM-\\d\\d\\d\\d\\d\\d).*',subject)) {
				campaignNumber											= 'CAM-' + subject.substringAfterLast('CAM-').substring(0,6);
			}
			if( campaignNumber != null) {
				Campaign[] 	camps										= (Campaign[]) Database.query( xs.soql(''
					+ ' select Id, qmBusinessArea__c'
					+ ', qmTypeOfRequest__c'
					+ ', qmProduct__c '
					+ ' from Campaign' 					
					+ ' where qmCampaignNumber__c  = :campaignNumber ' 
				));
				if(camps.size() > 0){
					camp												= camps[0];
				}
			}
			// PROCESS
			
			Lead 		lead 											= new Lead();
			
			if(htmlBody.contains('Webform Language:')) {
				lead.qmMailingLanguage__c			 					=	(htmlBody.substringAfter('Webform Language:')
																			.substringBefore('</p>'))
																			.stripHtmlTags()
																			.replace('> ','')
																			.replace('*','')
																			.trim()
																			.left(2);
			}
			if(htmlBody.contains('Salutation:')) {
				lead.Salutation			 								=	(htmlBody.substringAfter('Salutation:')
																			.substringBefore('</p>'))
																			.stripHtmlTags()
																			.replace('> ','')
																			.replace('*','')
																			.left(40);
			}
			if(htmlBody.contains('First name:')) {
				lead.FirstName			 								=	(htmlBody.substringAfter('First name:')
																			.substringBefore('</p>'))
																			.stripHtmlTags()
																			.replace('> ','')
																			.replace('*','')
																			.trim()
																			.left(40);
			}
			lead.LastName  												=	(htmlBody.substringAfter('Last name:')
																			.substringBefore('</p>'))
																			.stripHtmlTags().replace('> ','')
																			.replace('*','')
																			.trim()
																			.left(80);
			lead.Company 												=	(htmlBody.substringAfter('Company:')
																			.substringBefore('</p>'))
																			.stripHtmlTags()
																			.replace('> ','')
																			.replace('*','')
																			.trim()
																			.left(80);
			if(htmlBody.contains('Email:')) {
				lead.Email  											=	(htmlBody.substringAfter('Email:')
																			.substringBefore('</p>'))
																			.stripHtmlTags()
																			.replace('> ','')
																			.replace('*','')
																			.trim()
																			.left(40);
			}
			if(htmlBody.contains('Phone:')) {
				lead.Phone			 									=	(htmlBody.substringAfter('Phone:')
																			.substringBefore('</p>'))
																			.stripHtmlTags()
																			.replace('> ','')
																			.replace('*','')
																			.left(40);
			}
			if(htmlBody.contains('Country:')) {
				// lead.CountryCode 			 						= countriesCoding.get((htmlBody.substringAfter('Country:'	).substringBefore('</div>')).stripHtmlTags().replace('> ','').replace('*','').trim());
				lead.CountryCode 			 							=	(htmlBody.substringAfter('Country:')
																			.substringBefore('</p>'))
																			.stripHtmlTags()
																			.replace('> ','')
																			.replace('*','')
																			.trim()
																			.left(2);
			}
			if(htmlBody.contains('Message:')) {
				lead.Description			 							=	(htmlBody.substringAfter('Message:')
																			.substringBefore('</p>'))
																			.stripHtmlTags()
																			.replace('> ','')
																			.replace('*','')
																			.trim()
																			.left(32000);
			}
			if(camp != null){
				lead.qmBusinessArea__c									=	camp.qmBusinessArea__c;
				lead.qmTypeOfRequest__c									=	camp.qmTypeOfRequest__c;
				lead.qmProduct__c										=	camp.qmProduct__c;
			}


			lead.LeadSource												= 'Web';
			lead.Leading_Entity__c										= 'Qvest Germany';
			lead.qmCampaign__c											= camp.Id;
			lead.qmLeadAssignment__c									= camp.qmLeadAssignment__c;
        	if(lead.qmLeadAssignment__c == 'Campaign Owner') {
        		lead.OwnerId = camp.OwnerId;
        	}
			lead														= handleRequiredFields(lead);
			insert lead;

		
			if(camp != null) {
				CampaignMember cm										= New CampaignMember(
							CampaignId									= camp.Id,
							LeadId										= lead.Id, 
							Status										= 'Registered'
				);
				insert cm;
			}
			

			
			// Attach email as email Messaging
			EmailMessage 					em 							= new EmailMessage();
			em.FromAddress 												= email.fromAddress;
			em.FromName     											= email.fromName.abbreviate(1000);
			em.Subject   												= email.subject.abbreviate(3000);
			em.TextBody    												= (email.plainTextBody != null)? email.plainTextBody.abbreviate(32000) : email.htmlBody.stripHtmlTags().abbreviate(32000);
			em.HtmlBody     											= email.htmlBody.abbreviate(32000);
			em.status  													= '0';
			em.ToAddress  												= String.join(email.toAddresses, ',');
			if(email.ccAddresses != null) {
				em.CcAddress  											= String.join(email.ccAddresses, ',');
			}
			insert em;
			EmailMessageRelation 			emr							= new EmailMessageRelation();
			emr.EmailMessageId											= em.Id;
			emr.RelationAddress											= em.FromAddress;
			emr.RelationId												= lead.Id;
			emr.RelationType											= 'OtherAddress';
			insert emr;
			em.toIds 													= new String[]{lead.Id};
			this.createContentVersions(email, em);
			em.status  													= '3';
			update em;
			// END

		} catch(Exception e) {
			xt.logMail('ERROR :: qmEmail2Salesforce.registrationNewLead Exception',e);
			xt.logMail('ERROR :: qmEmail2Salesforce.registrationNewLead email',email);
		}
		return xt.denull(new Map<String,String>{null => null});
	}
	
	private void createContentVersions( Messaging.InboundEmail email, EmailMessage emailMessage  ) {
		try{
			ContentVersion[] 		cvs 							= new ContentVersion[]{};
			if(email.binaryAttachments!=null) for(Messaging.InboundEmail.BinaryAttachment ba : email.binaryAttachments ) {
				ContentVersion		cv								= new ContentVersion();
									cv.Title 						= ba.fileName;
									cv.PathOnClient 				= ba.fileName;
									cv.VersionData					= ba.Body;
									cv.SharingOption				= 'A'; 
				cvs.add(cv);
			}
			insert cvs;
			Id[] 					cvids  							= new Id[]{};
			for(ContentVersion cv : cvs) {
				cvids.add(cv.Id);
			}
			ContentVersion[]		contentVesions 					= (ContentVersion[]) Database.query( xs.soql('SELECT id, title, ContentDocumentId FROM ContentVersion where id in :cvids '));
			ContentDocumentLink[] 	cdls 							= new ContentDocumentLink[]{};
			for(ContentVersion	cv : contentVesions) {
				ContentDocumentLink cdl 							= new ContentDocumentLink();
		        cdl.ContentDocumentId 								= cv.ContentDocumentId;
		        cdl.LinkedEntityId 									= emailMessage.Id;
		        cdl.Visibility 										= 'AllUsers';
		        cdls.add(cdl);
			}
		    insert cdls;
		} catch(Exception e) {
			xt.logMail('ERROR ::  elfBCEmailService.createContentVersions()',e);
		}
	}
	
	private Lead handleRequiredFields(Lead lead) {
		try{
			if(lead.LastName == null || lead.LastName == ''  ) {
				lead.LastName 											= 'n.n.';
			}
			if(lead.Company == null || lead.Company == ''  ) {
				lead.Company 											= 'n.n.';
			}
		} catch(Exception e) {
			xt.logMail('ERROR ::  elfBCEmailService.createContentVersions()',e);
		}
		return lead;
	}
	
	
	
	
	
	
	
	
	
	
	
	
	// OLD Form
	///////////////////////////////////////////
	
	// // PROCESS
	// String 		plainTextBody 									= email.plainTextBody;
	// Lead 		lead 											= new Lead();
	
	// if(plainTextBody.contains('Firstname')) {
	// 	lead.FirstName			 							= (plainTextBody.substringAfter('Firstname'			).substringAfter('\n').substringAfter('\n').substringBefore('\n')).stripHtmlTags().replace('> ','').replace('*','').trim().left(80);
	// }
	// if(plainTextBody.contains('Salutation')) {
	// 	lead.Salutation			 							= (plainTextBody.substringAfter('Salutation'		).substringAfter('\n').substringAfter('\n').substringBefore('\n')).stripHtmlTags().replace('> ','').replace('*','');
	// }
	// if(plainTextBody.contains('Phone')) {
	// 	lead.Phone			 								= (plainTextBody.substringAfter('Phone'				).substringAfter('\n').substringAfter('\n').substringBefore('\n')).stripHtmlTags().replace('> ','').replace('*','');
	// }
	
	// lead.LastName  											= (plainTextBody.substringAfter('Lastname'			).substringAfter('\n').substringAfter('\n').substringBefore('\n')).stripHtmlTags().replace('> ','').replace('*','').trim().left(80);
	// lead.Company 											= (plainTextBody.substringAfter('Company'			).substringAfter('\n').substringAfter('\n').substringBefore('\n')).stripHtmlTags().replace('> ','').replace('*','').trim().left(80);
	// if(plainTextBody.contains('email address')) {
	// 	lead.Email  										= (
	// 															plainTextBody.substringBefore('Data Privacy Policy'	).substringAfterLast('email address').substringAfter('\n').substringAfter('\n').substringBefore('\n')
	// 														).substringBefore('<mailto').substringBefore('&lt;mailto').stripHtmlTags().replace('> ','').replace('*','').trim().left(40)
	// 	;
	// }
	// if(plainTextBody.contains('Webform Language')) {
	// 	lead.qmMailingLanguage__c			 				= (plainTextBody.substringAfter('Webform Language:'	).substringAfter('\n').substringAfter('\n').substringBefore('\n')).stripHtmlTags().replace('> ','').replace('*','').trim();
	// }
	// lead.LeadSource											= 'Web';
	// xt.logMail('lead', lead);
	// insert lead;





	
}