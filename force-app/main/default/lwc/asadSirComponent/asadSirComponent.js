import { LightningElement, track, api } from 'lwc';
import { createRecord } from 'lightning/uiRecordApi';

import BountyObject from '@salesforce/schema/Bounty__c';
import Name from '@salesforce/schema/Bounty__c.Name';
import points from '@salesforce/schema/Bounty__c.points__c';
import IsActive from '@salesforce/schema/Bounty__c.IsActive__c';
import QuestionId from '@salesforce/schema/Bounty__c.QuestionId__c';

import { ShowToastEvent } from 'lightning/platformShowToastEvent';
import { NavigationMixin } from 'lightning/navigation';

import saveFeedItem from '@salesforce/apex/PostFeedITemToBounty.saveFeedItem';
import FetchFeedITem from '@salesforce/apex/PostFeedITemToBounty.FetchFeedITem';

export default class AsadSirComponent extends NavigationMixin(LightningElement) 
{
    @api recordId;
    @track FeedITemData;
    @track Name='';
    @track points;
    @track IsActive;
    @track customFormModal = false; 
    @track reportOptions;
    @track Question = '';
    
    connectedCallback() 
    {
        FetchFeedITem()
            .then((data) => 
            {
                console.log('Data ' + JSON.stringify(data));
                this.FeedITemData = data;
                let options = [];
                
                for (var key in data) {
                    console.log('KEY ' + JSON.stringify(key)); //0
                    console.log('data[key] ' + JSON.stringify(data[key]));
                    console.log('data[key].Id ' + JSON.stringify(data[key].Id));
                    // Here key will have index of list of records starting from 0,1,2,....
                    options.push({ label: data[key].Title, value: data[key].Id  });
 
                    // Here Name and Id are fields from sObject list.
                }
                this.reportOptions = options;
                console.log('REPORT OPTIONS ' + JSON.stringify(this.reportOptions));
            })
            .catch(error => {
                console.error('check error here', error);
            });
    }
    bountyChangeVal(event)
    {
        console.log('In Bounty Change Val event.target.label '  + event.target.label);
        console.log('In Bounty Change Val event.target.value ' + event.target.value);
        if(event.target.label=='Name'){
            this.Name = event.target.value;
            console.log('This.Name ' + this.Name);
        }
        if(event.target.label=='Points')
        {
            this.points = event.target.value;
            console.log('this.points ' + this.points);
        }            
        if(event.target.label=='IsActive')
        {
           this.IsActive = event.target.checked;
           console.log('this.IsActive ' + this.IsActive);
        }
        if(event.target.label=='ChatterFeedQuestions'){
            this.Question = event.target.value;
        }       
    }
    SelectQuestion(event)
    {
        this.Question = event.target.value;
        console.log('this.Question ' + this.Question);
    }
    customShowModalPopup() 
    {            
        this.customFormModal = true;
    }
    customHideModalPopup()
    {
        this.customFormModal = false;
    }
    navigateToRecordPage()
    {
        const fields = {};
        fields[Name.fieldApiName] = this.Name;
        fields[points.fieldApiName] = this.points;
        fields[IsActive.fieldApiName] = this.IsActive;
        fields[QuestionId.fieldApiName] = this.Question;

        saveFeedItem({ Name: this.Name, Points: this.points, QuestionId: this.Question, IsActive: this.IsActive})
        .then(response=> {
            console.log('Response from saveFeedItem '+response);

            this[NavigationMixin.Navigate]({
                type: 'standard__recordPage',
                attributes: {
                    recordId: response,
                    objectApiName: 'Bounty__c',
                    actionName: 'view'
                },
            });

            const event = new ShowToastEvent({
                title: 'Success',
                message:'Bounty record has been created',
            });
            this.dispatchEvent(event);
          /*  this.dispatchEvent(
                new ShowToastEvent({
                    title: 'Success',
                    message: 'Bounty record has been created',
                    variant: 'success',
                }),
            );*/
        })
        .catch(error => {
            this.dispatchEvent(
                new ShowToastEvent({
                    title: 'Error creating record',
                    message: error.body.message,
                    variant: 'error',
                }),
            );
        });
    }
 
}