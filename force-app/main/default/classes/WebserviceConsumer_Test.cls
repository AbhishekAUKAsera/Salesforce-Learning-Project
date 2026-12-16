@isTest
public class WebserviceConsumer_Test {
    
    static testMethod void doTest(){
        Test.startTest();
        Test.setMock(HttpCalloutMock.class, new WebserviceConsumer_Mock());
        WebserviceConsumer.consumeGet();
        Test.stopTest();
    }
}