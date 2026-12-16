public virtual class Shape {
	private integer length = 10; //to hold the length of rectangle 
    private integer breadth = 20;
    private integer radius = 10;
    
    public virtual void area(){
        System.debug('Area of:');
    }
    
    public virtual integer getLength(){
        return length;
    }
    public virtual integer getBreadth(){
        return breadth;
    }
    public virtual Integer getRadius(){
        return radius;
    }
}