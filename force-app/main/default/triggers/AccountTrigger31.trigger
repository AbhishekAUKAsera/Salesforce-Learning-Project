trigger AccountTrigger31 on Account (before delete) {
    if(Trigger.isBefore && Trigger.isDelete){
        Profile p = [Select id, Name From Profile where Name = 'System Administrator'];
        for(Account acc : Trigger.New){
            if(UserInfo.getProfileId() != p.Id){
                acc.AddError('You dont have Permission to delete an Account, Please Contact System Administrator');
            }
        }
    }
}