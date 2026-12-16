public class DebitCardPayment implements IPaymentProcessor{
    
    public void processPayment(Decimal Amount){
        System.debug('Debit card Payment => ' + Amount);
    }
    public void processFund(Decimal Amount, Boolean isFullRefund){
        
    }

}