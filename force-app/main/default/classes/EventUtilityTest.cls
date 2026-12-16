@isTest
public class EventUtilityTest {
	@isTest
    private static void testEventStatusLength(){
        String res = EventUtility.eventPriority('IND');
        system.assertEquals(NULL, res);
    }
    @isTest
    private static void testHighPri(){
        String res = EventUtility.eventPriority('CA');
        system.assertEquals('High', res);
    }
     @isTest
    private static void testMediumPri(){
        String res = EventUtility.eventPriority('NA');
        system.assertEquals('Medium', res);
    }
}