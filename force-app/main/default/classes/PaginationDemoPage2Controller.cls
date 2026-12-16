public class PaginationDemoPage2Controller {
public Apexpages.StandardSetController controller {Set;get;}

public List<Opportunity> getOpty(){
    List<Opportunity> optyList =(List<Opportunity>)controller.getRecords();
    return optyList;
}
public PaginationDemoPage2Controller(){
    List<Opportunity> optyList = [Select id, Name ,StageName , CloseDate from Opportunity];
    controller = new Apexpages.StandardSetController(optyList);
    controller.setPageSize(5);
}
}