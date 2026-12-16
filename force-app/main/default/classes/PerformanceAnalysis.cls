public class PerformanceAnalysis {
    public static void method1(Id accountId){
        List<Contact> contactList = new List<Contact>();
        contactList = [Select Id, Name, DoNotCall, AccountId, Account.Name 
                       From Contact Where 
                       AccountId != null 
                       AND accountId =: accountId];
        /* For Each */
        Long startTime = System.now().getTime();
        For(Contact con : contactList){
            con.DoNotCall  = true;
        }
        update contactList;
        Long endTime = System.now().getTime();
        Long totalTime = endTime - startTime;
        System.debug(' totalTime '+totalTime); 
    }
    
    public static void Method2(Id accountId){
        /* For Each Inside SOQL */
        Long startTimeInsideSOQL = System.now().getTime();
        List<Contact> conList = new List<Contact>();
        For(Contact con : [Select Id, Name, DoNotCall, AccountId, Account.Name 
                           From Contact Where 
                           AccountId != null 
                           AND accountId =: accountId]){
                               Contact c = New Contact();
                               c.DoNotCall  = true;
                               c.Id = con.Id;
                               conList.add(c);
                           }
        update conList;
        Long endTimeInsideSOQL = System.now().getTime();
        Long totalTimeInsideSOQL = endTimeInsideSOQL - startTimeInsideSOQL;
        System.debug(' totalTimeInsideSOQL '+totalTimeInsideSOQL);
    }
    
    public static void method3(Id accountId){
        List<Contact> contactList = new List<Contact>();
        contactList = [Select Id, Name, DoNotCall, AccountId, Account.Name 
                       From Contact Where 
                       AccountId != null 
                       AND accountId =: accountId];
        /* For Using Size */
        Long sizeStartTime = System.now().getTime();
        Integer size = contactList.size();
        For(Integer i=0; i<size; i++){
            contactList[i].DoNotCall  = true;
        }
        update contactList;
        Long sizeEndTime = System.now().getTime();
        Long sizeTotalTime = sizeEndTime - sizeStartTime;
        System.debug(' sizeTotalTime '+sizeTotalTime);
    }
    
    public static void Method4(Id accountId){
        List<Contact> contactList = new List<Contact>();
        contactList = [Select Id, Name, DoNotCall, AccountId, Account.Name 
                       From Contact Where 
                       AccountId != null 
                       AND accountId =: accountId];
        /* For Using Size Inside Loop */
        Long sizeLoopStartTime = System.now().getTime();
        For(Integer i=0; i<contactList.size(); i++){
            contactList[i].DoNotCall  = true;
        }
        update contactList;
        Long sizeLoopEndTime = System.now().getTime();
        Long sizeLoopTotalTime = sizeLoopEndTime - sizeLoopStartTime;
        System.debug(' sizeTotalTime '+sizeLoopTotalTime);
    }
    
    public static void Method5(Id AccountId){
        Account account = new Account();
        account = [Select Id, Name, (Select Id, Name, DoNotCall, AccountId, Account.Name 
                                     From Contacts Where 
                                     AccountId != null 
                                     AND accountId =: accountId) From Account Where Id =: accountId];
        Long sizeStartTime = System.now().getTime();
        List<Contact> contactList = new List<Contact>();
        contactList = account.Contacts;
        For(Contact c : contactList){
            c.DoNotCall = true;
        }
        update ContactList;
        Long sizeLoopEndTime = System.now().getTime();
        Long sizeLoopTotalTime = sizeLoopEndTime - sizeStartTime;
        System.debug(' sizeTotalTime '+sizeLoopTotalTime);
    }
    
    public static void Method6(Id accountId){
        Account account = new Account();
        account = [Select Id, Name, (Select Id, Name, DoNotCall, AccountId, Account.Name 
                                     From Contacts Where 
                                     AccountId != null 
                                     AND accountId =: accountId) From Account Where Id =: accountId];
        Long sizeStartTime = System.now().getTime();
        List<Contact> contactList = new List<Contact>();
        contactList = account.Contacts;
        For(Integer i=0; i< contactList.size(); i++){
            contactList[i].DoNotCall = true;
        }
        update ContactList;
        Long sizeLoopEndTime = System.now().getTime();
        Long sizeLoopTotalTime = sizeLoopEndTime - sizeStartTime;
        System.debug(' sizeTotalTime '+sizeLoopTotalTime);
    }
    
    public static void Method7(Id accountId){
        Account account = new Account();
        account = [Select Id, Name, (Select Id, Name, DoNotCall, AccountId, Account.Name 
                                     From Contacts Where 
                                     AccountId != null 
                                     AND accountId =: accountId) From Account Where Id =: accountId];
        Long sizeStartTime = System.now().getTime();
        List<Contact> contactList = new List<Contact>();
        contactList = account.Contacts;
        Integer size = contactList.size();
        For(Integer i =0; i< size; i++){
            contactList[i].DoNotCall = true;
        }
        update ContactList;
        Long sizeLoopEndTime = System.now().getTime();
        Long sizeLoopTotalTime = sizeLoopEndTime - sizeStartTime;
        System.debug(' sizeTotalTime '+sizeLoopTotalTime);
    }
    
    public static void Method8(Id accountId){
        Account account = new Account();
        account = [Select Id, Name, (Select Id, Name, DoNotCall, AccountId, Account.Name 
                                     From Contacts Where 
                                     AccountId != null 
                                     AND accountId =: accountId) From Account Where Id =: accountId];
        Long sizeStartTime = System.now().getTime();
        
        For(Integer i =0; i< account.contacts.size(); i++){
            account.contacts[i].DoNotCall = true;
        }
        update account.contacts;
        Long sizeLoopEndTime = System.now().getTime();
        Long sizeLoopTotalTime = sizeLoopEndTime - sizeStartTime;
        System.debug(' sizeTotalTime '+sizeLoopTotalTime);
    }
    
    public static void Method9(Id accountId){
        Account account = new Account();
        account = [Select Id, Name, (Select Id, Name, DoNotCall, AccountId, Account.Name 
                                     From Contacts Where 
                                     AccountId != null 
                                     AND accountId =: accountId) From Account Where Id =: accountId];
        Long sizeStartTime = System.now().getTime();
        For(Contact c : account.contacts){
            c.DoNotCall = true;
        }
        update account.contacts;
        Long sizeLoopEndTime = System.now().getTime();
        Long sizeLoopTotalTime = sizeLoopEndTime - sizeStartTime;
        System.debug(' sizeTotalTime '+sizeLoopTotalTime);
    }
}