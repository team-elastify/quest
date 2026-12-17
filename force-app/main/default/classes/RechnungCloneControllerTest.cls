@IsTest
private class RechnungCloneControllerTest {
    @testSetup
    static void setup() {
		//Id recordTypeIdPartner = Schema.SObjectType.Account.getRecordTypeInfosByDeveloperName().get('Hyve_Unternehmen_Partner').getRecordTypeId();
		//Id recordTypeIdKunde = Schema.SObjectType.Account.getRecordTypeInfosByDeveloperName().get('Kunde').getRecordTypeId();

 
        // Account partnerAccount = new Account();
        // partnerAccount.Name = 'Hyve Agentur';
		// //partnerAccount.RecordTypeId = recordTypeIdPartner;
        // INSERT partnerAccount;
     
        // Contact con = new Contact();
        // con.LastName = 'Ansprechpartner';
        // con.Email = 'test@test.de';
        // con.AccountId = partnerAccount.Id;
        // INSERT con;
        
        // Account customerAccount = new Account();
        // customerAccount.Name = 'Customer';
		// //customerAccount.RecordTypeId = recordTypeIdKunde;
        // // customerAccount.Firma__c = 'Company';
        // customerAccount.Ansprechpartner__c = con.Id;
        // // customerAccount.Industry = 'Automobil';
        // // customerAccount.Site = 'Test';
        // // customerAccount.AnnualRevenue = 10;
        // // customerAccount.NumberOfEmployees = 10;
        // INSERT customerAccount;
        
        // Opportunity opp = new Opportunity();
        // //opp.Opportunity_Format__c = 'Sprint';
        // //opp.Ansprechpartner__c = con.Id;
        // opp.AccountId = customerAccount.Id;
        // opp.Hauptverantwortlicher_Account__c = partnerAccount.Id;
        // opp.StageName = 'Prospecting';
        // opp.CloseDate = Date.today();
        // opp.Name = 'Test Opp';
        // opp.Amount = 0;
        // INSERT opp;
        
        // Projekt_Rechnung__c rechnung = new Projekt_Rechnung__c();
        // rechnung.Opportunity__c = opp.Id;
        // rechnung.Rechnungsnummer__c = 'Test Rechnung';
        // INSERT rechnung;
        
        // Invoice_Line_Item__c item = new Invoice_Line_Item__c();
        // item.Rechnung__c = rechnung.Id;
        // INSERT item;        
    }
    
    @isTest static void cloneRechnung() {
        // List<Projekt_Rechnung__c> invoiceList = [Select id From Projekt_Rechnung__c Where Rechnungsnummer__c = 'Test Rechnung'];
        // List<List<Projekt_Rechnung__c>> invocableParams = new List<List<Projekt_Rechnung__c>> {invoiceList};
            
        // Test.startTest();
        // RechnungCloneController.cloneRechnung(invocableParams);
        // Test.stopTest();
        
        // List<Projekt_Rechnung__c> foundInvoices = [Select id From Projekt_Rechnung__c WHERE Rechnungsstatus__c = 'tbd'];
    }
}