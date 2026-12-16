public class ExcelController {
	 public List<Account> lstofAcc{get;set;}
     
    Public ExcelController(ApexPages.StandardController controller){
        String siteLink = 'https://ksolvesindialtd9-dev-ed.my.salesforce-sites.com';
        lstofAcc = [Select id, Name, Show_Image_Field__c from Account];
        
        for(Account asp : lstofAcc){
            System.debug('asp '+ asp);
            if(string.isNotBlank(asp.Show_Image_Field__c)){
                string temp = ('' + asp.Show_Image_Field__c);
                 temp = temp.subString(temp.indexOf('"'),temp.indexOf('"', temp.indexOf('"')+1)).replace('amp;','').replace('"','');
                asp.Show_Image_Field__c = siteLink + temp.subString(temp.indexOf('.com')+4,temp.length());	
                System.debug('Temp is '+asp.Show_Image_Field__c);
            }
        }
    }
}