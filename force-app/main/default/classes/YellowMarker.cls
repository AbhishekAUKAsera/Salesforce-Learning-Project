public class YellowMarker extends Marker {
    protected String message;
    /*public override void write(){
        System.debug('Writing Some Text using Yellow Marker Class');
    }*/
    public YellowMarker(String name, String color, String message){
         super(name); //calling the parent class constructor i.e custom parametrized constructor using the super keyword...
    }
    public void main(){
        //Without super keyword also we can access the method and variable of a parent virtual class marker.
        /*
        markername = 'hi';
        write();*/
        //this.write(); //to call the same class write method.
        this.message = 'This is a Simple message';
        super.MarkerName = 'Blue Marker'; // we can set the value of variable defined in marker class at class level not at method level..
        super.write(); //we can call the method of extending class or parent class.
        super.paint(); //You can call it in child class  but you cant override it as it is not virtual
    }
    /*Method overriding - Polymorphism */
    public override void write(){
        System.debug('Marker Color in Yellow Marker class after overriding the write method is ' + super.MarkerName);
    }
    
}