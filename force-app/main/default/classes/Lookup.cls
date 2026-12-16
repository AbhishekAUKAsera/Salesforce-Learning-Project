public without sharing class Lookup {
        @AuraEnabled(cacheable=true)
        public static List<sobject> search(String searchTerm, String myObject, String Filter){
            String myQuery = null;
            if(filter != null && filter != ''){
                myQuery = 'Select Id, Name from ' + myObject + ' Where Name Like \'%' + searchTerm + 
                '%\'  AND ' + filter +  ' LIMIT 5';
                System.debug('my query in IF: ' + myQuery);
            }
            else{
                if(searchTerm == null || searchTerm == ''){
                    myQuery = 'Select Id, Name from ' + myObject + ' where LastViewedDate != NULL ORDER BY ' + 
                    'LastViewedDate DESC LIMIT 5';
                }
                else{
                    myQuery = 'Select Id, Name From ' + myObject + 'Where Name Like \'%' + searchTerm + '%\' LIMIT 5';
                    system.debug('My Query in else ' + myquery);
                }
            }
            List<sObject> lookUpList = database.query(myQuery);
            return lookUpList;
        }
}