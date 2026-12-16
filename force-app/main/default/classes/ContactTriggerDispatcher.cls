public class ContactTriggerDispatcher {
	//Trigger.OperationType
    //AFTER_INSERT, BEFORE_INSERT, AFTER_UPDATE, BEFORE_UPDATE, AFTER_DELETE, BEFORE_DELETE
    //System.TriggerOperation ~= Trigger.OperationType 
    public static void Dispatch(System.TriggerOperation operationType){
        Switch on operationType {
            WHEN AFTER_INSERT{
                 ContactTriggerHandler1.handleAfterInsert((Map<Id, Contact>)Trigger.NewMap);
            }
            WHEN BEFORE_UPDATE{
//Whenever we need to pass the map we will pass it by typecasting the Same as below (Map<Id, Opportunity>)..
               //OpportunityTriggerHandler.handleBeforeUpdate(Trigger.new, (Map<Id, Opportunity>)Trigger.oldMap);
            }
            WHEN AFTER_UPDATE{
               ContactTriggerHandler1.handleAfterUpdate((Map<Id, Contact>) Trigger.oldMap, (Map<Id, Contact>) Trigger.newMap);
            }
            WHEN AFTER_DELETE{
                ContactTriggerHandler1.handleAfterDelete((Map<Id, Contact>)Trigger.OldMap);
            }
            WHEN AFTER_UNDELETE{
//Whenever we need to pass the map in Dispatcher we will pass it by typecasting the Same as below (Map<Id, Contact>)..
                ContactTriggerHandler1.handleAfterUndelete((Map<Id, Contact>)Trigger.NewMap);
            }
            WHEN ELSE{
                
            }
        }
    }
}