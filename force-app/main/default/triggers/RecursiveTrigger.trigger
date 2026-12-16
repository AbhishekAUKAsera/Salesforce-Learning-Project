trigger RecursiveTrigger on Contact (before insert) {
    if(Trigger.isInsert && Trigger.isBefore && RecursiveTriggerHandler.isFirst)
    {
        //Every time the static variable execute it will not loose its value..
        RecursiveTriggerHandler.isFirst = False; //if we comment this line then it will again go in the recursion process..
        RecursiveTriggerHandler.insertHandler(Trigger.New);
    }
}