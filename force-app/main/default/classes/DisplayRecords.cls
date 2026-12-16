public class DisplayRecords {

    Public List<Account> lstAccount{get;set;}

    public DisplayRecords(ApexPages.StandardController controller) {
      lstAccount = [Select id, name, createdDate from Account  order by CreatedDate desc limit 10];

    }

}