//Write a batch class which will change value of contact name from Abhishek , Abhishek1 abhishek 2, ..... 
//abhishek last contact (user your own name in batch class.)
global class BatchClass_Assign_Name Implements Database.Batchable<sObject> {
    
    global Database.QueryLocator Start (Database.BatchableContext BC){
        return database.getQueryLocator('SELECT ID, LastName, FirstName FROM Contact');
    }
    global Void execute(Database.BatchableContext BC, List<Contact> ConList){
        List<Contact> CList = New List<Contact>();
        Integer i=0;
        For(Contact Con : ConList){
            con.FirstName = 'Hanry'+i;
            Clist.add(con);
            i++;
        }
        if(!CList.isEmpty() && CList.size()>0){
            update CList;
        }
        
    }
    global void finish(Database.BatchableContext BC){}
    
}