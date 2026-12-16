import { LightningElement, wire, track} from 'lwc';
import getPlayerList from '@salesforce/apex/ForEachDemoClass.getPlayerList';

export default class ForEachDemoBySalesforceNoob extends LightningElement {

    @wire(getPlayerList)
    players;
}