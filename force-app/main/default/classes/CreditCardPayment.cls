public class CreditCardPayment extends PaymentProcessor{
    public override void processPayment(Decimal amount){
        System.debug('Processing Credit Card Payment of ' + amount);
        
        //logic for credit card payment integration here
        System.debug('Credit Card Payment Successfull');
    }
}