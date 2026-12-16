import { LightningElement } from 'lwc';
import firstTemplate from './dynamicComponent.html'; //it will import the html file of this particular component bundle..
import templateOne from './templateOne.html';
import templateTwo from './templateTwo.html';

export default class DynamicComponent extends LightningElement 
{
    templateOne = false;
    templateTwo = false;
    render()
    {
        //Render method return us the valid html template..
        if(!this.templateOne && !this.templateTwo){
            return firstTemplate;
        }
        else if(this.templateOne && !this.templateTwo)
        {
            return templateOne;
        }
        else if(this.templateTwo && !this.templateOne)
        {
            return templateTwo;
        }
       // return this.templateOne === false ? firstTemplate : templateOne;
    }
    handleClick()
    {
        this.templateOne = this.templateOne === true ? false : true;
    }
    handleClickTempl2()
    {
        this.templateOne = false;
        this.templateTwo = true;
    }
    stchTemplate()
    {
        this.templateOne = false;
        this.templateTwo = false;
    }
}