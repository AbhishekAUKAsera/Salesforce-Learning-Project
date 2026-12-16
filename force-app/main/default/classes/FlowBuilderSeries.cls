public class FlowBuilderSeries {
    
    @InvocableMethod(label='Welcome Message' description='This is to Display the Welcome Message' category='Welcome')
    public static List<OutputResource> welcomeMessage(List<InputResource> inputs){
        String Message = '';
        List<OutputResource> OutputToReturn = new List<OutputResource>();
        if(inputs != null && inputs.size()>0){
            InputResource input = inputs.get(0);
            Message = 'Welcome ' + input.name + ' Your age is ' + input.age + ' And You are from ' + input.place;
            
            OutputResource output = new OutputResource();
            output.name  = input.name;
            output.age   = input.age;
            output.place = input.place;
            
            OutputToReturn.add(output);
        }
        return OutputToReturn;
    }
    public Class InputResource{
      @InvocableVariable(label='Your Name' description='Your Name' required=true)
      public String name;
      @InvocableVariable(label='Your Age' description='Your Age' required=true)
      public Integer age;
      @InvocableVariable(label='Your Place' description='Your Place' required=true)
      public String place;
    }
    public Class OutputResource{
      @InvocableVariable(label='Your Name' description='Your Name')
      public String name;
      @InvocableVariable(label='Your Age' description='Your Age')
      public Integer age;
      @InvocableVariable(label='Your Place' description='Your Place')
      public String place;
    }

}