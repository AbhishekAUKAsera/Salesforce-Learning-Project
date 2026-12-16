import { LightningElement, track} from "lwc";
import PLAYER_OBJECT from "@salesforce/schema/Player__c";
import NAME_FIELD from "@salesforce/schema/Player__c.Name";
import EMAIL_FIELD from "@salesforce/schema/Player__c.Email__c";
import FOOTBALL_CLUB_FIELD from '@salesforce/schema/Player__c.Football_club__c';
import GOAL_FIELD from '@salesforce/schema/Player__c.Goals__c';

export default class RecordFormDemoBySalesforceNoob extends LightningElement {
    
    @track fields = [NAME_FIELD, EMAIL_FIELD, FOOTBALL_CLUB_FIELD, GOAL_FIELD];
    objectApiName = PLAYER_OBJECT;
    recordId = "a0H5g000003fqzWEAQ";
}