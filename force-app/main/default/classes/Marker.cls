public virtual class Marker {
    
    protected String MarkerName;
    
    /*public Marker(){   
    }
public virtual void write(){
System.debug(MarkerName + 'is Writing');
}
*/
    public Marker(String name){
        this.MarkerName = name;
    }
    protected virtual void write(){
        System.debug(MarkerName + ' Writing Some Text ');
    }
    protected virtual Double discount(){
        return .05;
    }
    protected virtual void erase(){
        String name = 'ABC';
        System.debug(MarkerName + ' is Erasing ');
    }
    protected void paint(){
        String name = 'ABC';
        System.debug(MarkerName + ' is Painting ');
    }
}