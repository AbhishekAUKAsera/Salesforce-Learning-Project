import { LightningElement } from 'lwc';
import WelcomeLabel from '@salesforce/label/c.WelcomeNoteLabel';
import HomePageLabel from '@salesforce/label/c.HomePageNewsLabel';
import NewCaseLabel from '@salesforce/label/c.NewCaseLabel';

export default class CustomLabelExampleLWC extends LightningElement 
{
    label = {
        WelcomeLabel,
        HomePageLabel,
        NewCaseLabel
    };
}