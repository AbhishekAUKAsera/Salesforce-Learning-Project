public virtual class PaymentProcessor {
    public virtual void processPayment(Decimal amount){
        System.debug('Processing Payment of : ' + amount);
    }
}