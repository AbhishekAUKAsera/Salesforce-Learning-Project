public class EncryptionDecryption {
    public static void encryptAndDecryptData(){
        Blob exampleIV = Blob.ValueOf('1234567890123456');
        System.debug('exampleIV ' + exampleIV);
        Blob Key = Crypto.generateAesKey(128);
        System.debug('Key ' + Key);
        String data = 'Apex Hours is a Salesforce Learning Site Where You can found certification preparation tips Salesforce best practices and Salesforce related news and features.';   
        Blob encrypted  = Crypto.Encrypt('AES128', Key, exampleIV, Blob.valueOf(data));
        System.debug('Without Encoding Util ' + encrypted);
        System.debug('The Encrypted data is ' + EncodingUtil.base64Encode(encrypted));
        
        Blob decrypted = Crypto.decrypt('AES128', key, exampleIv, encrypted);
        String decryptedString = decrypted.toString();
        System.debug('The Decrypted data is ' + decryptedString);
    }
    public static void testGenerateDigest(){
        Blob targetBlob = Blob.valueOf('Apex Hours is a Salesforce Learning Site Where You can found certification preparation tips Salesforce best practices and Salesforce related news and features.');
        Blob hash = Crypto.generateDigest('MD5', targetBlob);
        String result = EncodingUtil.base64Encode(hash);
        System.debug('Hash value as a Blob: ' + result);
    }
    public static void generateMAC() {
        String salt = String.valueOf(Crypto.getRandomInteger());
        String key = 'key';
        Blob data = crypto.generateMac('HmacSHA256', 
                                       Blob.valueOf(salt), 
                                       Blob.valueOf(key));
        System.debug('Generated MAC: ');        
        System.debug(EncodingUtil.base64Encode(data));
    }
    public static void generateAESKey() {
        Blob key = Crypto.generateAesKey(128);
        System.debug('Generated AES Key: ');
        String strKey = EncodingUtil.base64Encode(key);
        System.debug(strKey);
        
    }
    public static void generateRandomNumber() {
        Integer i1 = Crypto.getRandomInteger();
        Integer i2 = Crypto.getRandomInteger();
        System.debug('Integer 1: ' + i1);
        System.debug('Integer 2: ' + i2);
    }
    
    
    
}