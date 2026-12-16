public class bankAccount implements bankProcess {
  private decimal balance = 0;

  public bankAccount(decimal initialBal) {
    this.balance = initialBal;
  }

  public void getBalance() {
    System.debug('Current Balance ' + balance);
  }

  public void deposit(Decimal Amount) {
    if (Amount > 0) {
      balance = balance + Amount;
      System.debug('Deposit Amount: ' + balance);
      System.debug('New Total Balance: ' + balance);
    } else {
      System.debug('Invalid Deposit Amount');
    }
  }
  public void withdraw(Decimal Amount) {
    if (Amount > 0 && Amount <= Balance) {
      balance = Balance - Amount;
      System.debug('WithDrawn Amount: ' + amount);
      System.debug('New total Balance ' + balance);
    } else {
      System.debug('Invalid Withdrawl Amount or insufficient funds');
    }
  }
}