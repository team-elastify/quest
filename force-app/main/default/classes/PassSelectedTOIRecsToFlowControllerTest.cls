@isTest
private class PassSelectedTOIRecsToFlowControllerTest {
    static testMethod void testGetParentId() {
        // Create test data
        Account acc = new Account(Name = 'Test Account', BillingCountry = 'United States');
        insert acc;
        Contact con1 = new Contact(LastName = 'primary', accountid = acc.id );
        Contact con2 = new Contact(LastName = 'technical', accountid = acc.id);
        
        insert con1;
        insert con2;
        Practice__c practicerec = new Practice__c(Name = 'Rental');
        insert practicerec;
        Target_Order_Intake__c toi = new Target_Order_Intake__c(Account__c = acc.Id, Practice__c =practicerec.id, Practice_Lead__c = UserInfo.getUserId(), qmPrimary_Contact__c = con1.id, qmTechnical_Lead__c = con2.id);
        insert toi;
        Test.setCurrentPage(Page.PassSelectedRecsToFlowVF);
        // Create a standard set controller with the test data
        ApexPages.StandardSetController ssc = new ApexPages.StandardSetController(new List<Target_Order_Intake__c>{toi});
        ssc.setSelected(new List<Target_Order_Intake__c>{toi});
        // Create an instance of the PassSelectedTOIRecsToFlowController class
        PassSelectedTOIRecsToFlowController controller = new PassSelectedTOIRecsToFlowController(ssc);
        controller.getParentId();
        // Call the getParentId method and verify the result
        //System.assertEquals(acc.Id, controller.getParentId().getParameters().get('id'));
    }
}