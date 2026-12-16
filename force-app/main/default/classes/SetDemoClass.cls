public class SetDemoClass {
    public static void setMethodDemo(){
        
        List<String> stringList = new List<string>{'Abhi', 'ishu', 'ishu'};
        System.debug('List of String ' + stringList);
        /*Set<String> stringSet = new Set<String>{'Ram Mandir Ki Sthapna', 'Neerja Serial on Television'};
        System.debug('StringSet: ' + stringSet);*/
        Set<String> stringSet2 = new Set<String>(stringList);
        System.debug('stringSet2: ' + stringSet2);
        
        List<Integer> intList = new List<Integer>{1, 2, 3, 4};
        
        Set<Integer> interSet = new Set<Integer>();
        interSet.AddAll(intList);
        
        System.debug('interSet: ' + interSet);
        
        
    }
}