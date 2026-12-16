public class StringOperationsHelper {
    public static void Concatenate(String s1, String s2){
        System.debug('Concatenation Result is  ' + (s1 + s2));
    }
    public static void GetStringLength(String str){
        System.debug('The length of the String is ' + str.length());
    }
    //text comparison
    public static void checkEquals(String s1, String s2){
        if(s1 == s2){
            System.debug('Both the strings are Identical');
        }else{
            System.debug('Both the strings are Different');
        }
    }
    //Binary comparison
    public static void checkEqualsWithCase(String s1, String s2){
        if(s1.Equals(s2)){
            System.debug('Both are same with case as Well');
        }else{
            System.debug('Both the strings are different');
        }
    }
}