/*
This Lightning Web Component (LWC) is designed to connect to Salesforce's Streaming API using the lightning/empApi module.

In simple terms, this component acts as a "radio receiver." It tunes into a specific Salesforce broadcasting channel (in this case, a PushTopic named /topic/CaseTest1) 
and listens for real-time updates. When a record is created, updated, or deleted on the server, this component instantly receives a message and displays it on the 
screen—without the user needing to refresh the page.

What this Logic is Achieving
Dynamic Subscription: It allows a user to type in a channel name and click "Subscribe" to start listening for events.

Real-Time Data Handling: It captures incoming events (like a new Case being created) and displays the raw JSON data of that event on the UI ({payload}).

Resource Management: It provides an "Unsubscribe" button to safely close the connection when it is no longer needed, preventing memory leaks and unnecessary background processing.

******************************** When Should You Use This Logic in LWC?*******************************************
You should use lightning/empApi whenever your user interface needs to react to data changes instantly, without the user having to click a "Refresh" button.

Common Use Cases:

Live Dashboards & Consoles: Imagine a Support Agent looking at a list of high-priority Cases. If a new critical Case is created in Salesforce, you can use empApi (listening to a PushTopic or Change Data Capture) to instantly pop that new Case onto their screen.

Progress Indicators for Long-Running Jobs: If a user clicks a button that triggers a massive, slow Apex Batch job, they don't want to sit staring at a frozen screen. You can have the Apex job fire Platform Events as it processes records, and use an LWC with empApi to catch those events and update a loading bar (e.g., "10% done", "50% done").

System Integrations: If an external system (like an ERP or billing software) pushes an update into Salesforce via a Platform Event, your LWC can instantly notify the user ("Invoice #123 was just paid!").

Collaboration/Anti-Collision: If two users are looking at the same Account record, you can use empApi to show a warning banner to User A if User B just saved an edit to that record.
*/
import { LightningElement } from 'lwc';
//Imports the specific tools needed to talk to the Salesforce Streaming API.
import { subscribe, unsubscribe, onError, setDebugFlag, isEmpEnabled,} from 'lightning/empApi';
export default class EmpApiForPushTopic extends LightningElement {
    /*
    Sets the default channel. A /topic/ prefix means this is a PushTopic (an older Salesforce feature that listens to SOQL queries). This could also be changed in the UI to listen to Platform Events (e.g., /event/MyEvent__e) or Change Data Capture (e.g., /data/AccountChangeEvent).
    */
    channelName = '/data/AccountChangeEvent';
    isSubscribeDisabled = false;
    isUnsubscribeDisabled = !this.isSubscribeDisabled;
    payload = 'no message received';

    //An empty object that will eventually hold the "receipt" or "connection ID" of your active subscription, so you know exactly which connection to close when you unsubscribe.
    subscription = {};

    // Tracks changes to channelName text field
    handleChannelName(event) {
        this.channelName = event.target.value;

    }

    // Initializes the component
    connectedCallback() {
        // Inside the connectedCallback, this ensures that if the streaming server crashes or throws an error, the component is ready to catch and log it immediately.
        this.registerErrorListener();
    }

    // Handles subscribe button click
    handleSubscribe() {
        // Defines exactly what to do when a new event arrives. In this case, it takes the event data (response), turns it into a text string (JSON.stringify), and updates the payload variable so it shows on the screen.
        const messageCallback = (response) =>{
            console.log('New message received: ', JSON.stringify(response));
            // Response contains the payload of the new message received
            this.payload = JSON.stringify(response);
        };

        // The core empApi method. It says: "Connect to this channel (channelName), only give me new events from this moment forward (which is what -1 means), and whenever an event happens, run the messageCallback."
        subscribe(this.channelName, -1, messageCallback).then((response) => {
            // Response contains the subscription information on subscribe call
            console.log(
                'Subscription request sent to: ',
                JSON.stringify(response.channel)
            );
            this.subscription = response;//Saves the connection details so you can unsubscribe later.
            this.toggleSubscribeButton(true);//Disables the subscribe button and enables the unsubscribe button.
        });
    }

    // Handles unsubscribe button click
    handleUnsubscribe() {
        this.toggleSubscribeButton(false);

        // Tells the Salesforce server to stop sending events to this specific connection.
        unsubscribe(this.subscription, (response) => {
            console.log('unsubscribe() response: ', JSON.stringify(response));
            // Response is true for successful unsubscribe
        });
    }
//Helper methods to flip the button states and log background streaming errors to the browser console.
    toggleSubscribeButton(enableSubscribe) {
        this.isSubscribeDisabled = enableSubscribe;
        this.isUnsubscribeDisabled = !enableSubscribe;
    }

    registerErrorListener() {
        // Invoke onError empApi method
        onError((error) => {
            console.log('Received error from server: ', JSON.stringify(error));
            // Error contains the server-side error
        });
    }
}