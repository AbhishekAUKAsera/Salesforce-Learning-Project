public class PaymentHandler {

    public void processAnyPayment(PaymentProcessor paymentProcessor, Decimal Amount){
        paymentProcessor.processPayment(amount);
    }
}