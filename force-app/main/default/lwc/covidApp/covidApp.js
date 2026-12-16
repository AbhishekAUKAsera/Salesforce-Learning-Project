import { LightningElement } from 'lwc';
import Home_Image from '@salesforce/resourceUrl/Home_Image';
import Comic_Portrait from '@salesforce/resourceUrl/Comic_Portrait';
import Eye_Image from '@salesforce/resourceUrl/Eye_Image';
const defaultdata = {
    Name: '',
    Email: '',
    Mobile: ''
}

export default class CovidApp extends LightningElement 
{
    HomeLogo = Home_Image;
    ComicLogo = Comic_Portrait;
    EyeLogo = Eye_Image;

    formData = defaultdata;

    formchange(event)
    {
       /* const{name, value} = event.target;
        console.log({name, value});*/
        const{name, value} = event.detail;
        console.log('Name and Value ' + JSON.stringify({name, value}));
        this.formData = {...this.formData, [name]:value};
        console.log('Form Data ' + JSON.stringify(this.formData));
    }
    checkInHandler(event)
    {
        event.preventDefault();
        console.log('this.formData ', this.formData);
    }
}