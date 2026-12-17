public class RechnungCloneController { 
  @InvocableMethod(label='Clone a Invoice' description='Clone by visual flow')
  public static List<List<Projekt_Rechnung__c>> cloneRechnung(List<List<Projekt_Rechnung__c>> insertParams) {
        List<List<Projekt_Rechnung__c>> results = new List<List<Projekt_Rechnung__c>>();
        Projekt_Rechnung__c rechnung = insertParams.get(0).get(0);
        Set<String> RechnungFields = schema.Projekt_Rechnung__c.sobjecttype.getdescribe().fields.getmap().keyset();
        Projekt_Rechnung__c rechnungToClone = (Projekt_Rechnung__c)Database.query('select '+ String.join(new list<string>(rechnungfields),',')+' from Projekt_Rechnung__c where id = \'' + rechnung.Id + '\'');
        Projekt_Rechnung__c clonedRechnung = rechnungToClone.clone(false,false,false,false);
        clonedRechnung.Rechnungsstatus__c = 'Plan';
        clonedRechnung.Rechnungsnummer__c = 'tbd';
        clonedRechnung.Leistungspositionen_Erstellen__c = false;
        clonedRechnung.Rechnungsnummer__c = 'tbd';
        clonedRechnung.gesperrt__c = false;
        clonedRechnung.Clone_From__c = rechnung.Id;
        clonedRechnung.qmHYVEId__c = null;
        
        INSERT clonedRechnung;
        
        cloneRechnungLineItems(clonedRechnung.Id, rechnung.Id);
        
        List<Projekt_Rechnung__c> quoteList = new List<Projekt_Rechnung__c>{ clonedRechnung };
        results.add(quoteList);
        return results;
    }
    
    private static void cloneRechnungLineItems(ID clonedRechnungId, ID rechnungId) {
        Set<String> rechnungLineFields = Schema.Invoice_Line_Item__c.SObjectType.getDescribe().fields.getmap().keyset();
        List<Invoice_Line_Item__c> lineItemsToClone = (List<Invoice_Line_Item__c>) Database.query('Select '+ String.join(new List<string>(rechnungLineFields),',')+' From Invoice_Line_Item__c where Rechnung__c = \''+ rechnungId +'\'');
   		List<Invoice_Line_Item__c> clonedLineItems = lineItemsToClone.deepClone(false,false,false);
        
        for(Invoice_Line_Item__c lineItem : clonedLineItems) {
            lineItem.Rechnung__c = clonedRechnungId;
            lineItem.qmHYVEId__c = null;
        }
        
        INSERT clonedLineItems;
    }
}