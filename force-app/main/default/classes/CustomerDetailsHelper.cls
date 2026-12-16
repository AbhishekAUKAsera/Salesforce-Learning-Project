public class CustomerDetailsHelper {
  	private Integer customerCode;
    private String customerName, address, phoneNumber;
    private decimal balanceAmount;
    private static string pump;
    
    public CustomerDetailsHelper(){
        customerCode = 10001;
        customerName = 'Yuvan Kasera';
        address = 'C465 Nirman Nagar Jaipur';
        phoneNumber = '9414357993';
        balanceAmount = 6966.6696;  
        pump = 'RUPA';
    }
    public static void ShowCustomerDetails(){
        //you cannot directly refer to instance (non-static) variables inside a static method.
 //If you want to use instance variables inside a static method, you must first create an object (instance) of the class and then access them through that object.
        CustomerDetailsHelper cdh = new CustomerDetailsHelper();
        System.debug('Customer Code ' + cdh.customerCode);
        System.debug('Customer Name ' + cdh.customerName);
        System.debug('Address ' + cdh.address);
        System.debug('phoneNumber ' + cdh.phoneNumber);
       // System.debug('balanceAmount ' + balanceAmount);
        System.debug('pump ' + pump);
    }
    
}