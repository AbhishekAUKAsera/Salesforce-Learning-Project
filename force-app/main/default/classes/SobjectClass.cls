public class SobjectClass {
	
    public static void demoMethod(){
        //Generic sobject instance
        Sobject s = new Account();
        
        Sobject sobj = [SELECT Id, name from Account where name = 'AB Devilliers' Limit 1];
        System.debug('Sobj: ' + sobj);
        System.debug('Sobj.id: ' + sobj.id);
        //You can just access id with sobj field and nothing else..
        //System.debug('Sobj.name: ' + sobj.name);
        Integer i = testMethods(115);
        System.debug('Returned Value ' + i);
    }
    public static Integer testMethods(Integer gotValue){
        Integer x = 20 + gotValue;
        return x;
    }
}