trigger ContactTriggerEx3 on Contact (before insert, before update) {
    if(Trigger.isBefore && (Trigger.isInsert || Trigger.isUpdate)){
        for(Contact con : Trigger.New){
            if(con.Email==null || con.Email == ''){
                con.Email.AddError('Please Enter a Email Id');
            }if(con.Phone==null || con.Phone == ''){
                con.Phone.AddError('Please Enter a Phone Number');
            }
        }
    }
}