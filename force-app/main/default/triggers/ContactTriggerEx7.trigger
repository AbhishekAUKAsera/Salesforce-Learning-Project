trigger ContactTriggerEx7 on Contact (before insert, before update) {
    if(Trigger.isbefore && (Trigger.isInsert || trigger.isUpdate)){
        for(Contact con : trigger.new){
            integer recordscount = [Select count() from Contact where firstname=: con.firstName and Lastname =: con.LastName];
            if(recordscount > 0){
                con.AddError('There is Already a Contact with this Name Duplicate Contact Record Found Error from ContactTriggerEX7');
            }
        }
    }
}