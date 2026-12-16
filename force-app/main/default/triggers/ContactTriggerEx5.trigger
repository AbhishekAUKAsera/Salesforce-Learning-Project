trigger ContactTriggerEx5 on Contact (before insert, before update) {
    if(Trigger.isBefore &&(Trigger.isInsert || Trigger.isUpdate)){
        for(Contact con : Trigger.New){
            if(con.AccountId == null){
                con.AddError('Please select a Account for the new Contact');
            }
        }
    }
}