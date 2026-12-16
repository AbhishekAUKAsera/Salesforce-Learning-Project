public class FutureMethodRecordProcessing 
{
    @Future()
    Public static void ProcessRecords()
    {
        List<Account> accts = [Select id, Name From Account where id='0015g00000TpsL7'];
        for(Account acc : accts)
        {
            acc.Name = 'Raju Ban gaya GentleMen';
        }
        update accts;
    }

}