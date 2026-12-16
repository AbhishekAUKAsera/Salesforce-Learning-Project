import BaseChatMessage from 'lightningsnapin/baseChatMessage';
import { LightningElement, wire } from 'lwc';
// Import message service features required for subscribing and the message channel
import {subscribe, unsubscribe, APPLICATION_SCOPE, MessageContext} from 'lightning/messageService';
import botEntity from '@salesforce/messageChannel/Bot_EntityId__c';

const CHAT_CONTENT_CLASS = 'chat-content';
const AGENT_USER_TYPE = 'agent';
const CHASITOR_USER_TYPE = 'chasitor';
const SUPPORTED_USER_TYPES = [AGENT_USER_TYPE, CHASITOR_USER_TYPE];

var showLiveAgentDialog = false;

export default class BotChatMessage extends BaseChatMessage 
{
    subscription = null;
    /**
     * Displays a chat message using the inherited api messageContent 
     * and is styled based on the inherited api userType 
     * and messageContent api objects passed in from BaseChatMessage.
     */

    messageStyle = '';
    content = '';   
    
    @wire(MessageContext)
    messageContext;

    isSupportedUserType(userType) {
        return SUPPORTED_USER_TYPES.some((supportedUserType) => supportedUserType === userType);
    }
    
    // Standard lifecycle hooks used to subscribe and unsubsubscribe to the message channel
    connectedCallback() {
        this.subscribeToMessageChannel();
        showLiveAgentDialog = false;

        if (this.isSupportedUserType(this.userType)) {            
            this.messageStyle = `${CHAT_CONTENT_CLASS} ${this.userType}`;
        } else {
            throw new Error(`Unsupported user type passed in: ${this.userType}`);
        }
        this.content = this.messageContent.value;
        
    }

    disconnectedCallback() {
        this.unsubscribeToMessageChannel();
    }

    // Encapsulate logic for Lightning message service subscribe and unsubsubscribe
    subscribeToMessageChannel() {
        if (!this.subscription) {
            this.subscription = subscribe(
                this.messageContext,
                botEntity,
                (message) => this.handleMessage(message),
                { scope: APPLICATION_SCOPE }
            );
        }
    }

    //This is post the message using window's postMessage
    handleMessage(message) {
        console.log('handleMessage',message.botMsg);
        if(!showLiveAgentDialog){
            window.postMessage(
                {
                    message: message.botMsg,
                    type: "chasitor.sendMessage"
                },
                window.parent.location.href
            );            
            showLiveAgentDialog =true;
        }        
    }
    
    unsubscribeToMessageChannel() {
        unsubscribe(this.subscription);
        this.subscription = null;
        showLiveAgentDialog =false;
    }

    get isAgent() {
        return this.userType === 'agent';
    }
}