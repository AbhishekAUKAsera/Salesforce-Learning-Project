public class PolymorphismExampleClass {
    public static void processUser(User theUser){
        System.debug('Processed User');
    }
    public static void processGroup(Group theGroup){
        System.debug('Processed Group');
    }
    public static void processOwnersOfAccount(){
        List<Case> CaseList = [SELECT TYPEOF Owner WHEN User THEN LastName WHEN Group THEN Email END FROM Case];
        for(Case cas : CaseList){
            if(cas.Owner instanceOf User){
                User userowner = cas.Owner;
                processUser(userowner);
            }else if(cas.Owner instanceOf Group){
                Group groupOwner = cas.Owner;
                processGroup(groupOwner);
            }
        }
    }
}