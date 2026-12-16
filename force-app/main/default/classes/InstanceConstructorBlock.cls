public class InstanceConstructorBlock {
    {
        //Instance Block - This will get Executed every time we will be creating the instance of Class
        System.debug('Hi I am Instance Block I will be executing before the Constructor');
    }
    Static{
        //static block will executed only once..
        System.debug('Static Block Executed');
    }
    public InstanceConstructorBlock(){
        System.debug('Constructor Executed');
    }
}