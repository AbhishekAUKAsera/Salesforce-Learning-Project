trigger prefixLead on Lead (before Insert, before Update) {
    System.debug('Trigger.isInsert::'+Trigger.isInsert);
    System.debug('Trigger.isUpdate::'+Trigger.isUpdate);

    if(Trigger.isBefore && (Trigger.isInsert || Trigger.isUpdate)){
        for(Lead ld : Trigger.New){
            
            System.debug('Trigger.New Collection ' + Trigger.New);
            ld.FirstName = 'Dr' + ld.FirstName;
            System.debug('Trigger.New Collection after adding doctor ' + Trigger.New);
        }
    }
    if(Trigger.isafter && (Trigger.isInsert)){
        for(Lead ld : Trigger.New){
            System.debug('In after insert trigger::: ' + Trigger.New);
        }
    }
}