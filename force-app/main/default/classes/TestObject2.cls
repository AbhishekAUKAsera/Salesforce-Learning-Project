public class TestObject2 {
	private static final Integer Default_Size = 10;
    
    Integer size;
    
    public TestObject2(){
        this(Default_Size);
        system.debug('Size in 1 ' + size);
        system.debug('Default_Size in 1 ' + Default_Size);
    }
    public TestObject2(Integer ObjectSize){
        size = ObjectSize;
        system.debug('Size in 2 ' + size);
        system.debug('Default_Size in 2 ' + Default_Size);
    }
}