trigger PositionTriggerEx14 on Position__c (before insert) {
    if(Trigger.isBefore && Trigger.isInsert){
        for(Position__c  pos : Trigger.new){
            if(pos.status__c == 'New Position' && pos.Open_Date__c == null && pos.Max_Pay__c==null && pos.Min_Pay__c==null){
                pos.Open_Date__c=System.today();
                pos.Max_Pay__c = 15000;
                pos.Min_Pay__c = 10000;
            }
        }
    }
}