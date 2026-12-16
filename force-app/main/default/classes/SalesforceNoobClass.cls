public class SalesforceNoobClass {
    public static void salesforceNoobMethod(){
        ApexPropertyClass propObject = new ApexPropertyClass();
		//propObject.property = 10;
		System.debug('propObject.property ' + propObject.property);
        
        Rectangle rect = new Rectangle();
        rect.area();
        
        Circle cr= new Circle();
        cr.area();
        cr.fun();
        
        EmployeePurchaseOrder employee = new EmployeePurchaseOrder();
        double ans = employee.discount();
        System.debug('ans ' + ans);
        
        CustomerPurchaseOrder customer  = new CustomerPurchaseOrder();
        double ques = customer.discount();
        System.debug('ques ' + ques);
    }
    //Inner class
    public class ApexPropertyClass{
        /* public integer property{
        get{
        return property;
        }
        set{
        property = value;
        }
        }*/
        public integer property{
            get{return 15;}
        }
    }
}