({
    handleShowModal : function(component, event, helper) {

        $A.createComponents([
            ["c:modalContent",{}],   // Body Comp
            ["c:modalFooter",{}]     // Footer comp
        ],
        function(components, status){
       if (status === "SUCCESS") {
                modalBody = components[0];
                modalFooter = components[1];
                component.find('overlayLib').showCustomModal({
                   header: "Application Confirmation",
                   body: modalBody, 
                   footer: modalFooter,
                   showCloseButton: true,
                   cssClass: "my-modal,my-custom-class,my-other-class",
                   closeCallback: function() {
                       alert('You closed the alert!');
                   }
               })
            }
    
        });

    }
})