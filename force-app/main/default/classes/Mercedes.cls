public class Mercedes implements IVehicle {
    
    public void start(){
        System.debug('I am Starting');
    }
    public void stop(){
        System.debug('I am Stoping');
    }
    public string changeGear(){
        return '';
    }
    public boolean openDoor(String doorType){
        return true;
    }
}