//To Handle the Platform Event Messages Creating this Trigger this is linked with class BatchClassForDemo
trigger HandleBatchApexErrorTrigger on BatchApexErrorEvent (after insert) {
    if(Trigger.isAfter && Trigger.isInsert){
        HandleBatchApexErrorHelper.afterInsert(trigger.new);
    }
}