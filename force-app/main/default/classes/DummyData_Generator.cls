/**
 *  @desc   Temporary class to generate Dummy data quickly
 *  @Author Abhishek Kasera
 *  @Date   November 30 2021
 */
public with sharing class DummyData_Generator {
    /**
     * @Description Generate random alpha numeric string of length X
     */
    Public static String generateRandomAlphaNumeric(integer len)
    {
        final String chars =  'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789abcdefghijklmnopqrstuvwxyz';
        String randStr = '';
        while(randStr.length() < len){
            Integer idx = Math.mod(Math.abs(Crypto.getRandomInteger()), chars.length());
            randStr += chars.substring(idx, idx+1);
        }
        return randStr;
    }
    /**
     * @Description Generate random alpha numeric string of length X
     */
    public static String generateRandomString(Integer len) {
        final String chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz';
        String randStr = '';
        while (randStr.length() < len) {
           Integer idx = Math.mod(Math.abs(Crypto.getRandomInteger()), chars.length());
           randStr += chars.substring(idx, idx+1);
        }
        return randStr; 
    }
     /**
     * @Description Generate random Number of length X
     */
    public static Decimal generateRandomNumber(Integer len) {
        final String chars = '0123456789';
        String randStr = '';
        while (randStr.length() < len) {
           Integer idx = Math.mod(Math.abs(Crypto.getRandomInteger()), chars.length());
           randStr += chars.substring(idx, idx+1);
        }
        return Decimal.valueOf(randStr); 
    }
    public static Integer generateRandomInteger(Integer len) {
        final String chars = '0123456789';
        String randStr = '';
        while (randStr.length() < len) {
           Integer idx = Math.mod(Math.abs(Crypto.getRandomInteger()), chars.length());
           randStr += chars.substring(idx, idx+1);
        }
        return Integer.valueOf(randStr); 
    }
     /**
     * @Description Generate random date in future
     */
    public static Date generateRandomDateInFuture(){
        Integer daysinFuture = generateRandomInteger(3);
        return Date.today().addDays(daysinFuture);
    }
     /**
     * @Description Generate random date in past
     */
    public static Date generateRandomDateInPast(){
        Integer daysinFuture = generateRandomInteger(3);
        return Date.today().addDays(-daysinFuture);
    }
     /**
     * @Description Generate random email address
     */
    public static String getRandomEmail(){
        return generateRandomString(10)+'@'+generateRandomString(5)+'.com';
    }
}