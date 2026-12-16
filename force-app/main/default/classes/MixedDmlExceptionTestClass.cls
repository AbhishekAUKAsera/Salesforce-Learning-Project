public class MixedDMLExceptionTestClass 
{
    Public static void DoDMLOperations()
    {
        User u = [Select id, username, isActive from User where UserName = 'abhi.kasera@accenture.com' Limit 1];
        if(u != null)
        {
            System.debug('User Record is..: ' + u);
            u.isActive = False;
            update u;
            System.debug('User Record updated Successfully..: ' + u);
        }
        UpdateAccount();
    }
    @future()
    Public static void UpdateAccount()
    {
        Account acc = [Select id, name, rating, annualrevenue from Account Limit 1];
        if(acc!= null)
        {
            acc.AnnualRevenue = 47400;
            update acc;
        }
    }

}