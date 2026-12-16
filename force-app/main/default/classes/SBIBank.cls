public class SBIBank Implements IBank {

    public decimal homeLoanInterest(){
        return 0.01;
    }
    public Decimal carLoanInterest(){
        return 0.09;
    }
    public Decimal personalLoanInterest(){
        return 0.10;
    }
    public Decimal educationLoanInterest(){
        return 1.1;
    }

}