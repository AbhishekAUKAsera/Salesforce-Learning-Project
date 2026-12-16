({
    doinit : function(component, event, helper) {    //  component, event, helper are parameter                                                                                                of doinit function
          
         var action=  component.get('c.getmyMap');  // Calling apex method
           action.setCallback(this,function(response)   // getting response back from apex method
           {
                     var state=response.getState();            // getting the state
           if(state==='SUCCESS')
           {
               component.set('v.Mapuse',response.getReturnValue());    // setting the value in attribute
              
           }
                            
                            
           });
     $A.enqueueAction(action);
   
   
    }
   })