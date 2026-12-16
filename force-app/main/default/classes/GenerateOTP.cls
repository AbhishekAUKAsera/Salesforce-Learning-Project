// Java code to explain how to generate OTP
public class GenerateOTP {
    @AuraEnabled(cacheable=false)
    public static String generateOTP() 
        {  
            Integer randomPin   = Integer.ValueOf((Math.random()*9000)+1000);
            String otp  = String.valueOf(randomPin);
            return otp; //returning value of otp
        }
    }