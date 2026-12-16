public class DynamicSObjectCreation {
    public static sobject createObject(String typeName){
        Schema.SobjectType targettype = Schema.getGlobalDescribe().get(typeName);
        return targetType.newSobject();
    }
}