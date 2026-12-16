@isTest
public class OptionDetailTest {
	public static testMethod void optionTest(){
        OptionDetail opddetail = new OptionDetail('name', 'abhi');
         system.assertEquals('name', opddetail.label);
        system.assertEquals('abhi', opddetail.value);
         OptionDetail opddetail1 = new OptionDetail('Name', 'abhi');
    }
}