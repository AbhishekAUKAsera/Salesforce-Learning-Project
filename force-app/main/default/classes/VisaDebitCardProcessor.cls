public class VisaDebitCardProcessor {
    public void processPayment(Decimal Amount, IPaymentProcessor processor){
        processor.processPayment(Amount);
    }
}