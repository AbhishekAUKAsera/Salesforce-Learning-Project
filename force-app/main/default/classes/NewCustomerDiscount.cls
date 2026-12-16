public class NewCustomerDiscount implements IPurchaseOrder {
    public contact Customer;
    public Decimal discount(){
        DateTime oneYearOld = System.now().addYears(-1);
        DateTime twoYearOld = System.now().addYears(-2);
        if(this.customer.createdDate > oneYearOld){
            return 2.3;
        }else if(this.customer.createdDate > twoYearOld){
            return 4.5;
        }
        return 1.6;
    }

}