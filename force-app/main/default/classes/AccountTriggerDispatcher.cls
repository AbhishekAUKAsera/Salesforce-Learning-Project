public class AccountTriggerDispatcher {
    //Trigger.OperationType
    //AFTER_INSERT, BEFORE_INSERT, AFTER_UPDATE, BEFORE_UPDATE, AFTER_DELETE, BEFORE_DELETE
    //System.TriggerOperation ~= Trigger.OperationType 
    public static void Dispatch(System.TriggerOperation operationType){
        Switch on operationType {
            WHEN BEFORE_INSERT{
                AccountTriggerHandler.handleBeforeInsert(Trigger.New);
            }
            WHEN AFTER_INSERT{
                 AccountTriggerHandler.handleAfterInsert(Trigger.New);
                 AccountTriggerHandler ath = new AccountTriggerHandler();
                 ath.onAfterInsert(Trigger.New);
            }
            WHEN BEFORE_UPDATE{
                AccountTriggerHandler.handleBeforeUpdate(Trigger.New);
            }
            WHEN AFTER_UPDATE{
                AccountTriggerHandler.handleAfterUpdate();
            }
            WHEN BEFORE_DELETE{
             //AccountTriggerHandler.handleBeforeDelete(Trigger.old, Trigger.oldMap);
            }
            WHEN AFTER_DELETE{
                
            }
            WHEN AFTER_UNDELETE{
                
            }
            WHEN ELSE{
                
            }
        }
    }

}