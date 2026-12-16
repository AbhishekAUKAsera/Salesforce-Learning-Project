import { LightningElement } from 'lwc';

export default class DataBinding extends LightningElement {
    greeting = 'Yuvan';
    firstName = '';
    lastName = '';
    
    handleChange(event){
        this.greeting = event.target.value;
    }

    handleChangeName(event){
        const field = event.target.name;
        if(field === 'fname'){
            this.firstName = event.target.value;
        }else if(field === 'lname'){
            this.lastName = event.target.value;
        }
    }

    get uppercasedFullName(){
        return `${this.firstName} ${this.lastName}`.toUpperCase();
    }

    handleClick(event){
        this.greeting = this.template.querySelector('lightning-input').value;
        window.alert(this.greeting);
    }

    handleClickAll(event){
        var input  = this.template.querySelectorAll('lightning-input');
        console.log('Input ' + input);
        input.forEach(function(element){
            if(element.name == 'fname'){
                this.firstName =  element.value;
                console.log('FIRST NAME IN HANDLECLICKALL ' + this.firstName);
            }
            else if(element.name == 'lname'){
                this.lastName = element.value;
                console.log('LAST NAME IN HANDLECLICKALL ' + this.lastName);
            }
        }, this);
    }
}