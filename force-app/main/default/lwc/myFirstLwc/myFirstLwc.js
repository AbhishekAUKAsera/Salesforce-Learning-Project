import { LightningElement } from 'lwc';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';

export default class MyFirstLwc extends LightningElement {
    name = 'ABHI';
    myTitle = 'Title Aisa Ki duniya Hilade';

    connectedCallback(){
        let callmyFunction = this.myFunction(10, 2);
        window.alert('callmyFunction ' + callmyFunction);

        var namevar = 'Salesforce noob';
       
        if(this.myTitle){
            console.log('namevar ' + namevar);
            let name = 'Salesforce Noob';
            console.log('name ' + name);
            const namy = 'Name by using const';
        }  
       // console.log('namy ' + namy);  
    }
    updateName(event){
        this.name = event.target.value;
        console.log('Name ' + this.name);
    }
    handleClick(){
        //this.showToast(this.myTitle);
        var str = this.myFunction(56, 8).toString();
        //calling second function from first
        this.showToast(str);
    }
    showToast(FirstFunctionArgument){
        const event = new ShowToastEvent({
            title : FirstFunctionArgument,
            message : FirstFunctionArgument,
            variant : 'success'
        })
        this.dispatchEvent(event);
    }
    /*myFunction(dividend, divisor){
        return (dividend / divisor);
    }*/
    //converting myFunction to arrow function
    myFunction = (dividend, divisor) => {
        return (dividend / divisor);
    }
}