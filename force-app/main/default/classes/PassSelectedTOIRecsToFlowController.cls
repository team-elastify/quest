public class PassSelectedTOIRecsToFlowController {
    
    public string[] SelectedTOIIDs{get;set;}
   // public id[] ParentId{get;set;}
    public List<Target_Order_Intake__c > SelectedOrderintakeRecs {get;set;}
    public List<Id> AccountIDs;
        
    public PassSelectedTOIRecsToFlowController(ApexPages.StandardSetController listcontroller){
        SelectedTOIIDs = new string[]{};
        AccountIDs = new List<Id>{};    
            SelectedOrderintakeRecs = new List<Target_Order_Intake__c >();
        for(Target_Order_Intake__c  toirec : (Target_Order_Intake__c [])listcontroller.getSelected()){
            SelectedTOIIDs.add(toirec.Id);
            //sAccountIDs.add(toirec.Account__c);
            SelectedOrderintakeRecs.add(toirec);
        }
        
    }
    
    public PageReference getParentId() {
       string parentId = '';
        List<string> accidlist = new list<string>();
        if(SelectedTOIIDs.size() > 0){
            for(Target_Order_Intake__c toirec: [select id, account__c from Target_Order_Intake__c where id in: SelectedTOIIDs]){
                if(toirec.Account__c != null) accidlist.add(toirec.Account__c);
            }
            if(accidlist.size() > 0) parentId = accidlist[0];
        }
        system.debug('parentId - '+parentId);
        //return new PageReference('/' + parentId);
          return new PageReference('/lightning/r/Account/'+parentId+'/related/Target_Order_Intakes__r/view');
        //return new PageReference('/lightning/o/Task/home');
    }
}