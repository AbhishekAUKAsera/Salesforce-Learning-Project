//whenever Phone field is updated then name field should also get updated with name=name+phone number in account
trigger AcctTrg on Account (Before update, Before Delete) {
    Set<Id> accIdSet = new Set<Id>();
    Map<Id, Account> mapAcc = new Map<Id, Account>();
    if(Trigger.isBefore && Trigger.isUpdate){
        for(Account a : Trigger.New){
            if(a.Phone != Trigger.oldMap.get(a.Id).Phone){
                a.Name = a.Name + a.Phone;
            }
        }
    }
//Prevent Account From deleting if it has 2 or more Contacts..   
    if(Trigger.isBefore && Trigger.isDelete){
        for(Account acc : Trigger.old){
            accIdSet.add(acc.Id);
        }
        for(Account acc1 : [SELECT Id, Name, (SELECT Id, FirstName, LastName FROM Contacts) FROM Account WHERE Id IN:accIdSet]){
            mapAcc.put(acc1.Id, acc1);
        }
        for(Account a1 : Trigger.old){
            if(mapAcc.get(a1.Id).Contacts.size() >= 2){
                a1.AddError('Account Delete is not Possible if Account has more than 2 contacts');
            }
        }
    }
}