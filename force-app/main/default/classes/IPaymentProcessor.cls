public Interface IPaymentProcessor {
	void processPayment(Decimal Amount);
    void processFund(Decimal Amount, Boolean isFullRefund);
}