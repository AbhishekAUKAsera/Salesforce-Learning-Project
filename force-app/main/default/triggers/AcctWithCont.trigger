trigger AcctWithCont on Account (after insert) {
    List<Contact> conList = new List<Contact>();
    if(Trigger.isAfter && Trigger.isInsert){
        for(Account acc : Trigger.New){
            System.debug('Trigger.New List ' + Trigger.New);
            Contact con = new Contact();
            con.AccountId = acc.Id;
            con.FirstName = 'Yuvan';
            con.LastName = 'Kasera';
            conList.add(con);
        }
        insert conList;
    }

}