public with Sharing class CryptoPoc {
    
    @AuraEnabled
    Public static String generateKey(String algorithm){
        Integer keySize = getKeySize(algorithm);
        System.debug('KeySize-->' + keySize);
        Blob privateKey = Crypto.generateAesKey(keySize);
        System.debug('PRIVATEKEY-> ' + privateKey);
        System.debug('EncodingUtil.base64Encode(privateKey)-> ' + EncodingUtil.base64Encode(privateKey));
        return EncodingUtil.base64Encode(privateKey); //converting from Blob to String.
    }
    
    @AuraEnabled
    public static String encryptApex(String valueToEncrypt, String key, String algorithm){
        Blob keyBlob = EncodingUtil.base64Decode(key);
        System.debug('keyBlob-->' + keyBlob);
        Blob data = Blob.valueOf(valueToEncrypt);
        System.debug('data-->' + data);
        Blob encryptedUserId = Crypto.encryptWithManagedIV(algorithm, keyBlob, data);
        System.debug('encryptedUserId-->' + encryptedUserId);
        return EncodingUtil.base64Encode(encryptedUserId);
    }
     @AuraEnabled
    public static String decryptApex(String valueTodecrypt, String key, String algorithm){
        Blob keyBlob = EncodingUtil.base64Decode(key);
        Blob decrypted = Crypto.decryptWithManagedIV(algorithm, keyBlob, EncodingUtil.base64Decode(valueTodecrypt));
        return decrypted.toString();
    }
    
    private static integer getKeySize(String algorithm){
        Integer keySize;
        switch on algorithm{
            when 'AES128'{
				keySize = 128;                
            }
            when 'AES192'{
                keysize = 192;
            }
            when 'AES256'{
                keysize = 256;
            }
        }
        return keySize;
    }

}