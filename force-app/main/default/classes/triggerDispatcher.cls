//it will do the routing between trigger handler and apex trigger.
public class triggerDispatcher {
    public static void run(TriggerInterface handler, System.TriggerOperation OperationType){  
        /* 
         * 'handler' here refer to the ContactTriggerHandler because it is implementing the interface triggerinterface.apxc
         * 
         *  System.TriggerOperation BEFORE_INSERT, AFTER_INSERT, Trigger.OperationType 
		 * if(Trigger.isBefore && Trigger.isInsert){
				call handler 
		   }
         */ 
        switch on OperationType{
            when BEFORE_INSERT{
                handler.beforeInsert(Trigger.New);
            }
            when AFTER_INSERT{
                handler.afterInsert(Trigger.New, Trigger.NewMap);
            }
            when BEFORE_UPDATE{
                handler.beforeUpdate(Trigger.NewMap, Trigger.oldMap);
            }
            when AFTER_UPDATE{
                handler.afterUpdate(Trigger.NewMap, Trigger.oldMap);
            }
            when BEFORE_DELETE{
                handler.beforeDelete(Trigger.old, Trigger.oldMap);
            }
            when AFTER_DELETE{
                handler.afterDelete(Trigger.oldMap);
            }
            when AFTER_UNDELETE{
                handler.afterUnDelete(Trigger.New, Trigger.NewMap);
            }
        }
        
    }
    
    //In run again method we have pass the instance of our Interface ITriggerHandlerInf
    public static void runAgain(ITriggerHandlerInf handler){
        system.debug('TriggerDispatcher.runAgain running');
        
        if(handler.isDisabled()){
            return;
        }
        if(Trigger.isbefore){
            if(Trigger.isInsert){
                handler.beforeInsert(Trigger.New);
            }
        }
    }
}