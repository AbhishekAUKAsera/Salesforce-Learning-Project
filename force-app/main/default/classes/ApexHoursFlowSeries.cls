public class ApexHoursFlowSeries {
    @InvocableMethod(label='Delete Related Opportunities' description='Delete Related Opportunities for the given Record Ids' category='Account')
    Public static void deleteOpportunities(List<String> ids){
       	List<Opportunity> oppList = [Select id, AccountId, StageName from Opportunity where AccountId=: ids and StageName='Closed Won'];
        delete oppList;
    }
}