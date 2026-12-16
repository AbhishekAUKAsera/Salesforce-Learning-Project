@RestResource(urlMapping = '/firstwebservice/*')
global class MyFirstWebservice {

    @HttpGet
    global static list<Account> getAccounts ()
    {
        list<Account> accList = [SELECT Id, Name FROM Account];
        
        return accList;
    }
    
    @HttpPost
    global static list<Account> findAccounts(InputWrapper wrap)
    {        
        list<Account> accList = [SELECT Id, Name FROM Account WHERE Id =: wrap.accId OR Name =: wrap.name];
        
        return accList;
    }
    
    global class InputWrapper
    {
        global String accId;
        global String name;
    }    
}