({
    handleShowModal: function(component, evt, helper) {
      
        component.find('overlayLib').showCustomModal({
            header: "Application Confirmation",
            body: "Test modal Body", 
            showCloseButton: true,
            
            closeCallback: function() {
                alert('You closed the alert!');               // closeCallback is used to show alert when                                                                                                close button is clicked.
            }
        })
    }
})