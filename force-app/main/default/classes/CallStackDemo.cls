//DAY5 - How Call Stack works in Salesforce in Hindi || #Salesforce #SalesforceTraining
//https://www.youtube.com/watch?v=jdYe5GafFVc&list=PL3Rr8DM87XnBGvLZlvcMSut3BPjTEmJqK&index=6
public class CallStackDemo {
    public void methodA(){
        System.debug('Inside Method A');
        methodB();
        System.debug('A');
    }
    public void methodB(){
        System.debug('Inside Method B');
        methodC();
        System.debug('B');
    } 
    public void methodC(){
        System.debug('Inside Method C');
        methodD();
        System.debug('C');
    } 
    public void methodD(){
        System.debug('Inside Method D');
        methodE();
        System.debug('D');
    }
    public void methodE(){
        System.debug('Inside Method E');
    } 
}