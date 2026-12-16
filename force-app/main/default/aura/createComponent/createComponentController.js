({
	doInit : function(component, event, helper) 
    {
         $A.createComponent(
            "lightning:button",
            {
                "aura:id": "findableAuraId",
                "label": "Button dabao be",
                "onclick": component.getReference("c.handlePress")
            },
		function(newButton, status, errorMessage){
                //Add the new button to the body array
                if (status === "SUCCESS") {
                    var body = component.get("v.body");
                    body.push(newButton);
                    component.set("v.body", body);
                }
                else if (status === "INCOMPLETE") {
                    console.log("No response from server or client is offline.")
                    // Show offline error
                }
                else if (status === "ERROR") {
                    console.log("Error: " + errorMessage);
                    // Show error message
                }
            }
        );
    },
	handlePress : function(component) 
    {
        // Find the button by the aura:id value
        console.log("button: " + component.find("findableAuraId"));
        console.log("button pressed");
    },
    createButton : function(component, event, helper)
    { 
        $A.createComponents([
            ["lightning:card",{
                "title" : "Dynamic Components"
            }],
            ["lightning:icon",{
                "iconName" : "utility:success",
                "alternativeText": "Icon that represents a successful step",
                "variant": "success",
                "class": "slds-m-around_small"
            }]
        ],
        function(components, status, errorMessage){
          if (status === "SUCCESS") 
          {
             var card = components[0];
             var icon = components[1];
             // set lightning:icon as the body of lightning:card
             card.set("v.body", icon);
             component.set("v.body", card);
          }
          else if (status === "INCOMPLETE") 
          {
            console.log("No response from server or client is offline.")
            // Show offline error
          }
          else if (status === "ERROR") 
          {
            console.log("Error: " + errorMessage);
            // Show error message
          }
      });
    }
                            
})