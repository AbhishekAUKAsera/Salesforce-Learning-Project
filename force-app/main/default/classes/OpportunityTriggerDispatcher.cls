public class OpportunityTriggerDispatcher {
	//Trigger.OperationType
    //AFTER_INSERT, BEFORE_INSERT, AFTER_UPDATE, BEFORE_UPDATE, AFTER_DELETE, BEFORE_DELETE
    //System.TriggerOperation ~= Trigger.OperationType 
    public static void Dispatch(System.TriggerOperation operationType){
        Switch on operationType {
            WHEN BEFORE_INSERT{
                OpportunityTriggerHandler.handleBeforeInsert(Trigger.New);
            }
            WHEN AFTER_INSERT{
                 
            }
            WHEN BEFORE_UPDATE{
//Whenever we need to pass the map we will pass it by typecasting the Same as below (Map<Id, Opportunity>)..
               OpportunityTriggerHandler.handleBeforeUpdate(Trigger.new, (Map<Id, Opportunity>)Trigger.oldMap);
            }
            WHEN AFTER_UPDATE{
               
            }
            WHEN BEFORE_DELETE{
             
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