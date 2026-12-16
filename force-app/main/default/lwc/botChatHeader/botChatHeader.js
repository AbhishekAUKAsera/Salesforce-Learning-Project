import { wire } from 'lwc';
// Import message service features required for publishing and the message channel
import { publish, MessageContext } from 'lightning/messageService';
import selectedEntity from '@salesforce/messageChannel/Bot_EntityId__c';
import BaseChatHeader from 'lightningsnapin/baseChatHeader';

export default class BotChatHeader extends BaseChatHeader  {
    /**
     * Text to display in h2 element.
     * @type {string}
     */
     text;
     isLiveChatButtonDisplay = false;
     @wire(MessageContext)
     messageContext;
     /**
      * Set handlers for events from the sidebar.
      */
     connectedCallback() {
        this.isLiveChatButtonDisplay = false;
         this.assignHandler("prechatState", (data) => {
             this.setText(data.label);             
         });
         this.assignHandler("offlineSupportState", (data) => {
             this.setText(data.label);             
         });
         this.assignHandler("waitingState", (data) => {
             this.setText(data.label);             
         });
         this.assignHandler("waitingEndedState", (data) => {
             this.setText(data.label);             
         });
         this.assignHandler("chatState", (data) => {
             this.setText(data.label);
             this.isLiveChatButtonDisplay = true;
         });
         this.assignHandler("chatTimeoutUpdate", (data) => {
             this.setText("You will time out soon.");             
         });
         this.assignHandler("chatTimeoutClear", (data) => {
             this.setText(data.label);             
         });
         this.assignHandler("chatEndedState", (data) => {
             this.setText(data.label);
         });
         this.assignHandler("reconnectingState", (data) => {
             this.setText(data.label);
         });
         this.assignHandler("postchatState", (data) => {
             this.setText(data.label);
         });
         this.assignHandler("chatConferenceState", (data) => {
             this.setText(data.label);
         });
     }
 
     setText(str) {
         if (typeof str !== "string") {
             throw new Error("Expected text value to be a `String` but received: " + str + ".");
         }
         this.text = str;
     }

     //clicking the div fires this event
    handleClick(event) {
        let msg = 'Representative please';
        let payload = { botMsg: msg };
        publish(this.messageContext, selectedEntity, payload);       
    }       
}