    import { LightningElement, track} from 'lwc';

export default class ParentApexHours extends LightningElement {
    startCounter = 0;
    @track message = 'Message from Parent Component passing the Value for Child API Attribute';

    handleEvent(event){
        let key = event.detail.key;
        let value = event.detail.value;
        window.alert(key + ' ' + value);
        this.message = event.detail.key + ' ' + event.detail.value;
        window.alert('this.message ' + this.message);
    }

    handleClick(){
        this.message = 'The Message Should Changed to Upper Case and represent it on child comp';
        this.template.querySelector('c-child-apex-hours').childCompMethod(this.message);
        //window.alert(this.message.toUpperCase());
    }
    
    handleStartChange(event){
        this.startCounter = event.target.value;
    }
    handleMaximizeCounter(event){
        /*const updateCounter = this.template.querySelector('c-child-apex-hours');
        updateCounter.maximizeCounter();*/

        this.template.querySelector('c-child-apex-hours').maximizeCounter();
    }
}