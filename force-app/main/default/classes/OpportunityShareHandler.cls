public class OpportunityShareHandler {
    public static void createOpportunityShareRecord(List<Opportunity> oppList){
        List<OpportunityShare> oppShareList = new List<OpportunityShare>();
        for(Opportunity opp : oppList){
            OpportunityShare oppShare = new OpportunityShare();
            oppShare.OpportunityId = opp.Id;
            oppShare.UserOrGroupId = '0055g00000Dz4dg'; //User Ishu Kasera
            oppShare.RowCause = 'Manual';
            oppShare.OpportunityAccessLevel = 'Read';
            
            oppShareList.add(oppShare);
        }
        insert oppShareList;
    }
}