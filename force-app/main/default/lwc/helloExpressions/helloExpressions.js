import { LightningElement } from 'lwc';

export default class HelloExpressions extends LightningElement 
{
    firstName = '';
    lastName = '';

    handleChange(event)
    {
        const Field = event.target.name;
        console.log('Field ' , Field);
        if(Field === 'firstName'){
            this.firstName = event.target.value;
        }
        else if(Field === 'lastName'){
            this.lastName = event.target.value;
        }
    }

    get upperCasedFullName()
    {
        return `${this.firstName} ${this.lastName}`.toUpperCase();
    }
}