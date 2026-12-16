var callbacks = {};

    /* 
      *Register a Callback for an event
      * @param {string} eventName - Name of the event to listen for.
      * @param {function} callback - Function to invoke when said event is fired.
    */
    const register = (eventName, callback) =>{ //click, dblclick, onselected
        if(!callbacks[eventName]){
            callbacks[eventName] = new Set();
        }
        callbacks[eventName].add(callback); //registering the event means which callback method need to be executed at particular event.
    };

    /* 
      *UnRegisters a Callback for an event
      * @param {string} eventName - Name of the event to unregister from.
      * @param {function} callback - Function to unregister.
    */
    const unregister = (eventName, callback) =>{ //click, dblclick, onselected
        if(callbacks[eventName]){
            callbacks[eventName].delete(callback);
            //! delete the callback from callbacks variable.
        }
    };

    /* 
       !Deletes all the Components from the callbacks params & removes all the listeners and related
       !callback functions
    */
    
    const unregisterAll = () => {
        callbacks = {};
    };

    /* 
        * Fires an event to listeners.
        * @param {string} eventName - Name of the event to fire.
        * @param {*} payload - Payload of the event to fire.(payload= Information we want to send to subscriber component.)
    */
    const fire = (eventName, payload) => {
        if(callbacks[eventName]) {
            callbacks[eventName].forEach(callback => {
                try{
                    callback(payload);
                }
                catch(error)
                {
                    //fail silently
                }
            });
        }
    };

    /* 
       Todo:  Export all the functions so that these are accessible from other JS classes
    */

export default {
    register,
    unregister,
    fire,
    unregisterAll
};