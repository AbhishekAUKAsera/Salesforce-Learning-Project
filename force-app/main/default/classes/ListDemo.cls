public class ListDemo {
    
    public void listMethod(){
        List<string> strList = new List<String>();
        List<string> strList2 = new List<String>();
        Set<String> strSet = new Set<String>();
        Set<String> strSet2 = new Set<String>();
        Sobject sobj = [SELECT Id, Name From Account Limit 1];
        sobject sobj1 = [SELECT Id from Contact limit 1];
        
        System.debug('Object Type ' + sobj.getSobjectType());
        System.debug('Sobject type ' + sobj1.getSobjectType());
    }
    
    public static List<String> returnDemo(){
        //List<String> colors = new List<String>{'Red', 'Yellow', 'Green'};
        List<String> colors = new List<String>();
        colors.add('Red');
        colors.add('Yellow');
        colors.add('Green');
        
        return colors;
    }
    public static void listDemoMethod(){
        List<String> colors = new List<String>();
        List<String> returnedValues = new List<String>();
        
        returnedValues = returnDemo();
        system.debug('returnedValues ' + returnedValues);
        
        colors.add('Red');
        colors.add('Yellow');
        colors.add('Green');
        colors.add('Blue');
        colors.add('Yellow');
        
        system.debug('Colors ' + colors);
        
        List<string> colorsList2 = new List<String>();
        colorsList2.add('white');
        colorsList2.add('Purple');
        
        colors.addAll(colorsList2);
        system.debug('Colors ' + colors);
        
        colorsList2.clear();
        system.debug('colorsList2 after clear ' + colorsList2);
        
        List<String> clonedList = new List<string>();
        clonedList = colors.clone();
        system.debug('clonedList ' + clonedList);
        
        System.debug('colors.contains(Pink)' + colors.contains('Pink'));
    }
    
}