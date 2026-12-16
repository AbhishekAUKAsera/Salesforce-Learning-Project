public class ListDemoClass {
    
    public static void ListDemoMethod(){
        
        List<String> colourList = new List<string>();
        
        colourList.add('Red');
        colourList.add('Yellow');
        colourList.add('green');
        
        System.debug('colourList ' + colourList);
        
        List<String> colourList2 = new List<String>(colourList);
        System.debug('colourList2 ' + colourList2);
        
        Set<Integer> IntegerSet1 = new Set<Integer>();
        IntegerSet1.add(10);
        IntegerSet1.add(70);
        IntegerSet1.add(100);
         System.debug('IntegerSet1 ' + IntegerSet1);
        
        List<Integer> IntegerList1 = new List<Integer>();
        IntegerList1.add(10);
        IntegerList1.add(70);
        IntegerList1.add(100);
         System.debug('IntegerList1 ' + IntegerList1);

        List<Integer> IntegerKiList = new List<Integer>();
        IntegerKiList.addAll(IntegerSet1);
        System.debug('IntegerKiList ' + IntegerKiList);  
        
        System.debug(colourList.equals(IntegerKiList));
        System.debug(IntegerKiList.equals(IntegerSet1));
        System.debug(colourList.contains('Yellow'));
        System.debug(IntegerKiList.equals(IntegerList1));
        
    }
}