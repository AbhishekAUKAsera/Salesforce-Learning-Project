public class StaticApexproperties {
	//Declare a static integer
    private static integer staticVariable;
    //Declare a class variable
   	private integer nonStaticVariable;

	//Static method does not have access to non-static member variables in the class
   public static integer staticProperty { 
     get {return staticVariable;} 
     set { staticVariable = value; } 
   }  
    
   //Non static method must call the class variable
   public integer nonStaticProperty { 
     get {return nonStaticVariable;} 
     set { nonStaticVariable = value; } 
   }     
    
   //counter is private read and public write
   public integer counter { private get; set; }

   // protectedCounter can be read within the class but only subclasses can set it
   public integer protectedCounter { get; protected set; }
}