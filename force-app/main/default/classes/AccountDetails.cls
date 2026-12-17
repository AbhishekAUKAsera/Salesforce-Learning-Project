public class AccountDetails {
    private String accountName;
    private Integer noOfEmployees;// private Integer noOfEmployees = { private get; private set; }
    public String rating {get; private set;} //that means variable is publically readable but can be set in this class only.
    public String typex {private get; set;}//that means variable is readable only in this class but can be set from any class.
    public String partner {get; set;}
    
    //public String Phone = public String phone {get; set;}
    //here we are using this getName and setName method so that direct this accountName variable will not expose with the help of Name we wil be 
    //setting the accountName.
    public string getName(){
        return this.accountName;
    }
    public void setName(String name){
        this.accountName = name;
    }
    public integer getnoOfEmployees(){
        return this.noOfEmployees;
    }
    public void setnoOfEmployees(Integer noOfEmployees){
        this.noOfEmployees = noOfEmployees;
    }
    public String getRating(){
        return this.rating;
    }
    
    public void setRating(String rating){
        //AccountWrapper wrap = new AccountWrapper(); //if the inner class is private then in parent class it is accessible.
        this.rating = rating;
    }
    public String gettypex(){
        return this.typex;
    }
    
    public void settypex(String typex){
        this.typex = typex;
    }
    
    public void testWrapper(){
        AccountWrapper wrapper = new AccountWrapper();
        wrapper.accountName = 'United Oil and Gas incorporoation';
        System.debug(wrapper);
    }
    
    public class AccountWrapper{
        private String accountName;
        private Integer noOfEmployees;
    }
    
    //Execute Anonymous Window Code
    /*
        AccountDetails account = new AccountDetails();
        account.setName('Test Account');
        String name = account.getName();
        System.debug(' name \n  '+ name);
        account.rating = 'Hot';
        System.debug(' rating \n '+ account.rating); 

//if the inner class is private then in Execute Annonymous window class is not accessible.
		AccountDetails.AccountWrapper awrap = new AccountDetails.AccountWrapper();
		
	*/
    
}