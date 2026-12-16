public class PassPrimitiveTypeExample {
    public static void debugStatusMessage() {
        String msg = 'Original value';
       processString(msg);       
        // The value of the msg variable didn't
        // change; it is still the old value.
        System.assertEquals(msg, 'Original value');
        //System.debug('msg ' + msg);
      //  System.debug('processString' +  processString(msg));
    }
    
    public static void processString(String s) {
       // s = 'Modified value';
        System.debug('s ' + s);
    }
}