import { LightningElement, track} from 'lwc';

export default class ParentComp extends LightningElement 
{
    @track message='default message from parent component';
    handleChangeEvent(event)
    {
        this.template.querySelector('c-child-comp').changeMessage(event.target.value);
        this.message = 'After change default message from parent component';
    }
}