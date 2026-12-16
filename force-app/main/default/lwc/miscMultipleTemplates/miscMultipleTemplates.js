import { LightningElement } from 'lwc';
import templateOne from './templateOne.html';
import templateTwo from './templateTwo.html';
//if these files templateOne and templateTwo are present in some other component then we will use
//import templateTwo from 'c/templateTwo.html';
//import templateOne from 'c/templateOne.html';

export default class MiscMultipleTemplates extends LightningElement 
{
    templateOne = true;

    render()
    {
        return this.templateOne ? templateOne : templateTwo;
    }

    switchTemplate()
    { 
        this.templateOne = this.templateOne === true ? false : true; 
        //this.templateOne = !this.templateOne;
    }
}