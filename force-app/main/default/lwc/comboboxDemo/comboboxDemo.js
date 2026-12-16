import { LightningElement } from 'lwc';

export default class ComboboxDemo extends LightningElement 
{
    value = 'inProgress';

    get options()
    {
        return [
            {label : 'ABHI', value : 'Hi abhi'},
            {label : 'ISHU', value : 'Hi ishu'},
            {label : 'POONAM', value : 'Hi poonam'},
            {label : 'SUNIL', value : 'Hi sunil'}
        ];
    }
    handleChange(event)
    {
        this.value = event.detail.value;
    }
}