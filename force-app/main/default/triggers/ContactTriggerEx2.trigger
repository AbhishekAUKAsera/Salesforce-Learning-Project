trigger ContactTriggerEx2 on Contact (after insert, before Insert, before Update) {
    List<Account> accList = new List<Account>();
    if(Trigger.isafter && Trigger.isInsert){
        for(Contact con : Trigger.New){
            if(con.AccountId == null){
                Account acc = new Account();
                Acc.Name = con.LastName;
                acc.Phone = con.Phone;
                
                accList.add(acc);
            }
        }
    }
    if(!accList.isEmpty()){
        insert accList;
    }
    If(Trigger.isBefore &&(Trigger.isInsert || Trigger.isUpdate)){
        for(Contact con : Trigger.New){
            if(con.Email == null || con.Email == ''){
                con.Email.AddError('Please Enter the Email Id Value');
            }
            if(con.Phone == null || con.Phone == ''){
                con.Phone.AddError('Please Enter the Contact Number');
            }
            if(con.AccountId == null || con.AccountId == ''){
                con.AccountId.AddError('Please Make the Contact Should be Associated With the Account');
            }
        }
    }

}