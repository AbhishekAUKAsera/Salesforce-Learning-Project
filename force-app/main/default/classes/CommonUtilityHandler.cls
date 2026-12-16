public class CommonUtilityHandler {

    public static integer Addition(integer x, integer y){
        return (x + y);
    }
    public static integer Multiply(integer x, integer y, integer z){
        return (x * y * z);
    }
    public static Boolean checkEquals(String s1, String s2){
        if(s1 == s2)
            return true;
        else
            return false;
    }
    public static Boolean checkEqualsWithCase(String s1, string s2){
        return s1.equals(s2);
    }
    public static String Concatenate(String s1, String s2){
        return s1 + s2;
    }
}