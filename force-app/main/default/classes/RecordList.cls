public class RecordList {
    public void DisplayRecord() {
        List<Account> accounts = [ SELECT Id, Name, Rating FROM Account LIMIT 3];
           for (Account acc: accounts) {
            System.debug ('Account Name:' + acc.Name + 'Account ID:' +acc.Id + 'Ratings:' + acc.Rating);
        }
    }
    public void DisplayRecord(List<Contact> contacts) {
        contacts = [ SELECT Id, Name, Account.Name FROM Contact WHERE Account.Name = 'United Oil & Gas Corp.' Limit 3 ];
           for ( Contact con: contacts ) {
            System.debug ('Contact Name:' + con.Name);
        }
    }
    public void DisplayRecord(List<Lead> leadList) {
        leadList = [ SELECT Id, Name, LeadSource FROM Lead LIMIT 3 ];
           for (Lead l : leadList) {
            System.debug( 'Lead Name' + l.Name + 'Lead Source:' +l.LeadSource);
        }
    }
}