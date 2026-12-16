public class ExceptionTestClass {
    
    public void DoMoreStuff(){
        Account acc;
        
        try{
            acc = new Account();
            acc.Name = 'Abhi';
            
            insert acc;
            
            System.debug('Division Result ' + (890/0));
        }
        catch(DMLException ex){
            System.debug('DML EXCEPTION OCCURED');
        }
        catch(QueryException e){
            System.debug('QUERY EXCEPTION OCCURED');
        }
        catch(NullPointerException nEX){
            System.debug('NULL POINTER EXCEPTION OCCURED');
        }
        catch(MathException exe){
            System.debug('MATH EXCEPTION OCCURED');
        }
        Finally{
            acc = null;
        }
    }

}