public class DataTypeDemo {
    
    public DataTypeDemo(){
        System.debug('I am in Constructor');
    }
    public void DataTypeDemo(){
        //Sobject variable has a refrence of the Account..
        Sobject obj = new Account(Name = 'Richard Parker');
        // obj.Name = 'Test';//Variable does not exist: Name
        Account acc = (Account)obj;
        //Account acc =  Account.valueOf(obj); //Method does not exist or incorrect signature: void valueOf(SObject) from the type Account
        System.debug('Account ' + acc);
        
        //Using Enum Season here
        Season s = Season.Summer;
        s = Season.Winter;
        System.debug('s ' + s);
         //Using Enum Weekdays here
        Weekdays w = Weekdays.THU;
        w = Weekdays.SAT;
        System.debug('W ' + w);
    }    
}