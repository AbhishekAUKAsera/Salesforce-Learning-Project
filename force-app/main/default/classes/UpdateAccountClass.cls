//Platform Event in Salesforce: Publish Platform event with Apex|Subscribe with Trigger -> SubscribeEvent|Automated User
//In order to debug the platform Event use Automated User debug logs.
/*
UseCase: When an Account is Updated With Customer Priority Field as High, Update the Priority field related Case records 
		 with Same Value. However, the last modified by of those Updated case record should not be the one who modified 
		 the account record.
*/
public class UpdateAccountClass {
    public void publishEvent(Id AccountId){
        Account accObj = [SELECT id, CustomerPriority__c FROM Account WHERE Id =: AccountId];
        accObj.CustomerPriority__c = 'High';
        update accObj;
        Update_Case_on_Account_Update__e eventObj = new Update_Case_on_Account_Update__e(AccountId__c = accObj.Id);
        Database.SaveResult Sr = EventBus.publish(eventObj);
        if(sr.isSuccess()){
            System.debug('Successfully Published event');
        }else{
            System.debug('Error While Publishing event');
        }
    }
}

//Subscription Process below
/*
 *  In the apex trigger  - TriggerName: SubscribeEvent 
 */