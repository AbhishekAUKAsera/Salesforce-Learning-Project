import { LightningElement } from 'lwc';

export default class Animal extends LightningElement {

    name = 'Cat';
    originalAge = 4;
    newAge = 0;
    
    get age() {
        if(this.originalAge>20) {
            return 20;
        }
        return this.originalAge;
    }

    set age(value) {
        // if(value>20) {
        //     throw new Error('Invalid age for a cat');
        // }
        this.originalAge = value;
    }

    updateAge(event) {
        this.newAge = event.target.value;
        console.log('IN updateAge Method ' + this.newAge);
    }

    updateOriginalAge() {
        this.age = this.newAge;
        console.log('IN updateOriginalAge Method ' + this.age);
    }

}