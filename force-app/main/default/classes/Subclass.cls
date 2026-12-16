public class Subclass extends Superclass {
    public Subclass(){
        super();
        //super('Madam ', 'Brenda', ' Clapentrap');
    }
    public override void printName(){
        super.printName(); 
        System.debug('But you can call me ' + super.getFirstName());
    }
}