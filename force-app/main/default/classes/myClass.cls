Public class myClass {
    Static String name = 'Accenture';
    Public class CustomException extends QueryException{}
    
    Public static Account aQuery()
    {
        Account theAccount;
        try{
            System.debug('Querying Accounts');
            theAccount = [Select Id from Account where CreatedDate > today];
        }
        catch(CustomException ex)
        {
            System.debug('CustomException');
        }
        catch(QueryException ex)
        {
            System.debug('QueryException');
        }
        finally
        {
            System.debug('done');
        }
        
        return theAccount;
    }
    
    //Execution Process - > Static Block -> Instance Block -> Constructor.
    Public myClass(){
        System.debug('Constructor Block');
    }
    {
        System.debug('Instance Block');
    }
    static{
        System.debug('Static Block ' + name);
    }
    
}