@isTest
public class Test_University_Student_Wrapper {
    
    @TestSetup
    public static void CreateData(){
        University_Student_Wrapper uni = new University_Student_Wrapper();
        uni.course='EME';
        uni.duration=12;
        
        //making data of wrapper class
        University_Student_Wrapper.Student unis = new University_Student_Wrapper.Student();
        unis.Name='Maj Suresh';
        unis.Age=28;
    }
    @isTest
    public static void TestMethod1(){
        test.startTest();
        University_Student_Wrapper uni = new University_Student_Wrapper();
        system.assertEquals('Electronics and Communication', uni.course);
        test.stopTest();
    }
    @isTest
    public static void TestMethod2(){
        test.startTest();
        University_Student_Wrapper uni = new University_Student_Wrapper('EME', 12, 'Mr.Prashant', 28);
        uni.StoreMultipleValues('EME', 12, 'Mr.Prashant', 28);
        test.stopTest();
    }
    @isTest
    public static void TestMethod3(){
        test.startTest();
        	University_Student_Wrapper uni = new University_Student_Wrapper();
        	uni.AssignValue('EME', 12, 'Mr.Shiv', 21);
        	System.assertEquals('EME', uni.course);
        test.stopTest();
    }
}