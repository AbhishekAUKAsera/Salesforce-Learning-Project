global class MultiSelectFlowValues {

    @InvocableMethod
    public static List<list<String>> CheckValues(List<String> values){
        List<List<String>> finalList = new List<List<String>>();
        if(!(values.isEmpty())){
            String tempStr = values[0];
            List<String> lstNew = tempStr.split(',');
            finalList.add(lstnew);
            return finalList;
        }else{
            return null;
        }
    }
}