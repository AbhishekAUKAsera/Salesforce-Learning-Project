public with sharing class AgentListController 
{
   Public string xmlheader{get;set;}
   Public string endfile{get;set;}
   Public List<Account> datalist{get;set;}
   
   Public void LoadDataExcel()
   {
      xmlheader = '<?xml version="1.0"?><?mso-application progid="Excel.Sheet"?>';
      endfile = '</Workbook>';
      
      List<Account> usr = new List<Account>();
      usr = [Select id, Name, Rating, Industry From Account order by Name ASC];
      datalist = usr;
   }
}