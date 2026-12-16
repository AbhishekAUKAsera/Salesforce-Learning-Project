public class MixedDmlFuture {
    
    Public static void useFutureMethod(){
        Account a = new Account(Name = 'Acme');
            insert a;
        Util.insertUserWithRole('ab@sarcb.com', 'AbD', 'abhishek6966@gmail.com', 'Devilliers');
    }
    Public static void usenoFutureMethod(){
        Account a = new Account(Name = 'Acme');
            insert a;
        Util.insertUserWithNoRole('ab@sarcb.com', 'AbD', 'abhishek6966@gmail.com', 'Devilliers');        
    }
}