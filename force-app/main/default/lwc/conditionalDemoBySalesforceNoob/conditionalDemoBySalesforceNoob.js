import { LightningElement, track} from 'lwc';

export default class ConditionalDemoBySalesforceNoob extends LightningElement {
    @track onClickedButtonLabel = 'Show';
    myTitle = 'Nokia 1100 mobile Phone';
    @track cardVisible = false;

    handleClick(event){
        const label = event.target.label;
        console.log('Label ' +  label);

        if(label === 'Show'){
            this.onClickedButtonLabel = 'Hide';
            this.cardVisible = true;
        }
        else if(label === 'Hide'){
            this.onClickedButtonLabel = 'Show';
            this.cardVisible = false;
        }
    }
}