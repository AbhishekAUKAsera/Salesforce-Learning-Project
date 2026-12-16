import { LightningElement, track, api } from "lwc";
import PLAYER_OBJECT from "@salesforce/schema/Player__c";
import NAME_FIELD from "@salesforce/schema/Player__c.Name";
import EMAIL_FIELD from "@salesforce/schema/Player__c.Email__c";
import CLUB_FIELD from "@salesforce/schema/Player__c.Football_club__c";
import GOAL_FIELD from "@salesforce/schema/Player__c.Goals__c";
import IMAGE_FIELD from '@salesforce/schema/Player__c.Player_Image__c';

export default class RecordViewFormBySalesforceNoob extends LightningElement {
  @api recordId;
  @api objectApiName = PLAYER_OBJECT;
  namefield = NAME_FIELD;
  emailfield = EMAIL_FIELD;
  clubfield = CLUB_FIELD;
  goalfield = GOAL_FIELD;
  playerImageField = IMAGE_FIELD;
}