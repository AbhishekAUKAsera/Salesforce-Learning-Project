import { LightningElement, api } from 'lwc';

export default class CustomInput extends LightningElement 
{
    secondname = '';
    @api name="field";
    @api type = "text";
    @api required = false;
    @api label = "Form Label";

    get uniqueId(){
        return `${this.name} ${Math.random().toString(16).slice(2)}`
    }

    inputHandler(event){
        const{name, value} = event.target;
        console.log('Name amd Value Together ',  {name, value}); //Name amd Value Together  {name: "field", value: "Abhi"}
        console.log('Name amd Value Together ' +   JSON.stringify({name, value})); //Name amd Value Together {"name":"field","value":"Abhi"}
        console.log('Name amd Value Together ' +   {name, value});
        console.log('JUST Name ' +   {name});
        console.log('JUST Value ' +   {value});
        console.log('JUST Name ' +   JSON.stringify({name}));
        console.log('JUST Value ' +   JSON.stringify({value}));

        this.dispatchEvent(new CustomEvent('formchange', {detail:{name, value}}))
    }

    handleChange(event){
        this.secondname = event.target.value;
    }
}